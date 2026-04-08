"""
Generar script SQL con el entidad_id real integrado
"""
import xlrd
from datetime import datetime, timedelta

wb = xlrd.open_workbook('RegistroIngresosEgresos_2026.xls', formatting_info=False)
sheet = wb.sheet_by_name('BCP_CtaAhorros_MN')

USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
ENTIDAD_ID = '8194032f-e33a-421f-80a3-484000c7314b'

sql_lines = []
sql_lines.append("-- ============================================")
sql_lines.append("-- Script para importar BCP_CtaAhorros_MN")
sql_lines.append("-- PASO 2: Importar 2,028 transacciones")
sql_lines.append("-- Entidad: BCP Ahorros")
sql_lines.append("-- Generado: 2026-04-08")
sql_lines.append("-- ============================================")
sql_lines.append("")
sql_lines.append("BEGIN;")
sql_lines.append("")

cargos_count = 0
abonos_count = 0
errors = 0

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
        fecha_str = '2023-11-03'
        errors += 1
    
    # Limpiar concepto
    concepto_clean = concepto.strip().replace("'", "''").replace('"', '')
    
    if cargo > 0 and abono == 0:
        tipo_transaccion = 'Cargo'
        monto = cargo
        cargos_count += 1
    elif abono > 0 and cargo == 0:
        tipo_transaccion = 'Abono'
        monto = abono
        abonos_count += 1
    else:
        continue
    
    sql_lines.append(f"INSERT INTO public.finance_transactions (id, user_id, entidad_id, fecha, concepto, tipo_transaccion, monto, saldo_contable, categoria, created_at, updated_at) VALUES (uuid_generate_v4(), '{USER_ID}', '{ENTIDAD_ID}', '{fecha_str}', '{concepto_clean}', '{tipo_transaccion}', {monto:.2f}, {saldo:.2f}, NULL, NOW(), NOW());")

sql_lines.append("")
sql_lines.append("COMMIT;")
sql_lines.append("")
sql_lines.append("-- ============================================")
sql_lines.append("-- VERIFICACIÓN")
sql_lines.append("-- ============================================")
sql_lines.append("")
sql_lines.append("SELECT")
sql_lines.append("    tipo_transaccion,")
sql_lines.append("    COUNT(*) as cantidad,")
sql_lines.append("    SUM(monto) as total")
sql_lines.append("FROM public.finance_transactions")
sql_lines.append(f"WHERE user_id = '{USER_ID}'")
sql_lines.append("GROUP BY tipo_transaccion")
sql_lines.append("ORDER BY tipo_transaccion;")

output_path = '/tmp/import_bcp_paso2.sql'
with open(output_path, 'w') as f:
    f.write('\n'.join(sql_lines))

print(f"✅ Script generado: {output_path}")
print(f"📊 Total registros: {cargos_count + abonos_count}")
print(f"   Cargos: {cargos_count}")
print(f"   Abonos: {abonos_count}")
print(f"   Entidad ID: {ENTIDAD_ID}")
