# SQL Import Split - Complete Summary

## Problem
The original `import_egresos.sql` file contains 2,999 INSERT statements, which is too large for Supabase SQL Editor to execute in one go.

## Solution
Split the large SQL file into **15 smaller chunk files** that can be executed sequentially.

## Files Generated

### Location
All files are in: `/sql_chunks/` directory

### File List
| # | File | Size | Records |
|---|------|------|---------|
| 1 | `import_egresos_part_001.sql` | ~15 KB | 200 |
| 2 | `import_egresos_part_002.sql` | ~15 KB | 200 |
| 3 | `import_egresos_part_003.sql` | ~15 KB | 200 |
| 4 | `import_egresos_part_004.sql` | ~15 KB | 200 |
| 5 | `import_egresos_part_005.sql` | ~15 KB | 200 |
| 6 | `import_egresos_part_006.sql` | ~15 KB | 200 |
| 7 | `import_egresos_part_007.sql` | ~15 KB | 200 |
| 8 | `import_egresos_part_008.sql` | ~15 KB | 200 |
| 9 | `import_egresos_part_009.sql` | ~15 KB | 200 |
| 10 | `import_egresos_part_010.sql` | ~15 KB | 200 |
| 11 | `import_egresos_part_011.sql` | ~15 KB | 200 |
| 12 | `import_egresos_part_012.sql` | ~15 KB | 200 |
| 13 | `import_egresos_part_013.sql` | ~15 KB | 200 |
| 14 | `import_egresos_part_014.sql` | ~15 KB | 200 |
| 15 | `import_egresos_part_015.sql` | ~15 KB | 199 |
| **Total** | | **~225 KB** | **2,999** |

## How to Use

### Quick Steps
1. Open Supabase SQL Editor: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
2. Start with `import_egresos_part_001.sql`
3. Copy content → Paste in SQL Editor → Click Run
4. Repeat for all 15 files in order
5. Run verification query (see below)

### Detailed Instructions
See `sql_chunks/README_execute.md` for step-by-step guide with screenshots.

## Verification Query
After importing all chunks, run this to verify:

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

Expected result: ~2,999 records imported.

## Technical Details

### Scripts Used
- `import_egresos.py` - Extracts data from Excel and generates SQL
- `split_sql_v2.py` - Splits large SQL file into chunks
- `import_egresos.sql` - Original large SQL file (for reference)

### Chunk Configuration
- **Records per chunk**: 200 (configurable in split script)
- **Transaction safety**: Each chunk wrapped in `BEGIN; COMMIT;`
- **Format**: Standard SQL INSERT statements

### Data Processing Rules Applied
1. **Date handling**: Empty dates use last valid previous date
2. **Name field**: Full concept from Excel column B
3. **Category extraction**:
   - If concept contains "-": text up to 2 chars before "-"
   - If no "-": entire concept
4. **Amount filtering**: Skipped empty/zero amounts

## Troubleshooting

### If a chunk fails to execute:
1. Check the error message in SQL Editor
2. You can safely re-run the failed chunk without duplicating data
3. Each chunk is independent and transactional

### If you need to start over:
Run the delete script first: `supabase/migrations/013_delete_all_egresos.sql`

## Next Steps
1. ✅ SQL chunks generated successfully
2. ⏳ Execute chunks in Supabase SQL Editor
3. ⏳ Verify import with COUNT query
4. ⏳ Review data in Table Editor
