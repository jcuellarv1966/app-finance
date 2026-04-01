-- ============================================
-- VERIFICACIÓN DE EGRESOS EXISTENTES EN SUPABASE
-- ============================================
-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
-- 
-- Instrucciones:
-- 1. Copia y ejecuta este script en Supabase SQL Editor
-- 2. Exporta los resultados a CSV
-- 3. Usa el CSV con el script check_egresos_faltantes.py
-- ============================================

-- ============================================
-- 1. Resumen General de Egresos
-- ============================================
SELECT 
  COUNT(*) as total_egresos,
  SUM(amount) as monto_total,
  MIN(date) as primer_registro,
  MAX(date) as ultimo_registro
FROM public.transactions
WHERE type = 'expense';

-- ============================================
-- 2. Egresos por Mes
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
-- 3. Egresos por Categoría
-- ============================================
SELECT 
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total,
  AVG(amount) as promedio
FROM public.transactions
WHERE type = 'expense'
GROUP BY category
ORDER BY total DESC;

-- ============================================
-- 4. Lista Completa de Egresos (para exportar a CSV)
-- ============================================
-- Esta consulta es la que debes exportar a CSV para comparar con Excel
SELECT 
  id,
  name,
  amount,
  category,
  date,
  notes,
  created_at
FROM public.transactions
WHERE type = 'expense'
ORDER BY date ASC;

-- ============================================
-- 5. Verificar si hay egresos importados desde Excel
-- ============================================
SELECT 
  COUNT(*) as egresos_excel,
  SUM(amount) as monto_total_excel,
  MIN(date) as primer_registro,
  MAX(date) as ultimo_registro
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%RegistroIngresosEgresos_2026.xls%';

-- ============================================
-- 6. Egresos por día (últimos 30 días con movimientos)
-- ============================================
SELECT 
  date,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
GROUP BY date
ORDER BY date DESC
LIMIT 30;

-- ============================================
-- 7. Top 20 Egresos más grandes
-- ============================================
SELECT 
  date,
  name,
  amount,
  category,
  notes
FROM public.transactions
WHERE type = 'expense'
ORDER BY amount DESC
LIMIT 20;

-- ============================================
-- 8. Verificar duplicados potenciales (misma fecha y monto)
-- ============================================
SELECT 
  date,
  amount,
  COUNT(*) as cantidad,
  STRING_AGG(name, ', ') as nombres
FROM public.transactions
WHERE type = 'expense'
GROUP BY date, amount
HAVING COUNT(*) > 1
ORDER BY date DESC;
