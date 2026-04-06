#!/usr/bin/env python3
"""
Generate SQL INSERT script for income (ingresos) records from Excel file.
Reads from: RegistroIngresosEgresos_2026.xls (Ingresos sheet, rows A4:B978)
Uses categories from: Consolidado sheet (rows A5:A9)
Only includes rows with non-zero Importe values.
"""

import xlrd
from datetime import datetime
import os
from collections import defaultdict

# Configuration
EXCEL_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_Wks_CuellarVJorgeEduardo_Esenciales/_ContabilidadPersonal/RegistroIngresosEgresos_2026.xls'
OUTPUT_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/import_ingresos_2026.sql'

# IMPORTANT: Replace with your actual Supabase user ID
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'

# Category names from Consolidado sheet A5:A9
CATEGORIES = [
    'Ingresos por Remuneraciones / Intereses Devengados',
    'Alquileres de Locales',
    'TEC DATA - Ingresos x Matriculas y Pensiones',
    'Prestamos de Terceros',
    'Aportes de Terceros'
]


def load_consolidado_categories(wb):
    """
    Load category names from Consolidado sheet cells A5 to A9.
    Returns list of category names.
    """
    ws = wb.sheet_by_name('Consolidado')
    categories = []
    
    # Read rows 5-9 (index 4-8) from column A (index 0)
    for row in range(4, 9):
        cat_name = ws.cell_value(row, 0)
        if cat_name and cat_name.strip():
            categories.append(cat_name.strip())
    
    return categories


def categorize_income_simple(row_idx, total_rows):
    """
    Simple categorization strategy:
    Distribute income records across the 5 categories based on row position.
    This is a basic approach - you can adjust the logic as needed.
    """
    # Calculate which category based on row distribution
    # This ensures even distribution across all categories
    category_index = (row_idx % len(CATEGORIES))
    return CATEGORIES[category_index]


def escape_string(s):
    """Escape single quotes for SQL."""
    if s is None:
        return ''
    return str(s).replace("'", "''")


def generate_sql():
    """Generate the SQL INSERT script."""
    
    # Open Excel workbook
    wb = xlrd.open_workbook(EXCEL_PATH)
    
    # Load categories from Consolidado sheet
    print("Loading categories from Consolidado sheet (A5:A9)...")
    categories = load_consolidado_categories(wb)
    
    print(f"Loaded {len(categories)} categories:")
    for i, cat in enumerate(categories, 1):
        print(f"  {i}. {cat}")
    
    # Open Ingresos sheet
    ws = wb.sheet_by_name('Ingresos')
    
    print(f"\nReading Ingresos sheet from row 4 to row 977 (A4:B978)...")
    
    # Collect all transactions
    transactions = []
    skipped_count = 0
    
    # Data starts from row 4 (index 3) to row 977 (index 976)
    # Range A4:B978 means rows 4-978 (1-indexed) = indices 3-977 (0-indexed)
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
        
        # Assign category
        category = categorize_income_simple(row_idx, 975)
        
        # Name field - can be same as category or customized
        name = category
        
        transactions.append({
            'date': fecha.strftime('%Y-%m-%d'),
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
        f.write(f"-- Categories: Consolidado sheet, rows A5:A9\n")
        f.write("--\n")
        f.write("-- IMPORTANT: Before running this script:\n")
        f.write(f"-- 1. Replace '{USER_ID}' with your actual Supabase user ID (UUID)\n")
        f.write("-- 2. Make sure you are authenticated in Supabase\n")
        f.write("-- 3. Review and adjust category assignments if needed\n")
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
            f.write(")")
            
            # Add comma if not last record
            if i < len(transactions) - 1:
                f.write(",\n")
            else:
                f.write(";\n")
        
        f.write("\n")
        f.write("COMMIT;\n")
        f.write("\n")
        f.write(f"-- Total records imported: {len(transactions)}\n")
        f.write(f"-- Rows skipped (empty/zero importe): {skipped_count}\n")
    
    # Print summary
    category_count = defaultdict(int)
    month_count = defaultdict(int)
    total_amount = 0.0
    
    for txn in transactions:
        category_count[txn['category']] += 1
        month_count[txn['date'][:7]] += 1
        total_amount += txn['amount']
    
    print(f"\n{'='*60}")
    print(f"✓ SQL script generated successfully!")
    print(f"{'='*60}")
    print(f"  Output file: {OUTPUT_PATH}")
    print(f"  Total transactions: {len(transactions)}")
    print(f"  Total amount: S/ {total_amount:,.2f}")
    print(f"  Rows skipped: {skipped_count}")
    print(f"\n  Distribution by category:")
    for cat, count in sorted(category_count.items(), key=lambda x: -x[1]):
        print(f"    {cat}: {count} records")
    print(f"\n  Distribution by month:")
    for month, count in sorted(month_count.items()):
        print(f"    {month}: {count} records")
    print(f"\n⚠️  IMPORTANT: before running in Supabase:")
    print(f"   1. Open the SQL file and replace '{USER_ID}' with your actual user ID")
    print(f"   2. Review category assignments and adjust if needed")
    print(f"   3. Go to Supabase SQL Editor")
    print(f"   4. Copy and paste the entire content")
    print(f"   5. Execute the script")
    print(f"{'='*60}\n")


if __name__ == '__main__':
    generate_sql()
