-- ==============================================================================
-- SCRIPT DE ACTUALIZACIÓN DE CATEGORÍAS DE INGRESOS (ABRIL 2026 EN ADELANTE)
-- Basado en RegistroIngresosEgresos_2026.xls - Consolidado A5:A9
-- ==============================================================================

-- 0. VISTA PREVIA DE REGISTROS QUE SERÁN AFECTADOS
-- Ejecuta esta consulta primero para verificar qué registros coinciden con los criterios
/*
SELECT id, date, name, category, amount
FROM public.transactions
WHERE type = 'income'
  AND date >= '2026-04-01'
ORDER BY date ASC;
*/

BEGIN;

-- 1. ACTUALIZACIÓN BASADA EN COINCIDENCIA EXACTA CON EL CAMPO 'NAME'
-- Muchos registros ya contienen la categoría original de Excel en el campo 'name'
UPDATE public.transactions
SET category = name
WHERE type = 'income'
  AND date >= '2026-04-01'
  AND name IN (
    'Ingresos por Remuneraciones / Intereses Devengados',
    'Alquileres de Locales',
    'TEC DATA - Ingresos x Matriculas y Pensiones',
    'Prestamos de Terceros',
    'Aportes de Terceros'
  );

-- 2. MAPEO DE VALORES ACTUALES AL "MÁS CERCANO" (SEGÚN EJEMPLO Y ANÁLISIS)
-- Actualizar "Sueldo" a la categoría descriptiva larga
UPDATE public.transactions
SET category = 'Ingresos por Remuneraciones / Intereses Devengados'
WHERE type = 'income'
  AND date >= '2026-04-01'
  AND (category = 'Sueldo' OR name = 'Sueldo')
  AND category != 'Ingresos por Remuneraciones / Intereses Devengados';

-- Actualizar "Venta" a la categoría específica de TEC DATA
UPDATE public.transactions
SET category = 'TEC DATA - Ingresos x Matriculas y Pensiones'
WHERE type = 'income'
  AND date >= '2026-04-01'
  AND (category = 'Venta' OR name = 'Venta')
  AND category != 'TEC DATA - Ingresos x Matriculas y Pensiones';

-- Actualizar "Ingresos Extra" a Alquileres de Locales
UPDATE public.transactions
SET category = 'Alquileres de Locales'
WHERE type = 'income'
  AND date >= '2026-04-01'
  AND (category = 'Ingresos Extra' OR name = 'Ingresos Extra')
  AND category != 'Alquileres de Locales';

-- Actualizar "Otros" a Préstamos de Terceros (valor por defecto para 'Otros' si no es 'Aportes')
UPDATE public.transactions
SET category = 'Prestamos de Terceros'
WHERE type = 'income'
  AND date >= '2026-04-01'
  AND (category = 'Otros' AND name NOT IN ('Aportes de Terceros'))
  AND category != 'Prestamos de Terceros';

COMMIT;

-- 3. VERIFICACIÓN FINAL
-- Ejecuta esto después de los UPDATE para confirmar que no queden categorías genéricas
/*
SELECT category, count(*)
FROM public.transactions
WHERE type = 'income'
  AND date >= '2026-04-01'
GROUP BY category;
*/
