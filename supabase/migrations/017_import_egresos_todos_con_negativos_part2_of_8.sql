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

-- PART 2 OF 8
-- INSERTs 401 to 800

INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Feb 2024 / Nuevo RUS', 20.00, 'expense', 'Gastos Varios', '2024-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Licuadora Oster base Metalica', 300.00, 'expense', 'Gastos Varios', '2024-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros / Internet - Pago de Plan Claro 400 Mb Internet Home + Internet Smartphone / Cu', 30.00, 'expense', 'Servicios', '2024-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.00, 'expense', 'Viajes', '2024-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 250.00, 'expense', 'Depósitos', '2024-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 25.00, 'expense', 'Viajes', '2024-03-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Rollo Papel Toalla', 2.50, 'expense', 'Gastos Varios', '2024-03-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2024-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros MN BCP', 500.00, 'expense', 'Depósitos', '2024-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01Hervidor Electrico 1,80 Lt', 28.00, 'expense', 'Gastos Varios', '2024-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago a Cuenta Disco Duro Kingston 4 Tb Nvme2', 300.00, 'expense', 'Compras', '2024-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 11.50, 'expense', 'Viajes', '2024-03-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compea 12 Ganchos para Cortinas', 2.00, 'expense', 'Gastos Varios', '2024-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Pago de Mano de Obra / Colocacion de 02 Rieles para Cortinas', 20.00, 'expense', 'Gastos Varios', '2024-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.50, 'expense', 'Viajes', '2024-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago Saldo Pendiente Duro Kingston 4 Tb Nvme2', 500.00, 'expense', 'Compras', '2024-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago Saldo Pendiente Duro Kingston 4 Tb Nvme2', 300.00, 'expense', 'Compras', '2024-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza . Compra de 01 Kit de Limpieza para PCs', 10.00, 'expense', 'Gastos Varios', '2024-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.10, 'expense', 'Ajustes', '2024-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + 01 Pizza Mediana', 13.50, 'expense', 'Viajes', '2024-03-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Packs Galletas + 01 Bolsa Plastica', 10.40, 'expense', 'Viajes', '2024-04-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 58.80, 'expense', 'Gastos Varios', '2024-04-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - Compra 500 Hojas A4 75 gr.', 11.50, 'expense', 'Gastos Varios', '2024-04-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Aro de Seguridad para Bicicleta', 15.00, 'expense', 'Compras', '2024-04-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Reserva de Nombre ante SUNARP / EducaMedia', 24.60, 'expense', 'Trámites', '2024-04-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-04-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 7.00, 'expense', 'Viajes', '2024-04-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Bebida 03 Lts + 01 Sandwich', 21.50, 'expense', 'Viajes', '2024-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 3.00, 'expense', 'Comunicaciones', '2024-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Tubo Galvanizado 02 x 02 x 1,50', 80.00, 'expense', 'Gastos Varios', '2024-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 04 Bisagras Metalicas', 8.00, 'expense', 'Gastos Varios', '2024-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de Soldadura Facilito 500 gr', 7.50, 'expense', 'Gastos Varios', '2024-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Pago de Mano de Obra / Instalacion de 04 Cordeles de Acero Galvanizado con So', 260.00, 'expense', 'Gastos Varios', '2024-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.50, 'expense', 'Viajes', '2024-04-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + 01 Bebida 03 Lts + 01 Arroz Chaufa', 19.00, 'expense', 'Viajes', '2024-04-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2024-04-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 18.00, 'expense', 'Viajes', '2024-04-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Lejia Color', 4.20, 'expense', 'Gastos Varios', '2024-04-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.50, 'expense', 'Viajes', '2024-04-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 9.30, 'expense', 'Viajes', '2024-04-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.10, 'expense', 'Ajustes', '2024-04-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.50, 'expense', 'Viajes', '2024-04-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-04-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Compra de Libor de Actas 200 Kjs + Registro de Asociados 100 Hjs', 27.30, 'expense', 'Trámites', '2024-04-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-04-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.00, 'expense', 'Viajes', '2024-04-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 6.00, 'expense', 'Viajes', '2024-04-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2024', 11.50, 'expense', 'Servicios', '2024-04-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb y Mar 2023', 82.20, 'expense', 'Servicios', '2024-04-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 0.50, 'expense', 'Transporte', '2024-04-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 152.50, 'expense', 'Viajes', '2024-04-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo', 400.00, 'expense', 'Depósitos', '2024-04-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-04-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Gutierrez Emily', 2.00, 'expense', 'Préstamos', '2024-04-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + Ajo Molido', 5.00, 'expense', 'Viajes', '2024-04-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo', 740.00, 'expense', 'Depósitos', '2024-04-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-04-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-04-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Cuellar G Gustavo Adolfo', 20.00, 'expense', 'Préstamos', '2024-04-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01Hervidor Electrico 1,80 Lt Pueso Mcod Bs As', 25.00, 'expense', 'Gastos Varios', '2024-04-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + 01 Café en Sobre 50 gr', 9.00, 'expense', 'Viajes', '2024-04-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Mar 2024 / Nuevo RUS', 20.00, 'expense', 'Gastos Varios', '2024-04-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-04-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - Compra de Tinta Negra 110 ml para Printer Epson L120', 13.00, 'expense', 'Gastos Varios', '2024-04-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-05-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.50, 'expense', 'Viajes', '2024-05-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-05-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-05-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.00, 'expense', 'Viajes', '2024-05-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-05-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-05-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-05-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Sandwich Hamburguesa c/. Tocino + Rodaja Piña', 19.00, 'expense', 'Viajes', '2024-05-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Abr 2024', 7.90, 'expense', 'Servicios', '2024-05-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Mar y Abr 2024', 84.00, 'expense', 'Servicios', '2024-05-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo', 300.00, 'expense', 'Depósitos', '2024-05-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.00, 'expense', 'Viajes', '2024-05-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Reserva de Nombre ante SUNARP / EducaMedia', 24.60, 'expense', 'Trámites', '2024-05-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 549.40, 'expense', 'Viajes', '2024-05-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-05-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-05-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas -Recarga de Celular Claro 943378708', 5.00, 'expense', 'Comunicaciones', '2024-05-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-05-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-05-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2024-05-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 390.40, 'expense', 'Viajes', '2024-05-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 39.50, 'expense', 'Gastos Varios', '2024-05-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 57.00, 'expense', 'Gastos Varios', '2024-05-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2024-05-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 02 Sal de Andrews', 1.20, 'expense', 'Salud', '2024-05-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago de 04 Cuotas de Celular de Tercero / Cuellar G Gustavo Adol', 500.00, 'expense', 'Compras', '2024-05-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago de 04 Cuotas de Celular de Tercero / Cuellar G Gustavo Adol', 300.00, 'expense', 'Compras', '2024-05-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago de 5ta Cuota de Celular de Tercero / Cuellar G Gustavo Adol', 216.00, 'expense', 'Compras', '2024-05-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Abr 2024 / Nuevo RUS', 20.00, 'expense', 'Gastos Varios', '2024-05-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 7.00, 'expense', 'Viajes', '2024-05-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo', 400.00, 'expense', 'Depósitos', '2024-05-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo', 500.00, 'expense', 'Depósitos', '2024-05-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.00, 'expense', 'Transporte', '2024-05-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Jugo Naranja + Pan 06 Unds', 9.00, 'expense', 'Viajes', '2024-05-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Huaraz', 30.00, 'expense', 'Transporte', '2024-05-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - PH', 1.30, 'expense', 'Gastos Varios', '2024-05-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Inmuebles - Alquiler Habitacion Hostal Tany', 30.00, 'expense', 'Gastos Varios', '2024-05-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-05-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Cambio de Promotro de CETPRO TEC DATA', 211.20, 'expense', 'Trámites', '2024-05-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Huaraz a Chimbote', 30.00, 'expense', 'Transporte', '2024-05-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2024-05-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-05-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-05-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2024-06-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-06-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-06-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-06-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2024-06-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-06-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago a Cuenta Constitucion Notarial de Asociacion Civil + Legalizacion Libro Actas y Padr', 100.00, 'expense', 'Trámites', '2024-06-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2024-06-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 330.00, 'expense', 'Depósitos', '2024-06-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-06-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 15.50, 'expense', 'Viajes', '2024-06-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-06-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo', 15.00, 'expense', 'Depósitos', '2024-06-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 04 Panes + 01 Palta', 2.50, 'expense', 'Viajes', '2024-06-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 8.00, 'expense', 'Gastos Varios', '2024-06-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 02 Tanales', 5.00, 'expense', 'Viajes', '2024-06-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Bebida Inka Kola 500 ml', 6.00, 'expense', 'Viajes', '2024-06-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Ajuste por Diferencia', 9.50, 'expense', 'Viajes', '2024-06-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP', 150.00, 'expense', 'Depósitos', '2024-06-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Cable USB para Printer Epson L120', 7.00, 'expense', 'Compras', '2024-06-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2024', 5.10, 'expense', 'Servicios', '2024-06-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica May y jun 2024', 93.70, 'expense', 'Servicios', '2024-06-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Panes +  01 Sandwich Hamburguesa', 11.00, 'expense', 'Viajes', '2024-06-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Win Jun 2024', 89.03, 'expense', 'Servicios', '2024-06-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de Saldo Pendiente / Constitucion Notarial de Asociacion Civil + Legalizacion Libro ', 450.00, 'expense', 'Trámites', '2024-06-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.90, 'expense', 'Viajes', '2024-06-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de Pastillas / Gutierrez Rodriguez Emily', 21.00, 'expense', 'Salud', '2024-06-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-06-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 50.00, 'expense', 'Préstamos', '2024-06-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.00, 'expense', 'Viajes', '2024-06-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito 9a Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos + Devo', 570.00, 'expense', 'Préstamos', '2024-06-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 229.80, 'expense', 'Viajes', '2024-06-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.00, 'expense', 'Viajes', '2024-06-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.50, 'expense', 'Viajes', '2024-06-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV May 2024 / Nuevo RUS', 20.00, 'expense', 'Gastos Varios', '2024-06-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2024-06-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Soldadura de 02 puntos en cable de Parlante de Equipo Stereo Son', 4.00, 'expense', 'Compras', '2024-06-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-06-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Paquete Fosforos', 2.50, 'expense', 'Viajes', '2024-06-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de Pasaporte Electronico / Cuellar V Jorge Eduardo', 120.90, 'expense', 'Trámites', '2024-06-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-06-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.50, 'expense', 'Viajes', '2024-06-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-06-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.20, 'expense', 'Viajes', '2024-06-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.00, 'expense', 'Viajes', '2024-07-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Colocacio de Vidrios de 8 mm color Gris a 02 Mesas', 148.20, 'expense', 'Gastos Varios', '2024-07-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2024-07-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-07-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Cambio de Conector de Smartphone Sony Xperia', 30.00, 'expense', 'Compras', '2024-07-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Cable USB para Smartphone Sony Xperia', 10.00, 'expense', 'Compras', '2024-07-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2024-07-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas -Recarga de Celular Claro 943378708', 5.00, 'expense', 'Comunicaciones', '2024-07-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Copia Literal de Partida Registral de Asociacion Educa Digital', 42.70, 'expense', 'Trámites', '2024-07-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de bandeja para Chip de Smartphone Sony Xperia', 25.00, 'expense', 'Compras', '2024-07-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.00, 'expense', 'Viajes', '2024-07-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de US$ - 170.00.= (TC S/. 3,79.=) / Cuellar V Jorge Eduardo', 644.30, 'expense', 'Gastos Varios', '2024-07-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 1/2 Pollo a la Brasa + 01 Bebida Inca Kola', 43.00, 'expense', 'Viajes', '2024-07-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-07-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Lima', 40.00, 'expense', 'Transporte', '2024-07-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Suscripcion Anual a Stocdocu', 141.78, 'expense', 'Gastos Varios', '2024-07-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Suscripcion Anual a Stocdocu', 0.24, 'expense', 'Gastos Varios', '2024-07-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Suscripcion Mensual a Scribd (Vence el 16 Ago 2024))', 27.69, 'expense', 'Gastos Varios', '2024-07-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2024-07-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.50, 'expense', 'Viajes', '2024-07-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.70, 'expense', 'Transporte', '2024-07-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Refaccion de Cierre de Mochila', 18.00, 'expense', 'Gastos Varios', '2024-07-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Jun y Jul 2024', 58.20, 'expense', 'Servicios', '2024-07-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2024', 3.50, 'expense', 'Servicios', '2024-07-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo', 400.00, 'expense', 'Depósitos', '2024-07-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 13.50, 'expense', 'Viajes', '2024-07-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-07-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2024-07-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.50, 'expense', 'Viajes', '2024-07-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Jun 2024 / Nuevo RUS', 20.00, 'expense', 'Gastos Varios', '2024-07-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo', 500.00, 'expense', 'Depósitos', '2024-07-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Desde Plaza Norte hacia Aeropuerto Jorge Chavez', 2.00, 'expense', 'Transporte', '2024-07-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Jugo 03 Lts', 8.00, 'expense', 'Viajes', '2024-07-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 3.00, 'expense', 'Comunicaciones', '2024-07-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de US$ - Compra de US$ 4.00.= (TC S/. 3.75.=)', 150.00, 'expense', 'Gastos Varios', '2024-07-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Reintegro para Viaje Santiago de Chile a Lima del 11-08-24 a las 05:30 AM', 161.24, 'expense', 'Transporte', '2024-08-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Libro Piñera Offshore', 34.47, 'expense', 'Educación', '2024-08-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Libro Piñera Historia de un Ascenso', 37.13, 'expense', 'Educación', '2024-08-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Pasajes desde Aeropuero Jorge Chavez a Terminal Plaza Norte', 4.00, 'expense', 'Transporte', '2024-08-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Desde Ovalo La Fanilia a Garatea', 5.00, 'expense', 'Transporte', '2024-08-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Bebida + 01 Paquete Chifles + 01 Snack 50 gr', 12.00, 'expense', 'Viajes', '2024-08-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte', 5.00, 'expense', 'Transporte', '2024-08-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Lima a Chimbote (02 Persona)', 40.00, 'expense', 'Transporte', '2024-08-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.50, 'expense', 'Ajustes', '2024-08-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2024-08-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 15.00, 'expense', 'Viajes', '2024-08-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 105.00, 'expense', 'Viajes', '2024-08-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Paquete Fosforos', 2.50, 'expense', 'Viajes', '2024-08-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Compra de Libro "Vladimiro - Vida y Tiempo de un Corruptor" de Luis Jochamow', 59.00, 'expense', 'Educación', '2024-08-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-08-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jul 2024', 3.40, 'expense', 'Servicios', '2024-08-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Jul y Jul 2024', 106.30, 'expense', 'Servicios', '2024-08-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.00, 'expense', 'Transporte', '2024-08-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.00, 'expense', 'Viajes', '2024-08-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.00, 'expense', 'Transporte', '2024-08-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-08-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.00, 'expense', 'Viajes', '2024-08-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.50, 'expense', 'Viajes', '2024-08-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 03 Alka Seltzers', 1.80, 'expense', 'Salud', '2024-08-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Colchon 02 Plazas + 01 Hervidor + 01 Olla Multifuncion', 50.00, 'expense', 'Compras', '2024-08-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 33.00, 'expense', 'Viajes', '2024-08-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Compra de Libro "El Espia Imperfecto" de Sally Bowin', 69.00, 'expense', 'Educación', '2024-08-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros MN BCP', 600.00, 'expense', 'Depósitos', '2024-08-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.20, 'expense', 'Ajustes', '2024-08-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque + 01 Jugo Naranaj 03 Lts', 17.00, 'expense', 'Viajes', '2024-08-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Paquete Cancha + 01 Pizza Familiar', 35.00, 'expense', 'Viajes', '2024-08-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Nov 2023 / Nuevo RUS', 20.00, 'expense', 'Gastos Varios', '2024-08-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo', 300.00, 'expense', 'Depósitos', '2024-08-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo', 200.00, 'expense', 'Depósitos', '2024-08-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Paquete Cancha + 01 Kg Vienesas', 11.00, 'expense', 'Viajes', '2024-08-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 57.00, 'expense', 'Gastos Varios', '2024-08-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Colchon 02 Plazas + 01 Hervidor + 01 Olla Multifuncion', 450.00, 'expense', 'Compras', '2024-08-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque + 01 Jugo Naranaj 03 Lts', 18.50, 'expense', 'Viajes', '2024-08-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Servicios de Limpieza 2do y 3er Niveles', 30.00, 'expense', 'Servicios', '2024-08-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2024-08-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2024-08-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Paquete de Cancha', 2.00, 'expense', 'Viajes', '2024-08-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 12 Tapers 400 ml', 96.00, 'expense', 'Gastos Varios', '2024-08-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Copia de 02 llaves Departsmento de Lima', 6.00, 'expense', 'Gastos Varios', '2024-08-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 03 Cebollas de Cabeza + 02 Paquetes Cancha + Pan', 8.50, 'expense', 'Viajes', '2024-08-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 01 Saco Tierra para Gatos 15 Kg + 01 Bandeja + 01 Pala', 100.00, 'expense', 'Gastos Varios', '2024-08-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 01 Comedero + 01 Peine para Gatos', 25.00, 'expense', 'Gastos Varios', '2024-08-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra 01 Saco de Comida Gatos x 09 Kg', 75.00, 'expense', 'Comida', '2024-08-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-08-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-08-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque + 02 Paquetes Cancha + 01 Jugo Naranaj 03 Lts', 24.00, 'expense', 'Viajes', '2024-08-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L John / Pago de Servicio Celular Movistar', 39.90, 'expense', 'Préstamos', '2024-09-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L John / Pago de Servicio Celular Movistar', 20.00, 'expense', 'Préstamos', '2024-09-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L John / Pago de SOAT', 66.90, 'expense', 'Préstamos', '2024-09-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Jugo Naranja 03 Lts + 01 Paquete Chifles + 02 Paquetes de Cancha', 18.00, 'expense', 'Viajes', '2024-09-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 12.50, 'expense', 'Transporte', '2024-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 108.58, 'expense', 'Viajes', '2024-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 8.00, 'expense', 'Gastos Varios', '2024-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 3.00, 'expense', 'Comunicaciones', '2024-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios Compra de Smartphone XIA Redmi A3 64 Gb', 389.00, 'expense', 'Compras', '2024-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Banco Interbank / Cuellar G Gustavo Adolfo', 2245.00, 'expense', 'Préstamos', '2024-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Tarjeta CENCOSUD Scotiabank / Cuellar G Gustavo Adolfo', 1375.00, 'expense', 'Préstamos', '2024-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de Interese x Prestamo Prendario / Equipo SONY Home Teather + 01 Boci', 24.00, 'expense', 'Préstamos', '2024-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Costos por Envios de Dinero', 5.00, 'expense', 'Gastos Varios', '2024-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2024-09-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2024-09-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Ago 2024', 3.40, 'expense', 'Servicios', '2024-09-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ago y Set 2024', 81.90, 'expense', 'Servicios', '2024-09-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 181.90, 'expense', 'Viajes', '2024-09-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + 10 Kg de Pollo', 80.10, 'expense', 'Viajes', '2024-09-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.00, 'expense', 'Transporte', '2024-09-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-09-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Funda + Mica para Pantalla de Smartphone Redmi A3', 25.00, 'expense', 'Trámites', '2024-09-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 12 Tapers 400 ml + Pasajes', 102.00, 'expense', 'Transporte', '2024-09-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-09-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Yape', 304.73, 'expense', 'Préstamos', '2024-09-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + 01 Paquete Cancha', 3.00, 'expense', 'Viajes', '2024-09-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales para Terceros - Compra 01 Manguera de Plastico / Cuellar G Gustavo Adolfo', 2.00, 'expense', 'Gastos Varios', '2024-09-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-09-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 07 Kg de Pescado Mono', 29.00, 'expense', 'Viajes', '2024-09-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2024-09-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-09-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Doctor Sol', 259.00, 'expense', 'Préstamos', '2024-09-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pago de Pollada Milagros / Cuellar G Gustavo A', 25.00, 'expense', 'Viajes', '2024-09-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-09-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-09-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 10.00, 'expense', 'Depósitos', '2024-09-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-09-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-09-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.50, 'expense', 'Transporte', '2024-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.50, 'expense', 'Transporte', '2024-09-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pago de Pollada Milagros / Cuellar G Gustavo A', 32.00, 'expense', 'Viajes', '2024-09-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-09-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Lima', 35.00, 'expense', 'Transporte', '2024-09-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-09-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Refaccion de Mochila', 2.00, 'expense', 'Gastos Varios', '2024-09-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2024-09-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-09-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 23.70, 'expense', 'Viajes', '2024-09-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Jabonera', 1.90, 'expense', 'Gastos Varios', '2024-09-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.00, 'expense', 'Transporte', '2024-09-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.00, 'expense', 'Viajes', '2024-09-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 10.10, 'expense', 'Viajes', '2024-10-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-10-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Lima a Chimbote', 40.00, 'expense', 'Transporte', '2024-10-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-10-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo', 10.00, 'expense', 'Depósitos', '2024-10-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Palta', 4.00, 'expense', 'Viajes', '2024-10-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Oct 2024', 3.40, 'expense', 'Servicios', '2024-10-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set y Oct 2024', 72.40, 'expense', 'Servicios', '2024-10-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 122.50, 'expense', 'Viajes', '2024-10-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 70.60, 'expense', 'Gastos Varios', '2024-10-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-10-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Cuellar G Gustavo Adolfo', 5.00, 'expense', 'Préstamos', '2024-10-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 1/8 de Limones', 1.50, 'expense', 'Viajes', '2024-10-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 25.00, 'expense', 'Depósitos', '2024-10-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 10.00, 'expense', 'Depósitos', '2024-10-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-10-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque', 10.00, 'expense', 'Viajes', '2024-10-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Combustbles de Motocicleta / Cuellar G Gustavo Adolfo', 30.00, 'expense', 'Transporte', '2024-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 20.00, 'expense', 'Viajes', '2024-10-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros Wow Financiera Compartamos', 80.00, 'expense', 'Depósitos', '2024-10-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta M/N BCP', 380.00, 'expense', 'Depósitos', '2024-10-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.00, 'expense', 'Transporte', '2024-10-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-10-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-10-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Cuellar G Gustavo Adolfo / Combustible de Motocicleta', 40.00, 'expense', 'Transporte', '2024-10-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-10-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.00, 'expense', 'Transporte', '2024-10-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Bebida', 4.00, 'expense', 'Viajes', '2024-10-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 62.40, 'expense', 'Viajes', '2024-10-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Combustbles de Motocicleta / Cuellar G Gustavo Adolfo', 60.00, 'expense', 'Transporte', '2024-10-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamos Yape', 51.56, 'expense', 'Préstamos', '2024-11-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.00, 'expense', 'Transporte', '2024-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.50, 'expense', 'Viajes', '2024-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 450.00, 'expense', 'Depósitos', '2024-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 14.00, 'expense', 'Transporte', '2024-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - E', 500.00, 'expense', 'Transporte', '2024-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - T', 500.00, 'expense', 'Transporte', '2024-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - T', 195.00, 'expense', 'Transporte', '2024-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - E', 5.00, 'expense', 'Transporte', '2024-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - T', 500.00, 'expense', 'Transporte', '2024-11-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.00, 'expense', 'Viajes', '2024-11-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-11-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.50, 'expense', 'Viajes', '2024-11-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 46.90, 'expense', 'Viajes', '2024-11-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Refaccion Cierre Casaca + 01 Hebilla para Correa', 20.00, 'expense', 'Gastos Varios', '2024-11-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo', 3.00, 'expense', 'Transporte', '2024-11-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Viaticos / Cuellar G Gustavo Adolfo', 20.00, 'expense', 'Viajes', '2024-11-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Remuneraciones Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo', 20.00, 'expense', 'Préstamos', '2024-11-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ajuste por Diferencia / Cuellar G Gustavo Adolfo', 0.40, 'expense', 'Préstamos', '2024-11-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo', 18.50, 'expense', 'Transporte', '2024-11-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Viaticos / Cuellar G Gustavo Adolfo', 20.00, 'expense', 'Viajes', '2024-11-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Remuneraciones Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo', 150.00, 'expense', 'Préstamos', '2024-11-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materailes de Oficina / Cuellar G Gustavo Adolfo (02 Millares de Papel Bond A', 25.00, 'expense', 'Préstamos', '2024-11-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 9.00, 'expense', 'Transporte', '2024-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 250.00, 'expense', 'Depósitos', '2024-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo', 50.00, 'expense', 'Gastos Varios', '2024-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 230.00, 'expense', 'Depósitos', '2024-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Game Pass / Nov 2024 Cuellar G Gustavo Adolfo', 32.99, 'expense', 'Servicios', '2024-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Localizador de Celular', 8.28, 'expense', 'Servicios', '2024-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo', 10.00, 'expense', 'Servicios', '2024-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Pago de Gimnasio / Cuellar G Gustavo Adolfo', 50.00, 'expense', 'Gastos Varios', '2024-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago a un Tercero por Cuellar G Gustavo Adolfo', 20.00, 'expense', 'Préstamos', '2024-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Win Nov 2024', 69.00, 'expense', 'Servicios', '2024-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov 2024', 84.60, 'expense', 'Servicios', '2024-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Oct - Nov 2024', 5.30, 'expense', 'Servicios', '2024-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Yape a Cuellar G Gustavo Adolfo', 10.00, 'expense', 'Depósitos', '2024-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.50, 'expense', 'Viajes', '2024-11-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Yape de Cuellar G Gustavo Adolfo a un tercero', 1.00, 'expense', 'Préstamos', '2024-11-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.00, 'expense', 'Transporte', '2024-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 01 Tarro Pegamento Terokal', 20.00, 'expense', 'Compras', '2024-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago por Instalacion Letrero Verano 2024', 20.00, 'expense', 'Compras', '2024-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2024-11-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 58.00, 'expense', 'Viajes', '2024-11-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 11.00, 'expense', 'Viajes', '2024-11-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.00, 'expense', 'Transporte', '2024-11-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.50, 'expense', 'Viajes', '2024-11-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Costos por Envios de Dinero', 1.00, 'expense', 'Gastos Varios', '2024-11-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 34.40, 'expense', 'Préstamos', '2024-12-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Refaccion de Motocicleta  Cambio de Palanca + Mano de Obra / Cuellar G Gustav', 60.00, 'expense', 'Transporte', '2024-12-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Combustbles de Motocicleta / Cuellar G Gustavo Adolfo', 40.00, 'expense', 'Transporte', '2024-12-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 400.00, 'expense', 'Depósitos', '2024-12-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Doctor Sol / Cuellar G Gustavo Adolfo', 123.88, 'expense', 'Préstamos', '2024-12-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo', 35.00, 'expense', 'Comunicaciones', '2024-12-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo', 10.00, 'expense', 'Servicios', '2024-12-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago a un Tercero por Cuellar G Gustavo Adolfo', 20.00, 'expense', 'Préstamos', '2024-12-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.60, 'expense', 'Transporte', '2024-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());