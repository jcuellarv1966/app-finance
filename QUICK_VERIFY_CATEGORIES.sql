-- ============================================================================
-- QUICK VERIFY AND CORRECT EXPENSE CATEGORIES
-- ============================================================================
-- Run this in Supabase SQL Editor: 
-- https://app-finance-supabase.educadigital.cloud/project/default/sql/new
-- ============================================================================

-- 1️⃣ FIND ALL MISMATCHED CATEGORIES
-- ============================================================================
SELECT 
    t.id,
    t.name AS transaction_name,
    t.category AS current_category,
    t.date,
    t.amount,
    c.name AS correct_category,
    CASE 
        WHEN c.name IS NOT NULL THEN '✅ Auto-correctable'
        ELSE '⚠️ Manual fix needed'
    END AS status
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
  )
ORDER BY t.date DESC;

-- 2️⃣ COUNT SUMMARY
-- ============================================================================
SELECT 
    COUNT(*) AS total_mismatches,
    COUNT(c.name) AS auto_correctable,
    COUNT(*) - COUNT(c.name) AS needs_manual_fix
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

-- 3️⃣ AUTO-CORRECT CASE-INSENSITIVE MISMATCHES
-- ============================================================================
UPDATE public.transactions t
SET category = c.name
FROM public.categories c
WHERE t.user_id = c.user_id
  AND t.type = 'expense'
  AND c.type = 'expense'
  AND trim(lower(t.category)) = trim(lower(c.name))
  AND t.category != c.name;

-- 4️⃣ VERIFY: CHECK FOR REMAINING ISSUES
-- ============================================================================
SELECT 
    t.id,
    t.name AS transaction_name,
    t.category AS invalid_category,
    t.date,
    'Category not in categories table' AS issue
FROM public.transactions t
WHERE t.type = 'expense'
  AND NOT EXISTS (
      SELECT 1 FROM public.categories c
      WHERE c.user_id = t.user_id
        AND c.type = 'expense'
        AND c.name = t.category
  )
ORDER BY t.date DESC;

-- 5️⃣ FINAL VERIFICATION - SHOULD SHOW ALL VALID
-- ============================================================================
SELECT 
    COUNT(*) AS total_expenses,
    COUNT(DISTINCT t.category) AS unique_categories_used,
    COUNT(DISTINCT c.name) AS unique_categories_available,
    CASE 
        WHEN COUNT(*) = COUNT(CASE WHEN c.name IS NOT NULL THEN 1 END) 
        THEN '✅ All valid!'
        ELSE '⚠️ Some invalid categories remain'
    END AS verification_status
FROM public.transactions t
LEFT JOIN public.categories c
    ON t.user_id = c.user_id
    AND c.type = 'expense'
    AND c.name = t.category
WHERE t.type = 'expense';
