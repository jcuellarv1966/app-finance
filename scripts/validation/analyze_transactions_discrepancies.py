#!/usr/bin/env python3
"""
Analizar discrepancias entre Excel BCP_CtaAhorros_MN (rango A5:C2039) 
y tabla transactions filtrada por type='expense'
"""
import xlrd
from datetime import datetime, timedelta
import os
from dotenv import load_dotenv

# Cargar credenciales
load_dotenv('.env.production')

SUPABASE_URL = os.getenv('VITE_SUPABASE_URL')
SUPABASE_KEY = os.getenv('VITE_SUPABASE_ANON_KEY')

print("="*100)
print("📊 ANÁLISIS DE DISCREPANCIAS: Excel vs Tabla transactions (type=expense)")
print("="*100)

# ============================================================
# PASO 1: Leer Excel
# ============================================================
print("\n📋 PASO 1: LEYENDO EXCEL (BCP_CtaAhorros_MN)")
print("="*100)

wb = xlrd.open_workbook('RegistroIngresosEgresos_2026.xls', formatting_info=False)
sheet = wb.sheet_by_name('BCP_CtaAhorros_MN')

print(f"Filas totales en hoja: {sheet.nrows}")
print(f"Rango analizado: A5:C2039 (datos reales desde fila 5)")
print()

excel_data = []
monto_total_excel = 0

for i in range(4, 2039):  # Fila 5 a 2039
    fecha_val = sheet.cell_value(i, 0)
    concepto = sheet.cell_value(i, 1)
    cargo_val = sheet.cell_value(i, 2)
    
    # Convertir cargo a número
    try:
        cargo = float(cargo_val) if cargo_val and cargo_val != '' else 0
    except (ValueError, TypeError):
        cargo = 0
    
    if cargo == 0:
        continue  # Solo registros con monto
    
    # Convertir fecha
    if isinstance(fecha_val, (int, float)) and fecha_val > 0:
        fecha = datetime(1899, 12, 30) + timedelta(days=fecha_val)
        fecha_str = fecha.strftime('%Y-%m-%d')
    else:
        fecha_str = 'N/A'
    
    monto_total_excel += cargo
    
    excel_data.append({
        'fila': i+1,
        'fecha': fecha_str,
        'concepto': concepto.strip(),
        'monto': round(cargo, 2)
    })

print(f"✅ Registros leídos del Excel: {len(excel_data)}")
print(f"   Monto total: S/. {monto_total_excel:,.2f}")

# Calcular sumas mensuales del Excel
from collections import defaultdict
excel_mensual = defaultdict(float)
for reg in excel_data:
    if reg['fecha'] != 'N/A':
        mes = reg['fecha'][:7]  # YYYY-MM
        excel_mensual[mes] += reg['monto']

print(f"\n📅 SUMAS MENSUALES DEL EXCEL:")
for mes in sorted(excel_mensual.keys()):
    print(f"   {mes}: S/. {excel_mensual[mes]:,.2f}")

# Guardar para comparación
import json
with open('/tmp/excel_transactions_data.json', 'w') as f:
    json.dump({'excel_data': excel_data, 'excel_mensual': dict(excel_mensual)}, f)

print("\n💾 Datos guardados en /tmp/excel_transactions_data.json")

# ============================================================
# PASO 2: Consultar Supabase
# ============================================================
print("\n🗄️  PASO 2: CONSULTANDO TABLA transactions (type=expense)")
print("="*100)

try:
    from supabase import create_client
    supabase = create_client(SUPABASE_URL, SUPABASE_KEY)
    
    result = supabase.table('transactions').select('*').eq('type', 'expense').execute()
    db_data = result.data
    
    print(f"✅ Registros en transactions (expense): {len(db_data)}")
    
    monto_total_db = sum(abs(r['amount']) for r in db_data)
    print(f"   Monto total: S/. {monto_total_db:,.2f}")
    
    # Calcular sumas mensuales de la BD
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
    print("\n🔍 PASO 3: COMPARACIÓN DE TOTALES")
    print("="*100)
    
    print(f"\n📊 RESUMEN:")
    print(f"   Excel: {len(excel_data)} registros = S/. {monto_total_excel:,.2f}")
    print(f"   BD: {len(db_data)} registros = S/. {monto_total_db:,.2f}")
    print(f"   Diferencia: S/. {monto_total_db - monto_total_excel:,.2f}")
    
    # Comparar mensualmente
    print(f"\n📅 COMPARACIÓN MENSUAL:")
    todos_meses = sorted(set(list(excel_mensual.keys()) + list(db_mensual.keys())))
    for mes in todos_meses:
        excel_val = excel_mensual.get(mes, 0)
        db_val = db_mensual.get(mes, 0)
        diff = db_val - excel_val
        if abs(diff) > 0.01:
            print(f"   ❌ {mes}: Excel S/. {excel_val:,.2f} vs BD S/. {db_val:,.2f} = Diferencia S/. {diff:,.2f}")
        else:
            print(f"   ✅ {mes}: Excel S/. {excel_val:,.2f} vs BD S/. {db_val:,.2f}")
    
except Exception as e:
    print(f"❌ Error consultando BD: {e}")
    print("\n💡 Basado solo en Excel:")
    print(f"   Total registros: {len(excel_data)}")
    print(f"   Monto total: S/. {monto_total_excel:,.2f}")
