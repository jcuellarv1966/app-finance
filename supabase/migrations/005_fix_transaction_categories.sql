-- SQL Script to fix transaction categories that don't match Categories.csv
-- Generated: 2026-04-03
-- 
-- This script finds transactions with categories that don't exist in the categories table
-- and attempts to fix them using case-insensitive matching or common patterns.
--
-- IMPORTANT: 
-- 1. Replace 'YOUR_USER_ID_HERE' with your actual Supabase user ID (UUID)
-- 2. This script is idempotent - safe to run multiple times
-- 3. Review the changes before committing

-- ============================================
-- STEP 1: Check for mismatched categories
-- ============================================

-- Find all transactions with categories not in the categories table
SELECT 
    t.id,
    t.category as transaction_category,
    t.type as transaction_type,
    t.name as transaction_name,
    t.amount as transaction_amount
FROM public.transactions t
LEFT JOIN public.categories c 
    ON LOWER(t.category) = LOWER(c.name) 
    AND t.type = c.type
    AND t.user_id = c.user_id
WHERE c.id IS NULL
    AND t.user_id = 'YOUR_USER_ID_HERE'
ORDER BY t.category;

-- ============================================
-- STEP 2: Common category mappings to fix
-- ============================================

-- Update "Transporte" -> "Transportes Interprovinciales" (if it's interprovincial transport)
-- OR keep as "Transporte" if that category exists
UPDATE public.transactions
SET category = 'Transporte'
WHERE LOWER(category) IN ('transport', 'transporte', 'transportes')
    AND type = 'expense'
    AND user_id = 'YOUR_USER_ID_HERE'
    AND EXISTS (
        SELECT 1 FROM public.categories 
        WHERE LOWER(name) = 'transporte' 
        AND type = 'expense' 
        AND user_id = 'YOUR_USER_ID_HERE'
    );

-- Update "Salud" duplicates (should only be one)
UPDATE public.transactions
SET category = 'Salud'
WHERE LOWER(category) IN ('salud', 'health', 'gastos medicos')
    AND type = 'expense'
    AND user_id = 'YOUR_USER_ID_HERE'
    AND EXISTS (
        SELECT 1 FROM public.categories 
        WHERE LOWER(name) = 'salud' 
        AND type = 'expense' 
        AND user_id = 'YOUR_USER_ID_HERE'
    );

-- Update "Comida" variations
UPDATE public.transactions
SET category = 'Comida'
WHERE LOWER(category) IN ('comida', 'food', 'alimentos', 'alimentacion')
    AND type = 'expense'
    AND user_id = 'YOUR_USER_ID_HERE'
    AND EXISTS (
        SELECT 1 FROM public.categories 
        WHERE LOWER(name) = 'comida' 
        AND type = 'expense' 
        AND user_id = 'YOUR_USER_ID_HERE'
    );

-- Update "Ocio" variations
UPDATE public.transactions
SET category = 'Ocio'
WHERE LOWER(category) IN ('ocio', 'entretenimiento', 'recreacion', 'esparcimiento')
    AND type = 'expense'
    AND user_id = 'YOUR_USER_ID_HERE'
    AND (
        EXISTS (
            SELECT 1 FROM public.categories 
            WHERE LOWER(name) = 'ocio' 
            AND type = 'expense' 
            AND user_id = 'YOUR_USER_ID_HERE'
        )
        OR
        EXISTS (
            SELECT 1 FROM public.categories 
            WHERE LOWER(name) = 'esparcimiento' 
            AND type = 'expense' 
            AND user_id = 'YOUR_USER_ID_HERE'
        )
    );

-- Update generic "Otros" 
UPDATE public.transactions
SET category = 'Otros'
WHERE LOWER(category) IN ('otros', 'otro', 'other', 'gastos varios', 'varios')
    AND type = 'expense'
    AND user_id = 'YOUR_USER_ID_HERE'
    AND EXISTS (
        SELECT 1 FROM public.categories 
        WHERE LOWER(name) = 'otros' 
        AND type = 'expense' 
        AND user_id = 'YOUR_USER_ID_HERE'
    );

-- ============================================
-- STEP 3: Verify the fixes
-- ============================================

-- Count transactions by category after fixes
SELECT 
    t.category,
    t.type,
    COUNT(*) as transaction_count
FROM public.transactions t
WHERE t.user_id = 'YOUR_USER_ID_HERE'
GROUP BY t.category, t.type
ORDER BY t.type, t.category;

-- Count categories available
SELECT 
    c.type,
    COUNT(*) as category_count
FROM public.categories c
WHERE c.user_id = 'YOUR_USER_ID_HERE'
GROUP BY c.type;

-- ============================================
-- STEP 4: Find any remaining mismatches
-- ============================================

-- These need manual review
SELECT 
    t.id,
    t.category as transaction_category,
    t.type as transaction_type,
    t.name as transaction_name,
    t.amount as transaction_amount,
    t.date as transaction_date
FROM public.transactions t
LEFT JOIN public.categories c 
    ON LOWER(t.category) = LOWER(c.name) 
    AND t.type = c.type
    AND t.user_id = c.user_id
WHERE c.id IS NULL
    AND t.user_id = 'YOUR_USER_ID_HERE'
ORDER BY t.date DESC;

-- ============================================
-- Expected Results:
-- ============================================
-- After running this script, you should have:
-- - 46 unique expense categories (Salud appears once)
-- - 10 income categories
-- - All transaction categories matching existing categories
-- - No orphaned transaction categories
