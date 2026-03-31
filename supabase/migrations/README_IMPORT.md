# Importing Excel Data to Supabase

## Summary

This migration imports **373 transactions** from the Excel file `RegistroIngresosEgresos_2026.xls` into your Supabase database.

**Data Overview:**
- **Period:** August 2023 - March 2026
- **Total Amount:** $82,461.89
- **Transaction Count:** 373 records

### Category Distribution

Categories are auto-assigned based on amount patterns and payment dates:

| Category | Transactions | Total Amount | Criteria |
|----------|-------------|--------------|----------|
| **Venta** | 25 | $28,674.48 | Amounts > $600 (irregular large income) |
| **Otros** | 313 | $38,261.95 | Miscellaneous small amounts |
| **Sueldo** | 11 | $5,888.95 | Regular payments on paydays (1st, 5th, 10th, 15th, 20th, 25th, 30th) |
| **Inversión** | 8 | $8,587.00 | Medium-large amounts on non-payday dates |
| **Regalo** | 16 | $1,049.50 | Small amounts around holidays (24th, 25th, 31st) |

## Prerequisites

### 1. Get Your User ID from Supabase

Before running the import script, you need to get your Supabase user ID (UUID):

```sql
-- Run this in Supabase SQL Editor to get your user ID
SELECT id, email FROM auth.users;
```

Copy the UUID of your user account.

### 2. Replace the User ID Placeholder

Open the file `002_import_excel_data.sql` and replace all occurrences of:
```
'YOUR_USER_ID_HERE'
```

With your actual user UUID, for example:
```
'550e8400-e29b-41d4-a716-446655440000'
```

**Tip:** Use your code editor's "Find and Replace All" feature.

## Import Steps

### Option 1: Using Supabase Dashboard (Recommended)

1. Go to your Supabase project: https://app-finance-supabase.educadigital.cloud/project/default/database/schemas

2. Navigate to **SQL Editor**

3. Click **New Query**

4. Copy and paste the entire content of `002_import_excel_data.sql`

5. Click **Run** (or press Cmd/Ctrl + Enter)

6. Verify the import was successful by checking the `transactions` table

### Option 2: Using Supabase CLI

If you have the Supabase CLI installed:

```bash
# Navigate to the project directory
cd /path/to/app-finance

# Run the migration
supabase db push
```

## Post-Import Tasks

### 1. Verify the Import

Run this query to verify the data was imported correctly:

```sql
SELECT 
  COUNT(*) as total_transactions,
  SUM(amount) as total_amount,
  MIN(date) as first_date,
  MAX(date) as last_date
FROM public.transactions
WHERE user_id = 'YOUR_USER_ID_HERE';
```

Expected results:
- `total_transactions`: 373
- `total_amount`: 82461.89

### 2. Update Categories (If Needed)

Categories are auto-assigned, but you may want to adjust them based on your actual knowledge of the transactions:

```sql
-- View current category distribution
SELECT category, COUNT(*) as count, SUM(amount) as total
FROM public.transactions
WHERE user_id = 'YOUR_USER_ID_HERE'
  AND notes LIKE '%Importado desde Excel%'
GROUP BY category
ORDER BY total DESC;

-- Example: Recategorize specific transactions
UPDATE public.transactions
SET category = 'Sueldo'
WHERE user_id = 'YOUR_USER_ID_HERE'
  AND category = 'Venta'
  AND amount BETWEEN 800 AND 1500
  AND EXTRACT(DAY FROM date) IN (1, 15);

-- Example: Change 'Otros' to more specific categories
UPDATE public.transactions
SET category = 'Venta'
WHERE user_id = 'YOUR_USER_ID_HERE'
  AND category = 'Otros'
  AND amount > 500;
```

### 3. Update Transaction Type (If Needed)

All transactions are imported as `'income'` type. If some should be `'expense'`:

```sql
-- Example: Update specific transactions to 'expense' type
UPDATE public.transactions
SET type = 'expense', category = 'Otros'
WHERE user_id = 'YOUR_USER_ID_HERE'
  AND name LIKE '%gasto%' -- Adjust criteria as needed
  OR notes LIKE '%egreso%';
```

## Troubleshooting

### Error: "permission denied for table transactions"

Make sure you're logged in with the correct user and that Row Level Security (RLS) policies are properly configured.

### Error: "insert or update on table 'transactions' violates foreign key constraint"

Ensure the `user_id` you're using exists in the `auth.users` table.

### Error: "invalid input syntax for type uuid"

Check that you've replaced `'YOUR_USER_ID_HERE'` with a valid UUID format.

## Rollback (If Needed)

If you need to delete the imported data:

```sql
DELETE FROM public.transactions
WHERE user_id = 'YOUR_USER_ID_HERE'
  AND notes LIKE '%Importado desde Excel - RegistroIngresosEgresos_2026.xls%';
```

## Files

- `002_import_excel_data.sql` - The main SQL import script
- `README_IMPORT.md` - This instructions file
- `RegistroIngresosEgresos_2026.xls` - Source Excel file
