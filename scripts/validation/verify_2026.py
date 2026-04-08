#!/usr/bin/env python3
"""Quick verification of 2026 columns and totals"""
import xlrd
from datetime import datetime, timedelta

excel_path = "/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls"
wb = xlrd.open_workbook(excel_path)
sheet = wb.sheet_by_name("Resumen")

print("=== 2026 COLUMNS IN EXCEL ===")
# Columns AL-BT (indices 37-71)
for col_idx in range(37, 72):
    cell = sheet.cell(3, col_idx)
    if cell.value and isinstance(cell.value, (int, float)) and cell.value > 40000:
        base = datetime(1899, 12, 30)
        actual_date = base + timedelta(days=int(cell.value))
        letter = chr(64+col_idx//26)+chr(65+col_idx%26)
        totales_val = sheet.cell_value(42, col_idx)  # Row 43 = TOTALES
        if actual_date.year == 2026:
            print(f"  {letter}: {actual_date.strftime('%B %Y')} -> TOTALES: {totales_val}")

# Acum 2026
print(f"\n  BX (Acum 2026): {sheet.cell_value(42, 75)}")

print("\n=== 2026 DATA BY CATEGORY ===")
for row_idx in range(4, 43):
    cat_name = sheet.cell_value(row_idx, 0)
    if not cat_name or cat_name == 'TOTALES':
        continue
    
    # Get 2026 monthly values (cols 65-70 = BO-BT)
    vals_2026 = []
    for col_idx in range(65, 71):  # BO to BT
        cell = sheet.cell(3, col_idx)
        if cell.value and isinstance(cell.value, (int, float)) and cell.value > 40000:
            base = datetime(1899, 12, 30)
            actual_date = base + timedelta(days=int(cell.value))
            if actual_date.year == 2026:
                val = sheet.cell_value(row_idx, col_idx)
                if val and val != 0:
                    vals_2026.append(f"{actual_date.strftime('%b')}: {val:.2f}")
    
    acum = sheet.cell_value(row_idx, 75)  # BX
    if vals_2026 or (acum and acum != 0):
        print(f"  {cat_name}: {', '.join(vals_2026)} | Acum: {acum:.2f}")
