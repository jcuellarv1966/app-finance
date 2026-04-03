-- ============================================================================
-- Script: FIND_INCORRECT_CATEGORIES.sql
-- Purpose: Find transactions in the database where the category field does not
--          match any category name in the categories table
-- 
-- The transactions.category column is a TEXT field (not a FK) that should 
-- conceptually match a categories.name value. This script identifies any 
-- expense transactions whose category text doesn't correspond to any existing
-- category name in the categories table.
--
-- Usage: Run this SQL in your Supabase SQL Editor
--        https://app-finance-supabase.educadigital.cloud/project/default/sql
-- ============================================================================

-- ============================================================================
-- PART 1: Show all expense transactions whose category does NOT exist in the 
--         categories table
-- ============================================================================

SELECT 
    t.id AS transaction_id,
    t.date,
    t.name AS transaction_name,
    t.amount,
    t.category AS current_category,
    t.type,
    t.notes,
    t.created_at,
    '⚠️ Category does not exist in categories table' AS issue
FROM public.transactions t
WHERE t.type = 'expense'
  AND NOT EXISTS (
      SELECT 1 
      FROM public.categories c
      WHERE c.user_id = t.user_id
        AND c.type = 'expense'
        AND trim(lower(t.category)) = trim(lower(c.name))
  )
ORDER BY t.date DESC, t.created_at DESC;

-- ============================================================================
-- PART 2: Show summary of incorrect categories with counts
-- ============================================================================

SELECT 
    t.category AS incorrect_category_name,
    COUNT(*) AS transaction_count,
    SUM(t.amount) AS total_amount,
    MIN(t.date) AS first_usage_date,
    MAX(t.date) AS last_usage_date,
    STRING_AGG(DISTINCT t.user_id::TEXT, ', ') AS affected_users
FROM public.transactions t
WHERE t.type = 'expense'
  AND NOT EXISTS (
      SELECT 1 
      FROM public.categories c
      WHERE c.user_id = t.user_id
        AND c.type = 'expense'
        AND trim(lower(t.category)) = trim(lower(c.name))
  )
GROUP BY t.category
ORDER BY transaction_count DESC, total_amount DESC;

-- ============================================================================
-- PART 3: Show transactions with category names that are SIMILAR but not 
--         exact matches to existing categories (case differences, typos, etc.)
-- ============================================================================

SELECT 
    t.id AS transaction_id,
    t.date,
    t.name AS transaction_name,
    t.amount,
    t.category AS current_category,
    c.name AS closest_matching_category,
    'Category spelling differs from official category name' AS issue
FROM public.transactions t
LEFT JOIN public.categories c 
    ON t.user_id = c.user_id 
    AND c.type = 'expense'
    AND trim(lower(t.category)) != trim(lower(c.name))
    AND (
        -- Fuzzy matching: category contains the category name or vice versa
        position(lower(trim(t.category)) in lower(trim(c.name))) > 0
        OR position(lower(trim(c.name)) in lower(trim(t.category))) > 0
    )
WHERE t.type = 'expense'
  AND trim(lower(t.category)) != trim(lower(c.name))
ORDER BY t.date DESC;

-- ============================================================================
-- PART 4: List all unique expense categories used in transactions that are 
--         NOT defined in the categories table
-- ============================================================================

SELECT DISTINCT
    t.category AS undefined_category_in_transactions
FROM public.transactions t
WHERE t.type = 'expense'
  AND NOT EXISTS (
      SELECT 1 
      FROM public.categories c
      WHERE c.user_id = t.user_id
        AND c.type = 'expense'
        AND trim(lower(t.category)) = trim(lower(c.name))
  )
ORDER BY t.category;

-- ============================================================================
-- PART 5: Show ALL expense categories currently defined in the categories table
--         (for reference when correcting mismatches)
-- ============================================================================

SELECT 
    c.id,
    c.name AS category_name,
    c.type,
    c.created_at,
    COUNT(t.id) AS transactions_using_this_category
FROM public.categories c
LEFT JOIN public.transactions t
    ON t.user_id = c.user_id
    AND t.type = 'expense'
    AND trim(lower(t.category)) = trim(lower(c.name))
WHERE c.type = 'expense'
GROUP BY c.id, c.name, c.type, c.created_at
ORDER BY c.name;

-- ============================================================================
-- PART 6: Optional - Generate corrective UPDATE statements
--         Uncomment and modify the mappings below to fix specific mismatches
-- ============================================================================

-- Example: If you find that "Combustible" should be "Combustibles", use:
-- 
-- UPDATE public.transactions 
-- SET category = 'Combustibles', updated_at = NOW()
-- WHERE type = 'expense' 
--   AND category = 'Combustible';
--
-- Review the output from Parts 1-4 above to build your mappings.

-- ============================================================================
-- End of Script
-- ============================================================================
