# Verify and Correct Expense Transaction Categories

This guide will help you verify that each expense transaction in the `transactions` table has a category that exactly matches a category name in the `categories` table.

## 📋 What This Process Does

1. **Identifies mismatches**: Finds expense transactions whose category doesn't exactly match any category name
2. **Auto-corrects**: Automatically fixes case-insensitive mismatches (e.g., "Transporte" → "transporte")
3. **Reports issues**: Lists transactions that need manual intervention (category doesn't exist in categories table)
4. **Verifies**: Confirms all transactions have valid categories after corrections

## 🚀 How to Run

### Option 1: Using Supabase SQL Editor (Recommended)

1. **Open Supabase Dashboard**
   - Go to: https://app-finance-supabase.educadigital.cloud/project/default/sql/new

2. **Run the SQL Script**
   - Open the file: `VERIFY_AND_CORRECT_CATEGORIES.sql`
   - Copy the entire contents
   - Paste into the Supabase SQL editor
   - Execute each step sequentially (STEP 1, STEP 2, etc.)

3. **Review Results**
   - STEP 1 will show all mismatched transactions
   - STEP 2 provides a summary count
   - STEP 3 performs the auto-correction
   - STEP 4 shows remaining issues
   - STEP 5 gives final verification

### Option 2: Using Python Script

1. **Ensure dependencies are installed**:
   ```bash
   pip3 install python-dotenv requests
   ```

2. **Run the script**:
   ```bash
   python3 scripts/verify_and_correct_categories.py
   ```

   Note: This requires proper authentication. If you get 0 transactions, you may need to use the SQL Editor method.

## 📊 Understanding the Results

### Match Types

- **Exact Match**: Category in transaction matches exactly with categories table ✅
- **Case-Insensitive Match**: Category matches ignoring case/whitespace, will be auto-corrected 🔄
- **No Match**: Category doesn't exist in categories table, requires manual intervention ⚠️

### Example Output

```
❌ MISMATCH: "Uber ride"
   Date: 2026-03-15
   Current category: "Transporte"
   Has case-insensitive match: YES
   Suggested category: "transporte"
```

This means the transaction has "Transporte" but the categories table has "transporte" (lowercase). The script will auto-correct this.

## 🔧 What Gets Auto-Corrected

The script will automatically fix:
- Case differences: "Transporte" → "transporte"
- Whitespace differences: " Transporte " → "Transporte"
- Combined case and whitespace: "  Transporte  " → "transporte"

## ⚠️ What Requires Manual Intervention

You'll need to manually fix transactions where:
- The category name doesn't exist in the categories table at all
- The category is misspelled or is a variant that doesn't match any existing category

For these cases, you have two options:

1. **Add the missing category** to the categories table:
   ```sql
   INSERT INTO public.categories (user_id, name, type)
   VALUES ('YOUR_USER_ID', 'New Category Name', 'expense');
   ```

2. **Update the transaction** to use an existing category:
   ```sql
   UPDATE public.transactions
   SET category = 'Existing Category Name'
   WHERE id = 'TRANSACTION_ID';
   ```

## 📝 SQL Queries Explained

### Query 1: Identify Mismatches
```sql
SELECT 
    t.id, t.name, t.category, t.date,
    c.name AS suggested_correct_category
FROM public.transactions t
LEFT JOIN public.categories c
    ON t.user_id = c.user_id
    AND c.type = 'expense'
    AND trim(lower(t.category)) = trim(lower(c.name))
WHERE t.type = 'expense'
  AND NOT EXISTS (
      SELECT 1 FROM public.categories exact_c
      WHERE exact_c.user_id = t.user_id
        AND exact_c.type = 'expense'
        AND exact_c.name = t.category
  );
```

This finds all expense transactions where the category doesn't have an exact match, but might have a case-insensitive match.

### Query 2: Auto-Correct
```sql
UPDATE public.transactions t
SET category = c.name
FROM public.categories c
WHERE t.user_id = c.user_id
  AND t.type = 'expense'
  AND c.type = 'expense'
  AND trim(lower(t.category)) = trim(lower(c.name))
  AND t.category != c.name;
```

This updates transactions to use the exact category name from the categories table when there's a case-insensitive match.

## ✅ Verification

After running the corrections, verify everything is correct:

```sql
-- Count transactions with invalid categories
SELECT COUNT(*) AS invalid_count
FROM public.transactions t
WHERE t.type = 'expense'
  AND NOT EXISTS (
      SELECT 1 FROM public.categories c
      WHERE c.user_id = t.user_id
        AND c.type = 'expense'
        AND c.name = t.category
  );

-- Should return 0
```

## 🎯 Best Practices

1. **Always run STEP 1 first** to review mismatches before auto-correcting
2. **Backup your data** before running UPDATE queries
3. **Review auto-corrections** to ensure they make sense
4. **Handle manual cases** by either adding missing categories or updating transactions
5. **Run regularly** after bulk imports to maintain data integrity

## 📞 Troubleshooting

### Issue: "0 transactions found"
- **Cause**: Authentication or RLS (Row Level Security) issue
- **Solution**: Use the SQL Editor method instead of the Python script

### Issue: "Permission denied"
- **Cause**: Insufficient privileges
- **Solution**: Use the service_role key or run in SQL Editor as admin

### Issue: Auto-correction made wrong changes
- **Solution**: Rollback using the transaction ID and manually set the correct category:
  ```sql
  UPDATE public.transactions
  SET category = 'Correct Category'
  WHERE id = 'TRANSACTION_ID';
  ```

## 📚 Related Files

- `VERIFY_AND_CORRECT_CATEGORIES.sql` - Main SQL script
- `scripts/verify_and_correct_categories.py` - Python automation script
- `scripts/verify_and_correct_categories.js` - Node.js automation script
- `VERIFICAR_Y_CORREGIR_CATEGORIAS_EGRESOS.sql` - Original Spanish version

---

**Last Updated**: April 2, 2026
**Database**: https://app-finance-supabase.educadigital.cloud
