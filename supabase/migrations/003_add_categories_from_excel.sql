-- SQL Script para agregar categorías desde Excel a la tabla categories
-- Generado: 2026-03-31
--
-- IMPORTANTE: Antes de ejecutar este script:
-- 1. Reemplaza "ad25f1b8-2247-45b4-9b12-e6991fb71899" con tu UUID real de Supabase
-- 2. Para obtener tu UUID, ejecuta: SELECT id, email FROM auth.users;
-- 3. Ejecuta este script en el SQL Editor de Supabase
--
-- Categorías extraídas de la hoja "Resumen" (celdas A5:A41) del archivo:
-- RegistroIngresosEgresos_2026.xls

-- Categorías de tipo 'expense' (gastos)
--------------------------------------------------

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Inmuebles', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Alquileres de Inmuebles' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de 01 Balon de Gas' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Corte de Pelo' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales para Terceros', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales para Terceros' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ropa y Accesorios', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ropa y Accesorios' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Servicios de Lavanderia', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Servicios de Lavanderia' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales Educativos' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Oficina' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Fotocopias', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Fotocopias' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Remuneraciones' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de US$', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de US$' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Cambio de Divisas' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Envios de Dinero', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Envios de Dinero' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Costos por Envios de Dinero', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Costos por Envios de Dinero' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Retiros Bancarios' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Tributos por Pagar' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Resarcimiento para Terceros', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Resarcimiento para Terceros' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros' AND type = 'expense'
);

INSERT INTO public.categories (id, user_id, name, type)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos', 'expense'
WHERE NOT EXISTS (
  SELECT 1 FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos' AND type = 'expense'
);

-- Verificación final
--------------------------------------------------
-- Ejecuta esta consulta para verificar las categorías agregadas:
-- SELECT name, type, COUNT(*) FROM public.categories WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' GROUP BY name, type ORDER BY name;
