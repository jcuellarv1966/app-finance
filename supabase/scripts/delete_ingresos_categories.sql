-- SQL Script to DELETE income (ingresos) categories from the categories table
-- Generated: 2026-04-05
--
-- This script deletes the 5 income categories from the categories table:
--   - Ingresos por Remuneraciones / Intereses Devengados
--   - Alquileres de Locales
--   - TEC DATA - Ingresos x Matriculas y Pensiones
--   - Prestamos de Terceros
--   - Aportes de Terceros
--
-- Table: categories
-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18096?schema=public
--
-- IMPORTANT:
-- 1. Replace 'ad25f1b8-2247-45b4-9b12-e6991fb71899' with your actual user ID
-- 2. Make sure you have a backup before running this script!
-- 3. This will ONLY delete categories with type = 'income'

BEGIN;

-- ============================================
-- Delete income categories
-- ============================================

-- 1. Ingresos por Remuneraciones / Intereses Devengados
DELETE FROM public.categories 
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
  AND name = 'Ingresos por Remuneraciones / Intereses Devengados' 
  AND type = 'income';

-- 2. Alquileres de Locales
DELETE FROM public.categories 
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
  AND name = 'Alquileres de Locales' 
  AND type = 'income';

-- 3. TEC DATA - Ingresos x Matriculas y Pensiones
DELETE FROM public.categories 
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
  AND name = 'TEC DATA - Ingresos x Matriculas y Pensiones' 
  AND type = 'income';

-- 4. Prestamos de Terceros
DELETE FROM public.categories 
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
  AND name = 'Prestamos de Terceros' 
  AND type = 'income';

-- 5. Aportes de Terceros
DELETE FROM public.categories 
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
  AND name = 'Aportes de Terceros' 
  AND type = 'income';

COMMIT;

-- ============================================
-- Verification Queries
-- ============================================

-- Check how many records were deleted (run after DELETE)
-- SELECT 
--   COUNT(*) as categorias_eliminadas
-- FROM public.categories 
-- WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
--   AND type = 'income';

-- Verify remaining income categories (should be 0 if all deleted)
-- SELECT 
--   name,
--   type,
--   created_at
-- FROM public.categories 
-- WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
--   AND type = 'income'
-- ORDER BY name;

-- Check all remaining categories (income + expense)
-- SELECT 
--   type,
--   COUNT(*) as total_categorias,
--   ARRAY_AGG(name ORDER BY name) as categorias
-- FROM public.categories 
-- WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
-- GROUP BY type;
