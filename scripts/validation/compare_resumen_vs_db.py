#!/usr/bin/env python3
"""
Comparar hoja Resumen del Excel (A4:BX43) con tabla transactions (type=expense)
"""
import xlrd
from datetime import datetime, timedelta
from collections import defaultdict
import json
import os
from dotenv import load_dotenv

print("="*120)
print("📊 COMPARACIÓN COMPLETA: Excel Resumen vs BD transactions (type=expense)")
print("="*120)

# ============================================================
# PASO 1: Leer hoja Resumen del Excel
# ============================================================
print("\n📋 PASO 1: LEYENDO HOJA RESUMEN (A4:BX43)")
print("="*120)

wb = xlrd.open_workbook('RegistroIngresosEgresos_2026.xls', formatting_info=False)
sheet = wb.sheet_by_name('Resumen')

# Las columnas BL en adelante tienen los montos mensuales reales
# Columna B (índice 1) = agosto 2023 (41654.0 = 2014-01-01 en Excel date serial... pero son fechas de meses)

# Mapear columnas a meses
column_months = {}
for j in range(1, sheet.ncols):  # Desde columna B
    header_val = sheet.cell_value(3, j)  # Fila 4 = encabezados
    if isinstance(header_val, (int, float)) and header_val > 40000:  # Es una fecha Excel
        fecha = datetime(1899, 12, 30) + timedelta(days=int(header_val))
        mes_str = fecha.strftime('%Y-%m')
        column_months[j] = mes_str
    elif isinstance(header_val, str) and 'Acum' in header_val:
        column_months[j] = header_val.strip()

print(f"✅ Columnas con fechas encontradas: {len(column_months)}")
for col_idx, mes in sorted(column_months.items())[:5]:
    col_letter = chr(65 + col_idx)
    print(f"   Columna {col_letter}: {mes}")
print(f"   ...")

# Leer montos por categoría
resumen_mensual = defaultdict(lambda: defaultdict(float))
resumen_total_por_categoria = {}

for i in range(4, sheet.nrows):  # Desde fila 5
    categoria = sheet.cell_value(i, 0)
    if not categoria or categoria.strip() == '':
        continue
    
    categoria = str(categoria).strip()
    total_categoria = 0
    
    for col_idx, mes in column_months.items():
        if 'Acum' in mes:
            continue  # Saltar columnas de acumulado
        
        monto = sheet.cell_value(i, col_idx)
        try:
            monto = float(monto) if monto and monto != '' else 0
        except:
            monto = 0
        
        if monto > 0:
            resumen_mensual[categoria][mes] += monto
            total_categoria += monto
    
    if total_categoria > 0:
        resumen_total_por_categoria[categoria] = total_categoria

# Total general del Excel
total_general_excel = sum(resumen_total_por_categoria.values())

print(f"\n✅ Categorías leídas del Excel Resumen: {len(resumen_total_por_categoria)}")
print(f"   Total general: S/. {total_general_excel:,.2f}")

# Mostrar primeras 10 categorías
print(f"\n📅 PRIMERAS 10 CATEGORÍAS DEL EXCEL RESUMEN:")
for idx, (cat, total) in enumerate(sorted(resumen_total_por_categoria.items(), key=lambda x: -x[1])[:10]):
    print(f"   {idx+1}. {cat}: S/. {total:,.2f}")

# ============================================================
# PASO 2: Consultar BD transactions
# ============================================================
print("\n" + "="*120)
print("🗄️  PASO 2: CONSULTANDO BD transactions (type=expense)")
print("="*120)

load_dotenv('.env.production')
SUPABASE_URL = os.getenv('VITE_SUPABASE_URL')
SUPABASE_KEY = os.getenv('VITE_SUPABASE_ANON_KEY')

try:
    from supabase import create_client
    supabase = create_client(SUPABASE_URL, SUPABASE_KEY)
    
    result = supabase.table('transactions').select('*').eq('type', 'expense').eq('user_id', 'ad25f1b8-2247-45b4-9b12-e6991fb71899').execute()
    db_data = result.data
    
    print(f"✅ Registros en BD (expense): {len(db_data)}")
    
    # Calcular totales por mes y categoría
    db_mensual_categoria = defaultdict(lambda: defaultdict(float))
    db_total_categoria = defaultdict(float)
    
    for reg in db_data:
        amount = float(reg['amount']) if reg['amount'] else 0
        if amount == 0:
            continue
        
        categoria = reg.get('category', 'Sin categoría').strip()
        mes = reg['date'][:7]  # YYYY-MM
        
        db_mensual_categoria[categoria][mes] += amount
        db_total_categoria[categoria] += amount
    
    total_general_bd = sum(db_total_categoria.values())
    
    print(f"✅ Categorías en BD: {len(db_total_categoria)}")
    print(f"   Total general: S/. {total_general_bd:,.2f}")
    
    # Mostrar primeras 10 categorías de BD
    print(f"\n📅 PRIMERAS 10 CATEGORÍAS DE LA BD:")
    for idx, (cat, total) in enumerate(sorted(db_total_categoria.items(), key=lambda x: -x[1])[:10]):
        print(f"   {idx+1}. {cat}: S/. {total:,.2f}")
    
    # ============================================================
    # PASO 3: Comparar totales generales
    # ============================================================
    print("\n" + "="*120)
    print("🔍 PASO 3: COMPARACIÓN DE TOTALES")
    print("="*120)
    
    print(f"\n📊 RESUMEN GENERAL:")
    print(f"   Excel Resumen: S/. {total_general_excel:,.2f}")
    print(f"   BD transactions: S/. {total_general_bd:,.2f}")
    print(f"   Diferencia: S/. {total_general_bd - total_general_excel:,.2f}")
    
    # ============================================================
    # PASO 4: Comparación por categoría
    # ============================================================
    print("\n" + "="*120)
    print("📋 PASO 4: COMPARACIÓN POR CATEGORÍA")
    print("="*120)
    
    todas_categorias = sorted(set(list(resumen_total_por_categoria.keys()) + list(db_total_categoria.keys())))
    
    print(f"\n{'Categoría':<40} | {'Excel':>12} | {'BD':>12} | {'Diferencia':>12} | Estado")
    print("-" * 95)
    
    diff_count = 0
    for cat in todas_categorias:
        excel_val = resumen_total_por_categoria.get(cat, 0)
        bd_val = db_total_categoria.get(cat, 0)
        diff = bd_val - excel_val
        
        if abs(diff) > 0.01:
            estado = "❌"
            diff_count += 1
        else:
            estado = "✅"
        
        print(f"{cat:<40} | S/ {excel_val:>10,.2f} | S/ {bd_val:>10,.2f} | S/ {diff:>+10,.2f} | {estado}")
    
    print(f"\n⚠️  Categorías con diferencias: {diff_count}")
    
    # Guardar resultados
    with open('/tmp/comparacion_resumen_vs_bd.json', 'w') as f:
        json.dump({
            'excel_mensual': {cat: dict(meses) for cat, meses in resumen_mensual.items()},
            'excel_total': resumen_total_por_categoria,
            'db_mensual': {cat: dict(meses) for cat, meses in db_mensual_categoria.items()},
            'db_total': dict(db_total_categoria),
            'diff_count': diff_count
        }, f, ensure_ascii=False, indent=2)
    
    print(f"\n💾 Resultados guardados en: /tmp/comparacion_resumen_vs_bd.json")
    
except Exception as e:
    print(f"❌ Error consultando BD: {e}")
