-- ============================================================
-- Script: 018_fix_expense_categories_from_csv.sql
-- Propósito: Sincronizar la tabla categories con las 46 categorías
--            únicas de gastos definidas en Categories.csv
-- Generado: 2026-04-03
-- ============================================================
--
-- INSTRUCCIONES:
-- 1. Ejecuta este script en el SQL Editor de Supabase
-- 2. Obtén tu user_id con: SELECT id, email FROM auth.users;
-- 3. Reemplaza 'ad25f1b8-2247-45b4-9b12-e6991fb71899' con tu UUID real
--
-- CATEGORÍAS CORRECTAS (46 únicas de Categories.csv):
-- El CSV tiene 47 filas pero 'Salud' aparece duplicada, por lo que
-- son 46 categorías únicas de gastos.
-- ============================================================

-- ============================================================
-- PASO 1: VER las categorías actuales vs las correctas
-- ============================================================
-- Ejecuta primero solo esta consulta para diagnóstico:
--
-- SELECT 
--     c.name,
--     c.type,
--     CASE 
--         WHEN c.name IN (
--             'Ajuste por Diferencia','Alquiler','Alquileres de Inmuebles',
--             'Articulos Personales','Articulos Personales para Terceros',
--             'Cambio de Divisas','Combustibles','Comida',
--             'Compra de 01 Balon de Gas','Compra de US$','Compras',
--             'Corte de Pelo','Costos por Envios de Dinero','Depositos Bancarios',
--             'Devolucion de Prestamos','Envios de Dinero',
--             'Equipos, Perifericos y Accesorios','Esparcimiento','Fotocopias',
--             'Gastos Medicos','Gastos Varios','Habilitacion de Infraestructura',
--             'Internet','Llamadas Telefonicas','Mascotas','Materiales de Limpieza',
--             'Materiales de Oficina','Materiales Educativos','Ocio','Otros',
--             'Pago de Remuneraciones','Pago de Servicios Publicos','Pasajes',
--             'Prestamos a Terceros','Propaganda y Publicidad',
--             'Resarcimiento para Terceros','Retiros Bancarios','Ropa y Accesorios',
--             'Salud','Servicios','Servicios de Lavanderia','Trámites',
--             'Transporte','Transportes Interprovinciales','Tributos por Pagar','Viaticos'
--         ) AND c.type = 'expense' THEN 'OK'
--         ELSE 'NO ESTA EN CSV'
--     END as estado
-- FROM public.categories c
-- WHERE c.user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
--   AND c.type = 'expense'
-- ORDER BY estado DESC, c.name;

-- ============================================================
-- PASO 2: Eliminar categorías de GASTO que NO están en Categories.csv
-- ============================================================
-- ADVERTENCIA: Esto eliminará categorías expense no reconocidas.
-- Las transacciones que tengan esas categorías NO se borran,
-- solo quedan sin categoría válida (se mostrarán igual en la app).

DELETE FROM public.categories
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'expense'
  AND name NOT IN (
    'Ajuste por Diferencia',
    'Alquiler',
    'Alquileres de Inmuebles',
    'Articulos Personales',
    'Articulos Personales para Terceros',
    'Cambio de Divisas',
    'Combustibles',
    'Comida',
    'Compra de 01 Balon de Gas',
    'Compra de US$',
    'Compras',
    'Corte de Pelo',
    'Costos por Envios de Dinero',
    'Depositos Bancarios',
    'Devolucion de Prestamos',
    'Envios de Dinero',
    'Equipos, Perifericos y Accesorios',
    'Esparcimiento',
    'Fotocopias',
    'Gastos Medicos',
    'Gastos Varios',
    'Habilitacion de Infraestructura',
    'Internet',
    'Llamadas Telefonicas',
    'Mascotas',
    'Materiales de Limpieza',
    'Materiales de Oficina',
    'Materiales Educativos',
    'Ocio',
    'Otros',
    'Pago de Remuneraciones',
    'Pago de Servicios Publicos',
    'Pasajes',
    'Prestamos a Terceros',
    'Propaganda y Publicidad',
    'Resarcimiento para Terceros',
    'Retiros Bancarios',
    'Ropa y Accesorios',
    'Salud',
    'Servicios',
    'Servicios de Lavanderia',
    'Trámites',
    'Transporte',
    'Transportes Interprovinciales',
    'Tributos por Pagar',
    'Viaticos'
  );

-- ============================================================
-- PASO 3: Insertar las 46 categorías correctas (si no existen)
-- ============================================================

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquiler', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Inmuebles', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales para Terceros', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Comida', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de US$', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compras', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Costos por Envios de Dinero', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Envios de Dinero', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Fotocopias', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Varios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ocio', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Otros', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Resarcimiento para Terceros', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ropa y Accesorios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Salud', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Servicios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Servicios de Lavanderia', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transporte', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- ============================================================
-- PASO 4: VERIFICACIÓN FINAL
-- ============================================================
-- Ejecuta esta consulta para confirmar el resultado:
SELECT 
    type,
    COUNT(*) as total_categorias,
    STRING_AGG(name, ', ' ORDER BY name) as lista
FROM public.categories
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
GROUP BY type
ORDER BY type;

-- ============================================================
-- Resultado esperado:
--   expense: 46 categorías (las 46 únicas de Categories.csv)
--   income:  10 categorías (las estándar)
-- ============================================================
