-- ============================================================
-- SCRIPT DE CORRECCIÓN DE CATEGORÍAS DE EGRESOS
-- Tabla: public.transactions
-- Filtro: type = 'expense' AND date >= '2026-04-01'
-- Usuario: ad25f1b8-2247-45b4-9b12-e6991fb71899
--
-- Este script corrige las categorías que NO coinciden con las
-- 37 categorías válidas del rango A4:A41 de la hoja Resumen
-- del libro RegistroIngresosEgresos_2026.xls
-- 
-- INSTRUCCIONES:
-- 1. Primero ejecutar verificar_categorias.sql para ver qué
--    categorías no válidas existen en la base de datos
-- 2. Luego ejecutar este script para corregirlas
-- ============================================================

-- Mapeo de categorías inválidas a la categoría válida más cercana
-- (ajustado manualmente para mayor precisión semántica)

BEGIN;

-- "Gastos Varios" → "Esparcimiento" (gastos generales sin categoría específica)
UPDATE public.transactions
SET category = 'Esparcimiento'
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category = 'Gastos Varios';

-- "Compras" → "Articulos Personales" (compras genéricas)
UPDATE public.transactions
SET category = 'Articulos Personales'
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category = 'Compras';

-- "Comida" → "Viaticos" (alimentación)
UPDATE public.transactions
SET category = 'Viaticos'
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category = 'Comida';

-- "Salud" → "Gastos Medicos"
UPDATE public.transactions
SET category = 'Gastos Medicos'
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category = 'Salud';

-- "Servicios" → "Pago de Servicios Publicos"
UPDATE public.transactions
SET category = 'Pago de Servicios Publicos'
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category = 'Servicios';

-- "Transporte" → "Pasajes"
UPDATE public.transactions
SET category = 'Pasajes'
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category = 'Transporte';

-- "Alquiler" → "Alquileres de Inmuebles"
UPDATE public.transactions
SET category = 'Alquileres de Inmuebles'
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category = 'Alquiler';

-- "Ocio" → "Esparcimiento"
UPDATE public.transactions
SET category = 'Esparcimiento'
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category = 'Ocio';

-- "Otros" → "Ajuste por Diferencia" (sin categoría específica)
UPDATE public.transactions
SET category = 'Ajuste por Diferencia'
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category = 'Otros';

-- "Sin Categoría" → "Ajuste por Diferencia"
UPDATE public.transactions
SET category = 'Ajuste por Diferencia'
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category = 'Sin Categoría';

-- "Viáticos" (con tilde) → "Viaticos" (sin tilde, como en el Excel)
UPDATE public.transactions
SET category = 'Viaticos'
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category = 'Viáticos';

-- "Tramites" (sin tilde) → "Trámites" (con tilde, como en el Excel)
UPDATE public.transactions
SET category = 'Trámites'
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category = 'Tramites';

-- Categorías con espacios extra al final (trim)
UPDATE public.transactions
SET category = TRIM(category)
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND date >= '2026-04-01'
  AND category != TRIM(category);

COMMIT;

-- ============================================================
-- VERIFICACIÓN FINAL: Ejecutar después del UPDATE para confirmar
-- que ya no quedan categorías inválidas
-- ============================================================

WITH categorias_validas AS (
  SELECT unnest(ARRAY[
    'Pasajes', 'Transportes Interprovinciales', 'Combustibles', 'Viaticos',
    'Llamadas Telefonicas', 'Internet', 'Alquileres de Inmuebles',
    'Pago de Servicios Publicos', 'Compra de 01 Balon de Gas', 'Corte de Pelo',
    'Articulos Personales', 'Articulos Personales para Terceros',
    'Ropa y Accesorios', 'Materiales de Limpieza', 'Servicios de Lavanderia',
    'Gastos Medicos', 'Mascotas', 'Materiales Educativos', 'Materiales de Oficina',
    'Propaganda y Publicidad', 'Fotocopias', 'Trámites', 'Pago de Remuneraciones',
    'Esparcimiento', 'Equipos, Perifericos y Accesorios', 'Compra de US$',
    'Cambio de Divisas', 'Envios de Dinero', 'Costos por Envios de Dinero',
    'Depositos Bancarios', 'Retiros Bancarios', 'Tributos por Pagar',
    'Ajuste por Diferencia', 'Habilitacion de Infraestructura',
    'Resarcimiento para Terceros', 'Prestamos a Terceros', 'Devolucion de Prestamos'
  ]) AS nombre
)
SELECT 
  t.category AS categoria_no_valida,
  COUNT(*) AS cantidad
FROM public.transactions t
WHERE t.type = 'expense'
  AND t.date >= '2026-04-01'
  AND t.user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND t.category NOT IN (SELECT nombre FROM categorias_validas)
GROUP BY t.category
ORDER BY t.category;
