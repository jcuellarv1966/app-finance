import pandas as pd
import sys

try:
    file_path = "RegistroIngresosEgresos_2026.xls"
    # Load the sheet 'Consolidado'
    df = pd.read_excel(file_path, sheet_name='Consolidado', usecols="A", header=None)
    
    print("FIRST 15 ROWS OF COLUMN A IN 'Consolidado':")
    for i, val in enumerate(df[0].head(15)):
        print(f"Row {i+1} (A{i+1}): {val}")
        
except Exception as e:
    print(f"Error reading excel: {e}")
    sys.exit(1)
