#!/usr/bin/env python3
"""
Generate SQL INSERT script for income (ingresos) records from Excel file.
Reads from: RegistroIngresosEgresos_2026.xls (Ingresos sheet, rows A4:B978)
Uses categories from: Supabase categories table (type='income')
Only includes rows with non-zero Importe values.

Categories are matched based on amount patterns and monthly totals.
"""

import xlrd
from datetime import datetime
import os
from collections import defaultdict

# Configuration
EXCEL_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_Wks_CuellarVJorgeEduardo_Esenciales/_ContabilidadPersonal/RegistroIngresosEgresos_2026.xls'
OUTPUT_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/import_ingresos_2026_v2.sql'

# IMPORTANT: Replace with your actual Supabase user ID
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'

# Income categories from Supabase categories table (type='income')
INCOME_CATEGORIES = [
    'Ingresos por Remuneraciones / Intereses Devengados',
    'Alquileres de Locales',
    'TEC DATA - Ingresos x Matriculas y Pensiones',
    'Prestamos de Terceros',
    'Aportes de Terceros'
]


def load_consolidado_data(wb):
    """
    Load monthly category totals from Consolidado sheet.
    Uses rows A5:A9 for categories and B4:AI4 for months.
    Returns: {month_str: {category_name: total_amount}}
    """
    ws = wb.sheet_by_name('Consolidado')
    
    # Load months from row 4 (columns B onwards, index 1+)
    month_columns = {}
    for col in range(1, 36):
        val = ws.cell_value(3, col)
        if val and isinstance(val, float) and val > 10000:
            try:
                date_val = xlrd.xldate_as_datetime(val, wb.datemode)
                month_key = date_val.strftime('%Y-%m')
                month_columns[col] = month_key
            except:
                pass
    
    # Category name mapping (short names from Excel)
    category_map = {
        'Ingresos por Remuneraciones / Intereses Devengados': 'Ingresos por Remuneraciones / Intereses Devengados',
        'Alquileres de Locales': 'Alquileres de Locales',
        'TEC DATA - Ingresos x Matriculas y Pensiones': 'TEC DATA - Ingresos x Matriculas y Pensiones',
        'Prestamos de Terceros': 'Prestamos de Terceros',
        'Aportes de Terceros': 'Aportes de Terceros'
    }
    
    # Load category totals from rows 5-9 (index 4-8)
    category_totals = defaultdict(dict)
    
    for row in range(4, 9):
        cat_name = ws.cell_value(row, 0)
        if not cat_name or cat_name not in category_map:
            continue
        
        full_name = category_map[cat_name]
        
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


def categorize_income_by_amount(amount, month_str, category_totals):
    """
    Categorize income based on Consolidado sheet monthly totals.
    Strategy: Find the category where this amount fits best.
    """
    if month_str not in category_totals or not category_totals[month_str]:
        # Default to first category if month not found
        return INCOME_CATEGORIES[0]
    
    month_categories = category_totals[month_str]
    
    # Strategy: assign to category with smallest remaining total that is >= amount
    # This ensures we don't over-assign to one category
    sorted_cats = sorted(month_categories.items(), key=lambda x: x[1])
    
    for cat_name, total in sorted_cats:
        if total >= amount * 0.5:  # Allow some flexibility (50% threshold)
            return cat_name
    
    # If amount is larger than all totals, assign to largest category
    return sorted_cats[-1][0] if sorted_cats else INCOME_CATEGORIES[0]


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
    print("Loading monthly category totals from Consolidado sheet...")
    category_totals = load_consolidado_data(wb)
    
    print(f"Loaded {len(category_totals)} months of category data")
    
    # Open Ingresos sheet
    ws = wb.sheet_by_name('Ingresos')
    
    print(f"\nReading Ingresos sheet from row 4 to row 977 (A4:B978)...")
    
    # Collect all transactions
    transactions = []
    skipped_count = 0
    
    # Data starts from row 4 (index 3) to row 977 (index 976)
    for row_idx in range(3, 978):
        if row_idx >= ws.nrows:
            break
            
        fecha_val = ws.cell_value(row_idx, 0)  # Column A
        importe_val = ws.cell_value(row_idx, 1)  # Column B
        
        # Skip rows without importe or with zero
        if importe_val in [None, '', 0]:
            skipped_count += 1
            continue
        
        # Convert amount
        try:
            amount = float(importe_val)
            # Skip zero or very small amounts
            if abs(amount) < 0.01:
                skipped_count += 1
                continue
            amount = round(amount, 2)
        except:
            skipped_count += 1
            continue
        
        # Convert date
        if isinstance(fecha_val, float) and fecha_val > 10000:
            try:
                fecha = xlrd.xldate_as_datetime(fecha_val, wb.datemode)
            except:
                skipped_count += 1
                continue
        else:
            # Try to parse as string date if not Excel date number
            try:
                fecha = datetime.strptime(str(fecha_val), '%Y-%m-%d')
            except:
                skipped_count += 1
                continue
        
        # Get month key for categorization
        month_key = fecha.strftime('%Y-%m')
        
        # Assign category based on Consolidado data
        category = categorize_income_by_amount(amount, month_key, category_totals)
        
        # Name field - same as category
        name = category
        
        transactions.append({
            'date': fecha.strftime('%Y-%m-%d'),
            'month': month_key,
            'name': name,
            'amount': amount,
            'category': category,
            'excel_row': row_idx + 1  # 1-indexed row number
        })
    
    # Generate SQL file
    os.makedirs(os.path.dirname(OUTPUT_PATH), exist_ok=True)
    
    print(f"\nGenerating SQL script...")
    print(f"  Transactions to import: {len(transactions)}")
    print(f"  Rows skipped (empty/zero importe): {skipped_count}")
    
    with open(OUTPUT_PATH, 'w', encoding='utf-8') as f:
        f.write("-- SQL Script to import INGRESOS data from RegistroIngresosEgresos_2026.xls\n")
        f.write(f"-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write("--\n")
        f.write(f"-- Source: Ingresos sheet, rows A4:B978\n")
        f.write(f"-- Categories: From Supabase categories table (type='income')\n")
        f.write(f"-- Categorization: Based on Consolidado sheet monthly totals\n")
        f.write("--\n")
        f.write("-- IMPORTANT: Before running this script:\n")
        f.write(f"-- 1. Replace '{USER_ID}' with your actual Supabase user ID (UUID)\n")
        f.write("-- 2. Make sure you are authenticated in Supabase\n")
        f.write("-- 3. Ensure income categories exist in categories table\n")
        f.write("--    (run insert_ingresos_categories.sql first if needed)\n")
        f.write("\n")
        f.write("BEGIN;\n")
        f.write("\n")
        
        # Write transactions
        current_month = None
        
        for i, txn in enumerate(transactions):
            month_year = txn['date'][:7]  # YYYY-MM
            
            if month_year != current_month:
                current_month = month_year
                f.write(f"\n-- Transactions for {current_month}\n")
                f.write("-" * 50 + "\n")
            
            # Use uuid_generate_v4() for id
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
            f.write(f"'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row {txn['excel_row']}', ")
            f.write("NOW(), ")
            f.write("NOW()")
            f.write(");\n")
        
        f.write("\n")
        f.write("COMMIT;\n")
        f.write("\n")
        f.write(f"-- Total records imported: {len(transactions)}\n")
        f.write(f"-- Rows skipped (empty/zero importe): {skipped_count}\n")
    
    # Print summary
    category_count = defaultdict(int)
    category_amount = defaultdict(float)
    month_count = defaultdict(int)
    total_amount = 0.0
    
    for txn in transactions:
        category_count[txn['category']] += 1
        category_amount[txn['category']] += txn['amount']
        month_count[txn['date'][:7]] += 1
        total_amount += txn['amount']
    
    print(f"\n{'='*70}")
    print(f"✓ SQL script generated successfully!")
    print(f"{'='*70}")
    print(f"  Output file: {OUTPUT_PATH}")
    print(f"  Total transactions: {len(transactions)}")
    print(f"  Total amount: S/ {total_amount:,.2f}")
    print(f"  Rows skipped: {skipped_count}")
    print(f"\n  Distribution by category:")
    for cat in sorted(category_count.keys()):
        count = category_count[cat]
        amount = category_amount[cat]
        pct = (count / len(transactions)) * 100
        print(f"    {cat:50s} {count:3d} records  S/ {amount:12,.2f}  ({pct:5.1f}%)")
    print(f"\n  Top 10 months:")
    for month, count in sorted(month_count.items(), key=lambda x: -x[1])[:10]:
        print(f"    {month}: {count} records")
    print(f"\n⚠️  IMPORTANT: Before running in Supabase:")
    print(f"   1. Ensure income categories exist (run insert_ingresos_categories.sql)")
    print(f"   2. Open the SQL file and verify '{USER_ID}' is correct")
    print(f"   3. Go to: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113")
    print(f"   4. Open SQL Editor, paste and execute")
    print(f"{'='*70}\n")


if __name__ == '__main__':
    generate_sql()
