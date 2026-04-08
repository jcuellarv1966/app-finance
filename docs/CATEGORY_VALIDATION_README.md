# Income Category Validation Tool

This tool automatically validates and maps income transaction categories to the valid categories defined in the Excel file (RegistroIngresosEgresos_2026.xls, Consolidado sheet, range A4:A9).

## Valid Income Categories

The following are the only valid income categories:

1. **Ingresos por Remuneraciones / Intereses Devengados**
2. **Alquileres de Locales**
3. **TEC DATA - Ingresos x Matriculas y Pensiones**
4. **Prestamos de Terceros**
5. **Aportes de Terceros**

## Automatic Category Mappings

The script includes a comprehensive mapping dictionary that automatically converts common category names to their valid equivalents:

### Examples:
- "Sueldo" → "Ingresos por Remuneraciones / Intereses Devengados"
- "Salario" → "Ingresos por Remuneraciones / Intereses Devengados"
- "Alquiler" → "Alquileres de Locales"
- "Renta" → "Alquileres de Locales"
- "Matricula" → "TEC DATA - Ingresos x Matriculas y Pensiones"
- "Prestamos" → "Prestamos de Terceros"
- "Aportes" → "Aportes de Terceros"

... and many more (see `validate_income_categories.py` for the complete list)

## Usage

### Dry Run (Preview Changes)
See what would be updated without making any changes:

```bash
python3 validate_income_categories.py --dry-run
```

This will check all income transactions from April 2026 onwards and show you the proposed mappings.

### Check All Transactions
Process all income transactions regardless of date:

```bash
python3 validate_income_categories.py --dry-run --all
```

### Apply Updates
Actually update the database with the mapped categories:

```bash
python3 validate_income_categories.py
```

### Custom Date Range
Process transactions from a specific date:

```bash
python3 validate_income_categories.py --date-from 2026-01-01
```

## Adding New Mappings

If you encounter a category that isn't being mapped correctly, you can add it to the `CATEGORY_MAPPINGS` dictionary in `validate_income_categories.py`:

```python
CATEGORY_MAPPINGS = {
    # Add your new mapping here
    "New Category Name": "Valid Excel Category",
    ...
}
```

## Running Tests

To verify the mapping logic is working correctly:

```bash
python3 test_category_mapping.py
```

This runs 24 test cases to ensure all mappings are correct.

## How It Works

1. **Exact Match Check**: If the category is already one of the valid Excel categories, it's left unchanged
2. **Dictionary Lookup**: Checks if the category exists in the predefined mapping dictionary
3. **Case-Insensitive Match**: Tries matching with case-insensitive comparison
4. **Keyword Matching**: If no exact match, searches for keywords from the input category within valid categories
5. **No Match**: If nothing matches, the transaction is flagged for manual review

## Output

The script provides:
- ✓ A detailed report of all transactions that will be updated
- ⚠ Warnings for transactions that couldn't be mapped (need manual review)
- Summary statistics of successful updates

## Example Output

```
================================================================================
CATEGORY MAPPING REPORT
================================================================================

✓ 5 transactions will be updated with mapped categories:
--------------------------------------------------------------------------------
  ID: abc-123-def
  Date: 2026-04-02
  Description: Pago de sueldo mensual
  Old Category: Sueldo
  New Category: Ingresos por Remuneraciones / Intereses Devengados
  Amount: S/ 5000.00
--------------------------------------------------------------------------------

================================================================================
UPDATING TRANSACTIONS...
================================================================================
✓ Updated transaction abc-123-def: Sueldo → Ingresos por Remuneraciones / Intereses Devengados

================================================================================
Update complete: 5/5 transactions updated successfully
```
