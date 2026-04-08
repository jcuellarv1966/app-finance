#!/usr/bin/env python3
"""Script para examinar la estructura del archivo Excel de ingresos/egresos"""

import pandas as pd
import sys

# Ruta del archivo Excel
EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'

try:
    # Leer la hoja específica
    df = pd.read_excel(EXCEL_FILE, sheet_name='BCP_CtaAhorros_MN', header=None)
    
    print(f"✓ Archivo leído exitosamente")
    print(f"  Dimensiones: {df.shape[0]} filas x {df.shape[1]} columnas")
    print(f"  Rango solicitado: A5:E2039 (filas 5-2039, columnas A-E)")
    print()
    
    # Mostrar las primeras filas para entender la estructura
    print("=" * 80)
    print("PRIMERAS 15 FILAS DEL ARCHIVO (para entender estructura):")
    print("=" * 80)
    print(df.head(15).to_string())
    print()
    
    # Mostrar información específica del rango A5:E2039
    # En pandas: filas 4:2039 (0-indexed), columnas 0:5 (A-E)
    rango = df.iloc[4:2039, 0:5]
    print("=" * 80)
    print(f"RANGO A5:E2039 - Primeras 10 filas:")
    print("=" * 80)
    print(rango.head(10).to_string())
    print()
    
    # Ver los tipos de datos
    print("=" * 80)
    print("TIPOS DE DATOS POR COLUMNA:")
    print("=" * 80)
    print(rango.dtypes)
    print()
    
    # Ver estadísticas básicas
    print("=" * 80)
    print("ESTADÍSTICAS BÁSICAS:")
    print("=" * 80)
    print(rango.describe())
    
except Exception as e:
    print(f"✗ Error al leer el archivo: {e}")
    import traceback
    traceback.print_exc()
    sys.exit(1)
