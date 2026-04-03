-- ============================================================================
-- Script: FIND_CATEGORY_MISMATCHES_SIMPLE.sql
-- Purpose: Find expense transactions whose category doesn't exactly match
--          any defined category name in the categories table
-- ============================================================================

-- ============================================================================
-- 1. TRANSACTIONS WITH UNDEFINED CATEGORIES
--    These transactions use a category name that doesn't exist at all
-- ============================================================================

SELECT 
    t.id,
    t.date,
    t.name,
    t.amount,
    t.category AS current_category,
    t.notes
FROM public.transactions t
WHERE t.type = 'expense'
  AND NOT EXISTS (
      SELECT 1 FROM public.categories c
      WHERE c.user_id = t.user_id
        AND c.type = 'expense'
        AND lower(trim(t.category)) = lower(trim(c.name))
  )
ORDER BY t.date DESC;

-- ============================================================================
-- 2. SUMMARY: Which incorrect categories appear most often?
-- ============================================================================

SELECT 
    t.category AS incorrect_category,
    COUNT(*) AS transaction_count,
    SUM(t.amount) AS total_amount
FROM public.transactions t
WHERE t.type = 'expense'
  AND NOT EXISTS (
      SELECT 1 FROM public.categories c
      WHERE c.user_id = t.user_id
        AND c.type = 'expense'
        AND lower(trim(t.category)) = lower(trim(c.name))
  )
GROUP BY t.category
ORDER BY transaction_count DESC;

-- ============================================================================
-- 3. TRANSACTIONS WITH SUBCATEGORY-style categories
--    e.g. "Combustibles Motocicleta / Cuellar G Gustavo A" 
--    should probably be "Combustibles"
-- ============================================================================

SELECT 
    t.id,
    t.date,
    t.name,
    t.amount,
    t.category AS current_category,
    c.name AS should_be_category,
    'Subcategory used instead of parent category' AS issue
FROM public.transactions t
JOIN public.categories c 
    ON t.user_id = c.user_id 
    AND c.type = 'expense'
WHERE t.type = 'expense'
  AND lower(trim(t.category)) != lower(trim(c.name))
  AND (
      lower(trim(t.category)) LIKE lower(trim(c.name)) || '%'
      OR lower(trim(t.category)) LIKE '% ' || lower(trim(c.name)) || '%'
      OR lower(trim(t.category)) LIKE '%/' || lower(trim(c.name)) || '%'
      OR lower(trim(t.category)) LIKE '% - ' || lower(trim(c.name)) || '%'
  )
ORDER BY t.date DESC
LIMIT 200;

-- ============================================================================
-- 4. ALL UNIQUE CATEGORIES USED IN TRANSACTIONS (for manual review)
-- ============================================================================

SELECT DISTINCT
    t.category,
    COUNT(*) OVER (PARTITION BY t.category) AS usage_count,
    EXISTS (
        SELECT 1 FROM public.categories c
        WHERE c.user_id = t.user_id
          AND c.type = 'expense'
          AND lower(trim(t.category)) = lower(trim(c.name))
    ) AS is_valid
FROM public.transactions t
WHERE t.type = 'expense'
ORDER BY is_valid, usage_count DESC;
