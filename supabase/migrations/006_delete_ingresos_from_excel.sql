-- SQL Script to DELETE income records imported from RegistroIngresosEgresos_2026.xls
-- Generated: 2026-04-01
--
-- IMPORTANT: This script will DELETE all income transactions imported from Excel
-- Make sure you have a backup before running this script!
--
-- Table: transactions
-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
--
-- Usage:
-- 1. Go to Supabase SQL Editor
-- 2. Copy and paste this script
-- 3. Execute to delete all imported income records

-- ============================================
-- OPTION 1: Delete by notes (recommended)
-- ============================================
-- This deletes only records imported from the Excel file

DELETE FROM public.transactions
WHERE notes LIKE '%RegistroIngresosEgresos_2026%';

-- ============================================
-- OPTION 2: Delete by specific categories
-- ============================================
-- Use this if you want to delete only specific categories

-- DELETE FROM public.transactions
-- WHERE type = 'income'
--   AND category IN (
--     'Alquileres de Locales',
--     'Aportes de Terceros',
--     'Prestamos de Terceros',
--     'Remuneraciones',
--     'TEC DATA'
--   )
--   AND notes LIKE '%RegistroIngresosEgresos_2026%';

-- ============================================
-- OPTION 3: Delete all income records
-- ============================================
-- WARNING: This will delete ALL income records for your user!

-- DELETE FROM public.transactions
-- WHERE type = 'income';

-- ============================================
-- Verification Query (run after delete)
-- ============================================
-- Check how many records were deleted

-- SELECT 
--   COUNT(*) as registros_eliminados,
--   SUM(amount) as monto_total_eliminado
-- FROM public.transactions
-- WHERE notes LIKE '%RegistroIngresosEgresos_2026%';

-- ============================================
-- Check remaining records by category
-- ============================================

-- SELECT 
--   category,
--   COUNT(*) as cantidad,
--   SUM(amount) as total
-- FROM public.transactions
-- WHERE type = 'income'
-- GROUP BY category
-- ORDER BY total DESC;
