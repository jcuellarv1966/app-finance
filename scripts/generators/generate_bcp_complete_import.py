"""
Generar script SQL completo para importar BCP_CtaAhorros_MN
Salida: /tmp/import_bcp_complete.sql
"""
import xlrd
from datetime import datetime, timedelta

wb = xlrd.open_workbook('RegistroIngresosEgresos_2026.xls', formatting_info=False)
sheet = wb.sheet_by_name('BCP_CtaAhorros_MN')

USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'

sql_lines = []
sql_lines.append("-- ============================================")
sql_lines.append("-- Script SQL para importar BCP_CtaAhorros_MN")
sql_lines.append("-- Generado automáticamente")
sql_lines.append("-- Rango: A5:E2039 (filas 6-2039)")
sql_lines.append("-- Total registros: ~2,028")
sql_lines.append("-- ============================================")
sql_lines.append("")
sql_lines.append("-- PASO 1: Verificar si existe entidad financiera BCP")
sql_lines.append(f"-- Ejecuta primero esta consulta para obtener el entidad_id:")
sql_lines.append(f"-- SELECT id, entidad, tipo_cuenta FROM public.entidades_financieras WHERE user_id = '{USER_ID}';")
sql_lines.append("")
sql_lines.append("-- PASO 2: Si NO existe, créala primero:")
sql_lines.append("""
-- INSERT INTO public.entidades_financieras (id, user_id, entidad, tipo_cuenta, numero_cuenta, monto_inicial, tipo_moneda, fecha_apertura)
-- VALUES (
--   uuid_generate_v4(),
--   'ad25f1b8-2247-45b4-9b12-e6991fb71899',
--   'BCP',
--   'Ahorros',
--   '002-1234567890',
--   0,
--   'PEN',
--   '2023-11-03'
-- );
""")
sql_lines.append("")
sql_lines.append("-- PASO 3: Reemplaza ENTIDAD_ID_AQUI con el ID real obtenido arriba")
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
    
    # Limpiar concepto para SQL
    concepto_clean = concepto.strip().replace("'", "''").replace('"', '')
    
    # Determinar tipo de transacción y monto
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
    
    # Generar INSERT
    sql_lines.append(f"INSERT INTO public.finance_transactions (id, user_id, entidad_id, fecha, concepto, tipo_transaccion, monto, saldo_contable, categoria, created_at, updated_at) VALUES (")
    sql_lines.append(f"  uuid_generate_v4(),")
    sql_lines.append(f"  '{USER_ID}',")
    sql_lines.append(f"  (SELECT id FROM public.entidades_financieras WHERE user_id = '{USER_ID}' LIMIT 1),")
    sql_lines.append(f"  '{fecha_str}',")
    sql_lines.append(f"  '{concepto_clean}',")
    sql_lines.append(f"  '{tipo_transaccion}',")
    sql_lines.append(f"  {monto:.2f},")
    sql_lines.append(f"  {saldo:.2f},")
    sql_lines.append(f"  NULL,")
    sql_lines.append(f"  NOW(),")
    sql_lines.append(f"  NOW()")
    sql_lines.append(f");")
    sql_lines.append("")

sql_lines.append("COMMIT;")
sql_lines.append("")
sql_lines.append("-- ============================================")
sql_lines.append("-- RESUMEN DE IMPORTACIÓN")
sql_lines.append(f"-- Total registros: {cargos_count + abonos_count}")
sql_lines.append(f"-- Cargos: {cargos_count}")
sql_lines.append(f"-- Abonos: {abonos_count}")
sql_lines.append(f"-- Errores de fecha: {errors}")
sql_lines.append("-- ============================================")
sql_lines.append("")
sql_lines.append("-- ============================================")
sql_lines.append("-- VERIFICACIÓN POST-IMPORTACIÓN")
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
sql_lines.append("")

# Guardar archivo
output_path = '/tmp/import_bcp_complete.sql'
with open(output_path, 'w') as f:
    f.write('\n'.join(sql_lines))

print(f"✅ Script SQL generado: {output_path}")
print(f"📊 Resumen:")
print(f"   Total registros: {cargos_count + abonos_count}")
print(f"   Cargos: {cargos_count}")
print(f"   Abonos: {abonos_count}")
print(f"   Errores de fecha: {errors}")
print()
print("📝 INSTRUCCIONES:")
print("1. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public")
print("2. Copia y pega el contenido de /tmp/import_bcp_complete.sql")
print("3. Ejecuta el script completo")
print()
print("⚠️  IMPORTANTE: El script usa una subconsulta para obtener el entidad_id automáticamente.")
print("   Si no tienes una entidad financiera, créala primero (ver comentarios en el script).")
