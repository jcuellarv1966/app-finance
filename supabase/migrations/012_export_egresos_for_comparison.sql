-- ============================================
-- EXPORTAR EGRESOS PARA COMPARACIÓN DE MONTOS
-- ============================================
-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
-- 
-- Propósito: Exportar egresos existentes para comparar montos con Excel
-- y generar script de actualización (UPDATE) para los incorrectos
--
-- Instrucciones:
-- 1. Ejecuta este script en Supabase SQL Editor
-- 2. Exporta los resultados a CSV
-- 3. Usa el CSV con: python3 scripts/update_egresos_amounts.py --csv archivo.csv
-- ============================================

-- ============================================
-- 1. Lista Completa de Egresos (PARA EXPORTAR A CSV)
-- ============================================
-- Esta es la consulta principal que debes exportar a CSV
-- Incluye ID para poder actualizar los registros correctos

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
ORDER BY date ASC, name ASC;

-- ============================================
-- 2. Resumen para Verificación Rápida
-- ============================================

SELECT 
  COUNT(*) as total_egresos,
  SUM(amount) as monto_total,
  MIN(date) as primer_registro,
  MAX(date) as ultimo_registro,
  COUNT(DISTINCT DATE_TRUNC('month', date)) as meses_con_movimientos
FROM public.transactions
WHERE type = 'expense';

-- ============================================
-- 3. Egresos por Mes (para comparar con Excel)
-- ============================================

SELECT 
  TO_CHAR(date, 'YYYY-MM') as mes,
  COUNT(*) as cantidad,
  SUM(amount) as total,
  AVG(amount) as promedio,
  MIN(amount) as minimo,
  MAX(amount) as maximo
FROM public.transactions
WHERE type = 'expense'
GROUP BY TO_CHAR(date, 'YYYY-MM')
ORDER BY mes DESC;

-- ============================================
-- 4. Egresos por Día (para identificar duplicados)
-- ============================================

SELECT 
  date,
  name,
  amount,
  category,
  id
FROM public.transactions
WHERE type = 'expense'
ORDER BY date DESC, name ASC;

-- ============================================
-- 5. Posibles Duplicados (misma fecha y concepto)
-- ============================================

SELECT 
  date,
  name,
  COUNT(*) as cantidad_registros,
  STRING_AGG(id::text, ', ') as ids,
  STRING_AGG(amount::text, ', ') as montos
FROM public.transactions
WHERE type = 'expense'
GROUP BY date, name
HAVING COUNT(*) > 1
ORDER BY date DESC;

-- ============================================
-- 6. Egresos con Montos Más Comunes
-- ============================================

SELECT 
  amount,
  COUNT(*) as frecuencia,
  STRING_AGG(name, ', ' ORDER BY date) as ejemplos
FROM public.transactions
WHERE type = 'expense'
GROUP BY amount
ORDER BY frecuencia DESC
LIMIT 20;
