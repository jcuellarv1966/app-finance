-- SQL Script to INSERT income (ingresos) categories into the categories table
-- Generated: 2026-04-05
--
-- Source: RegistroIngresosEgresos_2026.xls - Consolidado sheet (range A5:A9)
--
-- This script inserts 5 income categories into the categories table:
--   1. Ingresos por Remuneraciones / Intereses Devengados
--   2. Alquileres de Locales
--   3. TEC DATA - Ingresos x Matriculas y Pensiones
--   4. Prestamos de Terceros
--   5. Aportes de Terceros
--
-- Table: categories
-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18096?schema=public
--
-- IMPORTANT: Replace 'ad25f1b8-2247-45b4-9b12-e6991fb71899' with your actual user ID if different

BEGIN;

-- ============================================
-- Insert income categories from Consolidado A5:A9
-- ============================================

-- 1. Ingresos por Remuneraciones / Intereses Devengados (A5)
INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 'income'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories 
  WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
    AND name = 'Ingresos por Remuneraciones / Intereses Devengados' 
    AND type = 'income'
);

-- 2. Alquileres de Locales (A6)
INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 'income'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories 
  WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
    AND name = 'Alquileres de Locales' 
    AND type = 'income'
);

-- 3. TEC DATA - Ingresos x Matriculas y Pensiones (A7)
INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 'income'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories 
  WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
    AND name = 'TEC DATA - Ingresos x Matriculas y Pensiones' 
    AND type = 'income'
);

-- 4. Prestamos de Terceros (A8)
INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 'income'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories 
  WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
    AND name = 'Prestamos de Terceros' 
    AND type = 'income'
);

-- 5. Aportes de Terceros (A9)
INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 'income'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories 
  WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
    AND name = 'Aportes de Terceros' 
    AND type = 'income'
);

COMMIT;

-- ============================================
-- Verification Queries
-- ============================================

-- Verify inserted categories (run after INSERT)
-- SELECT 
--   name,
--   type,
--   created_at
-- FROM public.categories 
-- WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
--   AND type = 'income'
-- ORDER BY name;

-- Count all income categories
-- SELECT 
--   COUNT(*) as total_income_categories
-- FROM public.categories 
-- WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
--   AND type = 'income';

-- View all categories (income + expense)
-- SELECT 
--   type,
--   COUNT(*) as total_categories,
--   ARRAY_AGG(name ORDER BY name) as category_names
-- FROM public.categories 
-- WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
-- GROUP BY type
-- ORDER BY type;
