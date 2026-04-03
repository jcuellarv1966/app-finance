-- 1. VERIFICAR: Buscar registros de egresos en transactions cuya categoría no coincida exactamente
-- con ninguna categoría de tipo 'expense' para ese mismo usuario.
SELECT 
    t.id AS transaction_id,
    t.user_id,
    t.name AS transaction_name,
    t.category AS invalid_category,
    t.type,
    c.name AS suggested_correct_category
FROM public.transactions t
LEFT JOIN public.categories c 
    ON t.user_id = c.user_id 
    AND c.type = 'expense'
    -- Sugerencia de cruce ignorando mayúsculas/minúsculas y espacios en blanco
    AND trim(lower(t.category)) = trim(lower(c.name))
WHERE t.type = 'expense'
  AND NOT EXISTS (
      -- Condición donde NO hay coincidencia exacta con mayúsculas y minúsculas
      SELECT 1 
      FROM public.categories exact_c 
      WHERE exact_c.user_id = t.user_id 
        AND exact_c.type = 'expense' 
        AND exact_c.name = t.category
  );


-- 2. CORREGIR: Actualizar la categoría de dichos egresos para que coincida exactamente con
-- el "name" de la tabla categories (ignorando diferencias de mayúsculas/minúsculas).
-- NOTA: Ejecuta esta consulta de actualización solo si estás de acuerdo con los resultados del SELECT anterior.
UPDATE public.transactions t
SET category = c.name
FROM public.categories c
WHERE t.user_id = c.user_id
  AND t.type = 'expense'
  AND c.type = 'expense'
  -- Buscamos que coincida el texto ignorando espacios extra y mayúsculas
  AND trim(lower(t.category)) = trim(lower(c.name))
  -- Solo donde no coincidan ya exactamente
  AND t.category != c.name;
