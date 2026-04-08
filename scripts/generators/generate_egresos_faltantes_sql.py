#!/usr/bin/env python3
"""
Generate SQL INSERT script for MISSING expense records from Excel file.
Reads from: RegistroIngresosEgresos_2026.xls (Egresos sheet)
Compares with existing transactions in Supabase
Outputs to: supabase/migrations/009_import_egresos_faltantes.sql

IMPORTANT: Before running this script, you need to export your existing
expense transactions from Supabase to a CSV file.

Steps:
1. Go to Supabase SQL Editor: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
2. Run this query:
   SELECT name, amount, date, category, notes 
   FROM transactions 
   WHERE type = 'expense' 
   ORDER BY date;
3. Export results to CSV
4. Run this script with the CSV file path
"""

import xlrd
from datetime import datetime
import os
import csv

# Configuration
EXCEL_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_Wks_CuellarVJorgeEduardo_Esenciales/_ContabilidadPersonal/RegistroIngresosEgresos_2026.xls'
OUTPUT_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/009_import_egresos_faltantes.sql'
EXISTING_EXPENSES_CSV = None  # Optional: path to CSV with existing expenses

# IMPORTANT: Replace with your actual Supabase user ID
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'

# Category mapping based on expense concept
CATEGORY_MAPPING = {
    'pasajes': 'Transporte',
    'taxi': 'Transporte',
    'traslado': 'Transporte',
    'combustibles': 'Transporte',
    'gasolina': 'Transporte',
    'petroleo': 'Transporte',
    'viaticos': 'Viajes',
    'viaje': 'Viajes',
    'hotel': 'Alojamiento',
    'hospedaje': 'Alojamiento',
    'alojamiento': 'Alojamiento',
    'comida': 'Comida',
    'almuerzo': 'Comida',
    'desayuno': 'Comida',
    'cena': 'Comida',
    'restaurante': 'Comida',
    'mercado': 'Compras',
    'compras': 'Compras',
    'tienda': 'Compras',
    'farmacia': 'Salud',
    'medicina': 'Salud',
    'medicamento': 'Salud',
    'consulta': 'Salud',
    'examen': 'Salud',
    'servicios': 'Servicios',
    'luz': 'Servicios',
    'agua': 'Servicios',
    'telefono': 'Servicios',
    'internet': 'Servicios',
    'alquiler': 'Alquiler',
    'mantenimiento': 'Mantenimiento',
    'reparacion': 'Mantenimiento',
    'educacion': 'Educación',
    'matricula': 'Educación',
    'pension': 'Educación',
    'libro': 'Educación',
    'entretenimiento': 'Ocio',
    'cine': 'Ocio',
    'teatro': 'Ocio',
    'gimnasio': 'Salud',
    'deporte': 'Ocio',
}


def get_category(concepto):
    """Determine category based on expense concept/description."""
    concepto_lower = concepto.lower()
    
    for keyword, category in CATEGORY_MAPPING.items():
        if keyword in concepto_lower:
            return category
    
    # Default category
    return 'Gastos Varios'


def load_existing_expenses(csv_path):
    """Load existing expenses from Supabase CSV export."""
    if not csv_path or not os.path.exists(csv_path):
        return set()
    
    existing = set()
    with open(csv_path, 'r', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            # Create unique key: date + amount
            date = row.get('date', '')
            amount = row.get('amount', '0')
            key = f"{date}_{float(amount):.2f}"
            existing.add(key)
    
    print(f"Loaded {len(existing)} existing expenses from CSV")
    return existing


def extract_egresos_from_excel():
    """Extract all expenses from Excel file."""
    wb = xlrd.open_workbook(EXCEL_PATH)
    ws = wb.sheet_by_name('Egresos')
    
    egresos = []
    
    for row in range(4, ws.nrows):
        # Skip header rows
        concepto = ws.cell_value(row, 1)
        if concepto in ['Fecha', 'Concepto', '', None]:
            continue
        
        fecha_val = ws.cell_value(row, 0)
        importe_val = ws.cell_value(row, 2)
        
        # Look for amount in other columns if not in C
        if importe_val in [None, '', 0]:
            for col in range(3, min(10, ws.ncols)):
                val = ws.cell_value(row, col)
                if isinstance(val, (int, float)) and val > 0:
                    importe_val = val
                    break
        
        if importe_val and importe_val not in [None, '', 0]:
            # Convert date
            if isinstance(fecha_val, float) and fecha_val > 10000:
                try:
                    from xlrd import xldate_as_datetime
                    fecha = xldate_as_datetime(fecha_val, wb.datemode)
                    fecha_str = fecha.strftime('%Y-%m-%d')
                    
                    # Clean concept
                    concepto_clean = str(concepto).strip() if concepto else 'Gasto'
                    
                    egresos.append({
                        'fecha': fecha_str,
                        'concepto': concepto_clean,
                        'importe': float(importe_val),
                        'categoria': get_category(concepto_clean)
                    })
                except Exception as e:
                    pass
    
    return egresos


def escape_string(s):
    """Escape single quotes for SQL."""
    if s is None:
        return ''
    return str(s).replace("'", "''")


def generate_sql(existing_expenses=None):
    """Generate the SQL INSERT script for missing expenses."""
    
    print("Extracting expenses from Excel...")
    egresos = extract_egresos_from_excel()
    print(f"Total expenses in Excel: {len(egresos)}")
    
    # Filter out existing expenses
    if existing_expenses:
        egresos_faltantes = []
        for e in egresos:
            key = f"{e['fecha']}_{e['importe']:.2f}"
            if key not in existing_expenses:
                egresos_faltantes.append(e)
        
        print(f"Missing expenses: {len(egresos_faltantes)}")
    else:
        egresos_faltantes = egresos
        print("Note: No CSV provided, generating SQL for ALL expenses")
        print("      Provide CSV to filter only missing expenses")
    
    if not egresos_faltantes:
        print("\n✓ No missing expenses found!")
        return
    
    # Generate SQL file
    os.makedirs(os.path.dirname(OUTPUT_PATH), exist_ok=True)
    
    with open(OUTPUT_PATH, 'w', encoding='utf-8') as f:
        f.write("-- SQL Script to import MISSING expense records from RegistroIngresosEgresos_2026.xls\n")
        f.write(f"-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write("--\n")
        f.write("-- IMPORTANT: Before running this script:\n")
        f.write(f"-- 1. Replace '{USER_ID}' with your actual Supabase user ID (UUID)\n")
        f.write("-- 2. Make sure you are authenticated in Supabase\n")
        f.write("--\n")
        f.write("-- Source: Egresos sheet - {0} records\n".format(len(egresos_faltantes)))
        f.write("-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113\n")
        f.write("\n")
        
        # Group by month
        current_month = None
        
        for egreso in egresos_faltantes:
            month_year = egreso['fecha'][:7]  # YYYY-MM
            
            if month_year != current_month:
                current_month = month_year
                f.write(f"\n-- Expenses for {current_month}\n")
                f.write("-" * 50 + "\n")
            
            # Create name from concept (truncate if too long)
            name = egreso['concepto'][:100] if len(egreso['concepto']) > 100 else egreso['concepto']
            
            f.write("INSERT INTO public.transactions ")
            f.write("(id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)\n")
            f.write("VALUES (")
            f.write("uuid_generate_v4(), ")
            f.write(f"'{USER_ID}', ")
            f.write(f"'{escape_string(name)}', ")
            f.write(f"{egreso['importe']:.2f}, ")
            f.write("'expense', ")
            f.write(f"'{egreso['categoria']}', ")
            f.write(f"'{egreso['fecha']}', ")
            f.write("'one-time', ")
            f.write("'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos)', ")
            f.write("NOW(), ")
            f.write("NOW()")
            f.write(");\n")
    
    # Summary
    from collections import defaultdict
    por_categoria = defaultdict(int)
    for e in egresos_faltantes:
        por_categoria[e['categoria']] += 1
    
    print(f"\n✓ SQL script generated successfully!")
    print(f"  Output file: {OUTPUT_PATH}")
    print(f"  Total missing expenses: {len(egresos_faltantes)}")
    
    if egresos_faltantes:
        print(f"\n  Date range:")
        print(f"    First: {egresos_faltantes[0]['fecha']} - S/ {egresos_faltantes[0]['importe']:.2f}")
        print(f"    Last: {egresos_faltantes[-1]['fecha']} - S/ {egresos_faltantes[-1]['importe']:.2f}")
    
    print(f"\n  Distribution by category:")
    for cat, count in sorted(por_categoria.items(), key=lambda x: -x[1]):
        print(f"    {cat}: {count} records")
    
    total_monto = sum(e['importe'] for e in egresos_faltantes)
    print(f"\n  Total amount: S/ {total_monto:.2f}")
    
    print(f"\n⚠️  IMPORTANT: Before running in Supabase:")
    print(f"   1. Open the SQL file and replace '{USER_ID}' with your actual user ID")
    print(f"   2. Go to Supabase SQL Editor")
    print(f"   3. Copy and paste the entire content")
    print(f"   4. Execute the script")


if __name__ == '__main__':
    import sys
    
    # Check if CSV path provided as argument
    csv_path = sys.argv[1] if len(sys.argv) > 1 else EXISTING_EXPENSES_CSV
    
    if csv_path:
        print(f"Loading existing expenses from: {csv_path}")
        existing = load_existing_expenses(csv_path)
        generate_sql(existing)
    else:
        print("No CSV file provided.")
        print("To filter only missing expenses:")
        print("  1. Export existing expenses from Supabase to CSV")
        print("  2. Run: python3 scripts/generate_egresos_faltantes_sql.py path/to/existing_expenses.csv")
        print("\nGenerating SQL for ALL expenses from Excel...\n")
        generate_sql()
