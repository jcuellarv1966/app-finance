#!/usr/bin/env python3
"""Verificar formato de fechas en el Excel"""

import pandas as pd

EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'BCP_CtaAhorros_MN'

df = pd.read_excel(EXCEL_FILE, sheet_name=SHEET_NAME, header=None)
rango = df.iloc[4:15, 0:5]
rango.columns = ['fecha (A)', 'concepto (B)', 'col_C', 'col_D', 'saldos (E)']

print("PRIMERAS 10 FILAS DEL RANGO A5:E15:")
print("=" * 100)
print(rango.to_string())
print()
print(f"Tipo de dato en columna fecha: {rango['fecha (A)'].dtype}")
print()
print("Valores de ejemplo:")
for i, row in rango.head(10).iterrows():
    print(f"  Fila {i+1}: fecha='{row['fecha (A)']}' | concepto='{str(row['concepto (B)'])[:40]}' | C={row['col_C']} | D={row['col_D']}")
