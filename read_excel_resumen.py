#!/usr/bin/env python3
import xlrd
import json

excel_path = "/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls"

wb = xlrd.open_workbook(excel_path)
print("Sheet names:", wb.sheet_names())
print()

sheet = wb.sheet_by_name("Resumen")
print(f"Sheet 'Resumen': nrows={sheet.nrows}, ncols={sheet.ncols}")
print()

# Read range A4:BX43
# A=0, BX=75 (0-indexed columns)
# Row 4 = index 3, Row 43 = index 42
start_row = 3  # A4 (0-indexed)
end_row = 43   # Row 43 (0-indexed: 42, but we'll go to 43 exclusive)
start_col = 0  # A
end_col = 76   # BX = 75 (0-indexed), so 76 exclusive

# Print column headers (row 4 = index 3)
print("=== COLUMN HEADERS (Row 4) ===")
headers = []
for col in range(start_col, end_col):
    val = sheet.cell_value(start_row, col)
    headers.append(val)
    if val:
        print(f"  Col {col} ({chr(65+col) if col < 26 else chr(64+col//26)+chr(65+col%26)}): {val}")

print(f"\nTotal columns with headers: {sum(1 for h in headers if h)}")
print()

# Print all data rows (rows 5-43, indices 4-42)
print("=== ALL DATA (Rows 5-43) ===")
data_rows = []
for row_idx in range(start_row + 1, min(end_row, sheet.nrows)):
    row_data = {}
    row_num = row_idx + 1  # 1-based
    for col_idx in range(start_col, min(end_col, sheet.ncols)):
        col_letter = chr(65+col_idx) if col_idx < 26 else chr(64+col_idx//26)+chr(65+col_idx%26)
        cell = sheet.cell(row_idx, col_idx)
        val = cell.value
        if val or val == 0:
            row_data[col_letter] = val
    
    if row_data:
        data_rows.append(row_data)
        # Print first few columns for identification + any non-empty values
        col_a = row_data.get('A', '')
        col_b = row_data.get('B', '')
        non_empty = {k:v for k,v in row_data.items() if k not in ('A','B') and v}
        print(f"Row {row_num}: A={col_a}, B={col_b}, Data cols: {len(non_empty)}")

print(f"\nTotal data rows: {len(data_rows)}")
print()

# Now let's understand the structure more - print first few rows in detail
print("=== DETAILED VIEW - First 10 rows ===")
for row_idx in range(start_row, min(start_row + 10, sheet.nrows)):
    row_num = row_idx + 1
    vals = []
    for col_idx in range(start_col, min(end_col, sheet.ncols)):
        cell = sheet.cell(row_idx, col_idx)
        if cell.value or cell.value == 0:
            col_letter = chr(65+col_idx) if col_idx < 26 else chr(64+col_idx//26)+chr(65+col_idx%26)
            vals.append(f"{col_letter}={cell.value}")
    print(f"Row {row_num}: {', '.join(vals[:20])}{'...' if len(vals) > 20 else ''}")

# Save all data as JSON for further analysis
print("\n=== SAVING DATA ===")
# Convert to serializable
def clean_val(v):
    if isinstance(v, float) and v == int(v):
        return int(v)
    return v

all_data = []
for row_idx in range(start_row, min(end_row, sheet.nrows)):
    row_dict = {}
    row_num = row_idx + 1
    for col_idx in range(start_col, min(end_col, sheet.ncols)):
        col_letter = chr(65+col_idx) if col_idx < 26 else chr(64+col_idx//26)+chr(65+col_idx%26)
        cell = sheet.cell(row_idx, col_idx)
        row_dict[col_letter] = clean_val(cell.value) if cell.value else ""
    all_data.append(row_dict)

with open("/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/excel_resumen_data.json", "w") as f:
    json.dump(all_data, f, indent=2, ensure_ascii=False)

print("Data saved to excel_resumen_data.json")

# Let's also identify the structure - which columns correspond to which months/years
print("\n=== COLUMN STRUCTURE ANALYSIS ===")
for col_idx in range(start_col, min(end_col, sheet.ncols)):
    col_letter = chr(65+col_idx) if col_idx < 26 else chr(64+col_idx//26)+chr(65+col_idx%26)
    # Check first few rows to understand what this column represents
    vals = []
    for row_idx in range(start_row, min(start_row + 5, sheet.nrows)):
        v = sheet.cell_value(row_idx, col_idx)
        if v or v == 0:
            vals.append(f"R{row_idx+1}={v}")
    if vals:
        print(f"  {col_letter}: {', '.join(vals)}")
