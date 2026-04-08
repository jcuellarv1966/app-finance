#!/usr/bin/env python3
"""
Check which expenses from Excel are missing in Supabase.
Compares Excel data with existing transactions in Supabase.

Usage:
  1. First, export existing expenses from Supabase:
     SELECT name, amount, date, category, notes 
     FROM transactions 
     WHERE type = 'expense' 
     ORDER BY date;
  
  2. Save as CSV and run:
     python3 scripts/check_egresos_faltantes.py path/to/existing_expenses.csv
"""

import xlrd
import csv
import sys
from datetime import datetime
from collections import defaultdict

# Configuration
EXCEL_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_Wks_CuellarVJorgeEduardo_Esenciales/_ContabilidadPersonal/RegistroIngresosEgresos_2026.xls'


def extract_egresos_from_excel():
    """Extract all expenses from Excel file."""
    import xlrd
    wb = xlrd.open_workbook(EXCEL_PATH)
    ws = wb.sheet_by_name('Egresos')
    
    egresos = []
    
    for row in range(4, ws.nrows):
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
            if isinstance(fecha_val, float) and fecha_val > 10000:
                try:
                    from xlrd import xldate_as_datetime
                    fecha = xldate_as_datetime(fecha_val, wb.datemode)
                    fecha_str = fecha.strftime('%Y-%m-%d')
                    
                    concepto_clean = str(concepto).strip() if concepto else 'Gasto'
                    
                    egresos.append({
                        'fecha': fecha_str,
                        'concepto': concepto_clean,
                        'importe': float(importe_val)
                    })
                except:
                    pass
    
    return egresos


def load_existing_expenses(csv_path):
    """Load existing expenses from Supabase CSV export."""
    if not csv_path or not csv_path.endswith('.csv'):
        print("Error: Please provide a valid CSV file path")
        print("Usage: python3 scripts/check_egresos_faltantes.py path/to/existing_expenses.csv")
        sys.exit(1)
    
    existing = []
    try:
        with open(csv_path, 'r', encoding='utf-8') as f:
            reader = csv.DictReader(f)
            for row in reader:
                date = row.get('date', '')
                amount = row.get('amount', '0')
                name = row.get('name', '')
                existing.append({
                    'fecha': date,
                    'importe': float(amount) if amount else 0,
                    'concepto': name
                })
    except FileNotFoundError:
        print(f"Error: File not found: {csv_path}")
        sys.exit(1)
    except Exception as e:
        print(f"Error reading CSV: {e}")
        sys.exit(1)
    
    return existing


def find_missing_expenses(excel_egresos, existing_expenses):
    """Find expenses that exist in Excel but not in Supabase."""
    # Create a set of existing expenses for fast lookup
    # Key: date + amount (most reliable match)
    existing_keys = set()
    for e in existing_expenses:
        key = f"{e['fecha']}_{e['importe']:.2f}"
        existing_keys.add(key)
    
    # Find missing
    missing = []
    for e in excel_egresos:
        key = f"{e['fecha']}_{e['importe']:.2f}"
        if key not in existing_keys:
            missing.append(e)
    
    return missing


def print_comparison_report(excel_egresos, existing_expenses, missing_expenses):
    """Print detailed comparison report."""
    print("\n" + "="*80)
    print("REPORTE DE EGRESOS - COMPARACIÓN EXCEL vs SUPABASE")
    print("="*80)
    
    print(f"\n📊 RESUMEN GENERAL")
    print(f"   • Egresos en Excel: {len(excel_egresos)}")
    print(f"   • Egresos en Supabase: {len(existing_expenses)}")
    print(f"   • Egresos FALTANTES: {len(missing_expenses)}")
    
    if missing_expenses:
        print(f"\n❌ EGRESOS FALTANTES ({len(missing_expenses)} registros)")
        print("-" * 80)
        
        # Group by month
        por_mes = defaultdict(list)
        for e in missing_expenses:
            mes = e['fecha'][:7]
            por_mes[mes].append(e)
        
        for mes in sorted(por_mes.keys()):
            registros = por_mes[mes]
            total = sum(r['importe'] for r in registros)
            print(f"\n   {mes}: {len(registros)} registros faltantes, S/ {total:.2f}")
            
            # Show first 5 of each month
            for e in registros[:5]:
                print(f"      {e['fecha']}: S/ {e['importe']:.2f} - {e['concepto'][:50]}")
            
            if len(registros) > 5:
                print(f"      ... y {len(registros) - 5} más")
        
        # Total monto faltante
        total_faltante = sum(e['importe'] for e in missing_expenses)
        print(f"\n💰 MONTO TOTAL FALTANTE: S/ {total_faltante:.2f}")
        
        # Group by concept
        por_concepto = defaultdict(int)
        for e in missing_expenses:
            concepto_base = e['concepto'].split(' - ')[0].split('/')[0].strip()
            por_concepto[concepto_base] += 1
        
        print(f"\n📋 CONCEPTOS MÁS FRECUENTES FALTANTES")
        for concepto, count in sorted(por_concepto.items(), key=lambda x: -x[1])[:10]:
            print(f"   • {concepto}: {count} registros")
    
    else:
        print(f"\n✅ ¡NO HAY EGRESOS FALTANTES!")
        print(f"   Todos los {len(excel_egresos)} egresos del Excel ya están en Supabase.")
    
    print("\n" + "="*80)


def generate_missing_sql(missing_expenses, output_path):
    """Generate SQL file for missing expenses."""
    if not missing_expenses:
        print("\nNo SQL generated - no missing expenses")
        return
    
    USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
    
    CATEGORY_MAPPING = {
        'pasajes': 'Transporte',
        'taxi': 'Transporte',
        'traslado': 'Transporte',
        'combustibles': 'Transporte',
        'gasolina': 'Transporte',
        'viaticos': 'Viajes',
        'hotel': 'Alojamiento',
        'comida': 'Comida',
        'farmacia': 'Salud',
        'servicios': 'Servicios',
        'alquiler': 'Alquiler',
    }
    
    def get_category(concepto):
        concepto_lower = concepto.lower()
        for keyword, category in CATEGORY_MAPPING.items():
            if keyword in concepto_lower:
                return category
        return 'Gastos Varios'
    
    def escape_string(s):
        return str(s).replace("'", "''") if s else ''
    
    import os
    os.makedirs(os.path.dirname(output_path), exist_ok=True)
    
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write("-- SQL Script to import MISSING expense records\n")
        f.write(f"-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write(f"-- Total missing: {len(missing_expenses)} records\n")
        f.write(f"-- IMPORTANT: Replace '{USER_ID}' with your actual user ID\n\n")
        
        current_month = None
        for egreso in missing_expenses:
            month_year = egreso['fecha'][:7]
            
            if month_year != current_month:
                current_month = month_year
                f.write(f"\n-- Expenses for {current_month}\n")
                f.write("-" * 50 + "\n")
            
            category = get_category(egreso['concepto'])
            name = egreso['concepto'][:100]
            
            f.write("INSERT INTO public.transactions ")
            f.write("(id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)\n")
            f.write("VALUES (")
            f.write("uuid_generate_v4(), ")
            f.write(f"'{USER_ID}', ")
            f.write(f"'{escape_string(name)}', ")
            f.write(f"{egreso['importe']:.2f}, ")
            f.write("'expense', ")
            f.write(f"'{category}', ")
            f.write(f"'{egreso['fecha']}', ")
            f.write("'one-time', ")
            f.write("'Importado desde Excel - Egresos Faltantes', ")
            f.write("NOW(), NOW()")
            f.write(");\n")
    
    print(f"\n📄 SQL generado: {output_path}")


if __name__ == '__main__':
    print("🔍 Verificando egresos faltantes...")
    
    # Extract from Excel
    print("\n1️⃣  Extrayendo egresos desde Excel...")
    excel_egresos = extract_egresos_from_excel()
    print(f"    {len(excel_egresos)} egresos encontrados en Excel")
    
    # Load existing from CSV if provided
    existing_expenses = []
    if len(sys.argv) > 1:
        csv_path = sys.argv[1]
        print(f"\n2️⃣  Cargando egresos existentes desde: {csv_path}")
        existing_expenses = load_existing_expenses(csv_path)
        print(f"    {len(existing_expenses)} egresos encontrados en Supabase")
    else:
        print("\n⚠️  No se proporcionó CSV con egresos existentes")
        print("    Para una verificación precisa, exporta desde Supabase:")
        print("""
    -- Ejecuta en Supabase SQL Editor:
    SELECT name, amount, date, category, notes 
    FROM transactions 
    WHERE type = 'expense' 
    ORDER BY date;
    
    -- Guarda como CSV y ejecuta:
    python3 scripts/check_egresos_faltantes.py path/to/existing_expenses.csv
        """)
    
    # Find missing
    if existing_expenses:
        print("\n3️⃣  Identificando egresos faltantes...")
        missing_expenses = find_missing_expenses(excel_egresos, existing_expenses)
    else:
        # If no CSV provided, consider all as potentially missing
        missing_expenses = excel_egresos
    
    # Print report
    print_comparison_report(excel_egresos, existing_expenses, missing_expenses)
    
    # Generate SQL for missing
    if missing_expenses:
        output_sql = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/009_import_egresos_faltantes.sql'
        generate_missing_sql(missing_expenses, output_sql)
        
        print("\n✅ ¡Listo!")
        print("\n📋 SIGUIENTES PASOS:")
        print("   1. Abre el archivo SQL generado")
        print(f"   2. Reemplaza '{'ad25f1b8-2247-45b4-9b12-e6991fb71899'}' por tu User ID real")
        print("   3. Ejecuta en Supabase SQL Editor")
        print("   4. Verifica la importación")
    else:
        print("\n✅ No se requiere acción - todos los egresos están sincronizados")
