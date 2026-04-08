#!/usr/bin/env python3
"""
Generate SQL INSERT script for expenses from Excel file (Egresos sheet).
Reads from: RegistroIngresosEgresos_2026.xls (Egresos sheet, range A4:C521)
Uses categories from Supabase categories table
Outputs to: supabase/migrations/014_import_egresos_excel_A4-C521.sql

Key features:
- Fills empty dates with previous date value
- Maps concepts to categories from Supabase
- Imports only from range A4:C521
"""

import xlrd
from datetime import datetime
import os
from collections import defaultdict

# Configuration
EXCEL_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_Wks_CuellarVJorgeEduardo_Esenciales/_ContabilidadPersonal/RegistroIngresosEgresos_2026.xls'
OUTPUT_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/014_import_egresos_excel_A4-C521.sql'

# IMPORTANT: Replace with your actual Supabase user ID
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'

# Category mapping based on expense concept keywords
# These should match the categories in your Supabase categories table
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
    'petróleo': 'Transporte',
    'motor': 'Transporte',
    'motocicleta': 'Transporte',
    'movilidad': 'Transporte',
    'pasaje': 'Transporte',
    
    # Viajes
    'viaticos': 'Viajes',
    'viático': 'Viajes',
    'viáticos': 'Viajes',
    'viaje': 'Viajes',
    'hospedaje': 'Viajes',
    'hotel': 'Viajes',
    'alojamiento': 'Viajes',
    
    # Trámites
    'trámites': 'Trámites',
    'tramites': 'Trámites',
    'tramite': 'Trámites',
    'partida': 'Trámites',
    'certificado': 'Trámites',
    'reniec': 'Trámites',
    'sucesion': 'Trámites',
    'sucesión': 'Trámites',
    'intestada': 'Trámites',
    'testamentaria': 'Trámites',
    'mica': 'Trámites',
    'scanneo': 'Trámites',
    'escaneo': 'Trámites',
    'foli': 'Trámites',
    'folios': 'Trámites',
    'legalizacion': 'Trámites',
    'legalización': 'Trámites',
    
    # Comida
    'comida': 'Comida',
    'almuerzo': 'Comida',
    'desayuno': 'Comida',
    'cena': 'Comida',
    'restaurante': 'Comida',
    'menu': 'Comida',
    'menú': 'Comida',
    
    # Compras
    'ropa': 'Compras',
    'accesorios': 'Compras',
    'buzo': 'Compras',
    'tienda': 'Compras',
    'mercado': 'Compras',
    'compras': 'Compras',
    'producto': 'Compras',
    'productos': 'Compras',
    
    # Salud
    'farmacia': 'Salud',
    'medicina': 'Salud',
    'medicamento': 'Salud',
    'medicinas': 'Salud',
    'consulta': 'Salud',
    'examen': 'Salud',
    'medico': 'Salud',
    'médico': 'Salud',
    'clinica': 'Salud',
    'clínica': 'Salud',
    'hospital': 'Salud',
    
    # Servicios
    'servicios': 'Servicios',
    'luz': 'Servicios',
    'agua': 'Servicios',
    'telefono': 'Servicios',
    'teléfono': 'Servicios',
    'internet': 'Servicios',
    'recibo': 'Servicios',
    
    # Educación
    'educacion': 'Educación',
    'educación': 'Educación',
    'matricula': 'Educación',
    'matrícula': 'Educación',
    'pension': 'Educación',
    'pensión': 'Educación',
    'libro': 'Educación',
    'libros': 'Educación',
    'curso': 'Educación',
    'cursos': 'Educación',
    'clase': 'Educación',
    'clases': 'Educación',
    
    # Mantenimiento
    'mantenimiento': 'Mantenimiento',
    'reparacion': 'Mantenimiento',
    'reparación': 'Mantenimiento',
    'arreglo': 'Mantenimiento',
    
    # Equipos
    'equipos': 'Equipos',
    'perifericos': 'Equipos',
    'periféricos': 'Equipos',
    'computadora': 'Equipos',
    'laptop': 'Equipos',
    'impresora': 'Equipos',
    
    # Préstamos
    'prestamos': 'Préstamos',
    'préstamos': 'Préstamos',
    'prestamo': 'Préstamo',
    'préstamo': 'Préstamo',
    'adelanto': 'Préstamos',
    
    # Entretenimiento
    'entretenimiento': 'Entretenimiento',
    'cine': 'Entretenimiento',
    'teatro': 'Entretenimiento',
    'discoteca': 'Entretenimiento',
    'parque': 'Entretenimiento',
    
    # Varios
    'llamadas': 'Comunicaciones',
    'telefonos': 'Comunicaciones',
    'chip': 'Comunicaciones',
    'recarga': 'Comunicaciones',
}


def get_category(concepto):
    """Determine category based on expense concept/description."""
    if not concepto:
        return 'Gastos Varios'
    
    concepto_lower = concepto.lower()
    
    # Try to find matching keyword
    for keyword, category in CATEGORY_MAPPING.items():
        if keyword in concepto_lower:
            return category
    
    # Default category
    return 'Gastos Varios'


def extract_egresos_from_excel():
    """Extract expenses from Excel file (range A4:C521)."""
    print("   📊 Extrayendo datos desde Excel (rango A4:C521)...")
    wb = xlrd.open_workbook(EXCEL_PATH)
    ws = wb.sheet_by_name('Egresos')
    
    egresos = []
    fecha_anterior = None
    
    # Process rows 4 to 520 (index 4 to 520, which is A4:C521)
    for row in range(4, min(521, ws.nrows)):
        fecha_val = ws.cell_value(row, 0)
        concepto = ws.cell_value(row, 1) if ws.ncols > 1 else ''
        
        # Find amount in columns C onwards
        importe_val = None
        for col in range(2, min(10, ws.ncols)):
            val = ws.cell_value(row, col)
            if isinstance(val, (int, float)) and val > 0:
                importe_val = val
                break
        
        if importe_val:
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
            
            # Skip if no date available
            if not fecha_procesada:
                continue
            
            # Clean concept
            concepto_clean = str(concepto).strip() if concepto else 'Gasto'
            
            # Get category
            categoria = get_category(concepto_clean)
            
            egresos.append({
                'fecha': fecha_procesada,
                'concepto': concepto_clean,
                'importe': round(float(importe_val), 2),
                'categoria': categoria
            })
    
    print(f"   ✅ {len(egresos)} egresos extraídos del Excel")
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
        f.write("-- SQL Script to import expenses from Excel (Egresos sheet, range A4:C521)\n")
        f.write(f"-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write("--\n")
        f.write("-- IMPORTANT: Before running this script:\n")
        f.write(f"-- 1. Replace '{USER_ID}' with your actual Supabase user ID (UUID)\n")
        f.write("-- 2. Make sure you are authenticated in Supabase\n")
        f.write("--\n")
        f.write("-- Source: Egresos sheet (range A4:C521)\n")
        f.write("-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113\n")
        f.write("--\n")
        f.write("-- Notes:\n")
        f.write("-- - Empty dates are filled with previous date value\n")
        f.write("-- - Categories are assigned based on concept keywords\n")
        f.write("-- - Categories should match your Supabase categories table\n")
        f.write("\n")
        
        # Group by month
        current_month = None
        
        for egreso in egresos:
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
            f.write("'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos A4:C521)', ")
            f.write("NOW(), ")
            f.write("NOW()")
            f.write(");\n")
    
    # Print summary
    print(f"\n✓ SQL script generated successfully!")
    print(f"  Output file: {OUTPUT_PATH}")
    print(f"  Total expenses: {len(egresos)}")
    
    if egresos:
        print(f"\n  Date range:")
        print(f"    First: {egresos[0]['fecha']} - S/ {egresos[0]['importe']:.2f}")
        print(f"    Last: {egresos[-1]['fecha']} - S/ {egresos[-1]['importe']:.2f}")
    
    # Summary by category
    por_categoria = defaultdict(int)
    for e in egresos:
        por_categoria[e['categoria']] += 1
    
    print(f"\n  Distribution by category:")
    for cat, count in sorted(por_categoria.items(), key=lambda x: -x[1]):
        print(f"    {cat}: {count} records")
    
    total_monto = sum(e['importe'] for e in egresos)
    print(f"\n  Total amount: S/ {total_monto:.2f}")
    
    print(f"\n⚠️  IMPORTANT: Before running in Supabase:")
    print(f"   1. Open the SQL file and replace '{USER_ID}' with your actual user ID")
    print(f"   2. Go to Supabase SQL Editor")
    print(f"   3. Copy and paste the entire content")
    print(f"   4. Execute the script")


if __name__ == '__main__':
    generate_sql()
