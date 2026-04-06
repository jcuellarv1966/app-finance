-- =============================================================================
-- DELETE GASTOS (expenses) FROM transactions — Compatible con Supabase SQL Editor
-- Tabla: public.transactions
-- ADVERTENCIA: Estas operaciones son IRREVERSIBLES. Siempre verifica primero
--              con el SELECT de conteo antes de ejecutar el DELETE.
-- =============================================================================


-- =============================================================================
-- PASO PREVIO OBLIGATORIO: Verificar cuántos registros se van a eliminar
--                          Ejecuta PRIMERO este bloque antes de cualquier DELETE
-- =============================================================================
SELECT
    type                        AS tipo,
    COUNT(*)                    AS total_registros,
    SUM(ABS(amount))            AS monto_total,
    MIN(date)                   AS fecha_mas_antigua,
    MAX(date)                   AS fecha_mas_reciente
FROM public.transactions
WHERE type = 'expense'
GROUP BY type;


-- =============================================================================
-- OPCIÓN A: ELIMINAR TODOS LOS GASTOS (de todos los usuarios)
--           ⚠️ PELIGROSO — elimina TODOS los registros de tipo 'expense'
-- =============================================================================
/*
-- 1. Verificar qué se va a borrar
SELECT id, name, amount, category, date, user_id
FROM public.transactions
WHERE type = 'expense'
ORDER BY date DESC
LIMIT 50;

-- 2. Si estás conforme, ejecutar el DELETE
DELETE FROM public.transactions
WHERE type = 'expense';
*/


-- =============================================================================
-- OPCIÓN B: ELIMINAR GASTOS DE UN USUARIO ESPECÍFICO
--           Reemplaza el UUID con el del usuario correspondiente
--           Para obtener UUIDs: SELECT id, email FROM public.profiles;
-- =============================================================================
/*
-- 1. Verificar
SELECT id, name, amount, category, date
FROM public.transactions
WHERE type = 'expense'
  AND user_id = 'REEMPLAZA-CON-UUID-DEL-USUARIO'
ORDER BY date DESC
LIMIT 50;

-- 2. Contar
SELECT COUNT(*), SUM(ABS(amount)) AS total_monto
FROM public.transactions
WHERE type = 'expense'
  AND user_id = 'REEMPLAZA-CON-UUID-DEL-USUARIO';

-- 3. Eliminar
DELETE FROM public.transactions
WHERE type = 'expense'
  AND user_id = 'REEMPLAZA-CON-UUID-DEL-USUARIO';
*/


-- =============================================================================
-- OPCIÓN C: ELIMINAR GASTOS POR RANGO DE FECHAS (todos los usuarios)
--           Ajusta las fechas según el período que deseas eliminar
-- =============================================================================
/*
-- 1. Verificar
SELECT id, name, amount, category, date
FROM public.transactions
WHERE type = 'expense'
  AND date BETWEEN '2026-01-01' AND '2026-03-31'
ORDER BY date DESC;

-- 2. Contar
SELECT COUNT(*), SUM(ABS(amount)) AS total_monto
FROM public.transactions
WHERE type = 'expense'
  AND date BETWEEN '2026-01-01' AND '2026-03-31';

-- 3. Eliminar
DELETE FROM public.transactions
WHERE type = 'expense'
  AND date BETWEEN '2026-01-01' AND '2026-03-31';
*/


-- =============================================================================
-- OPCIÓN D: ELIMINAR GASTOS POR RANGO DE FECHAS + USUARIO ESPECÍFICO
-- =============================================================================
/*
-- 1. Verificar
SELECT id, name, amount, category, date
FROM public.transactions
WHERE type = 'expense'
  AND user_id = 'REEMPLAZA-CON-UUID-DEL-USUARIO'
  AND date BETWEEN '2026-01-01' AND '2026-03-31'
ORDER BY date DESC;

-- 2. Contar
SELECT COUNT(*), SUM(ABS(amount)) AS total_monto
FROM public.transactions
WHERE type = 'expense'
  AND user_id = 'REEMPLAZA-CON-UUID-DEL-USUARIO'
  AND date BETWEEN '2026-01-01' AND '2026-03-31';

-- 3. Eliminar
DELETE FROM public.transactions
WHERE type = 'expense'
  AND user_id = 'REEMPLAZA-CON-UUID-DEL-USUARIO'
  AND date BETWEEN '2026-01-01' AND '2026-03-31';
*/


-- =============================================================================
-- OPCIÓN E: ELIMINAR GASTOS POR CATEGORÍA ESPECÍFICA
--           Útil para borrar una categoría incorrecta o duplicada
-- =============================================================================
/*
-- 1. Ver categorías disponibles y sus totales
SELECT category, COUNT(*) AS registros, SUM(ABS(amount)) AS monto_total
FROM public.transactions
WHERE type = 'expense'
GROUP BY category
ORDER BY registros DESC;

-- 2. Verificar la categoría a eliminar
SELECT id, name, amount, category, date
FROM public.transactions
WHERE type = 'expense'
  AND category = 'NOMBRE_CATEGORIA'   -- <<< REEMPLAZAR
ORDER BY date DESC;

-- 3. Eliminar
DELETE FROM public.transactions
WHERE type = 'expense'
  AND category = 'NOMBRE_CATEGORIA';  -- <<< REEMPLAZAR
*/


-- =============================================================================
-- OPCIÓN F: ELIMINAR UN GASTO POR ID EXACTO (más seguro, uno por uno)
-- =============================================================================
/*
-- Buscar el registro exacto
SELECT id, name, amount, category, date, user_id
FROM public.transactions
WHERE id = 'REEMPLAZA-CON-UUID-DEL-REGISTRO';

-- Eliminar solo ese registro
DELETE FROM public.transactions
WHERE id = 'REEMPLAZA-CON-UUID-DEL-REGISTRO';
*/


-- =============================================================================
-- VERIFICACIÓN FINAL: Confirmar que la operación se realizó correctamente
--                     Ejecuta esto DESPUÉS del DELETE para verificar
-- =============================================================================
/*
SELECT
    type                AS tipo,
    COUNT(*)            AS registros_restantes,
    SUM(ABS(amount))    AS monto_total_restante
FROM public.transactions
GROUP BY type
ORDER BY type;
*/
