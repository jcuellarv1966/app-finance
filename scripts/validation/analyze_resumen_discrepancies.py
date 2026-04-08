#!/usr/bin/env python3
"""
Comparar resultados de BD transactions con Excel Resumen
"""
import xlrd
from datetime import datetime, timedelta
from collections import defaultdict
import csv

print("="*120)
print("📊 COMPARACIÓN: BD transactions vs Excel Resumen")
print("="*120)

# ============================================================
# PASO 1: Leer resultados de BD desde CSV
# ============================================================
print("\n📋 PASO 1: LEYENDO RESULTADOS BD (desde CSV)")
print("="*120)

bd_categoria_mes = defaultdict(float)
bd_categoria_total = defaultdict(float)

with open('/Users/jorgeeduardocuellarvelasquez/Downloads/ConsultaAjusteDiferencia.csv', 'r') as f:
    reader = csv.DictReader(f)
    for row in reader:
        categoria = row['category'].strip()
        mes = row['mes']  # YYYY-MM
        total = float(row['total'])
        
        bd_categoria_mes[(categoria, mes)] += total
        bd_categoria_total[categoria] += total

print(f"✅ Categorías leídas de BD: {len(bd_categoria_total)}")
print(f"   Registros (categoria, mes): {len(bd_categoria_mes)}")

# Mostrar totales por categoría
print(f"\n📅 TOTALES POR CATEGORÍA (BD):")
for cat in sorted(bd_categoria_total.keys()):
    total = bd_categoria_total[cat]
    print(f"   {cat}: S/. {total:,.2f}")

# ============================================================
# PASO 2: Leer Excel Resumen
# ============================================================
print("\n" + "="*120)
print("📋 PASO 2: LEYENDO EXCEL RESUMEN")
print("="*120)

wb = xlrd.open_workbook('RegistroIngresosEgresos_2026.xls', formatting_info=False)
sheet = wb.sheet_by_name('Resumen')

# Identificar columnas de meses
column_months = {}
for j in range(1, sheet.ncols):
    header_val = sheet.cell_value(3, j)
    if isinstance(header_val, (int, float)) and header_val > 40000:
        fecha = datetime(1899, 12, 30) + timedelta(days=int(header_val))
        mes_str = fecha.strftime('%Y-%m')
        column_months[j] = mes_str

# Leer montos por categoría
excel_categoria_mes = defaultdict(lambda: defaultdict(float))
excel_categoria_total = defaultdict(float)

for i in range(4, sheet.nrows):
    categoria = sheet.cell_value(i, 0)
    if not categoria or categoria.strip() in ['', 'TOTALES', 'TOTALES EN US$ DOLARES']:
        continue
    
    categoria = str(categoria).strip()
    
    for col_idx, mes in column_months.items():
        monto = sheet.cell_value(i, col_idx)
        try:
            monto = float(monto) if monto and monto != '' else 0
        except:
            monto = 0
        
        if monto != 0:
            excel_categoria_mes[categoria][mes] += monto
            excel_categoria_total[categoria] += monto

print(f"✅ Categorías leídas de Excel Resumen: {len(excel_categoria_total)}")

# ============================================================
# PASO 3: Comparar por categoría
# ============================================================
print("\n" + "="*120)
print("🔍 PASO 3: COMPARACIÓN POR CATEGORÍA")
print("="*120)

print(f"\n{'Categoría':<45} | {'Excel':>12} | {'BD':>12} | {'Diferencia':>12} | Estado")
print("-" * 105)

todas_categorias = sorted(set(list(excel_categoria_total.keys()) + list(bd_categoria_total.keys())))
diff_count = 0

for cat in todas_categorias:
    excel_val = excel_categoria_total.get(cat, 0)
    bd_val = bd_categoria_total.get(cat, 0)
    diff = bd_val - excel_val
    
    if abs(diff) > 1.0:  # Umbral de S/. 1.00
        estado = "❌"
        diff_count += 1
        print(f"{cat:<45} | S/ {excel_val:>10,.2f} | S/ {bd_val:>10,.2f} | S/ {diff:>+10,.2f} | {estado}")

print(f"\n⚠️  Categorías con diferencias > S/. 1.00: {diff_count}")

# ============================================================
# PASO 4: Análisis detallado de diferencias
# ============================================================
print("\n" + "="*120)
print("📝 RESUMEN DE DISCREPANCIAS")
print("="*120)

total_excel = sum(excel_categoria_total.values())
total_bd = sum(bd_categoria_total.values())

print(f"\n📊 TOTALES GENERALES:")
print(f"   Excel Resumen: S/. {total_excel:,.2f}")
print(f"   BD transactions: S/. {total_bd:,.2f}")
print(f"   Diferencia: S/. {total_bd - total_excel:,.2f}")

print(f"\n💡 CAUSAS PROBABLES:")
print(f"   1. El Excel Resumen usa fórmulas SUM/SUMIF que pueden incluir/excluir ciertos registros")
print(f"   2. Algunas categorías del Excel están combinadas (ej: 'Pasajes + Viaticos')")
print(f"   3. La BD puede tener registros duplicados o faltantes")
