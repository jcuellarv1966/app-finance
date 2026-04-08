#!/usr/bin/env python3
"""Verificar formato exacto de fechas en el Excel"""

import pandas as pd
from datetime import datetime

EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'BCP_CtaAhorros_MN'

df = pd.read_excel(EXCEL_FILE, sheet_name=SHEET_NAME, header=None)

print("Verificando formato de fechas en Columna A:")
print("=" * 80)

# Mostrar primeras fechas
for idx in range(4, 15):
    val = df.iloc[idx, 0]
    print(f"  Fila {idx+1}: {val} (tipo: {type(val).__name__})")

# Ver si hay fechas en formato mm/dd/yy como strings
print("\nBuscando fechas como texto (formato mm/dd/yy):")
count_text_dates = 0
for idx in range(4, min(50, len(df))):
    val = df.iloc[idx, 0]
    if isinstance(val, str) and '/' in val:
        print(f"  Fila {idx+1}: '{val}'")
        count_text_dates += 1

if count_text_dates == 0:
    print("  No se encontraron fechas en formato texto mm/dd/yy")
    print("  Las fechas están en formato datetime de pandas")
