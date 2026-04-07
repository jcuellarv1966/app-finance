import pandas as pd
import sys

try:
    file_path = "RegistroIngresosEgresos_2026.xls"
    # Load the sheet 'Consolidado'
    df = pd.read_excel(file_path, sheet_name='Consolidado', usecols="A", skiprows=2, nrows=6, header=None)
    categories = df[0].tolist()
    
    print("CATEGORIES FROM EXCEL (A4:A9):")
    for i, cat in enumerate(categories):
        print(f"{i+4}: {cat}")
        
except Exception as e:
    print(f"Error reading excel: {e}")
    sys.exit(1)
