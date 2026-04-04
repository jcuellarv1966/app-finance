-- ============================================================
-- GASTOS DE ABRIL 2026 — tabla transactions
-- Ejecutar en: SQL Editor de Supabase
-- ============================================================

-- 1. LISTADO COMPLETO de gastos de Abril 2026
SELECT
    t.date                          AS fecha,
    t.name                          AS concepto,
    t.category                      AS categoria,
    t.amount                        AS monto,
    t.notes                         AS notas,
    t.frequency                     AS frecuencia,
    t.created_at                    AS registrado_en
FROM public.transactions t
WHERE t.type   = 'expense'
  AND t.date  >= '2026-04-01'
  AND t.date  <= '2026-04-30'
ORDER BY t.date, t.category, t.name;


-- ============================================================
-- 2. RESUMEN: Total de gastos por categoría — Abril 2026
-- ============================================================
SELECT
    t.category                          AS categoria,
    COUNT(*)                            AS cantidad_registros,
    SUM(t.amount)                       AS total_monto,
    AVG(t.amount)                       AS promedio_monto,
    MIN(t.amount)                       AS monto_minimo,
    MAX(t.amount)                       AS monto_maximo
FROM public.transactions t
WHERE t.type   = 'expense'
  AND t.date  >= '2026-04-01'
  AND t.date  <= '2026-04-30'
GROUP BY t.category
ORDER BY total_monto DESC;


-- ============================================================
-- 3. TOTAL GENERAL de gastos — Abril 2026
-- ============================================================
SELECT
    COUNT(*)        AS total_registros,
    SUM(amount)     AS total_gastos,
    MIN(date)       AS fecha_inicio,
    MAX(date)       AS fecha_fin
FROM public.transactions
WHERE type  = 'expense'
  AND date >= '2026-04-01'
  AND date <= '2026-04-30';


-- ============================================================
-- 4. GASTOS DIARIOS — Abril 2026 (agrupado por día)
-- ============================================================
SELECT
    date                        AS fecha,
    COUNT(*)                    AS cantidad_movimientos,
    SUM(amount)                 AS total_dia
FROM public.transactions
WHERE type  = 'expense'
  AND date >= '2026-04-01'
  AND date <= '2026-04-30'
GROUP BY date
ORDER BY date;


-- ============================================================
-- 5. GASTOS CON DOBLE ASIENTO (generados desde Movimientos Bancarios)
--    Identificados por notes que empiezan con 'banco:'
-- ============================================================
SELECT
    date        AS fecha,
    name        AS concepto,
    category    AS categoria,
    amount      AS monto,
    notes       AS vinculo_bancario
FROM public.transactions
WHERE type   = 'expense'
  AND date  >= '2026-04-01'
  AND date  <= '2026-04-30'
  AND notes LIKE 'banco:%'
ORDER BY date, notes;


-- ============================================================
-- 6. GASTOS MANUALES (sin vínculo bancario)
-- ============================================================
SELECT
    date        AS fecha,
    name        AS concepto,
    category    AS categoria,
    amount      AS monto
FROM public.transactions
WHERE type   = 'expense'
  AND date  >= '2026-04-01'
  AND date  <= '2026-04-30'
  AND (notes IS NULL OR notes NOT LIKE 'banco:%')
ORDER BY date, category;
