#!/usr/bin/env python3
"""
Analizar discrepancias entre Excel Egresos (A4:C5146) y tabla transactions (type=expense)
"""
import xlrd
from datetime import datetime, timedelta
import json
from collections import defaultdict
import os
from dotenv import load_dotenv

print("="*100)
print("📊 ANÁLISIS: Excel Egresos (A4:C5146) vs Tabla transactions (type=expense)")
print("="*100)

# ============================================================
# PASO 1: Leer Excel Egresos
# ============================================================
print("\n📋 PASO 1: LEYENDO EXCEL (Hoja Egresos, rango A4:C5146)")
print("="*100)

wb = xlrd.open_workbook('RegistroIngresosEgresos_2026.xls', formatting_info=False)
sheet = wb.sheet_by_name('Egresos')

print(f"Fila 4 (encabezados): A='{sheet.cell_value(3, 0)}' | B='{sheet.cell_value(3, 1)}' | C='{sheet.cell_value(3, 2)}'")
print()

# Buscar registros con monto > 0
egresos_data = []
monto_total = 0
filas_vacias = 0
filas_con_monto = 0

for i in range(3, min(5146, sheet.nrows)):  # A4:C5146
    fecha_val = sheet.cell_value(i, 0)
    concepto = sheet.cell_value(i, 1)
    importe_val = sheet.cell_value(i, 2)
    
    # Convertir importe
    try:
        importe = float(importe_val) if importe_val and importe_val != '' else 0
    except (ValueError, TypeError):
        importe = 0
    
    if importe == 0:
        continue  # Saltar registros sin monto
    
    filas_con_monto += 1
    
    # Convertir fecha
    if isinstance(fecha_val, (int, float)) and fecha_val > 0:
        fecha = datetime(1899, 12, 30) + timedelta(days=fecha_val)
        fecha_str = fecha.strftime('%Y-%m-%d')
    elif isinstance(fecha_val, str) and fecha_val.strip():
        fecha_str = fecha_val.strip()[:10]
    else:
        fecha_str = 'N/A'
    
    monto_total += importe
    
    egresos_data.append({
        'fila': i+1,
        'fecha': fecha_str,
        'concepto': str(concepto).strip(),
        'importe': round(importe, 2)
    })

print(f"✅ Registros con monto > 0: {filas_con_monto}")
print(f"   Monto total: S/. {monto_total:,.2f}")

# Calcular sumas mensuales
egresos_mensual = defaultdict(float)
for reg in egresos_data:
    if reg['fecha'] != 'N/A' and len(reg['fecha']) >= 7:
        mes = reg['fecha'][:7]
        egresos_mensual[mes] += reg['importe']

print(f"\n📅 SUMAS MENSUALES DEL EXCEL EGRESOS:")
for mes in sorted(egresos_mensual.keys()):
    print(f"   {mes}: S/. {egresos_mensual[mes]:,.2f}")

# Guardar datos
with open('/tmp/egresos_excel_data.json', 'w') as f:
    json.dump({'egresos_data': egresos_data, 'egresos_mensual': dict(egresos_mensual)}, f, ensure_ascii=False, indent=2)

print(f"\n💾 Datos guardados: /tmp/egresos_excel_data.json")

# ============================================================
# PASO 2: Consultar BD
# ============================================================
print("\n" + "="*100)
print("🗄️  PASO 2: CONSULTANDO BD (transactions type=expense)")
print("="*100)

load_dotenv('.env.production')
SUPABASE_URL = os.getenv('VITE_SUPABASE_URL')
SUPABASE_KEY = os.getenv('VITE_SUPABASE_ANON_KEY')

try:
    from supabase import create_client
    supabase = create_client(SUPABASE_URL, SUPABASE_KEY)
    
    result = supabase.table('transactions').select('*').eq('type', 'expense').execute()
    db_data = result.data
    
    print(f"✅ Registros en BD (expense): {len(db_data)}")
    
    monto_db = sum(abs(r['amount']) for r in db_data)
    print(f"   Monto total: S/. {monto_db:,.2f}")
    
    # Sumas mensuales BD
    db_mensual = defaultdict(float)
    for reg in db_data:
        mes = reg['date'][:7]
        db_mensual[mes] += abs(reg['amount'])
    
    print(f"\n📅 SUMAS MENSUALES DE LA BD:")
    for mes in sorted(db_mensual.keys()):
        print(f"   {mes}: S/. {db_mensual[mes]:,.2f}")
    
    # ============================================================
    # PASO 3: Comparar
    # ============================================================
    print("\n" + "="*100)
    print("🔍 PASO 3: COMPARACIÓN")
    print("="*100)
    
    print(f"\n📊 RESUMEN:")
    print(f"   Excel Egresos: {filas_con_monto} registros = S/. {monto_total:,.2f}")
    print(f"   BD transactions: {len(db_data)} registros = S/. {monto_db:,.2f}")
    print(f"   Diferencia: S/. {monto_db - monto_total:,.2f}")
    
    # Comparación mensual
    print(f"\n📅 COMPARACIÓN MENSUAL:")
    todos_meses = sorted(set(list(egresos_mensual.keys()) + list(db_mensual.keys())))
    diff_total = 0
    for mes in todos_meses:
        excel_val = egresos_mensual.get(mes, 0)
        db_val = db_mensual.get(mes, 0)
        diff = db_val - excel_val
        diff_total += abs(diff)
        if abs(diff) > 0.01:
            print(f"   ❌ {mes}: Excel S/. {excel_val:>10,.2f} | BD S/. {db_val:>10,.2f} | Diferencia S/. {diff:>+10,.2f}")
        else:
            print(f"   ✅ {mes}: Excel S/. {excel_val:>10,.2f} | BD S/. {db_val:>10,.2f}")
    
    if diff_total > 1:
        print(f"\n⚠️  Diferencia acumulada: S/. {diff_total:,.2f}")
    
except Exception as e:
    print(f"❌ Error consultando BD: {e}")
