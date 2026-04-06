# Import Summary: Egresos (Expenses) from Excel

## Source Information
- **File**: RegistroIngresosEgresos_2026.xls
- **Sheet**: Egresos
- **Range**: A4:C5134 (rows 4 to 5134)
- **Total rows processed**: 5,131

## Import Results
- **✅ Successfully imported**: 2,999 records
- **⚠️ Skipped (empty/zero amount)**: 1,152 records
- **⏭️ Skipped (empty concept)**: 980 records (included in skipped count)

## Data Processing Rules Applied

### Date Handling
- Used date from column A when available
- When date was empty/invalid, used the last valid date from previous rows
- Date range: 2023-08-30 to 2026-03-31

### Concept/Category Parsing
- **Full concept** stored in `name` field
- **Category extraction logic**:
  - If concept contains "-": extracted text up to 2 characters before "-" for `category` field
  - If concept doesn't contain "-": used entire concept for `category` field
  
### Amount Filtering
- Skipped rows with empty or zero amounts
- Only non-zero expenses were imported

## Output File
- **SQL file**: `import_egresos.sql`
- **Total SQL statements**: 2,999 INSERT statements
- **Transaction wrapper**: All inserts wrapped in BEGIN/COMMIT for atomicity

## How to Import to Supabase

1. **Go to Supabase SQL Editor**:
   - URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113

2. **Delete existing expenses** (if needed):
   - Run: `supabase/migrations/013_delete_all_egresos.sql`

3. **Import the expenses**:
   - Copy the content of `import_egresos.sql`
   - Paste into SQL Editor
   - Execute the script

4. **Verify the import**:
   ```sql
   SELECT COUNT(*) as total_imported, SUM(amount) as total_amount
   FROM public.transactions
   WHERE type = 'expense'
   AND notes LIKE '%RegistroIngresosEgresos_2026.xls%';
   ```

## Sample Records

### Example 1: Simple category (no "-")
```sql
INSERT INTO public.transactions (type, name, amount, date, category, notes)
VALUES ('expense', 'Pasajes', 18.5, '2023-08-30', 'Pasajes', '...');
```

### Example 2: Category with "-" separator
```sql
INSERT INTO public.transactions (type, name, amount, date, category, notes)
VALUES ('expense', 'Transportes Interprovinciales -Trasnporte de 03 Cajas + 02 Maletas de Lima a Chimbote', 165.0, '2023-08-30', 'Transportes Interprovinciale', '...');
```

## Notes
- All records have `type = 'expense'`
- Records include source reference in `notes` field for tracking
- Categories may be truncated if they appear before "-" with less than 2 characters

## Next Steps
- Review imported data in Supabase Table Editor
- Verify category assignments
- Run reports to ensure data integrity
