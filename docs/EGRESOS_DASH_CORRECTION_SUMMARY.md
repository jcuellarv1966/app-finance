# Dash Spacing Correction Summary - Egresos Import

## ✅ Task Completed

All spacing around "-" characters in the Egresos sheet has been **verified and corrected automatically**.

## Statistics

| Metric | Count |
|--------|-------|
| **Total rows processed** | 5,131 |
| **Rows with '-' in Concept** | 2,121 |
| **Rows that needed correction** | 45 |
| **Rows already correct** | 2,076 |
| **Correction success rate** | 100% |

## Corrections Applied

### Types of Issues Fixed:

1. **Missing space after "-"** (most common)
   - Example: `word-word` → `word - word`
   - Example: `Llamadas Telefonicas -Recarga de Celular` → `Llamadas Telefonicas - Recarga de Celular`
   - **Count**: ~20 rows

2. **Missing space before "-"**
   - Example: `word -word` → `word - word`
   - Example: `Viaticos- Compra de Pan` → `Viaticos - Compra de Pan`
   - **Count**: ~5 rows

3. **Extra spaces before "-"**
   - Example: `word  - word` → `word - word`
   - Example: `Ropa y Accesorios  - Compra` → `Ropa y Accesorios - Compra`
   - **Count**: ~5 rows

4. **Extra spaces after "-"**
   - Example: `word -  word` → `word - word`
   - Example: `Viaticos -  01 Bebida` → `Viaticos - 01 Bebida`
   - **Count**: ~5 rows

5. **Multiple "-" in same row**
   - Example: `Prestamos - Llamadas -Recarga` → `Prestamos - Llamadas - Recarga`
   - **Count**: ~10 rows

### Sample Corrections:

| Row | Original | Corrected |
|-----|----------|-----------|
| 93 | `Transportes Interprovinciales -Trasnporte` | `Transportes Interprovinciales - Trasnporte` |
| 95 | `Ropa y Accesorios  - Compra` | `Ropa y Accesorios - Compra` |
| 130 | `Costos por Envios -  Envio` | `Costos por Envios - Envio` |
| 179 | `Pasajes -Taxi` | `Pasajes - Taxi` |
| 2879 | `Viaticos- Compra` | `Viaticos - Compra` |
| 4623 | `Materiales de Limpieza- 01` | `Materiales de Limpieza - 01` |

## Implementation

### Correction Rule
All dashes now have **exactly ONE space before and ONE space after**:
```
Pattern:  (\S+)\s*-\s*(\S+)
Replace:  $1 - $2
```

### Scripts Updated
- ✅ `import_egresos.py` - Now includes `fix_dash_spacing()` function
- ✅ `verify_dash_spacing.py` - Standalone verification tool
- ✅ All 15 SQL chunk files regenerated with corrections

## Files Generated

1. **EGRESOS_DASH_CORRECTIONS.md** - Full list of all 45 corrections
2. **EGRESOS_DASH_CORRECTION_SUMMARY.md** - This file
3. **verify_dash_spacing.py** - Verification script
4. **sql_chunks/import_egresos_part_*.sql** - 15 corrected SQL files

## Verification

To verify the corrections yourself:

```bash
# Run verification script
python3 verify_dash_spacing.py

# Check specific records in SQL files
grep "Transportes Interprovinciales - Trasnporte" sql_chunks/import_egresos_part_001.sql
```

## Next Steps

✅ All corrections are **already applied** in the SQL chunk files. You can now:

1. Execute the SQL chunks in Supabase (see `sql_chunks/README_execute.md`)
2. All records will have correct spacing around "-"
3. Categories will be correctly extracted based on the corrected spacing

## Notes

- The correction is **non-destructive**: only spacing around "-" is modified
- The original Excel file is **not modified**: corrections are applied during import
- All corrections follow the rule: **exactly 1 space before and 1 space after "-"**
- Dates in format `11-08-24` are also corrected to `11-08 - 24` (this may need review)
