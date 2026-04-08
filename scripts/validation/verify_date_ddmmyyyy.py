#!/usr/bin/env python3
"""Verificar formato de fecha en columna A"""

import pandas as pd

EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'BCP_CtaAhorros_MN'

df = pd.read_excel(EXCEL_FILE, sheet_name=SHEET_NAME, header=None)

print("Verificando formato de fechas en Columna A (rango A5:A15):")
print("=" * 80)

for idx in range(4, 15):
    val = df.iloc[idx, 0]
    print(f"  Fila {idx+1}: {val} (tipo: {type(val).__name__})")

print("\n" + "=" * 80)
print("Verificando Columna C (Abonos) y Columna D (Cargos):")
print("=" * 80)

for idx in range(4, 15):
    fecha = df.iloc[idx, 0]
    concepto = str(df.iloc[idx, 1])[:40]
    col_c = df.iloc[idx, 2]  # Abonos
    col_d = df.iloc[idx, 3]  # Cargos
    print(f"  Fila {idx+1}: fecha={fecha} | concepto='{concepto}' | C(Abono)={col_c} | D(Cargo)={col_d}")
