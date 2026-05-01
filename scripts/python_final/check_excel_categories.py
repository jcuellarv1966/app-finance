import pandas as pd

try:
    # Use xlrd for .xls files
    df = pd.read_excel('RegistroIngresosEgresos_2026.xls', sheet_name='Consolidado', usecols="A", skiprows=2, nrows=6, header=None)
    categories = df[0].tolist()
    print("Categories found in Consolidado A4:A9:")
    for cat in categories:
        print(f"- {cat}")
except Exception as e:
    print(f"Error: {e}")
