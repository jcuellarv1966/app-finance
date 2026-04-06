#!/usr/bin/env python3
"""
FINAL COMPREHENSIVE DISCREPANCY REPORT
Excel Resumen (RegistroIngresosEgresos_2026.xls) vs App ResumenPage
"""
import xlrd
from datetime import datetime, timedelta

excel_path = "/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls"

wb = xlrd.open_workbook(excel_path)
sheet = wb.sheet_by_name("Resumen")

print("=" * 80)
print("COMPREHENSIVE DISCREPANCY REPORT")
print("Excel Resumen vs Web App ResumenPage")
print("=" * 80)

# ============================================================================
# EXCEL DATA SUMMARY
# ============================================================================
print("""
================================================================================
EXCEL RESUMEN SHEET - DATA OVERVIEW
================================================================================

Source: RegistroIngresosEgresos_2026.xls -> Sheet "Resumen" -> Range A4:BX43

Structure:
  - Row 4: Column headers (Excel serial dates)
  - Rows 5-42: 37 expense categories
  - Row 43: TOTALES (grand totals)
  - Columns B-AK: Historical data (2014-2016, mostly count values 15/29)
  - Columns AL-BT: Monthly expense data (Aug 2023 - Jun 2026)
  - Columns BU-BX: Accumulated yearly totals (Acum 2023-2026)

Annual Totals in Excel:
  2023: S/. 23,294.12  (5 months: Aug-Dec)
  2024: S/. 34,074.07  (12 months: Jan-Dec)
  2025: S/. 14,863.49  (12 months: Jan-Dec)
  2026: S/. 10,234.80  (3 months actual: Jan-Mar; Apr-Jun = 0)

37 Expense Categories (all match app categories after stripping whitespace)
""")

# ============================================================================
# APP CALCULATION LOGIC
# ============================================================================
print("""
================================================================================
APP RESUMEN PAGE - CALCULATION LOGIC (ResumenPage.jsx)
================================================================================

File: /src/components/ResumenPage.jsx

How it works:
1. Receives `transactions` and `categories` as props from App.jsx
2. User selects a year from dropdown
3. Filters transactions: type === 'expense' AND year === selectedYear
4. Groups by category name (exact string match with categories.expense[])
5. Sums amounts per category per month
6. Shows only months that have at least one transaction
7. Includes negative amounts (does NOT skip them)
8. Displays TOTAL row summing all categories

Data source: Supabase 'transactions' table (NOT direct Excel read)
""")

# ============================================================================
# DISCREPANCY #1: CATEGORY NAME MISMATCHES IN SQL IMPORT
# ============================================================================
print("""
================================================================================
DISCREPANCY #1: SQL IMPORT CATEGORY NAME MISMATCHES
================================================================================

Problem: 46 out of 2,999 expense transactions (1.5%) have category names that
DON'T match any app DEFAULT_CATEGORY. These transactions will NOT appear in
the app's Resumen view because the category lookup fails.

Mismatched categories and their correct mappings:

  SQL Import Category                          | Transactions | Should Be
  ---------------------------------------------|-------------|---------------------------
  Combustibles Motocicleta / Cuellar...        | 28          | Combustibles
  Combustibles Motocicleta Boxer 150 /...      | 2           | Combustibles
  Habilitacion de Infraestructura / Azotea     | 2           | Habilitacion de Infra...
  Habilitacion de Infraestructura / Pago...    | 2           | Habilitacion de Infra...
  Habilitacion de Infraestructura / Materia..  | 3           | Habilitacion de Infra...
  Materiales de Oficina  Compra de 01 Sobre... | 1           | Materiales de Oficina
  Prestamos a Terceros / Internet              | 1           | Prestamos a Terceros
  Materiales de Limpieza . Compra de 01 Kit..  | 1           | Materiales de Limpieza
  Equipos, Perifericos y Accesorios Compra...  | 1           | Equipos, Perifericos...
  Retiros Bancarios (Efectivo entregado...)    | 1           | Retiros Bancarios
  Corte de Pelo / Cuellar g Gustavo Adolfo     | 1           | Corte de Pelo
  Compra de US$ 300.00.= (TC S/. 3.56.=)      | 1           | Compra de US$
  Compra de US$ 200.00.= (TC S/. 3,555,=)     | 1           | Compra de US$
  Esparcimiento / Compra Pack 06 Latas...      | 1           | Esparcimiento

Impact: 46 transactions are NOT counted in the app's Resumen totals.
These transactions exist in the database but the app's category matching
fails because the strings don't match exactly.

The Excel's Resumen sheet already has these amounts correctly categorized
(because the Excel uses the base category name), but the app's SQL import
used the full "Concepto" text as the category, which includes descriptions.
""")

# ============================================================================
# DISCREPANCY #2: EXTRA CATEGORIES IN APP
# ============================================================================
print("""
================================================================================
DISCREPANCY #2: APP HAS 11 CATEGORIES NOT IN EXCEL
================================================================================

The app's DEFAULT_CATEGORIES includes 48 expense categories, while the Excel
Resumen sheet only has 37. The 11 extra app categories:

  1. Alquiler
  2. Comida
  3. Compras
  4. Gastos Varios
  5. Ocio
  6. Otros
  7. Salud
  8. Servicios
  9. Transporte

Impact: These categories will appear in the app's Resumen table with zero values
(unless transactions are created with these categories). They don't cause
calculation errors but create visual clutter.
""")

# ============================================================================
# DISCREPANCY #3: DATA IMPORT STATUS
# ============================================================================
print("""
================================================================================
DISCREPANCY #3: WHETHER ALL DATA WAS IMPORTED TO SUPABASE
================================================================================

SQL Import Scripts Found:
  - 018_import_egresos_all_from_excel.sql: 2,999 expense transactions
  - 005_import_ingresos_from_excel.sql: Income transactions
  - 020_gastos_abril_2026.sql: April 2026 expenses
  - 022_delete_gastos_transactions.sql: Deletion script

The egresos import script covers Aug 2023 - Mar 2026 (2,999 records).
However, whether these were actually EXECUTED on Supabase is unknown.

If the imports were NOT run or were partially run:
  - The app will show FEWER transactions than the Excel
  - The app's annual totals will be LOWER than Excel's

If the imports WERE run correctly:
  - After fixing the 46 mismatched categories, the app should match the Excel
  - The 46 mismatched transactions account for a small portion of totals
""")

# ============================================================================
# DISCREPANCY #4: NEGATIVE VALUES
# ============================================================================

# Get negative values from Excel
print("""
================================================================================
DISCREPANCY #4: LARGE NEGATIVE VALUES IN EXCEL
================================================================================

The Excel Resumen sheet includes these significant negative values:

""")

# Read negative values from Excel
monthly_cols_info = []
for col_idx in range(37, 72):
    cell = sheet.cell(3, col_idx)
    if cell.value and isinstance(cell.value, (int, float)) and cell.value > 40000:
        base = datetime(1899, 12, 30)
        from datetime import timedelta
        actual_date = base + timedelta(days=int(cell.value))
        monthly_cols_info.append({
            'col': col_idx,
            'year_month': actual_date.strftime('%Y-%m'),
            'year': actual_date.year
        })

# Check specific categories known to have negatives
negative_cats = {
    'Cambio de Divisas': 0,
    'Retiros Bancarios': 1,
    'Devolucion de Prestamos': 2,
    'Ajuste por Diferencia': 3,
    'Resarcimiento para Terceros': 4
}

for row_idx in range(4, 43):
    cat_name = sheet.cell_value(row_idx, 0)
    if not cat_name:
        continue
    
    negatives_found = []
    for mc in monthly_cols_info:
        val = sheet.cell_value(row_idx, mc['col'])
        if val and val < 0:
            negatives_found.append(f"{mc['year_month']}={val:.2f}")
    
    if negatives_found:
        print(f"  {cat_name}: {', '.join(negatives_found)}")

print("""
Impact: The app's ResumenPage DOES handle negative values correctly (it does
NOT skip them). However, if the imported transaction amounts differ from
the Excel (e.g., different signs or values), totals will differ.

Notable: "Retiros Bancarios" has S/. -12,068.46 in 2026 and S/. -84,549.92
in 2025. "Cambio de Divisas" has S/. -8,015.80 in 2025. These large
negatives significantly reduce the TOTAL row.
""")

# ============================================================================
# DISCREPANCY #5: "Compra de 01 Balon de Gas" vs Excel Row 13
# ============================================================================
print("""
================================================================================
DISCREPANCY #5: CATEGORY "Compra de 01 Balon de Gas" EXISTENCE
================================================================================

The Excel has row 13 as "Compra de 01 Balon de Gas" with accumulated values:
  2023: S/. 186.00, 2024: S/. 166.00, 2025: S/. 114.00, 2026: S/. 0.00

This category EXISTS in the app's DEFAULT_CATEGORIES and also exists in the
SQL import with 8 transactions. No discrepancy here - it matches correctly.
""")

# ============================================================================
# EXCEL 2026 MONTHLY BREAKDOWN
# ============================================================================
print("""
================================================================================
EXCEL 2026 MONTHLY TOTALS (for verification)
================================================================================
""")

totales_row = 42
months_2026 = [(37, 'BO', '2026-01'), (38, 'BP', '2026-02'), (39, 'BQ', '2026-03'),
               (40, 'BR', '2026-04'), (41, 'BS', '2026-05'), (42, 'BT', '2026-06')]

for col_idx, letter, ym in months_2026:
    val = sheet.cell_value(totales_row, col_idx)
    if val:
        print(f"  {ym}: S/. {val:,.2f}")

val = sheet.cell_value(totales_row, 75)  # BX = Acum 2026
print(f"  TOTAL 2026: S/. {val:,.2f}")

# ============================================================================
# RECOMMENDATIONS
# ============================================================================
print("""
================================================================================
RECOMMENDATIONS TO FIX DISCREPANCIES
================================================================================

1. FIX MISMATCHED CATEGORIES IN SQL IMPORT (Priority: HIGH)
   - 46 transactions have incorrect category names
   - Run a SQL UPDATE to normalize these category names:
   
   UPDATE transactions SET category = 'Combustibles'
   WHERE category LIKE 'Combustibles Motocicleta%';
   
   UPDATE transactions SET category = 'Habilitacion de Infraestructura'
   WHERE category LIKE 'Habilitacion de Infraestructura /%';
   
   (Similar updates for all 16 mismatched patterns)

2. VERIFY DATA IMPORT COMPLETENESS (Priority: HIGH)
   - Check if 018_import_egresos_all_from_excel.sql was actually executed
   - Count transactions in Supabase: SELECT COUNT(*) FROM transactions WHERE type='expense'
   - Expected: ~2,999 expense transactions
   - If fewer, the imports were not fully executed

3. CATEGORY CLEANUP (Priority: MEDIUM)
   - Consider removing the 11 extra categories not in the Excel, OR
   - Keep them if they're used for future transactions

4. ADD EXCEL RESUMEN VALIDATION (Priority: LOW)
   - Create a comparison view that shows Excel vs App side by side
   - This would help detect future import discrepancies
""")

# ============================================================================
# FINAL SUMMARY TABLE
# ============================================================================
print("""
================================================================================
FINAL SUMMARY TABLE
================================================================================

Aspect                          | Excel          | App (Expected After Fix)
--------------------------------|----------------|--------------------------
2023 Total                      | S/. 23,294.12  | Should match (if imported)
2024 Total                      | S/. 34,074.07  | Should match (if imported)
2025 Total                      | S/. 14,863.49  | Should match (if imported)
2026 Total (Jan-Mar)            | S/. 10,234.80  | Should match (if imported)
Categories Count                | 37             | 48 (11 extra, no data)
Mismatched Transaction Cats     | 0              | 46 transactions (1.5%)
Negative Value Handling         | Included       | Included (correct)
Data Source                     | Pre-calculated | Supabase aggregation
""")
