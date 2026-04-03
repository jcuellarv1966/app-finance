-- ============================================================================
-- VERIFY AND CORRECT CATEGORIES FOR EXPENSE TRANSACTIONS
-- ============================================================================
-- This script will:
-- 1. Find all expense transactions whose category doesn't exactly match
--    a category name in the categories table
-- 2. Automatically correct them if there's a case-insensitive match
-- 3. Report any transactions that need manual intervention
-- ============================================================================

-- STEP 1: IDENTIFY MISMATCHED CATEGORIES
-- ============================================================================
SELECT 
    t.id AS transaction_id,
    t.user_id,
    t.name AS transaction_name,
    t.category AS current_category,
    t.date AS transaction_date,
    t.amount,
    c.name AS suggested_correct_category,
    CASE 
        WHEN c.name IS NOT NULL THEN 'AUTO-CORRECTABLE'
        ELSE 'MANUAL INTERVENTION REQUIRED'
    END AS correction_status
FROM public.transactions t
LEFT JOIN public.categories c
    ON t.user_id = c.user_id
    AND c.type = 'expense'
    AND trim(lower(t.category)) = trim(lower(c.name))
WHERE t.type = 'expense'
  AND NOT EXISTS (
      SELECT 1
      FROM public.categories exact_c
      WHERE exact_c.user_id = t.user_id
        AND exact_c.type = 'expense'
        AND exact_c.name = t.category
  )
ORDER BY t.user_id, t.date DESC;

-- STEP 2: SUMMARY OF MISMATCHES
-- ============================================================================
SELECT 
    COUNT(*) AS total_mismatches,
    COUNT(c.name) AS auto_correctable,
    COUNT(*) - COUNT(c.name) AS requires_manual_intervention
FROM public.transactions t
LEFT JOIN public.categories c
    ON t.user_id = c.user_id
    AND c.type = 'expense'
    AND trim(lower(t.category)) = trim(lower(c.name))
WHERE t.type = 'expense'
  AND NOT EXISTS (
      SELECT 1
      FROM public.categories exact_c
      WHERE exact_c.user_id = t.user_id
        AND exact_c.type = 'expense'
        AND exact_c.name = t.category
  );

-- STEP 3: AUTO-CORRECT MISMATCHED CATEGORIES
-- ============================================================================
-- This will update transactions where the category matches case-insensitively
-- but not exactly (e.g., "Transporte" vs "transporte")
-- ============================================================================
UPDATE public.transactions t
SET category = c.name
FROM public.categories c
WHERE t.user_id = c.user_id
  AND t.type = 'expense'
  AND c.type = 'expense'
  AND trim(lower(t.category)) = trim(lower(c.name))
  AND t.category != c.name;

-- STEP 4: VERIFY CORRECTIONS
-- ============================================================================
-- After running the UPDATE, check if any mismatches remain
-- ============================================================================
SELECT 
    t.id AS transaction_id,
    t.user_id,
    t.name AS transaction_name,
    t.category AS current_category,
    t.date AS transaction_date,
    'NO MATCH IN CATEGORIES TABLE' AS issue
FROM public.transactions t
WHERE t.type = 'expense'
  AND NOT EXISTS (
      SELECT 1
      FROM public.categories c
      WHERE c.user_id = t.user_id
        AND c.type = 'expense'
        AND c.name = t.category
  )
ORDER BY t.user_id, t.date DESC;

-- STEP 5: FINAL VERIFICATION - ALL CATEGORIES SHOULD MATCH
-- ============================================================================
SELECT 
    COUNT(*) AS total_expense_transactions,
    COUNT(DISTINCT t.category) AS distinct_categories_used,
    COUNT(DISTINCT c.name) AS distinct_categories_available
FROM public.transactions t
LEFT JOIN public.categories c
    ON t.user_id = c.user_id
    AND c.type = 'expense'
    AND c.name = t.category
WHERE t.type = 'expense';

-- ============================================================================
-- INSTRUCTIONS:
-- ============================================================================
-- 1. Run STEP 1 to see all mismatched categories
-- 2. Run STEP 2 to get a summary count
-- 3. Review the results and decide if auto-correction is appropriate
-- 4. Run STEP 3 to auto-correct case-insensitive mismatches
-- 5. Run STEP 4 to see if any transactions still need manual correction
-- 6. Run STEP 5 for final verification
-- ============================================================================
