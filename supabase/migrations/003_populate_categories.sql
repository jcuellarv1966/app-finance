-- SQL Script to populate categories table from Excel 'Resumen' sheet, Column A
-- Generated: 2026-03-30 22:46:26
-- Source: RegistroIngresosEgresos_2026.xls - Hoja 'Resumen', Columna A
--
-- IMPORTANT: Before running this script:
-- 1. Replace 'YOUR_USER_ID_HERE' with your actual Supabase user ID (UUID)
-- 2. All categories are 'expense' type based on the nature of the data
--
-- Total categories: 35

-- ============================================
-- INCOME CATEGORIES (Standard - Not in Excel)
-- ============================================

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Sueldo', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Venta', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Inversión', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Regalo', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Ingresos Extra', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Otros', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;


-- ============================================
-- EXPENSE CATEGORIES (From Excel - Hoja Resumen, Column A)
-- ============================================

-- Pasajes
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Pasajes', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Transportes Interprovinciales
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Transportes Interprovinciales', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Combustibles
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Combustibles', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Viaticos
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Viaticos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Llamadas Telefonicas
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Llamadas Telefonicas', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Internet
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Internet', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Alquileres de Inmuebles
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Alquileres de Inmuebles', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Pago de Servicios Publicos
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Pago de Servicios Publicos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Corte de Pelo
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Corte de Pelo', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Articulos Personales
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Articulos Personales', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Articulos Personales para Terceros
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Articulos Personales para Terceros', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Ropa y Accesorios
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Ropa y Accesorios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Materiales de Limpieza
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Materiales de Limpieza', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Servicios de Lavanderia
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Servicios de Lavanderia', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Gastos Medicos
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Gastos Medicos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Mascotas
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Mascotas', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Materiales Educativos
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Materiales Educativos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Materiales de Oficina
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Materiales de Oficina', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Propaganda y Publicidad
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Propaganda y Publicidad', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Fotocopias
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Fotocopias', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Trámites
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Trámites', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Esparcimiento
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Esparcimiento', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Equipos, Perifericos y Accesorios
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Equipos, Perifericos y Accesorios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Compra de US$
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Compra de US$', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Cambio de Divisas
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Cambio de Divisas', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Envios de Dinero
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Envios de Dinero', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Costos por Envios de Dinero
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Costos por Envios de Dinero', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Depositos Bancarios
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Depositos Bancarios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Retiros Bancarios
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Retiros Bancarios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Tributos por Pagar
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Tributos por Pagar', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Ajuste por Diferencia
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Ajuste por Diferencia', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Habilitacion de Infraestructura
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Habilitacion de Infraestructura', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Resarcimiento para Terceros
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Resarcimiento para Terceros', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Prestamos a Terceros
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Prestamos a Terceros', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Devolucion de Prestamos
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('YOUR_USER_ID_HERE', 'Devolucion de Prestamos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;
