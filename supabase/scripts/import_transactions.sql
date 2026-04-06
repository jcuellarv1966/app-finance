-- Import transactions from transformed CSV
-- This script assumes you've loaded the CSV into a temporary table first
-- Then converts email addresses to proper user_id UUIDs

-- Step 1: Create a temporary staging table
DROP TABLE IF EXISTS temp_transactions_import;
CREATE TEMP TABLE temp_transactions_import (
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

-- Step 2: Load CSV data into the staging table
-- Use Supabase dashboard or psql to COPY the data:
-- COPY temp_transactions_import FROM '/path/to/transactions_transformed.csv' WITH (FORMAT csv, HEADER true);

-- Step 3: Insert into actual transactions table with email-to-UUID conversion
INSERT INTO public.transactions (
    id,
    user_id,
    name,
    amount,
    type,
    category,
    date,
    frequency,
    notes,
    created_at,
    updated_at
)
SELECT 
    t.id,
    p.id AS user_id,  -- Convert email to UUID by joining with profiles
    t.name,
    t.amount,
    t.type,
    t.category,
    t.date,
    t.frequency,
    t.notes,
    t.created_at,
    t.updated_at
FROM temp_transactions_import t
INNER JOIN public.profiles p ON p.email = t.user_email
ON CONFLICT (id) DO NOTHING;  -- Skip duplicates if they exist

-- Step 4: Report any emails that didn't match
SELECT 
    t.user_email,
    COUNT(*) as missing_count
FROM temp_transactions_import t
LEFT JOIN public.profiles p ON p.email = t.user_email
WHERE p.id IS NULL
GROUP BY t.user_email;

-- Step 5: Clean up
DROP TABLE temp_transactions_import;
