#!/usr/bin/env python3
"""
Generate SQL INSERT script for ALL expenses from Excel file (Egresos sheet, from row 5).
Reads from: RegistroIngresosEgresos_2026.xls (Egresos sheet, from row 5)
Uses amount from column C (including NEGATIVE amounts)
Fills empty dates with previous date value
Uses categories from Supabase categories table
Outputs to: supabase/migrations/017_import_egresos_todos_con_negativos.sql
"""

import xlrd
from datetime import datetime
import os
from collections import defaultdict

# Configuration
EXCEL_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_Wks_CuellarVJorgeEduardo_Esenciales/_ContabilidadPersonal/RegistroIngresosEgresos_2026.xls'
OUTPUT_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/017_import_egresos_todos_con_negativos.sql'

# IMPORTANT: Replace with your actual Supabase user ID
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'

# Category mapping based on expense concept keywords
CATEGORY_MAPPING = {
    # Transporte
    'pasajes': 'Transporte',
    'taxi': 'Transporte',
    'traslado': 'Transporte',
    'transportes': 'Transporte',
    'transporte': 'Transporte',
    'combustibles': 'Transporte',
    'gasolina': 'Transporte',
    'petroleo': 'Transporte',
    'motor': 'Transporte',
    'motocicleta': 'Transporte',
    
    # Viajes
    'viaticos': 'Viajes',
    'viático': 'Viajes',
    'hospedaje': 'Viajes',
    'hotel': 'Viajes',
    
    # Trámites
    'trámites': 'Trámites',
    'tramites': 'Trámites',
    'partida': 'Trámites',
    'certificado': 'Trámites',
    'reniec': 'Trámites',
    'sucesion': 'Trámites',
    'intestada': 'Trámites',
    'testamentaria': 'Trámites',
    'mica': 'Trámites',
    'scanneo': 'Trámites',
    'foli': 'Trámites',
    
    # Comida
    'comida': 'Comida',
    'almuerzo': 'Comida',
    'desayuno': 'Comida',
    'cena': 'Comida',
    'restaurante': 'Comida',
    
    # Compras
    'ropa': 'Compras',
    'accesorios': 'Compras',
    'buzo': 'Compras',
    'tienda': 'Compras',
    'mercado': 'Compras',
    'compras': 'Compras',
    'producto': 'Compras',
    
    # Salud
    'farmacia': 'Salud',
    'medicina': 'Salud',
    'medicamento': 'Salud',
    'consulta': 'Salud',
    'examen': 'Salud',
    'medico': 'Salud',
    'clinica': 'Salud',
    
    # Servicios
    'servicios': 'Servicios',
    'luz': 'Servicios',
    'agua': 'Servicios',
    'telefono': 'Servicios',
    'internet': 'Servicios',
    'recibo': 'Servicios',
    
    # Educación
    'educacion': 'Educación',
    'matricula': 'Educación',
    'pension': 'Educación',
    'libro': 'Educación',
    
    # Mantenimiento
    'mantenimiento': 'Mantenimiento',
    'reparacion': 'Mantenimiento',
    'arreglo': 'Mantenimiento',
    
    # Equipos
    'equipos': 'Equipos',
    'perifericos': 'Equipos',
    'computadora': 'Equipos',
    'laptop': 'Equipos',
    
    # Préstamos
    'prestamos': 'Préstamos',
    'prestamo': 'Préstamos',
    'adelanto': 'Préstamos',
    
    # Entretenimiento
    'entretenimiento': 'Entretenimiento',
    'cine': 'Entretenimiento',
    'discoteca': 'Entretenimiento',
    
    # Comunicaciones
    'llamadas': 'Comunicaciones',
    'chip': 'Comunicaciones',
    'recarga': 'Comunicaciones',
    
    # Devoluciones (para montos negativos)
    'devolucion': 'Devoluciones',
    'reembolso': 'Devoluciones',
    'retorno': 'Devoluciones',
    'ajuste': 'Ajustes',
    'diferencia': 'Ajustes',
    'deposito': 'Depósitos',
    'yape': 'Depósitos',
    'plim': 'Depósitos',
    'transferencia': 'Depósitos',
}


def get_category(concepto, importe):
    """Determine category based on expense concept/description and amount."""
    if not concepto:
        return 'Gastos Varios'
    
    concepto_lower = concepto.lower()
    
    # Check for negative/return related keywords first
    for keyword, category in CATEGORY_MAPPING.items():
        if keyword in concepto_lower:
            # Special handling for negative amounts
            if importe < 0 and category in ['Transporte', 'Viajes', 'Compras', 'Comida']:
                return 'Devoluciones'
            return category
    
    # Default for negative amounts
    if importe < 0:
        return 'Devoluciones'
    
    # Default category
    return 'Gastos Varios'


def extract_egresos_from_excel():
    """Extract ALL expenses from Excel file (Egresos sheet, from row 5, including negatives)."""
    print("   📊 Extrayendo TODOS los egresos desde Excel (incluyendo negativos)...")
    wb = xlrd.open_workbook(EXCEL_PATH)
    ws = wb.sheet_by_name('Egresos')
    
    egresos = []
    fecha_anterior = None
    
    # Process from row 5 (index 4) onwards
    for row in range(4, ws.nrows):
        fecha_val = ws.cell_value(row, 0)
        concepto = ws.cell_value(row, 1) if ws.ncols > 1 else ''
        importe_val = ws.cell_value(row, 2) if ws.ncols > 2 else None  # Column C
        
        # Process date - use previous date if empty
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
        
        # Process amount from column C (INCLUDING NEGATIVES)
        if importe_val is not None and isinstance(importe_val, (int, float)) and importe_val != 0:
            # Clean concept
            concepto_clean = str(concepto).strip() if concepto else 'Gasto'
            
            # Get category (passing amount for special handling)
            categoria = get_category(concepto_clean, float(importe_val))
            
            egresos.append({
                'fecha': fecha_procesada,
                'concepto': concepto_clean,
                'importe': round(float(importe_val), 2),
                'categoria': categoria,
                'es_negativo': importe_val < 0
            })
    
    print(f"   ✅ {len(egresos)} egresos extraídos del Excel (incluyendo negativos)")
    return egresos


def escape_string(s):
    """Escape single quotes for SQL."""
    if s is None:
        return ''
    return str(s).replace("'", "''")


def generate_sql():
    """Generate the SQL INSERT script."""
    
    # Extract from Excel
    egresos = extract_egresos_from_excel()
    
    if not egresos:
        print("\n❌ No se encontraron egresos en el Excel")
        return
    
    # Generate SQL file
    os.makedirs(os.path.dirname(OUTPUT_PATH), exist_ok=True)
    
    with open(OUTPUT_PATH, 'w', encoding='utf-8') as f:
        f.write("-- SQL Script to import ALL expenses from Excel (Egresos sheet, from row 5)\n")
        f.write(f"-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write("--\n")
        f.write("-- IMPORTANT: Before running this script:\n")
        f.write(f"-- 1. Replace '{USER_ID}' with your actual Supabase user ID (UUID)\n")
        f.write("-- 2. Make sure you are authenticated in Supabase\n")
        f.write("--\n")
        f.write("-- Source: Egresos sheet (from row 5)\n")
        f.write("-- Amount column: C (Importe) - INCLUDES NEGATIVE AMOUNTS\n")
        f.write("-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113\n")
        f.write("--\n")
        f.write("-- Notes:\n")
        f.write("-- - Empty dates are filled with previous date value\n")
        f.write("-- - Categories are assigned based on concept keywords\n")
        f.write("-- - NEGATIVE amounts are included (devoluciones, ajustes, etc.)\n")
        f.write("-- - Categories should match your Supabase categories table\n")
        f.write("\n")
        
        # Separate positive and negative expenses
        positivos = [e for e in egresos if e['importe'] > 0]
        negativos = [e for e in egresos if e['importe'] < 0]
        
        f.write(f"-- SUMMARY: {len(positivos)} positive expenses, {len(negativos)} negative expenses\n")
        f.write(f"-- Total positive amount: S/ {sum(e['importe'] for e in positivos):.2f}\n")
        f.write(f"-- Total negative amount: S/ {sum(e['importe'] for e in negativos):.2f}\n")
        f.write(f"-- Net total: S/ {sum(e['importe'] for e in egresos):.2f}\n")
        f.write("\n")
        
        # First, insert positive expenses
        if positivos:
            f.write("\n")
            f.write("=" * 60)
            f.write("\n")
            f.write("-- POSITIVE EXPENSES (Gastos Normales)\n")
            f.write("=" * 60)
            f.write("\n")
            
            # Group by month
            current_month = None
            
            for egreso in positivos:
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
                f.write("'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', ")
                f.write("NOW(), ")
                f.write("NOW()")
                f.write(");\n")
        
        # Then, insert negative expenses
        if negativos:
            f.write("\n")
            f.write("=" * 60)
            f.write("\n")
            f.write("-- NEGATIVE EXPENSES (Devoluciones, Ajustes, Reembolsos)\n")
            f.write("=" * 60)
            f.write("\n")
            
            # Group by month
            current_month = None
            
            for egreso in negativos:
                month_year = egreso['fecha'][:7]  # YYYY-MM
                
                if month_year != current_month:
                    current_month = month_year
                    f.write(f"\n-- Negative Expenses for {current_month}\n")
                    f.write("-" * 50 + "\n")
                
                # Create name from concept (truncate if too long)
                name = egreso['concepto'][:100] if len(egreso['concepto']) > 100 else egreso['concepto']
                
                f.write("-- NOTE: Negative amount (devolucion/ajuste)\n")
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
                f.write("'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', ")
                f.write("NOW(), ")
                f.write("NOW()")
                f.write(");\n")
    
    # Print summary
    print(f"\n✓ SQL script generated successfully!")
    print(f"  Output file: {OUTPUT_PATH}")
    print(f"  Total expenses: {len(egresos)}")
    print(f"    • Positive: {len(positivos)}")
    print(f"    • Negative: {len(negativos)}")
    
    if egresos:
        print(f"\n  Date range:")
        print(f"    First: {egresos[0]['fecha']} - S/ {egresos[0]['importe']:.2f}")
        print(f"    Last: {egresos[-1]['fecha']} - S/ {egresos[-1]['importe']:.2f}")
    
    # Summary by category
    por_categoria = defaultdict(int)
    for e in egresos:
        por_categoria[e['categoria']] += 1
    
    print(f"\n  Distribution by category:")
    for cat, count in sorted(por_categoria.items(), key=lambda x: -x[1])[:15]:
        print(f"    {cat}: {count} records")
    
    total_monto = sum(e['importe'] for e in egresos)
    print(f"\n  Total amount: S/ {total_monto:.2f}")
    print(f"    • Positive total: S/ {sum(e['importe'] for e in positivos):.2f}")
    print(f"    • Negative total: S/ {sum(e['importe'] for e in negativos):.2f}")
    
    print(f"\n⚠️  IMPORTANT: Before running in Supabase:")
    print(f"   1. Open the SQL file and replace '{USER_ID}' with your actual user ID")
    print(f"   2. Go to Supabase SQL Editor")
    print(f"   3. Copy and paste the entire content")
    print(f"   4. Execute the script")


if __name__ == '__main__':
    generate_sql()
