-- ============================================
-- Script SQL para actualizar campo categoria en finance_transactions
-- Extrae la categoría desde el campo concepto (antes de " - ")
-- Ejemplo: "Viaticos - 05 Panes" → categoria = "Viaticos"
-- ============================================

BEGIN;

-- Actualizar registros donde concepto contiene " - "
UPDATE public.finance_transactions
SET categoria = TRIM(SPLIT_PART(concepto, ' - ', 1))
WHERE concepto LIKE '% - %'
  AND (categoria IS NULL OR categoria = '' OR categoria != TRIM(SPLIT_PART(concepto, ' - ', 1)));

COMMIT;

-- ============================================
-- VERIFICACIÓN POST-ACTUALIZACIÓN
-- ============================================

-- Ver categorías actualizadas
SELECT
    categoria,
    COUNT(*) as cantidad
FROM public.finance_transactions
WHERE categoria IS NOT NULL AND categoria != ''
GROUP BY categoria
ORDER BY cantidad DESC;

-- Ver registros actualizados (concepto vs categoría)
SELECT
    concepto,
    categoria,
    fecha
FROM public.finance_transactions
WHERE concepto LIKE '% - %'
ORDER BY fecha DESC
LIMIT 30;

-- Conteo general
SELECT
    COUNT(*) as total_registros,
    COUNT(CASE WHEN categoria IS NOT NULL AND categoria != '' THEN 1 END) as con_categoria,
    COUNT(CASE WHEN categoria IS NULL OR categoria = '' THEN 1 END) as sin_categoria
FROM public.finance_transactions;
