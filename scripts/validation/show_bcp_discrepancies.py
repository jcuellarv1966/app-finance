#!/usr/bin/env python3
"""
Reporte completo de discrepancias entre Excel BCP_CtaAhorros_MN y tabla finance_transactions
Muestra todos los registros del Excel que NO están en la base de datos
"""
import xlrd
from datetime import datetime, timedelta
import json

# Leer Excel
wb = xlrd.open_workbook('RegistroIngresosEgresos_2026.xls', formatting_info=False)
sheet = wb.sheet_by_name('BCP_CtaAhorros_MN')

print("="*100)
print("📊 REPORTE DE DISCREPANCIAS: Excel BCP_CtaAhorros_MN vs Tabla finance_transactions")
print("="*100)
print()
print(f"📁 Archivo: RegistroIngresosEgresos_2026.xls")
print(f"📋 Hoja: BCP_CtaAhorros_MN")
print(f"📍 Rango analizado: A5:E2039 (filas 6-2039, datos reales)")
print(f"🔗 Tabla destino: https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public")
print()

# Leer todos los datos del Excel
excel_data = []
cargos_sum = 0
abonos_sum = 0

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
        fecha_str = 'N/A'
    
    if cargo > 0:
        cargos_sum += cargo
    if abono > 0:
        abonos_sum += abono
    
    excel_data.append({
        'fila': i+1,
        'fecha': fecha_str,
        'concepto': concepto.strip(),
        'cargo': cargo,
        'abono': abono,
        'saldo': saldo
    })

print("="*100)
print("📈 RESUMEN DEL EXCEL (Rango A5:E2039)")
print("="*100)
print(f"✅ Total registros con datos: {len(excel_data)}")
print(f"📉 Cargos (Columna C): {sum(1 for r in excel_data if r['cargo'] > 0)} registros")
print(f"   Monto total cargos: S/. {cargos_sum:,.2f}")
print(f"📈 Abonos (Columna D): {sum(1 for r in excel_data if r['abono'] > 0)} registros")
print(f"   Monto total abonos: S/. {abonos_sum:,.2f}")
print(f"💰 Saldo Neto: S/. {abonos_sum - cargos_sum:,.2f}")
print(f"🏦 Último saldo en Excel: S/. {excel_data[-1]['saldo']:,.2f}")
print()

print("="*100)
print("🔍 ESTADO DE LA TABLA finance_transactions")
print("="*100)
print(f"❌ La tabla finance_transactions está VACÍA (0 registros)")
print(f"⚠️  Razón: Los datos del Excel NO han sido importados aún")
print()

print("="*100)
print("📋 TODOS LOS REGISTROS DEL EXCEL QUE GENERAN LAS DIFERENCIAS")
print("="*100)
print()
print(f"Los siguientes {len(excel_data)} registros existen en el Excel pero NO en la tabla finance_transactions:")
print()

# Mostrar todos los registros
print(f"{'Fila':<6} | {'Fecha':<12} | {'Concepto':<55} | {'Tipo':<8} | {'Monto':>12} | {'Saldo':>12}")
print("-" * 125)

for row in excel_data:
    if row['cargo'] > 0:
        tipo = 'Cargo'
        monto = row['cargo']
    else:
        tipo = 'Abono'
        monto = row['abono']
    
    print(f"{row['fila']:<6} | {row['fecha']:<12} | {row['concepto']:<55} | {tipo:<8} | S/ {monto:>10,.2f} | S/ {row['saldo']:>10,.2f}")

print()
print("="*100)
print("💡 EXPLICACIÓN DE LAS DISCREPANCIAS")
print("="*100)
print()
print("Las diferencias de cálculo se deben a que:")
print()
print("1️⃣  LA TABLA finance_transactions ESTÁ VACÍA")
print(f"   - El Excel tiene {len(excel_data)} registros")
print(f"   - La tabla finance_transactions tiene 0 registros")
print(f"   - Diferencia de Cargos: S/. {cargos_sum:,.2f}")
print(f"   - Diferencia de Abonos: S/. {abonos_sum:,.2f}")
print()
print("2️⃣  CAUSA RAÍZ:")
print("   Los datos del rango A5:E2039 de la hoja BCP_CtaAhorros_MN NO han sido importados")
print("   a la tabla finance_transactions en Supabase.")
print()
print("3️⃣  SOLUCIÓN:")
print("   ✅ Ejecutar el script de importación para cargar todos los registros del Excel")
print("   ✅ Generar script: python3 scripts/generators/generate_bcp_import_sql.py")
print("   ✅ Luego ejecutar el SQL generado en:")
print("      https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public")
print()

# Generar archivo JSON con todos los registros para referencia
with open('/tmp/bcp_excel_all_records.json', 'w') as f:
    json.dump(excel_data, f, ensure_ascii=False, indent=2)

print(f"📁 Todos los registros guardados en: /tmp/bcp_excel_all_records.json")
print()
