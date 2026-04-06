# Transactions CSV Import Summary

## Problem
The `transactions.csv` file had incompatible field names with the database schema.

## Field Mapping Applied

| CSV Column | Database Column | Notes |
|------------|----------------|-------|
| `id` | `id` | ✓ Already compatible |
| `usuario_email` | `user_id` | ⚠️ Contains email, needs UUID lookup |
| `descripcion` | `name` | ✓ Renamed |
| `monto` | `amount` | ✓ Renamed |
| `tipo` | `type` | ✓ Renamed |
| `categoria` | `category` | ✓ Renamed |
| `fecha` | `date` | ✓ Renamed |
| `frecuencia` | `frequency` | ✓ Renamed |
| `notas` | `notes` | ✓ Renamed |
| `creado_en` | `created_at` | ✓ Renamed |
| `actualizado_en` | `updated_at` | ✓ Renamed |

## Files Created

1. **`transform_transactions.py`** - Python script to rename CSV columns
2. **`transactions_transformed.csv`** - Transformed CSV with correct field names (in Downloads/)
3. **`import_transactions.sql`** - SQL script to import data with email-to-UUID conversion

## How to Import

### Option 1: Using Supabase Dashboard (Recommended)

1. **Transform the CSV** ✓ Already done
   - File: `/Users/jorgeeduardocuellarvelasquez/Downloads/transactions_transformed.csv`
   - 3,379 rows transformed

2. **Import via Supabase SQL Editor**:
   
   a. Open your Supabase dashboard
   b. Go to SQL Editor
   c. Run this command to load the CSV:
   ```sql
   -- Create staging table
   CREATE TEMP TABLE temp_import (
       id UUID,
       user_email TEXT,
       name TEXT,
       amount DECIMAL(12, 2),
       type TEXT,
       category TEXT,
       date DATE,
       frequency TEXT,
       notes TEXT,
       created_at TIMESTAMP WITH TIME ZONE,
       updated_at TIMESTAMP WITH TIME ZONE
   );
   ```
   
   d. Use the Supabase Table Editor to import the CSV into the staging table
   e. Then run this query to insert with email conversion:
   ```sql
   INSERT INTO public.transactions (
       id, user_id, name, amount, type, category, date, 
       frequency, notes, created_at, updated_at
   )
   SELECT 
       t.id,
       p.id AS user_id,
       t.name,
       t.amount,
       t.type,
       t.category,
       t.date,
       t.frequency,
       t.notes,
       t.created_at,
       t.updated_at
   FROM temp_import t
   INNER JOIN public.profiles p ON p.email = t.user_email
   ON CONFLICT (id) DO NOTHING;
   ```

### Option 2: Using psql Command Line

```bash
# Connect to your Supabase database
psql -h db.<your-project-ref>.supabase.co -p 5432 -U postgres -d postgres

# Then run the import script
\i /Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/import_transactions.sql
```

## Important Notes

⚠️ **User ID Conversion**: The CSV contains email addresses in the `usuario_email` field. The import process will:
- Match emails to UUIDs from the `profiles` table
- Skip any transactions where the email doesn't exist in profiles
- Report which emails are missing at the end

⚠️ **Duplicate Handling**: The import uses `ON CONFLICT (id) DO NOTHING` to avoid duplicate errors.

## Verification

After import, verify with:
```sql
SELECT COUNT(*) FROM public.transactions;
SELECT type, COUNT(*) FROM public.transactions GROUP BY type;
```
