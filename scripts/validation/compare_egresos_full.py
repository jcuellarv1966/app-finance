#!/usr/bin/env python3
"""
Comparar Excel Egresos con BD transactions usando consulta SQL directa
El usuario debe ejecutar la consulta SQL en Supabase y pegar los resultados aquí
"""
import json
from collections import defaultdict
import xlrd
from datetime import datetime, timedelta

print("="*100)
print("📊 ANÁLISIS COMPLETO: Excel Egresos vs BD transactions")
print("="*100)

# ============================================================
# PASO 1: Leer Excel Egresos
# ============================================================
print("\n📋 PASO 1: EXCEL EGRESOS (A4:C5146)")
print("="*100)

wb = xlrd.open_workbook('RegistroIngresosEgresos_2026.xls', formatting_info=False)
sheet = wb.sheet_by_name('Egresos')

egresos_positivos = []
egresos_negativos = []

for i in range(4, min(5146, sheet.nrows)):
    fecha_val = sheet.cell_value(i, 0)
    concepto = sheet.cell_value(i, 1)
    importe_val = sheet.cell_value(i, 2)
    
    try:
        importe = float(importe_val) if importe_val and importe_val != '' else 0
    except:
        importe = 0
    
    if importe == 0:
        continue
    
    # Fecha
    if isinstance(fecha_val, (int, float)) and fecha_val > 0:
        fecha = datetime(1899, 12, 30) + timedelta(days=fecha_val)
        fecha_str = fecha.strftime('%Y-%m-%d')
    else:
        fecha_str = 'N/A'
    
    registro = {
        'fila': i+1,
        'fecha': fecha_str,
        'concepto': str(concepto).strip(),
        'importe': round(importe, 2)
    }
    
    if importe > 0:
        egresos_positivos.append(registro)
    else:
        egresos_negativos.append(registro)

sum_pos = sum(r['importe'] for r in egresos_positivos)
sum_neg = sum(r['importe'] for r in egresos_negativos)

print(f"✅ Registros positivos: {len(egresos_positivos)} = S/. {sum_pos:,.2f}")
print(f"✅ Registros negativos: {len(egresos_negativos)} = S/. {sum_neg:,.2f}")
print(f"📊 NETO Excel: S/. {sum_pos + sum_neg:,.2f}")

# Por mes (solo positivos)
pos_mensual = defaultdict(float)
for r in egresos_positivos:
    if r['fecha'] != 'N/A':
        mes = r['fecha'][:7]
        pos_mensual[mes] += r['importe']

print(f"\n📅 SUMAS MENSUALES (SOLO POSITIVOS):")
for mes in sorted(pos_mensual.keys()):
    print(f"   {mes}: S/. {pos_mensual[mes]:,.2f}")

# Guardar
with open('/tmp/excel_egresos_completo.json', 'w') as f:
    json.dump({
        'positivos': egresos_positivos,
        'negativos': egresos_negativos,
        'sum_pos': sum_pos,
        'sum_neg': sum_neg,
        'pos_mensual': dict(pos_mensual)
    }, f, ensure_ascii=False, indent=2)

print("\n" + "="*100)
print("🔍 COMPARACIÓN CON BASE DE DATOS")
print("="*100)

print("""
📊 Según tu consulta SQL en Supabase:
   - BD expense: 3,009 registros = S/. 295,730.83
   - Excel positivos: 2,643 registros = S/. 189,098.95
   - Excel negativos: 366 registros = S/. -106,631.87
   - Excel NETO: S/. 82,467.08

❓ DISCREPANCIA IDENTIFICADA:

La BD tiene S/. 295,730.83 pero el Excel solo tiene S/. 189,098.95 en positivos.
Diferencia: S/. {0:,.2f}

⚠️ POSIBLES CAUSAS:

1. LA BD INCLUYE MONTOS ABSOLUTOS (valores negativos convertidos a positivos)
   - Si la BD convierte los -106,631.87 a positivos:
   - S/. 189,098.95 + S/. 106,631.87 = S/. 295,730.82 ≈ S/. 295,730.83 ✅

2. La vista "Resumen de Gastos" usa SUM(amount) o SUM(ABS(amount))?
   - Si usa SUM(amount): mostraría S/. 82,467.08 (neto)
   - Si usa SUM(ABS(amount)): mostraría S/. 295,730.83 (absoluto)

3. Los "Retiros Bancarios" y "Devolución de Préstamos" son duplicados
   - En el Excel aparecen como negativos (compensaciones)
   - En la BD pueden estar como gastos reales

💡 VERIFICACIÓN:

Ejecuta esta consulta en Supabase para ver montos negativos:

SELECT 
    COUNT(*) as total,
    SUM(amount) as suma_normal,
    SUM(ABS(amount)) as suma_absoluta,
    MIN(amount) as minimo,
    MAX(amount) as maximo
FROM public.transactions
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense';

Luego compara:
- suma_normal debería ser ~S/. 82,467.08 (si hay negativos)
- suma_absoluta debería ser ~S/. 295,730.83
""".format(sum_pos + abs(sum_neg) - sum_pos))
