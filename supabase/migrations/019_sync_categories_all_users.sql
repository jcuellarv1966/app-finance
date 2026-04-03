-- ============================================================
-- Script: 019_sync_categories_all_users.sql
-- Propósito: Insertar las 46 categorías de gastos + 10 de ingresos
--            para TODOS los usuarios existentes que les falten.
-- Generado: 2026-04-03
-- ============================================================
--
-- INSTRUCCIONES:
-- Ejecuta este script en el SQL Editor de Supabase.
-- Es completamente seguro: usa ON CONFLICT DO NOTHING para no
-- duplicar ni sobreescribir categorías existentes.
-- ============================================================

-- ============================================================
-- PASO 1: Ver cuántas categorías tiene cada usuario (diagnóstico)
-- ============================================================
-- SELECT 
--     p.email,
--     c.type,
--     COUNT(c.id) as total
-- FROM public.profiles p
-- LEFT JOIN public.categories c ON c.user_id = p.id
-- GROUP BY p.email, c.type
-- ORDER BY p.email, c.type;


-- ============================================================
-- PASO 2: Insertar categorías faltantes para TODOS los usuarios
-- ============================================================
-- Este bloque inserta "por cruce": para cada usuario en profiles,
-- genera los pares (user_id, category_name, type) que no existen.

-- CATEGORÍAS DE GASTO (46 únicas de Categories.csv)
INSERT INTO public.categories (user_id, name, type, created_at)
SELECT p.id, cats.name, 'expense', NOW()
FROM public.profiles p
CROSS JOIN (VALUES
  ('Ajuste por Diferencia'),
  ('Alquiler'),
  ('Alquileres de Inmuebles'),
  ('Articulos Personales'),
  ('Articulos Personales para Terceros'),
  ('Cambio de Divisas'),
  ('Combustibles'),
  ('Comida'),
  ('Compra de 01 Balon de Gas'),
  ('Compra de US$'),
  ('Compras'),
  ('Corte de Pelo'),
  ('Costos por Envios de Dinero'),
  ('Depositos Bancarios'),
  ('Devolucion de Prestamos'),
  ('Envios de Dinero'),
  ('Equipos, Perifericos y Accesorios'),
  ('Esparcimiento'),
  ('Fotocopias'),
  ('Gastos Medicos'),
  ('Gastos Varios'),
  ('Habilitacion de Infraestructura'),
  ('Internet'),
  ('Llamadas Telefonicas'),
  ('Mascotas'),
  ('Materiales de Limpieza'),
  ('Materiales de Oficina'),
  ('Materiales Educativos'),
  ('Ocio'),
  ('Otros'),
  ('Pago de Remuneraciones'),
  ('Pago de Servicios Publicos'),
  ('Pasajes'),
  ('Prestamos a Terceros'),
  ('Propaganda y Publicidad'),
  ('Resarcimiento para Terceros'),
  ('Retiros Bancarios'),
  ('Ropa y Accesorios'),
  ('Salud'),
  ('Servicios'),
  ('Servicios de Lavanderia'),
  ('Trámites'),
  ('Transporte'),
  ('Transportes Interprovinciales'),
  ('Tributos por Pagar'),
  ('Viaticos')
) AS cats(name)
ON CONFLICT (user_id, name, type) DO NOTHING;


-- CATEGORÍAS DE INGRESO (10 estándar)
INSERT INTO public.categories (user_id, name, type, created_at)
SELECT p.id, cats.name, 'income', NOW()
FROM public.profiles p
CROSS JOIN (VALUES
  ('Sueldo'),
  ('Venta'),
  ('Inversión'),
  ('Regalo'),
  ('Ingresos Extra'),
  ('Otros'),
  ('Alquileres de Locales'),
  ('TEC DATA - Ingresos x Matriculas y Pensiones'),
  ('Prestamos de Terceros'),
  ('Aportes de Terceros')
) AS cats(name)
ON CONFLICT (user_id, name, type) DO NOTHING;


-- ============================================================
-- PASO 3: Verificación final
-- ============================================================
SELECT 
    p.email,
    c.type,
    COUNT(c.id) as total_categorias
FROM public.profiles p
LEFT JOIN public.categories c ON c.user_id = p.id
GROUP BY p.email, c.type
ORDER BY p.email, c.type;

-- ============================================================
-- Resultado esperado por usuario:
--   expense: 46 categorías
--   income:  10 categorías
-- ============================================================
