#!/usr/bin/env python3
"""
Generate SQL INSERT script for income records from Excel file.
Reads from: RegistroIngresosEgresos_2026.xls (Ingresos sheet)
Uses categories from: Consolidado sheet (A5:AI9)
Outputs to: supabase/migrations/005_import_ingresos_from_excel.sql

Category names are mapped to full names from Supabase categories table.
"""

import xlrd
from datetime import datetime
import os
from collections import defaultdict

# Configuration
EXCEL_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_Wks_CuellarVJorgeEduardo_Esenciales/_ContabilidadPersonal/RegistroIngresosEgresos_2026.xls'
OUTPUT_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/005_import_ingresos_from_excel.sql'

# IMPORTANT: Replace with your actual Supabase user ID
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'

# Category name mapping (short name -> full name from categories table)
# These match the exact names in the categories table (income type)
CATEGORY_MAP = {
    'Ingresos por Remuneraciones / Intereses Devengados': 'Remuneraciones',
    'Alquileres de Locales': 'Alquileres de Locales',
    'TEC DATA - Ingresos x Matriculas y Pensiones': 'TEC DATA',
    'Prestamos de Terceros': 'Prestamos de Terceros',
    'Aportes de Terceros': 'Aportes de Terceros'
}

# Reverse mapping for lookup (full name -> short name for DB)
FULL_TO_SHORT = {v: k for k, v in CATEGORY_MAP.items()}


def load_consolidado_categories(wb):
    """Load category totals from Consolidado sheet (A5:AI9)."""
    ws = wb.sheet_by_name('Consolidado')
    
    # Category totals by month: {month_str: {category_name: total_amount}}
    category_totals = defaultdict(dict)
    
    # Load months from row 4 (columns B-AI)
    month_columns = {}
    for col in range(1, 36):  # B=1 to AI=34
        val = ws.cell_value(3, col)
        if val and isinstance(val, float) and val > 10000:
            try:
                date_val = xlrd.xldate_as_datetime(val, wb.datemode)
                month_key = date_val.strftime('%Y-%m')
                month_columns[col] = month_key
            except:
                pass
    
    # Load category totals from rows 5-9
    for row in range(4, 9):  # Row 5-9 = index 4-8
        cat_name = ws.cell_value(row, 0)
        if not cat_name or cat_name not in CATEGORY_MAP:
            continue
        
        full_name = CATEGORY_MAP[cat_name]
        
        # Get totals for each month
        for col, month_key in month_columns.items():
            val = ws.cell_value(row, col)
            if val and val not in [None, '', 0]:
                try:
                    amount = float(val)
                    if amount > 0:
                        category_totals[month_key][full_name] = amount
                except:
                    pass
    
    return category_totals


def categorize_income_by_consolidado(amount, month_str, category_totals):
    """
    Categorize income based on Consolidado sheet totals.
    Find which category total is closest to the individual amount.
    """
    if month_str not in category_totals:
        # Default category if month not found
        return 'Otros Ingresos'
    
    month_categories = category_totals[month_str]
    if not month_categories:
        return 'Otros Ingresos'
    
    # Find the category where this amount best fits
    # Strategy: assign to category with smallest total that is >= amount
    # Or the largest total if amount exceeds all
    
    sorted_cats = sorted(month_categories.items(), key=lambda x: x[1])
    
    for cat_name, total in sorted_cats:
        if total >= amount:
            return cat_name
    
    # If amount is larger than all totals, assign to largest category
    return sorted_cats[-1][0] if sorted_cats else 'Otros Ingresos'


def escape_string(s):
    """Escape single quotes for SQL."""
    if s is None:
        return ''
    return str(s).replace("'", "''")


def generate_sql():
    """Generate the SQL INSERT script."""
    
    # Open Excel workbook
    wb = xlrd.open_workbook(EXCEL_PATH)
    
    # Load category totals from Consolidado
    print("Loading categories from Consolidado sheet...")
    category_totals = load_consolidado_categories(wb)
    
    print(f"Loaded {len(category_totals)} months of category data")
    print(f"Categories found: {list(set(cat for month in category_totals.values() for cat in month.keys()))}")
    
    # Open Ingresos sheet
    ws = wb.sheet_by_name('Ingresos')
    
    # Collect all transactions
    transactions = []
    
    # Data starts from row 5 (index 4)
    for row_idx in range(4, ws.nrows):
        fecha_val = ws.cell_value(row_idx, 0)
        importe_val = ws.cell_value(row_idx, 1)
        
        # Skip rows without importe
        if importe_val in [None, '', 0]:
            continue
        
        # Convert date
        if isinstance(fecha_val, float) and fecha_val > 10000:
            try:
                fecha = xlrd.xldate_as_datetime(fecha_val, wb.datemode)
            except:
                continue
        else:
            continue
        
        # Convert amount (handle floating point precision)
        try:
            amount = round(float(importe_val), 2)
        except:
            continue
        
        # Get month key
        month_key = fecha.strftime('%Y-%m')
        
        # Categorize based on Consolidado
        category = categorize_income_by_consolidado(amount, month_key, category_totals)
        
        # Name is the same as category (full name)
        name = category
        
        transactions.append({
            'date': fecha.strftime('%Y-%m-%d'),
            'month': month_key,
            'name': name,
            'amount': amount,
            'category': category
        })
    
    # Generate SQL file
    os.makedirs(os.path.dirname(OUTPUT_PATH), exist_ok=True)
    
    with open(OUTPUT_PATH, 'w', encoding='utf-8') as f:
        f.write("-- SQL Script to import INGRESOS data from RegistroIngresosEgresos_2026.xls\n")
        f.write(f"-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write("--\n")
        f.write("-- IMPORTANT: Before running this script:\n")
        f.write(f"-- 1. Replace '{USER_ID}' with your actual Supabase user ID (UUID)\n")
        f.write("-- 2. Make sure you are authenticated in Supabase\n")
        f.write("--\n")
        f.write("-- Categories are assigned based on Consolidado sheet (A5:AI9):\n")
        f.write("--   - Remuneraciones: Ingresos por Remuneraciones / Intereses Devengados\n")
        f.write("--   - Alquileres de Locales: Alquileres de Locales\n")
        f.write("--   - TEC DATA: TEC DATA - Ingresos x Matriculas y Pensiones\n")
        f.write("--   - Prestamos de Terceros: Prestamos de Terceros\n")
        f.write("--   - Aportes de Terceros: Aportes de Terceros\n")
        f.write("--   - Otros Ingresos: For amounts that don't match Consolidado totals\n")
        f.write("\n")
        
        # Group by month for better organization
        current_month = None
        
        for txn in transactions:
            month_year = txn['month']  # YYYY-MM
            
            if month_year != current_month:
                current_month = month_year
                f.write(f"\n-- Transactions for {current_month}\n")
                f.write("-" * 50 + "\n")
            
            f.write("INSERT INTO public.transactions ")
            f.write("(id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)\n")
            f.write("VALUES (")
            f.write("uuid_generate_v4(), ")
            f.write(f"'{USER_ID}', ")
            f.write(f"'{escape_string(txn['name'])}', ")
            f.write(f"{txn['amount']:.2f}, ")
            f.write("'income', ")
            f.write(f"'{txn['category']}', ")
            f.write(f"'{txn['date']}', ")
            f.write("'one-time', ")
            f.write("'Importado desde Excel - RegistroIngresosEgresos_2026.xls', ")
            f.write("NOW(), ")
            f.write("NOW()")
            f.write(");\n")
    
    # Print summary
    category_count = defaultdict(int)
    for txn in transactions:
        category_count[txn['category']] += 1
    
    print(f"\n✓ SQL script generated successfully!")
    print(f"  Output file: {OUTPUT_PATH}")
    print(f"  Total transactions: {len(transactions)}")
    print(f"\n  Distribution by category:")
    for cat, count in sorted(category_count.items(), key=lambda x: -x[1]):
        print(f"    {cat}: {count} records")
    print(f"\n⚠️  IMPORTANT: Before running in Supabase:")
    print(f"   1. Open the SQL file and replace '{USER_ID}' with your actual user ID")
    print(f"   2. Go to Supabase SQL Editor")
    print(f"   3. Copy and paste the entire content")
    print(f"   4. Execute the script")


if __name__ == '__main__':
    generate_sql()
