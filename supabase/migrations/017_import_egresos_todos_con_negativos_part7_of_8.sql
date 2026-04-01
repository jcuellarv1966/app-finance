-- SQL Script to import ALL expenses from Excel (Egresos sheet, from row 5)
-- Generated: 2026-04-01 13:03:40
--
-- IMPORTANT: Before running this script:
-- 1. Replace 'ad25f1b8-2247-45b4-9b12-e6991fb71899' with your actual Supabase user ID (UUID)
-- 2. Make sure you are authenticated in Supabase
--
-- Source: Egresos sheet (from row 5)
-- Amount column: C (Importe) - INCLUDES NEGATIVE AMOUNTS
-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
--
-- Notes:
-- - Empty dates are filled with previous date value
-- - Categories are assigned based on concept keywords
-- - NEGATIVE amounts are included (devoluciones, ajustes, etc.)
-- - Categories should match your Supabase categories table

-- SUMMARY: 2637 positive expenses, 362 negative expenses
-- Total positive amount: S/ 188966.86
-- Total negative amount: S/ -106500.37
-- Net total: S/ 82466.49


============================================================
-- POSITIVE EXPENSES (Gastos Normales)
============================================================

-- Expenses for 2023-08
--------------------------------------------------

-- PART 7 OF 8
-- INSERTs 2401 to 2800

INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Ene 2026', 3.40, 'expense', 'Servicios', '2026-01-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago 2a Cuota Prestamo Compartamos S/. 6,000.00.=', 660.00, 'expense', 'Préstamos', '2026-01-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.00, 'expense', 'Viajes', '2026-01-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 02 Tamales + 02 Menus + 01 Tapper de Plastico + 01 Arroz Chaufa c', 40.00, 'expense', 'Viajes', '2026-01-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As + 1/2 Porcion de Wantan + 01 Bebida Inka Ko', 55.20, 'expense', 'Viajes', '2026-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Mototaxi de Ginocchio M Karla', 4.00, 'expense', 'Transporte', '2026-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Aeropuerto compartido de Ginocchio M Karla +  01 Bebida Coca C', 19.00, 'expense', 'Viajes', '2026-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Coloc', 44.66, 'expense', 'Gastos Varios', '2026-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Coloc', 500.00, 'expense', 'Gastos Varios', '2026-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Coloc', 55.00, 'expense', 'Gastos Varios', '2026-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Inmuebles - Suite en Cabaña Dorada / Playa El Dorado', 200.00, 'expense', 'Gastos Varios', '2026-01-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Pasajes a Playa El Dorado', 15.00, 'expense', 'Transporte', '2026-01-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Aceite Vegetal 01 Lt', 10.50, 'expense', 'Viajes', '2026-01-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra 01 Par Lentes de Sol', 30.00, 'expense', 'Gastos Varios', '2026-01-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Pack Cervezas Malta 06 Unds', 23.50, 'expense', 'Gastos Varios', '2026-01-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Pasajes desde Playa El Dorado + Pasajes a Casa', 6.00, 'expense', 'Transporte', '2026-01-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.00, 'expense', 'Viajes', '2026-01-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Credito Yape del 27 Dic 2025', 84.90, 'expense', 'Préstamos', '2026-01-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.00, 'expense', 'Viajes', '2026-01-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Tarro de Leche + 02 Aji Escabeches', 4.00, 'expense', 'Viajes', '2026-01-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Reposicion de Canaleta para Gonzales R Richard', 45.00, 'expense', 'Gastos Varios', '2026-01-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 02 Cachangas', 4.00, 'expense', 'Viajes', '2026-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Clavos de 2 1/2" + 09 Tornillos Autoperforantes de 1" / Materia', 2.80, 'expense', 'Gastos Varios', '2026-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Lija 80 + 01 Lija 120 / Materiales Carpinteria - Colocacion de ', 5.50, 'expense', 'Gastos Varios', '2026-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Tubo 2 x 2" 1.5 mm 6 mts +  06 Bisagras / Materiales Carpinteri', 86.00, 'expense', 'Gastos Varios', '2026-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Picaportes / Materiales Carpinteria - Colocacion de Puerta Inte', 16.00, 'expense', 'Gastos Varios', '2026-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.00, 'expense', 'Viajes', '2026-01-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 03 Bisagras + 18 Tornillos / Materiales Carpinteria - Colocacion d', 15.50, 'expense', 'Gastos Varios', '2026-01-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 03 Bisagras + 18 Tornillos / Materiales Carpinteria - Colocacion d', 1.00, 'expense', 'Gastos Varios', '2026-01-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra - Colocacion de Puerta Intermedia en Pasadizo', 80.00, 'expense', 'Gastos Varios', '2026-01-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Ginocchio M Karla', 23.00, 'expense', 'Préstamos', '2026-01-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Aeropuerto + 01 Inca Kola 625 ml', 18.00, 'expense', 'Viajes', '2026-01-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquiler de Inmuebles / Restaurant Chifa Lucmin', 1000.00, 'expense', 'Depósitos', '2026-01-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Bebida Cool 03 Lts + 01 Snack Piqueo 190 gr', 11.80, 'expense', 'Viajes', '2026-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Porcion deWantan', 11.00, 'expense', 'Viajes', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquiler de Inmuebles / Restaurant Chifa Lucmin', 1000.00, 'expense', 'Depósitos', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 61862207', 3.00, 'expense', 'Comunicaciones', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Reposicion de Canaleta para Gonzales R Richard', 25.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Cincel corte Concreto / Materiales para Demolicion de Murete 2d', 19.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Bonflex / Materiales Carpinteria Metalica Puerta Acceso 4to Niv', 15.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Disco Corte Segmentado Norton / Materiales para Demolicion de M', 17.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Retiro de Escombros / 04 Sacos de Rafia', 6.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Retiro de Escombros / 04 Sacos de Rafia', 6.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Caja Ceramicos Porcelananto Negro / Ceramicos 2do Nivel', 52.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Bolsa Pegamento Trebol 20 Kg / Ceramicos 2do Nivel', 18.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Pegamento Oatey 32 Oz / Materiales Sanitarios / 2do Nivel - Loc', 45.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Tubos de 1/2" para Agua / Materiales Sanitarios / 2do Nivel - L', 20.00, 'expense', 'Servicios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 08 Uniones de 1/2" / Materiales Sanitarios / 2do Nivel - Local Com', 12.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 08 Codos 90 grados 1/2" / Materiales Sanitarios / 2do Nivel - Loca', 12.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Llave de Paso / Materiales Sanitarios / 2do Nivel - Local Comer', 15.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pasajes para Acarreo de Materiales', 5.00, 'expense', 'Transporte', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Escombros', 50.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + ', 500.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + ', 200.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + ', 78.00, 'expense', 'Gastos Varios', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 02 Ceviches + 02 Helados', 37.00, 'expense', 'Viajes', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Tee de 4" a 2" / Materiales Sanitarios / 2do Nivel - Local Come', 10.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Tubo 2" / Materiales Sanitarios / 2do Nivel - Local Comercial', 10.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Abrazadera / Materiales Sanitarios / 2do Nivel - Local Comercia', 4.50, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Tarugos Naranja / Materiales Sanitarios / 2do Nivel - Local Com', 0.40, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Spack de 6 x 40 / Materiales Sanitarios / 2do Nivel - Local Com', 0.50, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Codos 2" 45 grados / Materiales Sanitarios / 2do Nivel - Local ', 4.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Gl Thinner Super Chemica / Materiales para Carpinteria Metalica', 28.00, 'expense', 'Trámites', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Gl Pintura Super Gloss Aluminio Fino / Materiales para Carpinte', 76.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Chapa Forte 240 / Materiales para Carpinteria Metalica / Puerta', 69.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Enchufe - Materiales Electricos / Corte y desbaste Instalacione', 1.50, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Angulo 3/4 x 1/8" - Materiales para Carpinteria Metalica / Puer', 24.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Discos Flap - Materiales Sanitarios / 2do Nivel - Local Comerci', 10.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Reduccion de 3/4" a 1/2" - Materiales Sanitarios / 2do Nivel - ', 2.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Seccion de Tubo 2" - Materiales Sanitarios / 2do Nivel - Local ', 4.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Fresa de 05" - Materiales para Carpinteria Metalica / Puerta Ac', 23.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Discos de Corte 4 1/2" - Materiales para Carpinteria Metalica /', 10.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Abrazaderas 2" / Materiales Sanitarios / 2do Nivel - Local Come', 8.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Codos 90 grados 2" / Materiales Sanitarios / 2do Nivel - Local ', 4.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 03 Codos 90 grados 2" / Materiales Sanitarios / 2do Nivel - Local ', 6.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Tee 2" / Materiales Sanitarios / 2do Nivel - Local Comercial', 3.50, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra - Vidrios Retiro e Instalacion para Campana + Ducto  ', 100.00, 'expense', 'Gastos Varios', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Saco de Rafia / Materiales para Acarreo de Materiales / Ceramic', 1.00, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 08 Kg de Cemento / Materiales Sanitarios + Ceramicos / 2do Nivel -', 4.00, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Lata de Arena Fina / Materiales Sanitarios + Ceramicos / 2do Ni', 7.50, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Cachimbo de 04 a 02" / Materiales Sanitarios + Ceramicos / 2do ', 4.00, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura -01 Badilejo /  Materiales para Ceramicos 2do Nivel', 9.00, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Trampas para Lavadero / Materiales Sanitarios / 2do Nivel - Loc', 31.00, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Tarugos Naranja / Materiales Sanitarios / 2do Nivel - Local Com', 0.40, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Discos de Corte / Materiales Sanitarios / 2do Nivel - Local Com', 10.00, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Mt Tubo de 2" / Materiales Sanitarios / 2do Nivel - Local Comer', 4.00, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Disco de Corte 4" Norton para Madera / Materiales para Carpinte', 12.00, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Tubo de 03 x 1 1//2" / Materiales para Carpinteria Metalica / P', 35.00, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Picaportes N# 04 / Materiales para Carpinteria Metalica / Puert', 20.00, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Picaportes N# 03 / Materiales para Carpinteria Metalica / Puert', 9.00, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Perfil de Aluminio / Materiales para Ceramicos 2do Nivel', 11.50, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Abrazadera 03" / Materiales Sanitarios / 2do Nivel - Local Come', 5.00, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Tarugos Naranjas / Materiales Sanitarios / 2do Nivel - Local Co', 0.40, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Tornillos 5 x 60 / Materiales Sanitarios / 2do Nivel - Local Co', 0.50, 'expense', 'Gastos Varios', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pasajes para Acarreo de Materiales / Ceramicos 2do Nivel', 3.00, 'expense', 'Transporte', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Mototaxi desde Mcd Bs As hacia Casa', 2.60, 'expense', 'Transporte', '2026-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 10 Unds de Pan + Cachitos + Compras en Mcdo Bs As', 33.00, 'expense', 'Viajes', '2026-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra 01 Saco de Comida Gatos x 15 Kg MiMascot', 85.00, 'expense', 'Comida', '2026-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Gl Pintura Base Gris / Materiales para Carpinteria Metalica / P', 60.00, 'expense', 'Gastos Varios', '2026-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Masilla Bonflex / Materiales para Carpinteria Metalica / Puerta', 15.00, 'expense', 'Gastos Varios', '2026-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Lijas 60 para Fe / Materiales para Carpinteria Metalica / Puert', 5.00, 'expense', 'Gastos Varios', '2026-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Chaufa + 01 Bebida Personal', 14.00, 'expense', 'Viajes', '2026-02-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Resarcimiento para Terceros - Reintegro de Alquileres - Por Akquikleres de Local que no se usa los S', 200.00, 'expense', 'Gastos Varios', '2026-02-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Demoliciones / Columneta 3er Nivel', 130.00, 'expense', 'Gastos Varios', '2026-02-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 8.50, 'expense', 'Transporte', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 05 Unds de Pan + 01 Menu + Cancha Perlada 500 gr', 15.00, 'expense', 'Viajes', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - 01 Lapicero Tinta Seca', 0.70, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - 01 Remachadora con Accesorios / Instalacion de Campana Extractor', 27.50, 'expense', 'Compras', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Disco Corte Asaki - Materiales Carpintera / Puerta Metalica acc', 4.50, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Disco Flap  - Materiales Carpintera / Puerta Metalica acceso a ', 5.50, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 04 Bisagras de 2" - Materiales Carpintera / Puerta Metalica acceso', 8.00, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - 04 Armmelas 2" / Materiales Instalacion de Campana Extractora Local Pequeño', 8.00, 'expense', 'Préstamos', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - 08 Tarugos Fisher / Materiales Instalacion de Campana Extractora Local Pequeñ', 1.60, 'expense', 'Préstamos', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - 01 Disco de Corte / Materiales Instalacion de Campana Extractora Local Pequeñ', 4.50, 'expense', 'Préstamos', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - 04 Arandelas / Materiales Instalacion de Campana Extractora Local Pequeño', 1.00, 'expense', 'Préstamos', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - 04 Pernos 1/4" x 1/2" C/C / Materiales Instalacion de Campana Extractora Loca', 2.80, 'expense', 'Préstamos', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - 08 Mts de Cadena 3/16" / Materiales Instalacion de Campana Extractora Local P', 56.00, 'expense', 'Préstamos', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Plancha Drywall RH / Materiales Columneta 3er Nivel', 44.00, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 100 Tornillos 1 x 6 Punta Broca para Drywall / Materiales Columnet', 5.00, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Parantes Metalicos / Materiales Columneta 3er Nivel', 23.60, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 200 Tornillos 1 x 6 Punta Broca para Drywall / Materiales Columnet', 10.00, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 100  Tornillos de 1" con Cabeza Punto Cruz / Materiales Columneta ', 7.00, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Cinta Masketing 1" - Materiales Carpintera / Puerta Metalica ac', 4.50, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 5.00, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pago de Mano de Obra Instalacion de Campana Extractora Local Pequeño 2do Nive', 100.00, 'expense', 'Préstamos', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Puerta Metalica acceso a 4to Nivel / A Cta 20', 200.00, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Carpinteria / Puerta Metalica acceso a 4to Ni', 50.00, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - 1/2 Pollo a la Brasa + 01 Jarra de Jugo Maracuya', 59.00, 'expense', 'Gastos Varios', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Picaporte N# 03 / Materiales para Carpinteria Metalica - Puerta', 6.50, 'expense', 'Gastos Varios', '2026-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Disco de Corte Norton / Materiales para Carpinteria Metalica - ', 5.50, 'expense', 'Gastos Varios', '2026-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Puerta Metalica acceso a 4to Nivel / Pago de ', 50.00, 'expense', 'Gastos Varios', '2026-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Menu', 10.00, 'expense', 'Viajes', '2026-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 830.00, 'expense', 'Depósitos', '2026-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materiales para Instalacion de Campana Extractora Local Pequeño 2do Nivel / I', 350.00, 'expense', 'Préstamos', '2026-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Transporte de Materiales para Instalacion de Tuberiras Campana Extractora 2do', 20.00, 'expense', 'Transporte', '2026-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materiales para Instalacion Campana + Tuberias Local Pequeño 2do Nivel', 9.50, 'expense', 'Préstamos', '2026-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pago Mano de Obra Instalacion de Tuberias de Camapana Extractora', 150.00, 'expense', 'Préstamos', '2026-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Menu + 01 Bebida Inca Kola 625 ml', 15.00, 'expense', 'Viajes', '2026-02-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Medicinas Cuellar V Jorge Eduardo', 4.30, 'expense', 'Salud', '2026-02-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Quinua + 01 Caldo de Gallina', 16.50, 'expense', 'Viajes', '2026-02-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - 01 Emoliente para el Higado', 4.00, 'expense', 'Salud', '2026-02-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Telefono / Cuellar V Jorge Eduardo', 3.00, 'expense', 'Servicios', '2026-02-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pago Mano de Obra Instalacion de Tuberias de Camapana Extractora', 250.00, 'expense', 'Préstamos', '2026-02-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pago Mano de Obra Instalacion de Ducto de Ventilacion', 50.00, 'expense', 'Préstamos', '2026-02-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 03 Unds + 01 Menu en Vittorio + 01 Agua Mineral 03 Lts + 02 Galletas de Agua', 16.10, 'expense', 'Viajes', '2026-02-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Retiro de Escombros', 15.00, 'expense', 'Gastos Varios', '2026-02-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Tarro de Leche + 01 Menu Restaurant Lucmin', 9.50, 'expense', 'Viajes', '2026-02-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Menu', 11.00, 'expense', 'Viajes', '2026-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Suscripcion SimpliPDF', 3.66, 'expense', 'Servicios', '2026-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Suscripcion SimpliPDF', 3.48, 'expense', 'Servicios', '2026-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 1/2 Jarra de Jugo Granadilla', 3.50, 'expense', 'Viajes', '2026-02-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Menu + 01 Jarra Jugo de Granadilla', 13.50, 'expense', 'Viajes', '2026-02-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Jugo de Naranja + 01 Quinua + 1/2 Porcio de Arroz + 01 Jarra Jugo de Granadilla', 12.00, 'expense', 'Viajes', '2026-02-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Medicinales Herbales para Higado Cuellar V Jorge Eduardo', 38.00, 'expense', 'Salud', '2026-02-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago Suscripcion Mensual TeraBox Ampliacion 02 Tb Disco Virtual', 14.52, 'expense', 'Servicios', '2026-02-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel  / Ramos V Teofano Mag', 1000.00, 'expense', 'Depósitos', '2026-02-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago Mano de Obra Traslado de Router Plan Win desde 2do Nivl a 4to Nivel', 50.00, 'expense', 'Transporte', '2026-02-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de 5a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (', 265.00, 'expense', 'Equipos', '2026-02-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - 3a Cuota Prestamo Compartamos S/. 6,000.00.=', 664.80, 'expense', 'Préstamos', '2026-02-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 0.70, 'expense', 'Transporte', '2026-02-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Raspadilla + 01 Sopa', 9.00, 'expense', 'Viajes', '2026-02-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago por Organizaciones Politicas Banco de la Nacion', 20.30, 'expense', 'Trámites', '2026-02-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Sopa', 5.00, 'expense', 'Viajes', '2026-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Sopa', 5.00, 'expense', 'Viajes', '2026-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Sopa Wantan', 6.00, 'expense', 'Viajes', '2026-02-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Combinado + 01 Bebida Inka Kola 01 Lt + 01 Sopa', 25.00, 'expense', 'Viajes', '2026-02-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Sopa + Pan 05 Unds', 7.00, 'expense', 'Viajes', '2026-02-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 02 Huevos + 01 Sopa', 6.80, 'expense', 'Viajes', '2026-02-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 03 Unds', 0.70, 'expense', 'Viajes', '2026-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2026-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.00, 'expense', 'Viajes', '2026-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2026', 3.40, 'expense', 'Servicios', '2026-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Win Feb 2026', 69.00, 'expense', 'Servicios', '2026-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb 2026', 347.80, 'expense', 'Servicios', '2026-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 02 Huevos + 01 Sopa', 6.80, 'expense', 'Viajes', '2026-02-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 02 Huevos', 1.80, 'expense', 'Viajes', '2026-03-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Menu', 11.00, 'expense', 'Viajes', '2026-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres de Inmuebles - Escuela KFG 3er Nivel', 500.00, 'expense', 'Depósitos', '2026-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 961862207', 3.00, 'expense', 'Comunicaciones', '2026-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Inmuebles - Devolucion de Mes Garantia Clases Taller de Oratoria', 500.00, 'expense', 'Devoluciones', '2026-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Inmuebles - Devolucion de Mes Garantia Clases Taller de Oratoria', 200.00, 'expense', 'Devoluciones', '2026-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras de Viveres en Supermercados Mass', 11.90, 'expense', 'Viajes', '2026-03-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras de Viveres en Supermercados Mass', 24.60, 'expense', 'Viajes', '2026-03-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Sopa', 5.00, 'expense', 'Viajes', '2026-03-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Sopa', 5.00, 'expense', 'Viajes', '2026-03-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Sopa', 5.00, 'expense', 'Viajes', '2026-03-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Menu', 10.00, 'expense', 'Viajes', '2026-03-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Retiro de Cta Ahorros M/N Interbank', 50.00, 'expense', 'Depósitos', '2026-03-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Velasquez A Juana Esperanza', 10.00, 'expense', 'Servicios', '2026-03-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Menu', 11.00, 'expense', 'Viajes', '2026-03-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Tamales + 01 Sopa + 01 Chaufa', 21.00, 'expense', 'Viajes', '2026-03-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 05 Platanos + 01 Menu', 12.00, 'expense', 'Viajes', '2026-03-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Menu', 11.00, 'expense', 'Viajes', '2026-03-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres de Inmuebles - Mes Adelantado Chifa Restaurant Lunney', 1000.00, 'expense', 'Depósitos', '2026-03-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Yape', 212.27, 'expense', 'Préstamos', '2026-03-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Traslado de Menajes de Escuela KFG para desfile en CC Merca2', 8.00, 'expense', 'Transporte', '2026-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 02 Tamales + 01 Sopa de Menu + 1/2 Lt de Jugo de Granadilla', 18.50, 'expense', 'Viajes', '2026-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Visita a Discoteca Callao Club', 3.00, 'expense', 'Transporte', '2026-03-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 03 Tamales + Compras en Mcdo Bs As + 01 Raspadilla + 01 Sopa de Menu', 51.40, 'expense', 'Viajes', '2026-03-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - MobiTrace', 6.55, 'expense', 'Servicios', '2026-03-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 03 Paltas + 02 Tamales', 8.00, 'expense', 'Viajes', '2026-03-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Suscripcion Semanal a Codewall Dijital Hizmeter', 14.96, 'expense', 'Servicios', '2026-03-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Suscripcion Semanal a Codewall Dijital Hizmeter', 27.65, 'expense', 'Servicios', '2026-03-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de  Servicios Prestados por Terceros', 60.00, 'expense', 'Servicios', '2026-03-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.00, 'expense', 'Viajes', '2026-03-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.50, 'expense', 'Transporte', '2026-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.00, 'expense', 'Viajes', '2026-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel / Ramos V Teofano Magn', 1000.00, 'expense', 'Depósitos', '2026-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de Adelanto en Efectivo Bco Interbank / Cuellar V Jorge Eduardo', 1048.00, 'expense', 'Préstamos', '2026-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de Adelanto en Efectivo Bco Interbank / Cuellar V Jorge Eduardo', 6.00, 'expense', 'Préstamos', '2026-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Costos por Envios de Dinero - Deposto de S/. 1,046.00.= en Ct Ahorros M/N Interbank', 1.00, 'expense', 'Gastos Varios', '2026-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.00, 'expense', 'Viajes', '2026-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Sopa de Menu', 6.00, 'expense', 'Viajes', '2026-03-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 961 862 207', 3.00, 'expense', 'Comunicaciones', '2026-03-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.00, 'expense', 'Viajes', '2026-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 03 Unds', 0.60, 'expense', 'Viajes', '2026-03-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.00, 'expense', 'Viajes', '2026-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Jabon de Tocador', 1.50, 'expense', 'Gastos Varios', '2026-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Google Goozilla Family', 3.66, 'expense', 'Servicios', '2026-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Google Finf my Phone', 2.20, 'expense', 'Servicios', '2026-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Calderon L Jhon', 20.00, 'expense', 'Préstamos', '2026-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.00, 'expense', 'Viajes', '2026-03-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.00, 'expense', 'Viajes', '2026-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 1/2 Jarra Jugo de Granadilla', 4.50, 'expense', 'Viajes', '2026-03-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Google Goozilla Family', 44.63, 'expense', 'Servicios', '2026-03-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 05 Panes + 02 Tamales', 5.00, 'expense', 'Viajes', '2026-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito de 02 Euros a Cuenta Wise, para habilitarla', 12.04, 'expense', 'Depósitos', '2026-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 961 862 207', 3.00, 'expense', 'Comunicaciones', '2026-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - De Iglesia Tabernaculo a Garatea / Ramos S Irma', 3.00, 'expense', 'Transporte', '2026-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 05 Panes + 02 Huevos + 01 Chaufa  + 1/2 Lt Jugo de Granadilla', 11.80, 'expense', 'Viajes', '2026-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 05 Panes + Compras en Mcdo. Bs As', 31.00, 'expense', 'Viajes', '2026-03-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 1/2 Jarra de Jugo Granadilla', 3.50, 'expense', 'Viajes', '2026-03-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Consumo Energia Electrica Feb 2026 Chifa Way Sek / A Cta 235 Pendiente ', 75.00, 'expense', 'Servicios', '2026-03-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Mar 2026', 376.40, 'expense', 'Servicios', '2026-03-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2024', 3.40, 'expense', 'Servicios', '2026-03-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 05 Panes', 1.00, 'expense', 'Viajes', '2026-03-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Win Mar 2026', 69.00, 'expense', 'Servicios', '2026-03-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Cuellar G Gustavo A', -300.00, 'expense', 'Préstamos', '2023-11-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Cuellar G Gustavo A', -300.00, 'expense', 'Préstamos', '2023-12-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Cuellar G Gustavo A', -3.20, 'expense', 'Préstamos', '2024-02-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -200.00, 'expense', 'Devoluciones', '2024-08-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Calderon L John', -130.00, 'expense', 'Préstamos', '2024-09-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios - Retiro de Cta Ahorros BCP', -50.00, 'expense', 'Devoluciones', '2024-10-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia - Comisiones Bancarias por Retiro Efectivo Cancelacion de Prestamo MYPE BCP', -0.60, 'expense', 'Préstamos', '2024-10-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -20.00, 'expense', 'Devoluciones', '2024-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Calderon L John', -10.00, 'expense', 'Préstamos', '2024-12-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -32.99, 'expense', 'Devoluciones', '2024-12-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia -Transferencia Interbancaria desde Yape / Cuellar G Gustavo Adolfo', -4.50, 'expense', 'Ajustes', '2024-12-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -68.00, 'expense', 'Devoluciones', '2025-01-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -10.00, 'expense', 'Devoluciones', '2025-01-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -55.00, 'expense', 'Devoluciones', '2025-01-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -39.90, 'expense', 'Devoluciones', '2025-01-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -374.40, 'expense', 'Devoluciones', '2025-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -175.00, 'expense', 'Devoluciones', '2025-01-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -402.35, 'expense', 'Devoluciones', '2025-01-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', -1.00, 'expense', 'Ajustes', '2025-01-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -17.00, 'expense', 'Devoluciones', '2025-01-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -282.00, 'expense', 'Devoluciones', '2025-01-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -90.00, 'expense', 'Devoluciones', '2025-01-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -550.05, 'expense', 'Devoluciones', '2025-01-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -95.40, 'expense', 'Devoluciones', '2025-01-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -154.40, 'expense', 'Devoluciones', '2025-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -100.00, 'expense', 'Devoluciones', '2025-01-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -30.00, 'expense', 'Devoluciones', '2025-01-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios (Efectivo entregado a Cuellar G Gustavo Adolfo)', -200.00, 'expense', 'Devoluciones', '2025-01-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -166.00, 'expense', 'Devoluciones', '2025-01-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -113.80, 'expense', 'Devoluciones', '2025-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -30.00, 'expense', 'Devoluciones', '2025-01-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -70.00, 'expense', 'Devoluciones', '2025-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -10.00, 'expense', 'Devoluciones', '2025-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -12.60, 'expense', 'Devoluciones', '2025-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -50.00, 'expense', 'Devoluciones', '2025-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', -70.00, 'expense', 'Ajustes', '2025-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -330.60, 'expense', 'Devoluciones', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -85.00, 'expense', 'Devoluciones', '2025-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -19.00, 'expense', 'Devoluciones', '2025-02-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -530.00, 'expense', 'Devoluciones', '2025-02-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -480.00, 'expense', 'Devoluciones', '2025-02-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -542.50, 'expense', 'Devoluciones', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -79.00, 'expense', 'Devoluciones', '2025-02-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -195.00, 'expense', 'Devoluciones', '2025-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -24.80, 'expense', 'Devoluciones', '2025-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -102.70, 'expense', 'Devoluciones', '2025-02-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -250.00, 'expense', 'Devoluciones', '2025-02-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -289.00, 'expense', 'Devoluciones', '2025-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Devolucion por no colocar Ojalillos al Letrero Exterior de Modelaje y Etiq', -9.00, 'expense', 'Devoluciones', '2025-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', -0.70, 'expense', 'Ajustes', '2025-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -85.00, 'expense', 'Devoluciones', '2025-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -12.00, 'expense', 'Devoluciones', '2025-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -23.00, 'expense', 'Devoluciones', '2025-03-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -34.90, 'expense', 'Devoluciones', '2025-03-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Calderon L Jhon / Pagos a Cuenta: 500.00.= + 200.00.= + 200.00.= + 100.00.', -100.00, 'expense', 'Préstamos', '2025-03-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -5.00, 'expense', 'Devoluciones', '2025-03-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -59.00, 'expense', 'Devoluciones', '2025-03-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -3.00, 'expense', 'Devoluciones', '2025-03-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -56.00, 'expense', 'Devoluciones', '2025-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -2.00, 'expense', 'Devoluciones', '2025-03-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -22.40, 'expense', 'Devoluciones', '2025-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -4.50, 'expense', 'Devoluciones', '2025-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -560.10, 'expense', 'Devoluciones', '2025-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -142.60, 'expense', 'Devoluciones', '2025-03-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -169.00, 'expense', 'Devoluciones', '2025-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -265.00, 'expense', 'Devoluciones', '2025-03-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -112.99, 'expense', 'Devoluciones', '2025-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -30.00, 'expense', 'Devoluciones', '2025-03-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -557.00, 'expense', 'Devoluciones', '2025-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -15.80, 'expense', 'Devoluciones', '2025-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -165.00, 'expense', 'Devoluciones', '2025-03-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -5.80, 'expense', 'Devoluciones', '2025-03-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -54.10, 'expense', 'Devoluciones', '2025-04-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -35.00, 'expense', 'Devoluciones', '2025-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -5.00, 'expense', 'Devoluciones', '2025-04-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -50.00, 'expense', 'Devoluciones', '2025-04-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Calderon L Jhon', -50.00, 'expense', 'Préstamos', '2025-04-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -30.00, 'expense', 'Devoluciones', '2025-04-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Calderon L Jhon', -30.00, 'expense', 'Préstamos', '2025-04-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -85.50, 'expense', 'Devoluciones', '2025-04-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -377.50, 'expense', 'Devoluciones', '2025-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -39.30, 'expense', 'Devoluciones', '2025-04-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -12.00, 'expense', 'Devoluciones', '2025-04-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -25.40, 'expense', 'Devoluciones', '2025-04-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -30.00, 'expense', 'Devoluciones', '2025-04-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -10.00, 'expense', 'Devoluciones', '2025-04-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -13.00, 'expense', 'Devoluciones', '2025-04-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -31.81, 'expense', 'Devoluciones', '2025-04-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -15.00, 'expense', 'Devoluciones', '2025-04-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -78.50, 'expense', 'Devoluciones', '2025-04-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -32.99, 'expense', 'Devoluciones', '2025-04-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -57.00, 'expense', 'Devoluciones', '2025-04-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -6.00, 'expense', 'Devoluciones', '2025-04-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -31.00, 'expense', 'Devoluciones', '2025-05-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -60.00, 'expense', 'Devoluciones', '2025-05-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -88.50, 'expense', 'Devoluciones', '2025-05-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -120.20, 'expense', 'Devoluciones', '2025-05-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -5.00, 'expense', 'Devoluciones', '2025-05-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -7.00, 'expense', 'Devoluciones', '2025-05-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -49.70, 'expense', 'Devoluciones', '2025-05-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -53.00, 'expense', 'Devoluciones', '2025-05-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -110.10, 'expense', 'Devoluciones', '2025-05-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -118.45, 'expense', 'Devoluciones', '2025-05-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios - Transferencia Interbancaria desde Yape / Cuellar G Gustavo Adolfo', -20.00, 'expense', 'Depósitos', '2025-05-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -37.00, 'expense', 'Devoluciones', '2025-05-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -37.41, 'expense', 'Devoluciones', '2025-05-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Ginocchio Mutto Karla', -60.00, 'expense', 'Préstamos', '2025-05-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1213.10, 'expense', 'Devoluciones', '2025-05-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -30.00, 'expense', 'Devoluciones', '2025-05-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -27.10, 'expense', 'Devoluciones', '2025-05-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -411.10, 'expense', 'Devoluciones', '2025-05-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -20.00, 'expense', 'Devoluciones', '2025-05-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -75.00, 'expense', 'Devoluciones', '2025-06-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -750.00, 'expense', 'Devoluciones', '2025-06-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1185.00, 'expense', 'Devoluciones', '2025-06-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -178.90, 'expense', 'Devoluciones', '2025-06-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -40.00, 'expense', 'Devoluciones', '2025-06-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -8.86, 'expense', 'Devoluciones', '2025-06-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -275.00, 'expense', 'Devoluciones', '2025-06-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -30.00, 'expense', 'Devoluciones', '2025-06-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -44.00, 'expense', 'Devoluciones', '2025-06-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -48.80, 'expense', 'Devoluciones', '2025-06-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -300.00, 'expense', 'Devoluciones', '2025-06-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -60.00, 'expense', 'Devoluciones', '2025-06-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -94.29, 'expense', 'Devoluciones', '2025-06-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1611.00, 'expense', 'Devoluciones', '2025-06-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -9.89, 'expense', 'Devoluciones', '2025-06-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -36.30, 'expense', 'Devoluciones', '2025-06-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -535.67, 'expense', 'Devoluciones', '2025-06-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -147.90, 'expense', 'Devoluciones', '2025-06-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -252.50, 'expense', 'Devoluciones', '2025-06-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -46.00, 'expense', 'Devoluciones', '2025-06-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -54.00, 'expense', 'Devoluciones', '2025-06-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1289.50, 'expense', 'Devoluciones', '2025-06-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -181.50, 'expense', 'Devoluciones', '2025-06-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -2083.00, 'expense', 'Devoluciones', '2025-06-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -46.30, 'expense', 'Devoluciones', '2025-06-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -2250.00, 'expense', 'Devoluciones', '2025-06-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -80.00, 'expense', 'Devoluciones', '2025-07-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -397.00, 'expense', 'Devoluciones', '2025-07-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -250.00, 'expense', 'Devoluciones', '2025-07-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -146.35, 'expense', 'Devoluciones', '2025-07-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - Cambio de Pesos Chilenos en S/. 200.00.=', -200.00, 'expense', 'Devoluciones', '2025-07-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -570.00, 'expense', 'Devoluciones', '2025-07-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -55.00, 'expense', 'Devoluciones', '2025-07-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -149.70, 'expense', 'Devoluciones', '2025-07-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -618.00, 'expense', 'Devoluciones', '2025-07-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -360.40, 'expense', 'Devoluciones', '2025-07-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1020.10, 'expense', 'Devoluciones', '2025-07-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -791.30, 'expense', 'Devoluciones', '2025-07-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -488.00, 'expense', 'Devoluciones', '2025-07-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -12.00, 'expense', 'Devoluciones', '2025-07-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -2159.37, 'expense', 'Devoluciones', '2025-07-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1274.11, 'expense', 'Devoluciones', '2025-07-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -105.90, 'expense', 'Devoluciones', '2025-07-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -213.33, 'expense', 'Devoluciones', '2025-08-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -686.62, 'expense', 'Devoluciones', '2025-08-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -2090.00, 'expense', 'Devoluciones', '2025-08-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -174.90, 'expense', 'Devoluciones', '2025-08-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -462.58, 'expense', 'Devoluciones', '2025-08-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -892.00, 'expense', 'Devoluciones', '2025-08-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -114.00, 'expense', 'Devoluciones', '2025-08-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -68.00, 'expense', 'Devoluciones', '2025-08-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());