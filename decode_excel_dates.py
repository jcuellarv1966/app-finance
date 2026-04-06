#!/usr/bin/env python3
import xlrd
import json
from datetime import datetime, timedelta

excel_path = "/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls"

wb = xlrd.open_workbook(excel_path)
sheet = wb.sheet_by_name("Resumen")

# Decode Excel serial dates to actual dates
def excel_date(serial):
    """Convert Excel serial date to actual date"""
    # Excel's epoch is 1900-01-01 (with the 1900 leap year bug)
    base = datetime(1899, 12, 30)
    return base + timedelta(days=serial)

# Row 4 has the column headers as serial dates
print("=== COLUMN HEADERS DECODED ===")
col_info = {}
for col_idx in range(0, 76):
    cell = sheet.cell(3, col_idx)  # Row 4, 0-indexed = 3
    val = cell.value
    col_letter = chr(65+col_idx) if col_idx < 26 else chr(64+col_idx//26)+chr(65+col_idx%26)
    
    if val and isinstance(val, (int, float)) and val > 40000:
        actual_date = excel_date(val)
        col_info[col_letter] = {
            'serial': val,
            'date': actual_date.strftime('%Y-%m'),
            'year': actual_date.year,
            'month': actual_date.month
        }
        print(f"  {col_letter}: serial={val} -> {actual_date.strftime('%B %Y')}")
    elif val and isinstance(val, str):
        col_info[col_letter] = {'label': val}
        print(f"  {col_letter}: {val}")

print(f"\nDate columns span: ", end="")
date_cols = {k:v for k,v in col_info.items() if 'date' in v}
if date_cols:
    dates = sorted(date_cols.values(), key=lambda x: x['date'])
    print(f"{dates[0]['date']} to {dates[-1]['date']}")

# Group columns by year
print("\n=== COLUMNS BY YEAR ===")
years = {}
for letter, info in date_cols.items():
    y = info['year']
    if y not in years:
        years[y] = []
    years[y].append((letter, info['date']))

for y in sorted(years.keys()):
    cols = years[y]
    print(f"  {y}: {len(cols)} months -> {cols[0][0]}({cols[0][1]}) to {cols[-1][0]}({cols[-1][1]})")

# Now let's get the ACTUAL numeric data
# Row 41 is blank, Row 43 is TOTALES
# Let's focus on the actual category rows and TOTALES
print("\n=== CATEGORY DATA WITH ACTUAL VALUES ===")

# Get category names (column A, rows 5-42)
categories = []
for row_idx in range(4, 43):  # Rows 5-43 (0-indexed: 4-42)
    cat_name = sheet.cell_value(row_idx, 0)  # Column A
    if cat_name:
        categories.append((row_idx + 1, cat_name))

print(f"Found {len(categories)} categories/rows")

# The date columns start at AL (col 37) = 45153.0 = 2023-06
# Let's map out the data structure more clearly
print("\n=== STRUCTURE ANALYSIS ===")
print("Columns B-AK (cols 1-36): Some appear to be count columns (value 15 or 29)")
print("Columns AL-BT (cols 37-71): Monthly data values")
print("Columns BU-BX (cols 72-75): Accumulated totals (Acum 2023-2026)")

# Decode columns AL-BT
print("\n=== MONTHLY DATA COLUMNS (AL-BT) ===")
monthly_cols = []
for col_idx in range(37, 72):  # AL=37 to BT=71
    col_letter = chr(65+col_idx) if col_idx < 26 else chr(64+col_idx//26)+chr(65+col_idx%26)
    cell = sheet.cell(3, col_idx)
    if cell.value and isinstance(cell.value, (int, float)) and cell.value > 40000:
        actual_date = excel_date(cell.value)
        monthly_cols.append({
            'col': col_letter,
            'col_idx': col_idx,
            'date': actual_date,
            'year_month': actual_date.strftime('%Y-%m'),
            'year': actual_date.year,
            'month': actual_date.month
        })
        print(f"  {col_letter}: {actual_date.strftime('%B %Y')}")

# Now print TOTALES row (row 43 = index 42)
print("\n=== TOTALES ROW (Row 43) ===")
totales_row = 42  # 0-indexed
for mc in monthly_cols:
    val = sheet.cell_value(totales_row, mc['col_idx'])
    if val and val != 0:
        print(f"  {mc['col']} ({mc['year_month']}): {val:.2f}")

# Accumulated totals
for col_letter in ['BU', 'BV', 'BW', 'BX']:
    col_idx = ord(col_letter) - 65 if len(col_letter) == 1 else (ord(col_letter[0]) - 64) * 26 + (ord(col_letter[1]) - 65)
    val = sheet.cell_value(totales_row, col_idx)
    if val:
        print(f"  {col_letter}: {val:.2f}")

# Save structured data
print("\n=== SAVING STRUCTURED DATA ===")
structured = {
    'categories': [],
    'monthly_columns': monthly_cols,
    'years_available': sorted(years.keys())
}

for row_idx, cat_name in categories:
    cat_data = {'name': cat_name, 'row': row_idx, 'monthly': {}, 'accumulated': {}}
    for mc in monthly_cols:
        val = sheet.cell_value(row_idx - 1, mc['col_idx'])
        if val and val != 0:
            cat_data['monthly'][mc['year_month']] = round(float(val), 2)
    
    # Accumulated columns
    for col_letter, label in [('BU', '2023'), ('BV', '2024'), ('BW', '2025'), ('BX', '2026')]:
        col_idx = ord(col_letter[0]) - 64 * (len(col_letter) > 1) * 26 + (ord(col_letter[-1]) - 65)
        # Simpler calculation
        if len(col_letter) == 1:
            ci = ord(col_letter) - 65
        else:
            ci = (ord(col_letter[0]) - 64) * 26 + (ord(col_letter[1]) - 65)
        val = sheet.cell_value(row_idx - 1, ci)
        if val:
            cat_data['accumulated'][label] = round(float(val), 2)
    
    structured['categories'].append(cat_data)

with open("/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/excel_resumen_structured.json", "w") as f:
    json.dump(structured, f, indent=2, ensure_ascii=False)

print("Saved structured data to excel_resumen_structured.json")

# Print summary totals by year
print("\n=== TOTALS BY YEAR FROM EXCEL ===")
for year in [2023, 2024, 2025, 2026]:
    year_cols = [mc for mc in monthly_cols if mc['year'] == year]
    total = 0
    for mc in year_cols:
        val = sheet.cell_value(totales_row, mc['col_idx'])
        if val:
            total += val
    # Also get from accumulated column
    acum_col = {'2023': 'BU', '2024': 'BV', '2025': 'BW', '2026': 'BX'}[str(year)]
    ci = (ord(acum_col[0]) - 64) * 26 + (ord(acum_col[1]) - 65)
    acum_val = sheet.cell_value(totales_row, ci)
    print(f"  {year}: Sum of monthly = {total:.2f}, Acum column = {acum_val:.2f}")
