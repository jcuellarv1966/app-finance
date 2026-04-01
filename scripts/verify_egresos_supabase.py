#!/usr/bin/env python3
"""
Direct comparison tool: Excel vs Supabase
Checks which expenses from Excel are missing in Supabase.

This script:
1. Extracts expenses from Excel
2. Connects to Supabase (or reads CSV export)
3. Compares and identifies missing expenses
4. Generates SQL for missing only

Usage:
  Option 1 (with CSV export):
    python3 scripts/verify_egresos_supabase.py --csv path/to/existing_expenses.csv
  
  Option 2 (direct Supabase connection - requires API key):
    python3 scripts/verify_egresos_supabase.py --supabase-url YOUR_URL --supabase-key YOUR_KEY
"""

import xlrd
import csv
import sys
import argparse
from datetime import datetime
from collections import defaultdict
import os

# Configuration
EXCEL_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_Wks_CuellarVJorgeEduardo_Esenciales/_ContabilidadPersonal/RegistroIngresosEgresos_2026.xls'
OUTPUT_SQL_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/009_import_egresos_faltantes.sql'
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'


def extract_egresos_from_excel():
    """Extract all expenses from Excel file."""
    print("   📊 Extrayendo datos desde Excel...")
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
                        'importe': round(float(importe_val), 2)
                    })
                except Exception as e:
                    pass
    
    print(f"   ✅ {len(egresos)} egresos encontrados en Excel")
    return egresos


def load_existing_expenses_from_csv(csv_path):
    """Load existing expenses from Supabase CSV export."""
    print(f"   📄 Cargando egresos desde CSV: {csv_path}")
    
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
                    'importe': round(float(amount), 2) if amount else 0,
                    'concepto': name
                })
    except FileNotFoundError:
        print(f"   ❌ Error: Archivo no encontrado: {csv_path}")
        sys.exit(1)
    except Exception as e:
        print(f"   ❌ Error leyendo CSV: {e}")
        sys.exit(1)
    
    print(f"   ✅ {len(existing)} egresos encontrados en Supabase")
    return existing


def load_existing_expenses_from_supabase(supabase_url, supabase_key):
    """Load existing expenses directly from Supabase API."""
    print(f"   🔗 Conectando a Supabase...")
    
    try:
        from supabase import create_client, Client
        supabase: Client = create_client(supabase_url, supabase_key)
        
        response = supabase.table('transactions').select('*').eq('type', 'expense').execute()
        
        existing = []
        for row in response.data:
            existing.append({
                'fecha': row['date'],
                'importe': round(float(row['amount']), 2),
                'concepto': row['name']
            })
        
        print(f"   ✅ {len(existing)} egresos encontrados en Supabase")
        return existing
    except ImportError:
        print("   ⚠️  Instala supabase-py: pip install supabase")
        return None
    except Exception as e:
        print(f"   ❌ Error conectando a Supabase: {e}")
        return None


def find_missing_expenses(excel_egresos, existing_expenses):
    """Find expenses that exist in Excel but not in Supabase."""
    print("   🔍 Identificando egresos faltantes...")
    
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
    
    print(f"   ✅ {len(missing)} egresos faltantes identificados")
    return missing


def get_category(concepto):
    """Determine category based on expense concept."""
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
    
    concepto_lower = concepto.lower()
    
    for keyword, category in CATEGORY_MAPPING.items():
        if keyword in concepto_lower:
            return category
    
    return 'Gastos Varios'


def escape_string(s):
    """Escape single quotes for SQL."""
    if s is None:
        return ''
    return str(s).replace("'", "''")


def generate_missing_sql(missing_expenses, output_path):
    """Generate SQL INSERT script for missing expenses."""
    if not missing_expenses:
        print("\   ⚠️  No hay egresos faltantes - No se genera SQL")
        return False
    
    print(f"   📝 Generando SQL para {len(missing_expenses)} egresos faltantes...")
    
    os.makedirs(os.path.dirname(output_path), exist_ok=True)
    
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write("-- SQL Script to import MISSING expense records from RegistroIngresosEgresos_2026.xls\n")
        f.write(f"-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write("--\n")
        f.write("-- IMPORTANT: Before running this script:\n")
        f.write(f"-- 1. Replace '{USER_ID}' with your actual Supabase user ID (UUID)\n")
        f.write("-- 2. Make sure you are authenticated in Supabase\n")
        f.write("--\n")
        f.write(f"-- Source: Egresos sheet - {len(missing_expenses)} missing records\n")
        f.write("-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113\n")
        f.write("\n")
        
        # Group by month
        current_month = None
        
        for egreso in missing_expenses:
            month_year = egreso['fecha'][:7]  # YYYY-MM
            
            if month_year != current_month:
                current_month = month_year
                f.write(f"\n-- Expenses for {current_month}\n")
                f.write("-" * 50 + "\n")
            
            # Get category
            category = get_category(egreso['concepto'])
            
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
            f.write(f"'{category}', ")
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
    print("📊 REPORTE DE COMPARACIÓN - EGRESOS")
    print("="*80)
    
    print(f"\n📈 RESUMEN")
    print(f"   • Egresos en Excel: {len(excel_egresos)}")
    print(f"   • Egresos en Supabase: {len(existing_expenses)}")
    print(f"   • Egresos FALTANTES: {len(missing_expenses)}")
    
    if len(existing_expenses) == 0:
        print(f"\n⚠️  ADVERTENCIA: No hay egresos en Supabase")
        print(f"   Todos los {len(excel_egresos)} egresos del Excel están faltantes")
    
    if missing_expenses:
        print(f"\n❌ EGRESOS FALTANTES ({len(missing_expenses)} registros)")
        print("-" * 80)
        
        # Group by month
        por_mes = defaultdict(list)
        for e in missing_expenses:
            mes = e['fecha'][:7]
            por_mes[mes].append(e)
        
        total_faltante = 0
        for mes in sorted(por_mes.keys()):
            registros = por_mes[mes]
            total = sum(r['importe'] for r in registros)
            total_faltante += total
            print(f"\n   📅 {mes}: {len(registros)} registros, S/ {total:.2f}")
            
            # Show first 3 of each month
            for e in registros[:3]:
                print(f"      {e['fecha']}: S/ {e['importe']:.2f} - {e['concepto'][:50]}")
            
            if len(registros) > 3:
                print(f"      ... y {len(registros) - 3} más")
        
        print(f"\n💰 MONTO TOTAL FALTANTE: S/ {total_faltante:.2f}")
        
        # Group by category
        por_categoria = defaultdict(int)
        for e in missing_expenses:
            cat = get_category(e['concepto'])
            por_categoria[cat] += 1
        
        print(f"\n📋 DISTRIBUCIÓN POR CATEGORÍA")
        for cat, count in sorted(por_categoria.items(), key=lambda x: -x[1]):
            print(f"   • {cat}: {count} registros")
    
    else:
        print(f"\n✅ ¡NO HAY EGRESOS FALTANTES!")
        print(f"   Todos los {len(excel_egresos)} egresos del Excel ya están en Supabase.")
    
    print("\n" + "="*80)


def main():
    parser = argparse.ArgumentParser(description='Verificar egresos faltantes entre Excel y Supabase')
    parser.add_argument('--csv', type=str, help='Path to CSV file with existing expenses from Supabase')
    parser.add_argument('--supabase-url', type=str, help='Supabase project URL')
    parser.add_argument('--supabase-key', type=str, help='Supabase API key')
    
    args = parser.parse_args()
    
    print("\n🔍 VERIFICACIÓN DE EGRESOS FALTANTES")
    print("="*80)
    
    # Step 1: Extract from Excel
    excel_egresos = extract_egresos_from_excel()
    
    if not excel_egresos:
        print("\n❌ No se encontraron egresos en el Excel")
        sys.exit(1)
    
    # Step 2: Load existing from Supabase (CSV or API)
    existing_expenses = []
    
    if args.csv:
        existing_expenses = load_existing_expenses_from_csv(args.csv)
    elif args.supabase_url and args.supabase_key:
        existing_expenses = load_existing_expenses_from_supabase(args.supabase_url, args.supabase_key) or []
    else:
        print("\n⚠️  No se proporcionó CSV ni credenciales de Supabase")
        print("\n📋 OPCIONES:")
        print("\n   Opción 1: Exportar desde Supabase y usar CSV")
        print("   1. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113")
        print("   2. Ejecuta: SELECT name, amount, date, category, notes FROM transactions WHERE type = 'expense' ORDER BY date;")
        print("   3. Exporta resultados a CSV")
        print("   4. Ejecuta: python3 scripts/verify_egresos_supabase.py --csv path/to/existing_expenses.csv")
        
        print("\n   Opción 2: Conexión directa a Supabase")
        print("   Ejecuta: python3 scripts/verify_egresos_supabase.py --supabase-url YOUR_URL --supabase-key YOUR_KEY")
        
        print("\n   Opción 3: Asumir que todos faltan (importar todo)")
        print("   Ejecuta: python3 scripts/verify_egresos_supabase.py --assume-all-missing")
        print()
        
        # Ask user
        choice = input("\n¿Qué deseas hacer? (1/2/3): ").strip()
        if choice == '1':
            csv_path = input("   Path al CSV: ").strip()
            existing_expenses = load_existing_expenses_from_csv(csv_path)
        elif choice == '2':
            url = input("   Supabase URL: ").strip()
            key = input("   Supabase Key: ").strip()
            existing_expenses = load_existing_expenses_from_supabase(url, key) or []
        elif choice == '3':
            print("\n   ⚠️  Se asume que todos los egresos están faltantes...")
        else:
            print("\n   ❌ Opción inválida")
            sys.exit(1)
    
    # Step 3: Find missing
    if existing_expenses or (args.supabase_url and args.supabase_key) or args.csv:
        missing_expenses = find_missing_expenses(excel_egresos, existing_expenses)
    else:
        # All are missing
        missing_expenses = excel_egresos
    
    # Step 4: Print report
    print_comparison_report(excel_egresos, existing_expenses, missing_expenses)
    
    # Step 5: Generate SQL for missing
    if missing_expenses:
        generate_missing_sql(missing_expenses, OUTPUT_SQL_PATH)
        
        print("\n" + "="*80)
        print("✅ ¡VERIFICACIÓN COMPLETADA!")
        print("="*80)
        print(f"\n📄 SQL generado: {OUTPUT_SQL_PATH}")
        print(f"\n📋 SIGUIENTES PASOS:")
        print(f"   1. Abre el archivo SQL generado")
        print(f"   2. Reemplaza '{USER_ID}' por tu User ID real de Supabase")
        print(f"   3. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113")
        print(f"   4. Copia y pega el contenido del archivo SQL")
        print(f"   5. Ejecuta el script")
        print(f"   6. Verifica con: SELECT COUNT(*) FROM transactions WHERE type = 'expense';")
        print()
    else:
        print("\n✅ No se requiere acción - todos los egresos están sincronizados")
        print()


if __name__ == '__main__':
    main()
