"""
Analizar discrepancias entre Excel (BCP_CtaAhorros_MN) y tabla finance_transactions en Supabase
"""
import xlrd
from datetime import datetime, timedelta
import json
import os
from dotenv import load_dotenv

# Cargar credenciales
load_dotenv('.env.production')

SUPABASE_URL = os.getenv('VITE_SUPABASE_URL')
SUPABASE_KEY = os.getenv('VITE_SUPABASE_ANON_KEY')

if not SUPABASE_URL or not SUPABASE_KEY:
    print("❌ ERROR: Credenciales no encontradas en .env.production")
    print(f"   URL: {SUPABASE_URL}")
    print(f"   KEY: {SUPABASE_KEY}")
    exit(1)

print(f"🔗 Conectando a Supabase: {SUPABASE_URL}")

# ============================================================
# PASO 1: Leer datos del Excel
# ============================================================
print("\n" + "="*80)
print("📊 PASO 1: LEYENDO DATOS DEL EXCEL (BCP_CtaAhorros_MN)")
print("="*80)

wb = xlrd.open_workbook('RegistroIngresosEgresos_2026.xls', formatting_info=False)
sheet = wb.sheet_by_name('BCP_CtaAhorros_MN')

excel_data = []
cargos_excel_sum = 0
abonos_excel_sum = 0

for i in range(5, 2039):  # Rango A5:E2039 (datos desde fila 6)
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
        fecha_str = str(fecha_val)
    
    if cargo > 0:
        cargos_excel_sum += cargo
    if abono > 0:
        abonos_excel_sum += abono
    
    excel_data.append({
        'fila': i+1,
        'fecha': fecha_str,
        'concepto': concepto.strip(),
        'cargo': round(cargo, 2),
        'abono': round(abono, 2),
        'saldo': round(saldo, 2)
    })

print(f"✅ Registros leídos del Excel: {len(excel_data)}")
print(f"   Cargos: {sum(1 for r in excel_data if r['cargo'] > 0)} registros, total = S/. {cargos_excel_sum:,.2f}")
print(f"   Abonos: {sum(1 for r in excel_data if r['abono'] > 0)} registros, total = S/. {abonos_excel_sum:,.2f}")
print(f"   Saldo Neto Excel: S/. {abonos_excel_sum - cargos_excel_sum:,.2f}")

# ============================================================
# PASO 2: Consultar Supabase
# ============================================================
print("\n" + "="*80)
print("🗄️  PASO 2: CONSULTANDO TABLA finance_transactions")
print("="*80)

try:
    from supabase import create_client
    supabase = create_client(SUPABASE_URL, SUPABASE_KEY)
    
    # Obtener todas las transacciones
    result = supabase.table('finance_transactions').select('*').execute()
    db_data = result.data
    
    print(f"✅ Registros en finance_transactions: {len(db_data)}")
    
    cargos_db_sum = sum(r['monto'] for r in db_data if r['tipo_transaccion'] == 'Cargo')
    abonos_db_sum = sum(r['monto'] for r in db_data if r['tipo_transaccion'] == 'Abono')
    
    print(f"   Cargos: {sum(1 for r in db_data if r['tipo_transaccion'] == 'Cargo')} registros, total = S/. {cargos_db_sum:,.2f}")
    print(f"   Abonos: {sum(1 for r in db_data if r['tipo_transaccion'] == 'Abono')} registros, total = S/. {abonos_db_sum:,.2f}")
    print(f"   Saldo Neto BD: S/. {abonos_db_sum - cargos_db_sum:,.2f}")
    
    # ============================================================
    # PASO 3: Comparar y mostrar discrepancias
    # ============================================================
    print("\n" + "="*80)
    print("🔍 PASO 3: ANALIZANDO DISCREPANCIAS")
    print("="*80)
    
    diff_cargos = cargos_excel_sum - cargos_db_sum
    diff_abonos = abonos_excel_sum - abonos_db_sum
    
    print(f"\n📊 DIFERENCIAS TOTALES:")
    print(f"   Cargos: Excel S/. {cargos_excel_sum:,.2f} vs BD S/. {cargos_db_sum:,.2f} = Diferencia S/. {diff_cargos:,.2f}")
    print(f"   Abonos: Excel S/. {abonos_excel_sum:,.2f} vs BD S/. {abonos_db_sum:,.2f} = Diferencia S/. {diff_abonos:,.2f}")
    print(f"   Diferencia Neta: S/. {(diff_abonos - diff_cargos):,.2f}")
    
    # Crear mapa de concepto -> monto del Excel
    excel_conceptos = {}
    for row in excel_data:
        key = (row['fecha'], row['concepto'].lower().strip())
        monto = row['cargo'] if row['cargo'] > 0 else row['abono']
        tipo = 'Cargo' if row['cargo'] > 0 else 'Abono'
        excel_conceptos[key] = {
            'monto': monto,
            'tipo': tipo,
            'fila': row['fila'],
            'cargo': row['cargo'],
            'abono': row['abono']
        }
    
    # Crear mapa de la BD
    db_conceptos = {}
    for row in db_data:
        fecha = row['fecha'][:10] if len(row['fecha']) > 10 else row['fecha']
        key = (fecha, row['concepto'].lower().strip())
        db_conceptos[key] = {
            'monto': row['monto'],
            'tipo': row['tipo_transaccion'],
            'id': row['id']
        }
    
    # Encontrar registros en Excel pero NO en BD
    missing_in_db = []
    for key, excel_row in excel_conceptos.items():
        if key not in db_conceptos:
            missing_in_db.append({
                'fecha': key[0],
                'concepto': excel_row,
                'key': key
            })
    
    # Encontrar registros en BD pero NO en Excel
    missing_in_excel = []
    for key, db_row in db_conceptos.items():
        if key not in excel_conceptos:
            missing_in_excel.append({
                'fecha': key[0],
                'db_row': db_row,
                'key': key
            })
    
    # Encontrar montos diferentes
    amount_mismatches = []
    for key in excel_conceptos:
        if key in db_conceptos:
            excel_monto = excel_conceptos[key]['monto']
            db_monto = db_conceptos[key]['monto']
            if abs(excel_monto - db_monto) > 0.01:
                amount_mismatches.append({
                    'key': key,
                    'excel_monto': excel_monto,
                    'db_monto': db_monto,
                    'diff': excel_monto - db_monto,
                    'excel_tipo': excel_conceptos[key]['tipo'],
                    'db_tipo': db_conceptos[key]['tipo']
                })
    
    print(f"\n❌ Registros en Excel pero NO en BD: {len(missing_in_db)}")
    if missing_in_db and len(missing_in_db) <= 20:
        print(f"{'Fila':<6} {'Fecha':<12} {'Concepto':<50} {'Monto':>10}")
        print("-" * 80)
        for item in missing_in_db:
            monto = item['concepto']['cargo'] if item['concepto']['cargo'] > 0 else item['concepto']['abono']
            print(f"{item['concepto']['fila']:<6} {item['fecha']:<12} {item['key'][1]:<50} S/ {monto:>9,.2f}")
    elif missing_in_db:
        print(f"   (Demasiados para mostrar, mostrando primeros 10)")
        for item in missing_in_db[:10]:
            monto = item['concepto']['cargo'] if item['concepto']['cargo'] > 0 else item['concepto']['abono']
            print(f"   - Fila {item['concepto']['fila']}: {item['key'][1]} = S/. {monto:,.2f}")
    
    print(f"\n➕ Registros en BD pero NO en Excel: {len(missing_in_excel)}")
    if missing_in_excel and len(missing_in_excel) <= 20:
        print(f"{'Fecha':<12} {'Concepto':<50} {'Monto':>10} {'Tipo':<10}")
        print("-" * 80)
        for item in missing_in_excel:
            print(f"{item['fecha']:<12} {item['key'][1]:<50} S/ {item['db_row']['monto']:>9,.2f} {item['db_row']['tipo']:<10}")
    
    print(f"\n⚠️  Registros con montos diferentes: {len(amount_mismatches)}")
    if amount_mismatches:
        print(f"{'Fecha':<12} {'Concepto':<40} {'Excel':>10} {'BD':>10} {'Difer':>10}")
        print("-" * 85)
        for mm in amount_mismatches[:20]:
            print(f"{mm['key'][0]:<12} {mm['key'][1]:<40} S/ {mm['excel_monto']:>8,.2f} S/ {mm['db_monto']:>8,.2f} S/ {mm['diff']:>8,.2f}")
    
    # ============================================================
    # PASO 4: Resumen de causas de discrepancia
    # ============================================================
    print("\n" + "="*80)
    print("📝 RESUMEN DE CAUSAS DE DISCREPANCIA")
    print("="*80)
    
    if len(missing_in_db) > 0 or len(missing_in_excel) > 0 or len(amount_mismatches) > 0:
        print("\nLas discrepancias se deben a:")
        if missing_in_db:
            print(f"   1. {len(missing_in_db)} registros del Excel NO fueron importados a la BD")
        if missing_in_excel:
            print(f"   2. {len(missing_in_excel)} registros en la BD NO existen en el Excel (posibles duplicados o importaciones previas)")
        if amount_mismatches:
            print(f"   3. {len(amount_mismatches)} registros tienen montos diferentes entre Excel y BD")
        
        print(f"\n💡 Para ver TODOS los registros que generan diferencias, revisa:")
        print(f"   - Registros faltantes: {len(missing_in_db)} total")
        print(f"   - Registros extra en BD: {len(missing_in_excel)} total")
        print(f"   - Montos diferentes: {len(amount_mismatches)} total")
    else:
        print("\n✅ No se encontraron discrepancias significativas")

except Exception as e:
    print(f"❌ Error al consultar Supabase: {e}")
    print("\n💡 Esto puede ser porque:")
    print("   - La clave anónima no tiene permisos de lectura")
    print("   - Necesitas usar la service role key")
    print("\n📊 Basado solo en el Excel:")
    print(f"   - Total Cargos (Columna C): S/. {cargos_excel_sum:,.2f}")
    print(f"   - Total Abonos (Columna D): S/. {abonos_excel_sum:,.2f}")
    print(f"   - Diferencia Neta: S/. {abonos_excel_sum - cargos_excel_sum:,.2f}")
