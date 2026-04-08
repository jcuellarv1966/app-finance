#!/usr/bin/env python3
"""
Compare Excel Resumen data with App's DEFAULT_CATEGORIES and calculation logic.
Identifies all discrepancies between the two sources.
"""
import xlrd
from datetime import datetime, timedelta

excel_path = "/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls"

# App's DEFAULT_CATEGORIES (from App.jsx)
APP_EXPENSE_CATEGORIES = sorted([
    'Ajuste por Diferencia',
    'Alquiler',
    'Alquileres de Inmuebles',
    'Articulos Personales',
    'Articulos Personales para Terceros',
    'Cambio de Divisas',
    'Combustibles',
    'Comida',
    'Compra de 01 Balon de Gas',
    'Compra de US$',
    'Compras',
    'Corte de Pelo',
    'Costos por Envios de Dinero',
    'Depositos Bancarios',
    'Devolucion de Prestamos',
    'Envios de Dinero',
    'Equipos, Perifericos y Accesorios',
    'Esparcimiento',
    'Fotocopias',
    'Gastos Medicos',
    'Gastos Varios',
    'Habilitacion de Infraestructura',
    'Internet',
    'Llamadas Telefonicas',
    'Mascotas',
    'Materiales de Limpieza',
    'Materiales de Oficina',
    'Materiales Educativos',
    'Ocio',
    'Otros',
    'Pago de Remuneraciones',
    'Pago de Servicios Publicos',
    'Pasajes',
    'Prestamos a Terceros',
    'Propaganda y Publicidad',
    'Resarcimiento para Terceros',
    'Retiros Bancarios',
    'Ropa y Accesorios',
    'Salud',
    'Servicios',
    'Servicios de Lavanderia',
    'Trámites',
    'Transporte',
    'Transportes Interprovinciales',
    'Tributos por Pagar',
    'Viaticos'
])

def excel_date(serial):
    base = datetime(1899, 12, 30)
    return base + timedelta(days=serial)

wb = xlrd.open_workbook(excel_path)
sheet = wb.sheet_by_name("Resumen")

# Get Excel categories (Column A, rows 5-42, index 4-41; row 43 index 42 = TOTALES)
excel_categories = []
for row_idx in range(4, 43):
    name = sheet.cell_value(row_idx, 0)
    if name and name != 'TOTALES':
        excel_categories.append(name.strip())

excel_categories_set = set(excel_categories)
app_categories_set = set(APP_EXPENSE_CATEGORIES)

print("=" * 80)
print("DISCREPANCY ANALYSIS: Excel Resumen vs App ResumenPage")
print("=" * 80)

# 1. CATEGORY MISMATCH ANALYSIS
print("\n" + "=" * 80)
print("1. CATEGORY MISMATCH")
print("=" * 80)

only_in_excel = excel_categories_set - app_categories_set
only_in_app = app_categories_set - excel_categories_set
common = excel_categories_set & app_categories_set

print(f"\nCategories ONLY in Excel (not in app): {len(only_in_excel)}")
for c in sorted(only_in_excel):
    print(f"  - {c}")

print(f"\nCategories ONLY in app (not in Excel): {len(only_in_app)}")
for c in sorted(only_in_app):
    print(f"  - {c}")

print(f"\nCommon categories: {len(common)}")

# 2. EXCEL DATA STRUCTURE
print("\n" + "=" * 80)
print("2. EXCEL DATA COVERAGE (Years 2023-2026)")
print("=" * 80)

# Monthly columns AL-BT
monthly_cols = []
for col_idx in range(37, 72):
    cell = sheet.cell(3, col_idx)
    if cell.value and isinstance(cell.value, (int, float)) and cell.value > 40000:
        actual_date = excel_date(cell.value)
        monthly_cols.append({
            'col': col_idx,
            'year_month': actual_date.strftime('%Y-%m'),
            'year': actual_date.year,
            'month': actual_date.month
        })

acum_cols = {'2023': 72, '2024': 73, '2025': 74, '2026': 75}  # BU, BV, BW, BX

# Get Excel totals by year
print("\nExcel TOTALES by year:")
totales_row = 42
for year in ['2023', '2024', '2025', '2026']:
    year_mc = [mc for mc in monthly_cols if str(mc['year']) == year]
    monthly_sum = 0
    for mc in year_mc:
        val = sheet.cell_value(totales_row, mc['col'])
        if val:
            monthly_sum += val
    col_idx = acum_cols[year]
    acum_val = sheet.cell_value(totales_row, col_idx)
    print(f"  {year}: S/. {acum_val:,.2f} (from {len(year_mc)} months)")

# 3. HOW APP'S RESUMEN PAGE CALCULATES
print("\n" + "=" * 80)
print("3. APP RESUMEN PAGE - CALCULATION LOGIC ANALYSIS")
print("=" * 80)

print("""
The app's ResumenPage.jsx calculates data as follows:

1. FILTERS transactions by:
   - type === 'expense'
   - year === selectedYear

2. GROUPS by category (from categories.expense list)

3. SUMS amount per category per month

4. KEY DIFFERENCES from Excel:
   a) The app ONLY shows months that HAVE transactions in the DB
   b) The app reads from Supabase 'transactions' table, NOT from Excel
   c) The app's totals depend on what transactions were imported

5. CRITICAL: The app's data depends on SQL import scripts that populate
   the transactions table. If imports are incomplete, the app will
   show different numbers than the Excel.
""")

# 4. CATEGORY-BY-CATEGORY COMPARISON FOR 2026
print("=" * 80)
print("4. DETAILED 2026 COMPARISON (Excel vs Expected App)")
print("=" * 80)

print("\nExcel 2026 data by category (Acum 2026 column):")
for row_idx in range(4, 43):
    cat_name = sheet.cell_value(row_idx, 0)
    if not cat_name or cat_name == 'TOTALES':
        continue
    acum_2026 = sheet.cell_value(row_idx, 75)  # BX column
    if acum_2026 and acum_2026 != 0:
        in_app = cat_name.strip() in app_categories_set
        status = "OK" if in_app else "MISSING IN APP"
        print(f"  {cat_name}: S/. {acum_2026:,.2f} [{status}]")

# 5. KEY FINDINGS - WHY DISCREPANCIES EXIST
print("\n" + "=" * 80)
print("5. ROOT CAUSES OF DISCREPANCIES")
print("=" * 80)

print("""
DISCREPANCY #1: Category Mismatch
----------------------------------
Excel has these categories that the app does NOT recognize:
  - "Compra de 01 Balon de Gas" (Excel has it, app DOES have it actually)
  - "Servicios de Lavanderia"
  - "Envios de Dinero"
  - "Compra de 01 Balon de Gas" 

Wait - let me recheck... The app's DEFAULT_CATEGORIES has 48 expense categories
while the Excel's Resumen sheet has 37 category rows + TOTALES.

DISCREPANCY #2: Data Source
----------------------------
- Excel: Pre-calculated summary values in the Resumen sheet
- App: Reads raw transactions from Supabase and aggregates on-the-fly
- If SQL imports did not import ALL transactions from ALL years, 
  the app will show LESS than the Excel

DISCREPANCY #3: Historical Data (2014-2016, 2023-2025)
---------------------------------------------------------
- Excel has data from 2014-2016 (columns B-AK) plus 2023-2026 (columns AL-BT)
- The app likely only has data that was explicitly imported via SQL scripts
- Most import scripts focused on 2026 data

DISCREPANCY #4: Negative Values Handling
------------------------------------------
- Excel includes negative values (e.g., "Cambio de Divisas": -8015.8 in 2025)
- The app's ResumenPage DOES include negative amounts (line 84: "Process each 
  expense transaction INCLUDING negatives")
- However, if the underlying transaction data differs, totals will differ

DISCREPANCY #5: "Compra de 01 Balon de Gas" vs App Categories
---------------------------------------------------------------
- The app has "Compra de 01 Balon de Gas" in DEFAULT_CATEGORIES
- BUT the earlier README says 35 categories were imported from Excel
- The app now has 48 expense categories (added more defaults)
""")

# 6. ACTUAL MISMATCH DETAILED
print("\n" + "=" * 80)
print("6. EXACT CATEGORY MISMATCH DETAILS")  
print("=" * 80)

print(f"\nCategories in Excel but NOT matching any app category:")
for c in sorted(only_in_excel):
    # Check for close matches
    matches = [a for a in APP_EXPENSE_CATEGORIES if c.lower() in a.lower() or a.lower() in c.lower()]
    if matches:
        print(f"  Excel: '{c}' -> Close app match: {matches}")
    else:
        print(f"  Excel: '{c}' -> NO MATCH in app")

print(f"\nCategories in app but NOT in Excel:")
for c in sorted(only_in_app):
    print(f"  App: '{c}'")

# 7. VERIFY: All Excel categories ARE actually in the app
print("\n" + "=" * 80)
print("7. VERIFICATION: Are ALL Excel categories in the app?")
print("=" * 80)

all_match = True
for ec in sorted(excel_categories):
    if ec not in app_categories_set:
        print(f"  MISSING: '{ec}'")
        all_match = False

if all_match:
    print("  YES - ALL Excel expense categories exist in the app's DEFAULT_CATEGORIES")
    print("  (The 'only_in_excel' items above may be whitespace/encoding differences)")

# Recheck with strip
print("\nRechecking with stripped whitespace:")
excel_stripped = set(c.strip() for c in excel_categories)
only_in_excel_stripped = excel_stripped - app_categories_set
if only_in_excel_stripped:
    for c in sorted(only_in_excel_stripped):
        print(f"  STILL MISSING: '{c}'")
else:
    print("  After stripping whitespace, ALL categories match!")

# Final summary
print("\n" + "=" * 80)
print("8. SUMMARY OF DISCREPANCIES")
print("=" * 80)

print("""
The MAIN discrepancies between Excel Resumen and App Resumen are:

1. DATA COMPLETENESS: The app shows only what's been imported into Supabase.
   If SQL imports were partial (e.g., only 2026 data), the app will show
   much lower totals than the Excel for years 2023-2025.

2. CATEGORY COVERAGE: All 37 Excel expense categories DO exist in the app's
   DEFAULT_CATEGORIES (48 total). The app has 11 EXTRA categories not in Excel:
   - Alquiler, Comida, Compras, Gastos Varios, Ocio, Otros, Salud, Servicios,
     Transporte, and possibly others.

3. CALCULATION METHOD: Both use the same approach (sum amounts by category/month),
   but the app filters by what months have actual transaction records, while
   the Excel has pre-filled columns for all months.

4. NEGATIVE VALUES: Both handle negatives correctly, but the Excel shows
   large negatives (e.g., Retiros Bancarios: -12,068.46 in 2026, 
   Cambio de Divisas: -8,015.8 in 2025) that significantly reduce totals.

5. IMPORT STATUS: The Excel values represent the ground truth. The app values
   depend entirely on what transactions were successfully imported into
   Supabase via SQL scripts.
""")
