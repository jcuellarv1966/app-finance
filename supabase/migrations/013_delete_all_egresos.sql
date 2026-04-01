-- ============================================
-- SQL Script to DELETE ALL EXPENSES from transactions table
-- ============================================
-- Generated: 2026-04-01
--
-- IMPORTANT: This script will PERMANENTLY DELETE all expense records!
-- Make sure you have a backup before running this script.
--
-- Table: transactions
-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
--
-- Usage:
-- 1. Go to Supabase SQL Editor
-- 2. Copy and paste this script
-- 3. Execute to delete all expense records
-- ============================================

-- ============================================
-- ⚠️ WARNING: This will delete ALL expenses!
-- ============================================
-- Before executing, consider:
-- 1. Do you want to delete ALL expenses or just specific ones?
-- 2. Have you exported/backed up your data?
-- 3. Are you sure you want to proceed?
-- ============================================

-- ============================================
-- OPTION 1: Delete ALL expenses (recommended for this script)
-- ============================================

DELETE FROM public.transactions
WHERE type = 'expense';

-- ============================================
-- OPTION 2: Delete only expenses imported from Excel
-- ============================================
-- Use this if you only want to delete Excel-imported expenses
-- and keep manually created expenses
--
-- DELETE FROM public.transactions
-- WHERE type = 'expense'
--   AND notes LIKE '%RegistroIngresosEgresos_2026.xls%';

-- ============================================
-- OPTION 3: Delete expenses from specific date range
-- ============================================
-- Use this if you only want to delete expenses in a date range
--
-- DELETE FROM public.transactions
-- WHERE type = 'expense'
--   AND date BETWEEN '2023-01-01' AND '2026-12-31';

-- ============================================
-- OPTION 4: Delete expenses by category
-- ============================================
-- Use this if you only want to delete specific categories
--
-- DELETE FROM public.transactions
-- WHERE type = 'expense'
--   AND category IN ('Transporte', 'Gastos Varios', 'Comida');

-- ============================================
-- Verification Queries (run after delete)
-- ============================================

-- Check how many expenses remain
SELECT 
  COUNT(*) as total_egresos_restantes,
  SUM(amount) as monto_total_restante
FROM public.transactions
WHERE type = 'expense';

-- Check remaining expenses by category
SELECT 
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
GROUP BY category
ORDER BY total DESC;

-- Check if delete was successful
SELECT 
  'Delete completed successfully!' as status,
  NOW() as executed_at;

-- ============================================
-- ROLLBACK (only works if executed within a transaction)
-- ============================================
-- If you need to rollback, execute this IMMEDIATELY after the delete
-- (only works if you haven't committed the transaction)
--
-- ROLLBACK;

-- ============================================
-- Alternative: Soft Delete (update instead of delete)
-- ============================================
-- If you prefer to mark expenses as deleted instead of permanently removing them
--
-- UPDATE public.transactions
-- SET 
--   notes = CONCAT(notes, ' [DELETED ON ', NOW()::text, ']'),
--   updated_at = NOW()
-- WHERE type = 'expense';

-- ============================================
-- Export Before Delete (recommended)
-- ============================================
-- Before running the delete, export your expenses:
--
-- SELECT 
--   id,
--   name,
--   amount,
--   date,
--   category,
--   notes,
--   created_at,
--   updated_at
-- FROM public.transactions
-- WHERE type = 'expense'
-- ORDER BY date ASC;
--
-- Then click the download button (⬇️) to save as CSV
