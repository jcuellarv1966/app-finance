-- ============================================
-- Script SQL Optimizado para finance_transactions
-- Extrae la categoría desde el campo concepto (antes del primer "-")
-- Es flexible con los espacios: "CAT-DESC", "CAT - DESC", "CAT -DESC" -> "CAT"
-- ============================================

BEGIN;

-- Actualizar registros donde concepto contiene "-"
-- Se toma todo lo anterior al primer guion y se eliminan espacios residuales
UPDATE public.finance_transactions
SET categoria = TRIM(SPLIT_PART(concepto, '-', 1))
WHERE concepto LIKE '%-%'
  AND (
    categoria IS NULL 
    OR categoria = '' 
    OR categoria != TRIM(SPLIT_PART(concepto, '-', 1))
  );

COMMIT;

-- ============================================
-- VERIFICACIÓN POST-ACTUALIZACIÓN
-- ============================================

-- Ver una muestra amplia de registros procesados
SELECT
    concepto,
    categoria,
    fecha
FROM public.finance_transactions
WHERE concepto LIKE '%-%'
ORDER BY fecha DESC
LIMIT 50;
