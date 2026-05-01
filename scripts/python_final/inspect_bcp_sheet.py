import pandas as pd

try:
    # Read the sheet BCP_CtaAhorros_MN
    # Range A5:E2053 (1-based)
    # Row 5 is index 4
    # Columns A-E is columns 0-4
    df = pd.read_excel('RegistroIngresosEgresos_2026.xls', sheet_name='BCP_CtaAhorros_MN', header=None)
    
    print("Sample data from BCP_CtaAhorros_MN range A5:E15:")
    data_sample = df.iloc[4:15, 0:5]
    print(data_sample.to_string(header=False))
    
    print("\nColumn names/types (inferred):")
    # Usually: A=Date, B=Concept, C=Abonos, D=Cargos, E=Saldo (maybe?)
    # Let's see the actual data to confirm.
except Exception as e:
    print(f"Error: {e}")
