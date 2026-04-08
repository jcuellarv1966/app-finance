"""
Importar datos del rango A5:E2039 de BCP_CtaAhorros_MN a finance_transactions
"""
import xlrd
from datetime import datetime, timedelta
import os
from dotenv import load_dotenv

# Cargar credenciales
load_dotenv('.env.production')

SUPABASE_URL = os.getenv('VITE_SUPABASE_URL')
SUPABASE_KEY = os.getenv('VITE_SUPABASE_ANON_KEY')

if not SUPABASE_URL or not SUPABASE_KEY:
    print("❌ ERROR: Credenciales no encontradas")
    exit(1)

print(f"🔗 Conectando a Supabase: {SUPABASE_URL}")

from supabase import create_client
supabase = create_client(SUPABASE_URL, SUPABASE_KEY)

# ============================================================
# PASO 1: Obtener user_id y entidad_id
# ============================================================
print("\n" + "="*80)
print("📋 PASO 1: OBTENIENDO IDs necesarios")
print("="*80)

# Obtener primer usuario
users_result = supabase.table('profiles').select('id, email').limit(1).execute()
if not users_result.data:
    print("❌ No se encontraron usuarios en la tabla profiles")
    exit(1)

USER_ID = users_result.data[0]['id']
USER_EMAIL = users_result.data[0].get('email', 'N/A')
print(f"✅ User ID: {USER_ID}")
print(f"   Email: {USER_EMAIL}")

# Obtener primera entidad financiera
entidades_result = supabase.table('entidades_financieras').select('id, entidad, tipo_cuenta').limit(1).execute()
if not entidades_result.data:
    print("\n⚠️  No se encontraron entidades financieras")
    print("💡 Necesitas crear primero una entidad en:")
    print("   https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public")
    print("\n¿Deseas continuar sin entidad_id? (Los registros tendrán entidad_id NULL)")
    ENTIDAD_ID = None
else:
    ENTIDAD_ID = entidades_result.data[0]['id']
    ENTIDAD_NOMBRE = entidades_result.data[0]['entidad']
    print(f"✅ Entidad ID: {ENTIDAD_ID}")
    print(f"   Nombre: {ENTIDAD_NOMBRE}")

# ============================================================
# PASO 2: Leer Excel
# ============================================================
print("\n" + "="*80)
print("📊 PASO 2: LEYENDO EXCEL")
print("="*80)

wb = xlrd.open_workbook('RegistroIngresosEgresos_2026.xls', formatting_info=False)
sheet = wb.sheet_by_name('BCP_CtaAhorros_MN')

records_to_insert = []
errors = []

for i in range(5, 2039):
    fecha_val = sheet.cell_value(i, 0)
    concepto = sheet.cell_value(i, 1)
    cargo = sheet.cell_value(i, 2) if sheet.cell_value(i, 2) != '' else 0
    abono = sheet.cell_value(i, 3) if sheet.cell_value(i, 3) != '' else 0
    saldo = sheet.cell_value(i, 4) if sheet.cell_value(i, 4) != '' else 0
    
    # Convertir fecha
    if isinstance(fecha_val, (int, float)) and fecha_val > 0:
        fecha = datetime(1899, 12, 30) + timedelta(days=fecha_val)
        fecha_str = fecha.strftime('%Y-%m-%d')
    else:
        fecha_str = '2023-11-03'  # Fecha por defecto
        errors.append(f"Fila {i+1}: Fecha inválida {fecha_val}")
    
    # Determinar tipo y monto
    if cargo > 0 and abono == 0:
        tipo_transaccion = 'Cargo'
        monto = cargo
    elif abono > 0 and cargo == 0:
        tipo_transaccion = 'Abono'
        monto = abono
    else:
        continue  # Saltar filas sin monto
    
    records_to_insert.append({
        'user_id': USER_ID,
        'entidad_id': ENTIDAD_ID,
        'fecha': fecha_str,
        'concepto': concepto.strip(),
        'tipo_transaccion': tipo_transaccion,
        'monto': round(monto, 2),
        'saldo_contable': round(saldo, 2),
        'categoria': None,
    })

print(f"✅ Registros leídos del Excel: {len(records_to_insert)}")
print(f"   Errores de fecha: {len(errors)}")

# ============================================================
# PASO 3: Insertar en lotes
# ============================================================
print("\n" + "="*80)
print("📤 PASO 3: INSERTANDO REGISTROS")
print("="*80)

BATCH_SIZE = 50
total_inserted = 0
total_errors = 0

for batch_start in range(0, len(records_to_insert), BATCH_SIZE):
    batch_end = min(batch_start + BATCH_SIZE, len(records_to_insert))
    batch = records_to_insert[batch_start:batch_end]
    
    try:
        result = supabase.table('finance_transactions').insert(batch).execute()
        total_inserted += len(batch)
        print(f"✅ Lote {batch_start//BATCH_SIZE + 1}: Insertados {len(batch)} registros ({total_inserted}/{len(records_to_insert)})")
    except Exception as e:
        total_errors += len(batch)
        print(f"❌ Lote {batch_start//BATCH_SIZE + 1}: ERROR - {str(e)[:100]}")

# ============================================================
# PASO 4: Verificar importación
# ============================================================
print("\n" + "="*80)
print("✅ PASO 4: VERIFICACIÓN FINAL")
print("="*80)

verify_result = supabase.table('finance_transactions').select('*').execute()

if verify_result.data:
    cargos_sum = sum(r['monto'] for r in verify_result.data if r['tipo_transaccion'] == 'Cargo')
    abonos_sum = sum(r['monto'] for r in verify_result.data if r['tipo_transaccion'] == 'Abono')
    cargos_count = sum(1 for r in verify_result.data if r['tipo_transaccion'] == 'Cargo')
    abonos_count = sum(1 for r in verify_result.data if r['tipo_transaccion'] == 'Abono')
    
    print(f"\n📊 Registros en finance_transactions:")
    print(f"   Total: {len(verify_result.data)}")
    print(f"   Cargos: {cargos_count} registros = S/. {cargos_sum:,.2f}")
    print(f"   Abonos: {abonos_count} registros = S/. {abonos_sum:,.2f}")
    print(f"   Saldo Neto: S/. {abonos_sum - cargos_sum:,.2f}")
    print(f"\n🎉 ¡Importación exitosa!")
    print(f"   Insertados: {total_inserted}")
    print(f"   Errores: {total_errors}")
else:
    print(f"\n❌ No se encontraron registros después de la importación")
    print(f"   Insertados: {total_inserted}")
    print(f"   Errores: {total_errors}")

if errors:
    print(f"\n⚠️  Errores de fecha encontrados:")
    for err in errors[:5]:
        print(f"   - {err}")
