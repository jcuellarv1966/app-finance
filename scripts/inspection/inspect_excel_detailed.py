import pandas as pd
import sys

try:
    file_path = "RegistroIngresosEgresos_2026.xls"
    # Load the sheet 'Consolidado'
    df = pd.read_excel(file_path, sheet_name='Consolidado', usecols="A:B", header=None)
    
    print("DETAILED ROWS 1-15 OF 'Consolidado':")
    for i, row in df.head(15).iterrows():
        print(f"Row {i+1}: A={row[0]}, B={row[1]}")
        
except Exception as e:
    print(f"Error reading excel: {e}")
    sys.exit(1)
