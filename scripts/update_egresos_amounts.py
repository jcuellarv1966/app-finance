#!/usr/bin/env python3
"""
Compare expenses from Excel with Supabase and generate UPDATE script
for records with incorrect amounts.

This script:
1. Extracts expenses from Excel (Egresos sheet)
2. Compares with existing expenses in Supabase (from CSV)
3. Identifies records with mismatched amounts
4. Generates SQL UPDATE statements to correct amounts

Usage:
  python3 scripts/update_egresos_amounts.py --csv path/to/existing_expenses.csv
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
OUTPUT_SQL_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/011_update_egresos_amounts.sql'


def extract_egresos_from_excel():
    """Extract all expenses from Excel file."""
    print("   📊 Extrayendo datos desde Excel...")
    wb = xlrd.open_workbook(EXCEL_PATH)
    ws = wb.sheet_by_name('Egresos')
    
    egresos = {}
    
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
                    
                    # Create unique key: date + concept (first 50 chars)
                    key = f"{fecha_str}_{concepto_clean[:50]}"
                    
                    egresos[key] = {
                        'fecha': fecha_str,
                        'concepto': concepto_clean,
                        'importe_excel': round(float(importe_val), 2)
                    }
                except:
                    pass
    
    print(f"   ✅ {len(egresos)} egresos únicos encontrados en Excel")
    return egresos


def load_existing_expenses_from_csv(csv_path):
    """Load existing expenses from Supabase CSV export."""
    print(f"   📄 Cargando egresos desde CSV: {csv_path}")
    
    existing = {}
    try:
        with open(csv_path, 'r', encoding='utf-8') as f:
            reader = csv.DictReader(f)
            for row in reader:
                date = row.get('date', '')
                amount = row.get('amount', '0')
                name = row.get('name', '')
                id_val = row.get('id', '')
                
                # Create same key as Excel
                key = f"{date}_{name[:50]}"
                
                existing[key] = {
                    'id': id_val,
                    'fecha': date,
                    'concepto': name,
                    'importe_supabase': round(float(amount), 2) if amount else 0
                }
    except FileNotFoundError:
        print(f"   ❌ Error: Archivo no encontrado: {csv_path}")
        sys.exit(1)
    except Exception as e:
        print(f"   ❌ Error leyendo CSV: {e}")
        sys.exit(1)
    
    print(f"   ✅ {len(existing)} egresos encontrados en Supabase")
    return existing


def find_amount_mismatches(excel_egresos, supabase_egresos):
    """Find records that exist in both but have different amounts."""
    print("   🔍 Buscando diferencias en montos...")
    
    mismatches = []
    
    for key, excel_data in excel_egresos.items():
        if key in supabase_egresos:
            supabase_data = supabase_egresos[key]
            
            excel_amount = excel_data['importe_excel']
            supabase_amount = supabase_data['importe_supabase']
            
            # Check if amounts differ (with small tolerance for floating point)
            if abs(excel_amount - supabase_amount) > 0.01:
                mismatches.append({
                    'id': supabase_data['id'],
                    'fecha': excel_data['fecha'],
                    'concepto': excel_data['concepto'],
                    'amount_actual': supabase_amount,
                    'amount_correcto': excel_amount,
                    'diferencia': excel_amount - supabase_amount
                })
    
    print(f"   ✅ {len(mismatches)} registros con montos incorrectos")
    return mismatches


def escape_string(s):
    """Escape single quotes for SQL."""
    if s is None:
        return ''
    return str(s).replace("'", "''")


def generate_update_sql(mismatches, output_path):
    """Generate SQL UPDATE script for mismatched amounts."""
    if not mismatches:
        print("\n   ✅ Todos los montos son correctos - No se requiere actualización")
        return False
    
    print(f"   📝 Generando SQL para actualizar {len(mismatches)} registros...")
    
    os.makedirs(os.path.dirname(output_path), exist_ok=True)
    
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write("-- SQL Script to UPDATE incorrect expense amounts\n")
        f.write(f"-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write("--\n")
        f.write("-- Source: Comparison between Excel (Egresos sheet) and Supabase transactions table\n")
        f.write(f"-- Total records to update: {len(mismatches)}\n")
        f.write("-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113\n")
        f.write("--\n")
        f.write("-- IMPORTANT: \n")
        f.write("-- 1. Review all changes before executing\n")
        f.write("-- 2. Make sure you have a backup\n")
        f.write("-- 3. Test in development first if possible\n")
        f.write("\n")
        
        # Group by month
        current_month = None
        
        for mismatch in mismatches:
            month_year = mismatch['fecha'][:7]  # YYYY-MM
            
            if month_year != current_month:
                current_month = month_year
                f.write(f"\n-- Updates for {current_month}\n")
                f.write("-" * 50 + "\n")
            
            f.write("-- Excel: S/ ")
            f.write(f"{mismatch['amount_correcto']:.2f}")
            f.write(" vs Supabase: S/ ")
            f.write(f"{mismatch['amount_actual']:.2f}")
            f.write(" (Diferencia: S/ ")
            f.write(f"{mismatch['diferencia']:.2f}")
            f.write(")\n")
            
            f.write("UPDATE public.transactions\n")
            f.write("SET \n")
            f.write("  amount = ")
            f.write(f"{mismatch['amount_correcto']:.2f}")
            f.write(",\n")
            f.write("  updated_at = NOW()\n")
            f.write("WHERE \n")
            f.write("  id = '")
            f.write(f"{mismatch['id']}'")
            f.write(";\n")
        
        # Summary
        f.write("\n\n-- ============================================\n")
        f.write("-- SUMMARY\n")
        f.write("-- ============================================\n")
        f.write(f"-- Total records updated: {len(mismatches)}\n")
        
        total_correction = sum(m['diferencia'] for m in mismatches)
        f.write(f"-- Total amount correction: S/ {total_correction:.2f}\n")
        
        # List all updated IDs
        f.write("--\n-- Updated IDs:\n")
        for m in mismatches:
            f.write(f"-- {m['id']}: {m['fecha']} - {m['concepto'][:40]}\n")
    
    print(f"   ✅ SQL generado: {output_path}")
    return True


def print_comparison_report(excel_egresos, supabase_egresos, mismatches):
    """Print detailed comparison report."""
    print("\n" + "="*80)
    print("📊 REPORTE DE COMPARACIÓN DE MONTOS - EGRESOS")
    print("="*80)
    
    print(f"\n📈 RESUMEN")
    print(f"   • Egresos en Excel: {len(excel_egresos)}")
    print(f"   • Egresos en Supabase: {len(supabase_egresos)}")
    
    # Find matches
    matches = set(excel_egresos.keys()) & set(supabase_egresos.keys())
    print(f"   • Registros comparables (mismos fecha+concepto): {len(matches)}")
    
    # Find only in Excel
    only_excel = set(excel_egresos.keys()) - set(supabase_egresos.keys())
    print(f"   • Solo en Excel (faltantes en Supabase): {len(only_excel)}")
    
    # Find only in Supabase
    only_supabase = set(supabase_egresos.keys()) - set(excel_egresos.keys())
    print(f"   • Solo en Supabase (posibles duplicados): {len(only_supabase)}")
    
    if mismatches:
        print(f"\n❌ MONTOS INCORRECTOS ({len(mismatches)} registros)")
        print("-" * 80)
        
        # Group by month
        por_mes = defaultdict(list)
        for m in mismatches:
            mes = m['fecha'][:7]
            por_mes[mes].append(m)
        
        total_correction = 0
        for mes in sorted(por_mes.keys()):
            registros = por_mes[mes]
            mes_correction = sum(r['diferencia'] for r in registros)
            total_correction += mes_correction
            print(f"\n   📅 {mes}: {len(registros)} registros, Corrección: S/ {mes_correction:.2f}")
            
            # Show first 5 of each month
            for r in registros[:5]:
                print(f"      {r['fecha']}: S/ {r['amount_actual']:.2f} → S/ {r['amount_correcto']:.2f} ({r['concepto'][:40]})")
            
            if len(registros) > 5:
                print(f"      ... y {len(registros) - 5} más")
        
        print(f"\n💰 CORRECCIÓN TOTAL DE MONTOS: S/ {total_correction:.2f}")
        
        # Show biggest differences
        sorted_mismatches = sorted(mismatches, key=lambda x: abs(x['diferencia']), reverse=True)
        print(f"\n🔝 TOP 10 MAYORES DIFERENCIAS:")
        for i, r in enumerate(sorted_mismatches[:10], 1):
            print(f"   {i}. {r['fecha']}: S/ {r['amount_actual']:.2f} → S/ {r['amount_correcto']:.2f} (Dif: S/ {r['diferencia']:.2f})")
            print(f"      {r['concepto']}")
    
    else:
        print(f"\n✅ ¡TODOS LOS MONTOS SON CORRECTOS!")
        print(f"   No se requiere actualización de amounts")
    
    print("\n" + "="*80)


def main():
    parser = argparse.ArgumentParser(description='Update expense amounts by comparing Excel vs Supabase')
    parser.add_argument('--csv', type=str, required=True, help='Path to CSV file with existing expenses from Supabase')
    
    args = parser.parse_args()
    
    print("\n🔍 VERIFICACIÓN Y ACTUALIZACIÓN DE MONTOS DE EGRESOS")
    print("="*80)
    
    # Step 1: Extract from Excel
    excel_egresos = extract_egresos_from_excel()
    
    if not excel_egresos:
        print("\n❌ No se encontraron egresos en el Excel")
        sys.exit(1)
    
    # Step 2: Load existing from CSV
    supabase_egresos = load_existing_expenses_from_csv(args.csv)
    
    # Step 3: Find mismatches
    mismatches = find_amount_mismatches(excel_egresos, supabase_egresos)
    
    # Step 4: Print report
    print_comparison_report(excel_egresos, supabase_egresos, mismatches)
    
    # Step 5: Generate SQL for updates
    if mismatches:
        generate_update_sql(mismatches, OUTPUT_SQL_PATH)
        
        print("\n" + "="*80)
        print("✅ ¡VERIFICACIÓN COMPLETADA!")
        print("="*80)
        print(f"\n📄 SQL generado: {OUTPUT_SQL_PATH}")
        print(f"\n📋 SIGUIENTES PASOS:")
        print(f"   1. Revisa el archivo SQL generado")
        print(f"   2. Verifica que los cambios sean correctos")
        print(f"   3. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113")
        print(f"   4. Copia y pega el contenido del archivo SQL")
        print(f"   5. Ejecuta el script")
        print(f"   6. Verifica con: SELECT * FROM transactions WHERE id IN (...IDs actualizados...);")
        print()
    else:
        print("\n✅ No se requiere acción - todos los montos son correctos")
        print()


if __name__ == '__main__':
    main()
