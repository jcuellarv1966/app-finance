"""
Ejecutar importación directa de BCP_CtaAhorros_MN a Supabase
"""
import xlrd
from datetime import datetime, timedelta
import os
from dotenv import load_dotenv
import requests
import json

# Cargar credenciales
load_dotenv('.env.production')

SUPABASE_URL = os.getenv('VITE_SUPABASE_URL')
SUPABASE_KEY = os.getenv('VITE_SUPABASE_ANON_KEY')
API_URL = f"{SUPABASE_URL}/rest/v1"

headers = {
    'apikey': SUPABASE_KEY,
    'Authorization': f'Bearer {SUPABASE_KEY}',
    'Content-Type': 'application/json',
    'Prefer': 'return=representation'
}

print("="*80)
print("🚀 IMPORTACIÓN DIRECTA BCP_CtaAhorros_MN")
print("="*80)

# ============================================================
# PASO 1: Crear entidad financiera
# ============================================================
print("\n📋 PASO 1: Verificar/Crear entidad financiera BCP")

# Verificar si ya existe
check_result = requests.get(
    f"{API_URL}/entidades_financieras?user_id=eq.ad25f1b8-2247-45b4-9b12-e6991fb71899&entidad=eq.BCP",
    headers=headers
)

if check_result.status_code == 200 and check_result.json():
    entidad_id = check_result.json()[0]['id']
    print(f"✅ Entidad BCP ya existe: {entidad_id}")
else:
    # Crear entidad
    entidad_data = {
        'user_id': 'ad25f1b8-2247-45b4-9b12-e6991fb71899',
        'entidad': 'BCP',
        'tipo_cuenta': 'Ahorros',
        'numero_cuenta': '002-0000000000',
        'monto_inicial': 0,
        'tipo_moneda': 'PEN',
        'fecha_apertura': '2023-11-03'
    }
    
    result = requests.post(
        f"{API_URL}/entidades_financieras",
        headers=headers,
        json=entidad_data
    )
    
    if result.status_code in [200, 201]:
        entidad_id = result.json()[0]['id']
        print(f"✅ Entidad BCP creada: {entidad_id}")
    else:
        print(f"❌ Error creando entidad: {result.status_code}")
        print(f"   {result.text[:200]}")
        print("\n💡 Puedes crearla manualmente ejecutando:")
        print("   supabase/migrations/010_create_bcp_entidad_financiera.sql")
        entidad_id = None

if not entidad_id:
    print("\n❌ No se puede continuar sin entidad_id")
    exit(1)

# ============================================================
# PASO 2: Leer Excel
# ============================================================
print("\n📊 PASO 2: Leyendo Excel")

wb = xlrd.open_workbook('RegistroIngresosEgresos_2026.xls', formatting_info=False)
sheet = wb.sheet_by_name('BCP_CtaAhorros_MN')

records = []
for i in range(5, 2039):
    fecha_val = sheet.cell_value(i, 0)
    concepto = sheet.cell_value(i, 1)
    cargo = sheet.cell_value(i, 2) if sheet.cell_value(i, 2) != '' else 0
    abono = sheet.cell_value(i, 3) if sheet.cell_value(i, 3) != '' else 0
    saldo = sheet.cell_value(i, 4) if sheet.cell_value(i, 4) != '' else 0
    
    if isinstance(fecha_val, (int, float)) and fecha_val > 0:
        fecha = datetime(1899, 12, 30) + timedelta(days=fecha_val)
        fecha_str = fecha.strftime('%Y-%m-%d')
    else:
        fecha_str = '2023-11-03'
    
    if cargo > 0 and abono == 0:
        tipo = 'Cargo'
        monto = cargo
    elif abono > 0 and cargo == 0:
        tipo = 'Abono'
        monto = abono
    else:
        continue
    
    records.append({
        'user_id': 'ad25f1b8-2247-45b4-9b12-e6991fb71899',
        'entidad_id': entidad_id,
        'fecha': fecha_str,
        'concepto': concepto.strip(),
        'tipo_transaccion': tipo,
        'monto': round(monto, 2),
        'saldo_contable': round(saldo, 2)
    })

print(f"✅ {len(records)} registros leídos")

# ============================================================
# PASO 3: Insertar en lotes
# ============================================================
print("\n📤 PASO 3: Insertando registros")

BATCH_SIZE = 50
inserted = 0
errors = 0

for i in range(0, len(records), BATCH_SIZE):
    batch = records[i:i+BATCH_SIZE]
    
    result = requests.post(
        f"{API_URL}/finance_transactions",
        headers=headers,
        json=batch
    )
    
    if result.status_code in [200, 201]:
        inserted += len(batch)
        print(f"✅ Lote {i//BATCH_SIZE + 1}: {len(batch)} registros ({inserted}/{len(records)})")
    else:
        errors += len(batch)
        print(f"❌ Lote {i//BATCH_SIZE + 1}: Error {result.status_code}")
        if i//BATCH_SIZE < 2:  # Mostrar solo primeros errores
            print(f"   {result.text[:200]}")

print("\n" + "="*80)
print("📊 RESULTADO FINAL")
print("="*80)
print(f"✅ Insertados: {inserted}")
print(f"❌ Errores: {errors}")

if inserted > 0:
    # Verificar
    verify = requests.get(
        f"{API_URL}/finance_transactions?user_id=eq.ad25f1b8-2247-45b4-9b12-e6991fb71899&select=tipo_transaccion,monto",
        headers=headers
    )
    
    if verify.status_code == 200:
        data = verify.json()
        cargos = [r for r in data if r['tipo_transaccion'] == 'Cargo']
        abonos = [r for r in data if r['tipo_transaccion'] == 'Abono']
        
        print(f"\n✅ Verificación:")
        print(f"   Cargos: {len(cargos)} = S/. {sum(r['monto'] for r in cargos):,.2f}")
        print(f"   Abonos: {len(abonos)} = S/. {sum(r['monto'] for r in abonos):,.2f}")
