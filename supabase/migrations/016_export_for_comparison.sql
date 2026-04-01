-- ============================================
-- EXPORTAR EGRESOS EXISTENTES PARA VERIFICACIÓN
-- ============================================
-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
-- 
-- Propósito: Exportar egresos existentes para comparar con Excel
-- y generar script SQL solo para los faltantes
--
-- Instrucciones:
-- 1. Ejecuta este script en Supabase SQL Editor
-- 2. Exporta los resultados a CSV
-- 3. Usa el CSV con: python3 scripts/check_egresos_faltantes_supabase.py --csv archivo.csv
-- ============================================

-- ============================================
-- 1. Lista Completa de Egresos (PARA EXPORTAR A CSV)
-- ============================================
-- Esta es la consulta principal que debes exportar a CSV
-- Incluye todos los campos necesarios para comparación

SELECT 
  id,
  name,
  amount,
  date,
  category,
  notes,
  created_at,
  updated_at
FROM public.transactions
WHERE type = 'expense'
ORDER BY date ASC, amount ASC;

-- ============================================
-- 2. Resumen para Verificación Rápida
-- ============================================

SELECT 
  COUNT(*) as total_egresos,
  SUM(amount) as monto_total,
  MIN(date) as primer_registro,
  MAX(date) as ultimo_registro
FROM public.transactions
WHERE type = 'expense';

-- ============================================
-- 3. Egresos por Mes (para comparar con Excel)
-- ============================================

SELECT 
  TO_CHAR(date, 'YYYY-MM') as mes,
  COUNT(*) as cantidad,
  SUM(amount) as total,
  AVG(amount) as promedio
FROM public.transactions
WHERE type = 'expense'
GROUP BY TO_CHAR(date, 'YYYY-MM')
ORDER BY mes DESC;

-- ============================================
-- 4. Egresos por Categoría
-- ============================================

SELECT 
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
GROUP BY category
ORDER BY total DESC;

-- ============================================
-- 5. Egresos Importados desde Excel (si los hay)
-- ============================================

SELECT 
  notes,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Excel%'
GROUP BY notes;
