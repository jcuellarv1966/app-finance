#!/usr/bin/env python3
"""
Check which expenses from Excel (Egresos sheet, from row 5, column C) 
are missing in Supabase and generate SQL INSERT script for missing only.

Usage:
  python3 scripts/check_egresos_faltantes_supabase.py --csv path/to/existing_expenses.csv
"""

import xlrd
import csv
import sys
import argparse
from datetime import datetime
import os
from collections import defaultdict

# Configuration
EXCEL_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_Wks_CuellarVJorgeEduardo_Esenciales/_ContabilidadPersonal/RegistroIngresosEgresos_2026.xls'
OUTPUT_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/016_import_egresos_faltantes.sql'
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'

# Category mapping
CATEGORY_MAPPING = {
    'pasajes': 'Transporte',
    'taxi': 'Transporte',
    'traslado': 'Transporte',
    'transportes': 'Transporte',
    'combustibles': 'Transporte',
    'gasolina': 'Transporte',
    'viaticos': 'Viajes',
    'hospedaje': 'Viajes',
    'hotel': 'Viajes',
    'trámites': 'Trámites',
    'tramites': 'Trámites',
    'partida': 'Trámites',
    'certificado': 'Trámites',
    'reniec': 'Trámites',
    'comida': 'Comida',
    'almuerzo': 'Comida',
    'ropa': 'Compras',
    'accesorios': 'Compras',
    'tienda': 'Compras',
    'farmacia': 'Salud',
    'medicina': 'Salud',
    'servicios': 'Servicios',
    'luz': 'Servicios',
    'agua': 'Servicios',
    'telefono': 'Servicios',
    'educacion': 'Educación',
    'mantenimiento': 'Mantenimiento',
    'equipos': 'Equipos',
    'prestamos': 'Préstamos',
    'llamadas': 'Comunicaciones',
    'chip': 'Comunicaciones',
}


def get_category(concepto):
    """Determine category based on expense concept."""
    if not concepto:
        return 'Gastos Varios'
    
    concepto_lower = concepto.lower()
    for keyword, category in CATEGORY_MAPPING.items():
        if keyword in concepto_lower:
            return category
    
    return 'Gastos Varios'


def extract_egresos_from_excel():
    """Extract all expenses from Excel (Egresos sheet, from row 5, column C)."""
    print("   📊 Extrayendo egresos desde Excel...")
    wb = xlrd.open_workbook(EXCEL_PATH)
    ws = wb.sheet_by_name('Egresos')
    
    egresos = {}
    fecha_anterior = None
    
    for row in range(4, ws.nrows):
        fecha_val = ws.cell_value(row, 0)
        concepto = ws.cell_value(row, 1) if ws.ncols > 1 else ''
        importe_val = ws.cell_value(row, 2) if ws.ncols > 2 else None
        
        # Process date
        fecha_procesada = None
        if fecha_val and isinstance(fecha_val, float) and fecha_val > 10000:
            try:
                from xlrd import xldate_as_datetime
                fecha = xldate_as_datetime(fecha_val, wb.datemode)
                fecha_procesada = fecha.strftime('%Y-%m-%d')
                fecha_anterior = fecha_procesada
            except:
                fecha_procesada = fecha_anterior
        else:
            fecha_procesada = fecha_anterior
        
        # Process amount from column C
        if importe_val and isinstance(importe_val, (int, float)) and importe_val > 0:
            concepto_clean = str(concepto).strip() if concepto else 'Gasto'
            categoria = get_category(concepto_clean)
            
            # Create unique key: date + amount (most reliable)
            key = f"{fecha_procesada}_{float(importe_val):.2f}"
            
            egresos[key] = {
                'fecha': fecha_procesada,
                'concepto': concepto_clean,
                'importe': round(float(importe_val), 2),
                'categoria': categoria
            }
    
    print(f"   ✅ {len(egresos)} egresos encontrados en Excel")
    return egresos


def load_existing_expenses_from_csv(csv_path):
    """Load existing expenses from Supabase CSV export."""
    print(f"   📄 Cargando egresos existentes desde CSV: {csv_path}")
    
    existing = {}
    try:
        with open(csv_path, 'r', encoding='utf-8') as f:
            reader = csv.DictReader(f)
            for row in reader:
                date = row.get('date', '')
                amount = row.get('amount', '0')
                name = row.get('name', '')
                
                # Create same key as Excel
                key = f"{date}_{float(amount):.2f}"
                
                existing[key] = {
                    'fecha': date,
                    'concepto': name,
                    'importe': round(float(amount), 2) if amount else 0
                }
    except FileNotFoundError:
        print(f"   ❌ Error: Archivo no encontrado: {csv_path}")
        sys.exit(1)
    except Exception as e:
        print(f"   ❌ Error leyendo CSV: {e}")
        sys.exit(1)
    
    print(f"   ✅ {len(existing)} egresos encontrados en Supabase")
    return existing


def find_missing_expenses(excel_egresos, existing_expenses):
    """Find expenses that exist in Excel but not in Supabase."""
    print("   🔍 Identificando egresos faltantes...")
    
    missing = {}
    for key, excel_data in excel_egresos.items():
        if key not in existing_expenses:
            missing[key] = excel_data
    
    print(f"   ✅ {len(missing)} egresos faltantes identificados")
    return missing


def escape_string(s):
    """Escape single quotes for SQL."""
    if s is None:
        return ''
    return str(s).replace("'", "''")


def generate_missing_sql(missing_expenses, output_path):
    """Generate SQL INSERT script for missing expenses."""
    if not missing_expenses:
        print("\n   ✅ ¡No hay egresos faltantes! Todos los registros ya están en Supabase.")
        return False
    
    print(f"   📝 Generando SQL para {len(missing_expenses)} egresos faltantes...")
    
    os.makedirs(os.path.dirname(output_path), exist_ok=True)
    
    # Sort by date
    sorted_missing = sorted(missing_expenses.values(), key=lambda x: x['fecha'])
    
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write("-- SQL Script to import MISSING expense records from Excel\n")
        f.write(f"-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write("--\n")
        f.write("-- IMPORTANT: Before running this script:\n")
        f.write(f"-- 1. Replace '{USER_ID}' with your actual Supabase user ID (UUID)\n")
        f.write("-- 2. Make sure you are authenticated in Supabase\n")
        f.write("--\n")
        f.write("-- Source: Egresos sheet (from row 5, column C)\n")
        f.write(f"-- Missing records: {len(sorted_missing)}\n")
        f.write("-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113\n")
        f.write("\n")
        
        # Group by month
        current_month = None
        
        for egreso in sorted_missing:
            month_year = egreso['fecha'][:7]
            
            if month_year != current_month:
                current_month = month_year
                f.write(f"\n-- Missing Expenses for {current_month}\n")
                f.write("-" * 50 + "\n")
            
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
            f.write("'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos Faltantes)', ")
            f.write("NOW(), ")
            f.write("NOW()")
            f.write(");\n")
    
    print(f"   ✅ SQL generado: {output_path}")
    return True


def print_comparison_report(excel_egresos, existing_expenses, missing_expenses):
    """Print detailed comparison report."""
    print("\n" + "="*80)
    print("📊 REPORTE DE EGRESOS FALTANTES - EXCEL vs SUPABASE")
    print("="*80)
    
    print(f"\n📈 RESUMEN")
    print(f"   • Egresos en Excel: {len(excel_egresos)}")
    print(f"   • Egresos en Supabase: {len(existing_expenses)}")
    print(f"   • Egresos FALTANTES: {len(missing_expenses)}")
    
    if missing_expenses:
        print(f"\n❌ EGRESOS FALTANTES ({len(missing_expenses)} registros)")
        print("-" * 80)
        
        # Group by month
        por_mes = defaultdict(list)
        for key, e in missing_expenses.items():
            mes = e['fecha'][:7]
            por_mes[mes].append(e)
        
        total_faltante = 0
        for mes in sorted(por_mes.keys()):
            registros = por_mes[mes]
            total = sum(r['importe'] for r in registros)
            total_faltante += total
            print(f"\n   📅 {mes}: {len(registros)} registros faltantes, S/ {total:.2f}")
            
            # Show first 5
            for r in registros[:5]:
                print(f"      {r['fecha']}: S/ {r['importe']:.2f} - {r['concepto'][:50]}")
            
            if len(registros) > 5:
                print(f"      ... y {len(registros) - 5} más")
        
        print(f"\n💰 MONTO TOTAL FALTANTE: S/ {total_faltante:.2f}")
        
        # Group by category
        por_categoria = defaultdict(int)
        for e in missing_expenses.values():
            por_categoria[e['categoria']] += 1
        
        print(f"\n📋 DISTRIBUCIÓN POR CATEGORÍA:")
        for cat, count in sorted(por_categoria.items(), key=lambda x: -x[1])[:10]:
            print(f"   • {cat}: {count} registros")
    
    else:
        print(f"\n✅ ¡NO HAY EGRESOS FALTANTES!")
        print(f"   Todos los {len(excel_egresos)} egresos del Excel ya están en Supabase.")
    
    print("\n" + "="*80)


def main():
    parser = argparse.ArgumentParser(description='Check missing expenses and generate SQL')
    parser.add_argument('--csv', type=str, required=True, help='Path to CSV with existing expenses from Supabase')
    
    args = parser.parse_args()
    
    print("\n🔍 VERIFICACIÓN DE EGRESOS FALTANTES")
    print("="*80)
    
    # Step 1: Extract from Excel
    excel_egresos = extract_egresos_from_excel()
    
    if not excel_egresos:
        print("\n❌ No se encontraron egresos en el Excel")
        sys.exit(1)
    
    # Step 2: Load existing from CSV
    existing_expenses = load_existing_expenses_from_csv(args.csv)
    
    # Step 3: Find missing
    missing_expenses = find_missing_expenses(excel_egresos, existing_expenses)
    
    # Step 4: Print report
    print_comparison_report(excel_egresos, existing_expenses, missing_expenses)
    
    # Step 5: Generate SQL for missing
    if missing_expenses:
        generate_missing_sql(missing_expenses, OUTPUT_PATH)
        
        print("\n" + "="*80)
        print("✅ ¡VERIFICACIÓN COMPLETADA!")
        print("="*80)
        print(f"\n📄 SQL generado: {OUTPUT_PATH}")
        print(f"\n📋 SIGUIENTES PASOS:")
        print(f"   1. Abre el archivo SQL generado")
        print(f"   2. Reemplaza '{USER_ID}' por tu User ID real de Supabase")
        print(f"   3. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113")
        print(f"   4. Copia y pega el contenido del archivo SQL")
        print(f"   5. Ejecuta el script")
        print(f"   6. Verifica con: SELECT COUNT(*) FROM transactions WHERE type = 'expense' AND notes LIKE '%Faltantes%';")
        print()
    else:
        print("\n✅ No se requiere acción - todos los egresos están sincronizados")
        print()


if __name__ == '__main__':
    main()
