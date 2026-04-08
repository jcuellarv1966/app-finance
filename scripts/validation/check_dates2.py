#!/usr/bin/env python3
"""Verificar formatos de fecha en todo el archivo"""

import pandas as pd

EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'BCP_CtaAhorros_MN'

df = pd.read_excel(EXCEL_FILE, sheet_name=SHEET_NAME, header=None)
rango = df.iloc[4:2039, 0]

print(f"Total filas: {len(rango)}")
print(f"Tipos de dato únicos: {rango.apply(type).unique()}")
print()

# Mostrar algunas fechas de diferentes partes
print("Fechas de diferentes partes del archivo:")
for idx in [5, 100, 500, 1000, 1500, 2000]:
    if idx < len(rango):
        val = rango.iloc[idx-4]
        print(f"  Fila {idx}: '{val}' (tipo: {type(val).__name__})")
