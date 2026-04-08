#!/usr/bin/env python3
import xlrd
import json
from datetime import datetime, timedelta

excel_path = "/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls"

wb = xlrd.open_workbook(excel_path)
sheet = wb.sheet_by_name("Resumen")

def excel_date(serial):
    base = datetime(1899, 12, 30)
    return base + timedelta(days=serial)

# Monthly data columns AL-BT (indices 37-71)
monthly_cols = []
for col_idx in range(37, 72):
    cell = sheet.cell(3, col_idx)
    if cell.value and isinstance(cell.value, (int, float)) and cell.value > 40000:
        actual_date = excel_date(cell.value)
        monthly_cols.append({
            'col': col_idx,
            'letter': chr(64+col_idx//26)+chr(65+col_idx%26),
            'year_month': actual_date.strftime('%Y-%m'),
            'year': actual_date.year,
            'month': actual_date.month
        })

# Accumulated column indices
acum_cols = {
    '2023': 72,  # BU
    '2024': 73,  # BV
    '2025': 74,  # BW
    '2026': 75   # BX
}

# Get all category rows (rows 5-42, indices 4-41; row 43 index 42 is TOTALES)
categories_data = []
for row_idx in range(4, 43):  # 4 to 42 inclusive
    cat_name = sheet.cell_value(row_idx, 0)
    if not cat_name:
        continue
    
    cat_data = {
        'name': cat_name,
        'monthly': {},
        'accumulated': {}
    }
    
    for mc in monthly_cols:
        val = sheet.cell_value(row_idx, mc['col'])
        if val and val != 0:
            cat_data['monthly'][mc['year_month']] = round(float(val), 2)
    
    for year, col_idx in acum_cols.items():
        val = sheet.cell_value(row_idx, col_idx)
        if val and val != 0:
            cat_data['accumulated'][year] = round(float(val), 2)
    
    categories_data.append(cat_data)

# Save
with open("/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/excel_resumen_structured.json", "w") as f:
    json.dump({'categories': categories_data, 'monthly_columns': monthly_cols}, f, indent=2, ensure_ascii=False)

print("=== ALL CATEGORIES WITH ACCUMULATED VALUES ===")
for cat in categories_data:
    acum = cat['accumulated']
    if acum:
        print(f"\n{cat['name']}:")
        for year in ['2023', '2024', '2025', '2026']:
            if year in acum:
                print(f"  Acum {year}: {acum[year]}")

# Print TOTALES row details
print("\n=== TOTALES ROW - FULL DETAIL ===")
totales_row = 42
cat_name = sheet.cell_value(totales_row, 0)
print(f"Row 43: {cat_name}")

for mc in monthly_cols:
    val = sheet.cell_value(totales_row, mc['col'])
    if val and val != 0:
        print(f"  {mc['letter']} ({mc['year_month']}): {round(float(val), 2)}")

for year, col_idx in acum_cols.items():
    val = sheet.cell_value(totales_row, col_idx)
    if val:
        print(f"  Acum {year}: {round(float(val), 2)}")

# Verify: sum of monthly should equal accumulated
print("\n=== VERIFICATION: Monthly Sum vs Acum Column ===")
for year in ['2023', '2024', '2025', '2026']:
    year_mc = [mc for mc in monthly_cols if str(mc['year']) == year]
    monthly_sum = 0
    for mc in year_mc:
        val = sheet.cell_value(totales_row, mc['col'])
        if val:
            monthly_sum += val
    
    col_idx = acum_cols[year]
    acum_val = sheet.cell_value(totales_row, col_idx)
    
    match = abs(monthly_sum - acum_val) < 0.02
    print(f"  {year}: Monthly sum = {monthly_sum:.2f}, Acum = {acum_val:.2f}, Match = {match}")

# Print category count and list
print(f"\n=== CATEGORIES ({len(categories_data)}) ===")
for i, cat in enumerate(categories_data):
    has_2026 = '2026' in cat.get('accumulated', {})
    print(f"  {i+1}. {cat['name']} {'(has 2026 acum)' if has_2026 else ''}")
