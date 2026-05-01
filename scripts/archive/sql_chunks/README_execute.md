# Import Expenses from Excel - Step by Step Guide

## Summary
- **Total records to import**: 2999 expenses
- **Source**: RegistroIngresosEgresos_2026.xls (Sheet: Egresos, Range: A4:C5134)
- **Files**: 15 SQL chunk files (~200 records each)

## Instructions

### Step 1: Go to Supabase SQL Editor
Open: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113

### Step 2: Execute SQL Chunks in Order
Copy and paste each file's content into the SQL Editor **in sequential order**:

1. Open `import_egresos_part_001.sql` → Copy → Paste in SQL Editor → Run
2. Open `import_egresos_part_002.sql` → Copy → Paste in SQL Editor → Run
3. Open `import_egresos_part_003.sql` → Copy → Paste in SQL Editor → Run
4. Open `import_egresos_part_004.sql` → Copy → Paste in SQL Editor → Run
5. Open `import_egresos_part_005.sql` → Copy → Paste in SQL Editor → Run
6. Open `import_egresos_part_006.sql` → Copy → Paste in SQL Editor → Run
7. Open `import_egresos_part_007.sql` → Copy → Paste in SQL Editor → Run
8. Open `import_egresos_part_008.sql` → Copy → Paste in SQL Editor → Run
9. Open `import_egresos_part_009.sql` → Copy → Paste in SQL Editor → Run
10. Open `import_egresos_part_010.sql` → Copy → Paste in SQL Editor → Run
11. Open `import_egresos_part_011.sql` → Copy → Paste in SQL Editor → Run
12. Open `import_egresos_part_012.sql` → Copy → Paste in SQL Editor → Run
13. Open `import_egresos_part_013.sql` → Copy → Paste in SQL Editor → Run
14. Open `import_egresos_part_014.sql` → Copy → Paste in SQL Editor → Run
15. Open `import_egresos_part_015.sql` → Copy → Paste in SQL Editor → Run

**Important**: Execute them in order (001, 002, 003, ...)

### Step 3: Verify Import
After executing all files, run this verification query:

```sql
SELECT 
  COUNT(*) as total_imported,
  SUM(amount) as total_amount,
  MIN(date) as earliest_date,
  MAX(date) as latest_date
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%RegistroIngresosEgresos_2026.xls%';
```

## Notes
- Each file is wrapped in `BEGIN;` and `COMMIT;` for safe execution
- If any chunk fails, you can re-run it without affecting previously imported data
- All records have `notes` field containing the source reference for tracking
