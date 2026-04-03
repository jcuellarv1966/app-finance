-- SQL Script to populate categories table with ALL 47 expense categories from Categories.csv
-- Generated: 2026-04-03
-- Source: Categories.csv (47 unique expense categories)
--
-- IMPORTANT: Before running this script:
-- 1. Replace 'ad25f1b8-2247-45b4-9b12-e6991fb71899' with your actual Supabase user ID (UUID)
-- 2. All categories from Categories.csv are 'expense' type
--
-- Total categories: 46 expense + 10 income = 56 total

-- ============================================
-- INCOME CATEGORIES (Standard + Special from Consolidado)
-- ============================================

-- Standard income categories
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Sueldo', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Venta', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Inversión', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Regalo', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos Extra', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Otros', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- Special income categories from Consolidado Excel sheet
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 'income', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;


-- ============================================
-- EXPENSE CATEGORIES (From Categories.csv - 47 categories)
-- ============================================

-- 1. Ajuste por Diferencia
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 2. Alquiler
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquiler', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 3. Alquileres de Inmuebles
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Inmuebles', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 4. Articulos Personales
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 5. Articulos Personales para Terceros
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales para Terceros', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 6. Cambio de Divisas
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 7. Combustibles
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 8. Comida
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Comida', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 9. Compra de 01 Balon de Gas
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 10. Compra de US$
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de US$', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 11. Compras
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compras', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 12. Corte de Pelo
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 13. Costos por Envios de Dinero
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Costos por Envios de Dinero', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 14. Depositos Bancarios
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 15. Devolucion de Prestamos
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 16. Envios de Dinero
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Envios de Dinero', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 17. Equipos, Perifericos y Accesorios
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 18. Esparcimiento
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 19. Fotocopias
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Fotocopias', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 20. Gastos Medicos
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 21. Gastos Varios
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Varios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 22. Habilitacion de Infraestructura
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 23. Internet
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 24. Llamadas Telefonicas
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 25. Mascotas
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 26. Materiales de Limpieza
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 27. Materiales de Oficina
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 28. Materiales Educativos
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 29. Ocio
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ocio', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 30. Otros
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Otros', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 31. Pago de Remuneraciones
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 32. Pago de Servicios Publicos
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 33. Pasajes
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 34. Prestamos a Terceros
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 35. Propaganda y Publicidad
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 36. Resarcimiento para Terceros
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Resarcimiento para Terceros', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 37. Retiros Bancarios
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 38. Ropa y Accesorios
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ropa y Accesorios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 39. Salud
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Salud', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 40. Servicios
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Servicios', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 41. Servicios de Lavanderia
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Servicios de Lavanderia', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 42. Trámites
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 43. Transporte
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transporte', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 44. Transportes Interprovinciales
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 45. Tributos por Pagar
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- 46. Viaticos
INSERT INTO public.categories (user_id, name, type, created_at)
VALUES ('ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 'expense', NOW())
ON CONFLICT (user_id, name, type) DO NOTHING;

-- ============================================
-- VERIFICATION QUERY
-- ============================================
-- After running this script, verify the categories were added correctly:
--
-- SELECT type, COUNT(*) as count
-- FROM public.categories
-- WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
-- GROUP BY type;
--
-- Expected results:
-- income: 10
-- expense: 46 (Salud appears only once due to UNIQUE constraint)
-- Total: 56
