import pandas as pd

try:
    # Read the first column without header to see exactly what's in A4:A9
    # A4 is index 3 (0-indexed)
    df = pd.read_excel('RegistroIngresosEgresos_2026.xls', sheet_name='Consolidado', usecols="A", header=None)
    # Print lines 3 to 10 to be sure
    print("Content of column A from row 3 to 12 (0-indexed):")
    for i in range(2, 12):
        print(f"Row {i+1}: {df.iloc[i, 0]}")
except Exception as e:
    print(f"Error: {e}")
