"""
Generar script SQL para importar datos del rango A5:E2039 de BCP_CtaAhorros_MN
a la tabla finance_transactions
"""
import xlrd
from datetime import datetime, timedelta

# Leer Excel
wb = xlrd.open_workbook('RegistroIngresosEgresos_2026.xls', formatting_info=False)
sheet = wb.sheet_by_name('BCP_CtaAhorros_MN')

# NOTA: Necesitas el UUID de tu usuario y el ID de la entidad financiera
# Reemplaza estos valores con los reales
USER_ID = "ad25f1b8-2247-45b4-9b12-e6991fb71899"
ENTIDAD_ID = "TU_ENTIDAD_ID_AQUI"  # Debes obtenerlo de la tabla entidades_financieras

print("-- ============================================")
print("-- Script SQL para importar BCP_CtaAhorros_MN")
print("-- Rango: A5:E2039 (filas 6-2039)")
print("-- ============================================")
print()
print(f"-- IMPORTANTE:")
print(f"-- 1. Reemplaza '{ENTIDAD_ID}' con el ID real de tu entidad financiera")
print(f"-- 2. Ejecuta este script en Supabase SQL Editor")
print(f"-- 3. URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public")
print()
print("BEGIN;")
print()

cargos_count = 0
abonos_count = 0
errors = 0

for i in range(5, 2039):  # Filas 6 a 2039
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
        fecha_str = '2023-10-01'  # Fecha por defecto
        errors += 1
    
    # Limpiar concepto para SQL
    concepto_clean = concepto.strip().replace("'", "''")
    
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
        continue  # Saltar filas sin monto
    
    # Generar INSERT
    print(f"INSERT INTO public.finance_transactions (id, user_id, entidad_id, fecha, concepto, tipo_transaccion, monto, saldo_contable, categoria, created_at, updated_at) VALUES (")
    print(f"  uuid_generate_v4(),")
    print(f"  '{USER_ID}',")
    print(f"  '{ENTIDAD_ID}',")
    print(f"  '{fecha_str}',")
    print(f"  '{concepto_clean}',")
    print(f"  '{tipo_transaccion}',")
    print(f"  {monto:.2f},")
    print(f"  {saldo:.2f},")
    print(f"  NULL,")
    print(f"  NOW(),")
    print(f"  NOW()")
    print(f");")
    print()

print()
print("COMMIT;")
print()
print("-- ============================================")
print("-- RESUMEN:")
print(f"-- Total registros: {cargos_count + abonos_count}")
print(f"-- Cargos: {cargos_count}")
print(f"-- Abonos: {abonos_count}")
print(f"-- Errores de fecha: {errors}")
print("-- ============================================")
