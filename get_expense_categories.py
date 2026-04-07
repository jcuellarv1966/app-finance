import pandas as pd
import sys

try:
    file_path = "RegistroIngresosEgresos_2026.xls"
    # Load the sheet 'Resumen'
    # The user said range A4 to A41.
    # skiprows=3 (skips 0, 1, 2) effectively starts at Row 4.
    # nrows=38 (41 - 4 + 1 = 38)
    df = pd.read_excel(file_path, sheet_name='Resumen', usecols="A", skiprows=3, nrows=38, header=None)
    categories = df[0].dropna().tolist()
    
    print("EXPENSE CATEGORIES FROM EXCEL (Resumen A4:A41):")
    for i, cat in enumerate(categories):
        print(f"{i+4}: {cat}")
        
except Exception as e:
    print(f"Error reading excel: {e}")
    sys.exit(1)
