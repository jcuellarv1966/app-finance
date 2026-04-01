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

-- PART 3 OF 8
-- INSERTs 801 to 1200

INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 02 Plumones Tinta Indeleble', 5.40, 'expense', 'Compras', '2024-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago a Cuenta de 20 mil Stickers para Volantes', 40.00, 'expense', 'Compras', '2024-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-12-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Cable de Seguridad para Bicicleta', 14.00, 'expense', 'Compras', '2024-12-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 02 Sacos Tierra para Gatos 25 Kg', 74.00, 'expense', 'Gastos Varios', '2024-12-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago a Cuenta de 20 mil Stickers para Volantes', 30.00, 'expense', 'Compras', '2024-12-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago a Cuenta de 20 mil Stickers para Volantes', 30.00, 'expense', 'Compras', '2024-12-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Café + Pan', 3.50, 'expense', 'Viajes', '2024-12-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.70, 'expense', 'Viajes', '2024-12-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Transporte de 02 Sacos Tierra para Gatos 25 Kg', 30.00, 'expense', 'Transporte', '2024-12-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-12-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-12-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-12-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 104.50, 'expense', 'Viajes', '2024-12-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de Lavavajillas Ayudin x 700 gr', 6.50, 'expense', 'Gastos Varios', '2024-12-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 6.00, 'expense', 'Viajes', '2024-12-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-12-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 5.00, 'expense', 'Préstamos', '2024-12-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito 02 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2', 200.00, 'expense', 'Depósitos', '2024-12-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Nov 2024', 3.40, 'expense', 'Servicios', '2024-12-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2024', 85.90, 'expense', 'Servicios', '2024-12-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Yape', 51.07, 'expense', 'Préstamos', '2024-12-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo', 4.00, 'expense', 'Transporte', '2024-12-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-12-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 170.00, 'expense', 'Viajes', '2024-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 580.00, 'expense', 'Depósitos', '2024-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Pago de 02 Sesiones en Feriados / Cuellar G Gustavo Adolfo', 14.00, 'expense', 'Gastos Varios', '2024-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Pago de Plan Anual de Gimnasio / Cuellar G Gustavo Adolfo', 365.00, 'expense', 'Gastos Varios', '2024-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.50, 'expense', 'Viajes', '2024-12-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Win Dic 2024', 69.00, 'expense', 'Servicios', '2024-12-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Game Pass / Dic 2024 Cuellar G Gustavo Adolfo', 32.99, 'expense', 'Servicios', '2024-12-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.50, 'expense', 'Viajes', '2024-12-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-12-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Refaccion de Timon + Ajustes de Motocicleta Boxer / Cuellar G Gu', 150.00, 'expense', 'Transporte', '2024-12-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 60.00, 'expense', 'Depósitos', '2024-12-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales para Terceros - Compra de un Canguro porta objetos / Cuellar G Gustavo Adolfo', 30.00, 'expense', 'Gastos Varios', '2024-12-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Espejos Retrovisores + Bases + Ajuste Altura de Motocicle', 60.00, 'expense', 'Transporte', '2024-12-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Foco delantero para Motocicleta Boxer / Cuellar G Gustavo', 18.00, 'expense', 'Transporte', '2024-12-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Foco delantero + Cable Velocimetro + Mano de Obra Motocic', 40.00, 'expense', 'Transporte', '2024-12-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-12-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.00, 'expense', 'Depósitos', '2024-12-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.20, 'expense', 'Viajes', '2024-12-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 170.00, 'expense', 'Depósitos', '2024-12-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-12-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Helados 05 Lts 03 Sabores + Pan', 31.80, 'expense', 'Viajes', '2025-01-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 220.00, 'expense', 'Depósitos', '2025-01-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Filtro de Aceite Motocicleta Boxer 150 / Cuellar G Gustav', 8.00, 'expense', 'Transporte', '2025-01-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Kit de Pistas Motocicleta Boxer 150 / Cuellar G Gustavo A', 13.00, 'expense', 'Transporte', '2025-01-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Canastilla de Billas Motocicleta Boxer 150 / Cuellar G Gu', 8.00, 'expense', 'Transporte', '2025-01-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Cable de Velocimetro Motocicleta Boxer 150 / Cuellar G Gu', 15.00, 'expense', 'Transporte', '2025-01-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Mango derecho Motocicleta Boxer 150 / Cuellar G Gustavo A', 23.00, 'expense', 'Transporte', '2025-01-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 74.80, 'expense', 'Viajes', '2025-01-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 10.00, 'expense', 'Transporte', '2025-01-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.70, 'expense', 'Ajustes', '2025-01-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.00, 'expense', 'Viajes', '2025-01-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 100.00, 'expense', 'Depósitos', '2025-01-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.00, 'expense', 'Transporte', '2025-01-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Propaganda y Publicidad / Mano de Obra Colocacion Letrero de Oratoria', 10.00, 'expense', 'Compras', '2025-01-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Propaganda y Publicidad / Compra 01 Caja de Grapas', 5.00, 'expense', 'Compras', '2025-01-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2025-01-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Desde Caceres Aramayo hacia Terminal Terrestre', 4.00, 'expense', 'Transporte', '2025-01-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Psajes de Chimbote a Lima', 60.00, 'expense', 'Transporte', '2025-01-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Viaticos Pan + 01 Galleta de Soda / Cuellar V Jorge Eduardo', 2.00, 'expense', 'Viajes', '2025-01-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Cable USB Printer Epson L120', 7.00, 'expense', 'Compras', '2025-01-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo', 34.90, 'expense', 'Comunicaciones', '2025-01-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Telefono', 5.00, 'expense', 'Servicios', '2025-01-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Dpto La Victoria hacia CAL Sede Miraflores y despues hacia Av Wilson Cdra 14', 4.80, 'expense', 'Transporte', '2025-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Bebida Cifrut 1,50 Lt + Mortadela 250 gr + Queso Laminado Edam 440 gr + Pan 06 Unds', 37.60, 'expense', 'Viajes', '2025-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Viaticos  01 Galleta de Soda + 01 Bebida / Cuellar V Jorge Eduardo', 2.70, 'expense', 'Viajes', '2025-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Viaticos  01 Arroz Chaufa / Cuellar V Jorge Eduardo', 13.00, 'expense', 'Viajes', '2025-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Prestamos de Terceros Yape / Cuellar V Jorge Eduardo', 400.00, 'expense', 'Préstamos', '2025-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de 04 Cuotas Set -Oct - Nov - Dic 2024 Colegio Abogados de Lima / Cuellar G Gustavo ', 68.00, 'expense', 'Trámites', '2025-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de 12 Cuotas Ene a Dic 2025 Colegio Abogados de Lima / Cuellar G Gustavo Adolfo', 187.80, 'expense', 'Trámites', '2025-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Constancia de Habilitacion CAL / Cuellar G Gustavo Adolfo', 38.00, 'expense', 'Trámites', '2025-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Reparacion de Brazo de Auriculares Sony M5', 30.00, 'expense', 'Compras', '2025-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Psajes de Lima a Chimbote', 40.00, 'expense', 'Transporte', '2025-01-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Viaticos  Pan 04 Unds / Cuellar V Jorge Eduardo', 1.00, 'expense', 'Viajes', '2025-01-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Frasco 500 gr Creatine / Cuellar G Gustavo Adolfo', 110.00, 'expense', 'Gastos Varios', '2025-01-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Kit de Pistas para Motocicleta Boxer 150 / Cuellar ', 35.00, 'expense', 'Transporte', '2025-01-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 02 Unds + 01 Cancha + Manzanas Verdes 01 Kg', 5.00, 'expense', 'Viajes', '2025-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra 01 Saco Alimentos MiMascot 09 Kg para Gatos', 58.00, 'expense', 'Gastos Varios', '2025-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra 01 Spray desinfectante + 01 Pastilla anti-bichos para Gatos', 25.00, 'expense', 'Gastos Varios', '2025-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Spray para eliminar Cucarachas y Hormigas', 18.00, 'expense', 'Gastos Varios', '2025-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Cancha + Pan 04 Unds', 3.00, 'expense', 'Viajes', '2025-01-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 80.00, 'expense', 'Depósitos', '2025-01-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Yape', 402.35, 'expense', 'Préstamos', '2025-01-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2025-01-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pollo Entero 03 Unds + Pan 02 Unds', 66.50, 'expense', 'Viajes', '2025-01-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 04 Unds', 1.00, 'expense', 'Viajes', '2025-01-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Huevos 60 Unds + 01 Lechucga + Ceboola de Cabeza 1,25 Kg', 30.00, 'expense', 'Viajes', '2025-01-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Arroz Chaufa + 01 Bebida', 17.00, 'expense', 'Viajes', '2025-01-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 100.00, 'expense', 'Depósitos', '2025-01-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2025-01-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Combustible para Mantenimiento Preventivo Moto Boxer 1', 5.00, 'expense', 'Compras', '2025-01-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Accesorios y Partes para Motocicleta Boxer 150', 42.00, 'expense', 'Transporte', '2025-01-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Mantenimiento Preventivo + Cambio de Aceite + Repracion de Viga ', 155.00, 'expense', 'Compras', '2025-01-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles - Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo', 40.00, 'expense', 'Transporte', '2025-01-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Par Auriculares Inalambricos +  01 Cable USB', 45.00, 'expense', 'Compras', '2025-01-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 6.00, 'expense', 'Transporte', '2025-01-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque + 01 Bebida', 15.00, 'expense', 'Viajes', '2025-01-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Cambio de Pantalla de Smartphone Redmi A3', 90.00, 'expense', 'Compras', '2025-01-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Portaceluar para Motocicleta Boxer 150', 12.00, 'expense', 'Transporte', '2025-01-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 190.82, 'expense', 'Viajes', '2025-01-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 359.23, 'expense', 'Gastos Varios', '2025-01-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 6.00, 'expense', 'Transporte', '2025-01-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2025-01-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque + 16 Limones + 01 Lechuga', 13.50, 'expense', 'Viajes', '2025-01-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Cancha', 2.00, 'expense', 'Viajes', '2025-01-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 160.00, 'expense', 'Depósitos', '2025-01-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Dic 2025', 91.90, 'expense', 'Servicios', '2025-01-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Dic 2024 - Ene 2025', 3.50, 'expense', 'Servicios', '2025-01-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito 02 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2', 326.00, 'expense', 'Depósitos', '2025-01-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 24.00, 'expense', 'Depósitos', '2025-01-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Huevos 30 Unds + Vienesas 01 Kg + Cebolla de Rabo', 47.50, 'expense', 'Viajes', '2025-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.00, 'expense', 'Depósitos', '2025-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 02 Desodorantes Rexona 150 ml', 28.40, 'expense', 'Gastos Varios', '2025-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Cuota Mensual Win', 69.00, 'expense', 'Servicios', '2025-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo', 10.00, 'expense', 'Servicios', '2025-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra 01 Par Guantes + 02 Betunes para Zapatos', 6.80, 'expense', 'Gastos Varios', '2025-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra 01 Acido Muriatico 01 Gl', 16.00, 'expense', 'Gastos Varios', '2025-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.30, 'expense', 'Ajustes', '2025-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds', 1.00, 'expense', 'Viajes', '2025-01-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 194.70, 'expense', 'Viajes', '2025-01-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pollo Entero 03 Unds 10.70 Kg', 64.20, 'expense', 'Viajes', '2025-01-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Unds', 2.00, 'expense', 'Viajes', '2025-01-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 01 Jabon Liquido + 01 Aspersor', 5.00, 'expense', 'Gastos Varios', '2025-01-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 160.00, 'expense', 'Depósitos', '2025-01-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de 3.20 mts X 7.20 mts', 100.00, 'expense', 'Compras', '2025-01-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Jarra Vidrio', 9.50, 'expense', 'Gastos Varios', '2025-01-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Bol Metalico', 9.50, 'expense', 'Gastos Varios', '2025-01-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Tabla de Picar', 5.80, 'expense', 'Gastos Varios', '2025-01-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de 3.20 mts X 7.20 mts', 125.00, 'expense', 'Compras', '2025-01-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 01 Pistola para Grapas + 01 Caja Grapas', 31.00, 'expense', 'Compras', '2025-01-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Colocacion de 10 Ojales Metalicos', 10.00, 'expense', 'Compras', '2025-01-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Lechugs + 01 Vainilla', 4.80, 'expense', 'Viajes', '2025-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 130.00, 'expense', 'Depósitos', '2025-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra 01 Fuente con Tapa + 01 Dispensador Aceite + 01 Embudo Pequeño', 50.00, 'expense', 'Gastos Varios', '2025-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 02 Pinzas para Cejas', 6.00, 'expense', 'Gastos Varios', '2025-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Set para Condimentos', 28.00, 'expense', 'Gastos Varios', '2025-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Portaplaca para Motocicleta Boxer 150 / Cuellar G Gust', 25.00, 'expense', 'Transporte', '2025-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 02 Kg Alambre 16', 12.00, 'expense', 'Compras', '2025-01-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago Mano de Obra Instalacion Panel Exterior de Oratoria / Estetica Person', 30.00, 'expense', 'Compras', '2025-01-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Carne de Res 500 gr + 01 Gelatina Washu + 01 Cancha', 19.00, 'expense', 'Viajes', '2025-01-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 70.00, 'expense', 'Depósitos', '2025-01-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 10 Unds', 2.00, 'expense', 'Viajes', '2025-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Pollos Enteros / Cuellar G Gustavo Adolfo', 43.50, 'expense', 'Viajes', '2025-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Huevos 60 Unidades / Cuellar G Gustavo Adolfo', 26.00, 'expense', 'Viajes', '2025-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.00, 'expense', 'Transporte', '2025-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 01 Clorox para Ropa + 01 Suavizente', 12.60, 'expense', 'Compras', '2025-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.70, 'expense', 'Viajes', '2025-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 80.00, 'expense', 'Depósitos', '2025-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.00, 'expense', 'Depósitos', '2025-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres por Locales 2do Nivel CEO Santa Ana', 300.00, 'expense', 'Depósitos', '2025-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 02 Lechugas + Limones 50 Unds + Platanos 15 Unds', 16.00, 'expense', 'Viajes', '2025-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago Mano de Obra Instalacion Panel Exterior de Oratoria / Estetica Person', 30.00, 'expense', 'Compras', '2025-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2025-02-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 100.00, 'expense', 'Depósitos', '2025-02-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 40.00, 'expense', 'Transporte', '2025-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago a Cuenta de 02 Espejos de 2,44 m x 1.80 m', 60.00, 'expense', 'Gastos Varios', '2025-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Pollos Enteros', 37.50, 'expense', 'Viajes', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Viveres en Mercado La Perla', 82.00, 'expense', 'Viajes', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Foco Delantero Moto Boxer 150 / Cuellar G Gustavo Adol', 20.00, 'expense', 'Compras', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Huevos 60 Unidades', 26.00, 'expense', 'Viajes', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 5,00 Kg de Cemento para Colocacion de 04 Puntos de Inter', 5.00, 'expense', 'Gastos Varios', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 08 Cajas Rectangulares para Colocacion de 04 Puntos de Inte', 8.00, 'expense', 'Gastos Varios', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Agua Gasificada 1,50 Lts San Mateo', 2.20, 'expense', 'Viajes', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Transferencia Yape a Cuellar G Gustavo Adolfo, para Cambio y Dar Vuelto', 100.00, 'expense', 'Depósitos', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 08 Tapas Ciegas + 01 Interuptor Simple para Colocacion de 0', 17.00, 'expense', 'Gastos Varios', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 16 Tornillos para Tapas Ciegas para Colocacion de 08 Puntos', 2.40, 'expense', 'Gastos Varios', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Colocacion de 04 Puntos de Interruptores ', 150.00, 'expense', 'Gastos Varios', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2025-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo', 35.00, 'expense', 'Comunicaciones', '2025-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Colocacion de 04 Puntos de Interruptores ', 50.00, 'expense', 'Gastos Varios', '2025-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2025-02-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 140.00, 'expense', 'Depósitos', '2025-02-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 02 Pastillas para Desparasitaje', 10.00, 'expense', 'Gastos Varios', '2025-02-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Portacelular para Moto Boxer 150 / Cuellar G Gustav', 19.00, 'expense', 'Compras', '2025-02-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2025-02-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Saldo Pendiente de 02 Espejos de 2,44 m x 1.80 m', 540.00, 'expense', 'Gastos Varios', '2025-02-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia - Perdida de Efectivo de Caja Chica / Cuellar G Gustavo Adolfo', 26.00, 'expense', 'Ajustes', '2025-02-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque', 10.00, 'expense', 'Viajes', '2025-02-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Papas 05 Kg + 01 Cancha + Aji Escabeche 500 gr + Pan 04 Unds', 10.00, 'expense', 'Viajes', '2025-02-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / A Cuenta S/. 480.00.= Saldo Pen', 480.00, 'expense', 'Gastos Varios', '2025-02-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 13.00, 'expense', 'Depósitos', '2025-02-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Gastos de Representacion / Cuellar G Gustavo Adolfo', 15.00, 'expense', 'Gastos Varios', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios -Compra 01 Portacelular para Moto Boxer 150 / Cuellar G Gsutavo Ad', 90.00, 'expense', 'Compras', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Billetera', 14.00, 'expense', 'Gastos Varios', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Arreglo Floral / Cuellar G Gustavo Adolfo', 10.00, 'expense', 'Mantenimiento', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Retiro en Efectivo / Compra Pan 08 Unds', 2.00, 'expense', 'Viajes', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Retiro en Efectivo / Compra 01 Jugo Naranja 1,50 Lt', 3.50, 'expense', 'Viajes', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Oring para Moto Boxer 150', 5.00, 'expense', 'Compras', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Sistema Arrastre + 01 Tapacorona de Catalina + 01 Acei', 378.00, 'expense', 'Compras', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo', 40.00, 'expense', 'Transporte', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 6.00, 'expense', 'Transporte', '2025-02-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 10 Inds + 01 Bebida Coca Cola 500 ml', 5.00, 'expense', 'Viajes', '2025-02-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 92.10, 'expense', 'Viajes', '2025-02-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.00, 'expense', 'Viajes', '2025-02-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 200.00, 'expense', 'Depósitos', '2025-02-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2025-02-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Cuota Mensual Win', 69.00, 'expense', 'Servicios', '2025-02-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo', 10.00, 'expense', 'Servicios', '2025-02-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2025-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 140.00, 'expense', 'Depósitos', '2025-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo', 40.00, 'expense', 'Transporte', '2025-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 19', 195.00, 'expense', 'Gastos Varios', '2025-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + Café', 5.00, 'expense', 'Viajes', '2025-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios -Reparaciones de Manubrio + Fijacion Patente + Fijacion Tubo de Es', 10.30, 'expense', 'Compras', '2025-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito 03 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2', 320.00, 'expense', 'Depósitos', '2025-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios -Soporte de Espejo Moto Boxer 150', 10.00, 'expense', 'Compras', '2025-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 02 cortauñas', 4.50, 'expense', 'Gastos Varios', '2025-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Canchas + Zanahorias 01 Kg', 5.00, 'expense', 'Viajes', '2025-02-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ene y Feb 2025', 95.30, 'expense', 'Servicios', '2025-02-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2025', 3.40, 'expense', 'Servicios', '2025-02-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 0.50, 'expense', 'Depósitos', '2025-02-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 80.00, 'expense', 'Depósitos', '2025-02-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Bolsa de Empaste para Paredes', 6.00, 'expense', 'Gastos Varios', '2025-02-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Lija para paredes', 2.00, 'expense', 'Gastos Varios', '2025-02-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.40, 'expense', 'Ajustes', '2025-02-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Cebolla de Rabo + 01 Pimenton', 3.00, 'expense', 'Viajes', '2025-02-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 110.00, 'expense', 'Depósitos', '2025-02-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Viveres + Compra 01 Paquete Galletas Soda + Pan 08 Unds', 119.80, 'expense', 'Viajes', '2025-02-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Llanta sin camara, para Moto Boxer 150', 197.00, 'expense', 'Compras', '2025-02-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Parchado de rueda trasera de Moto Boxer 150', 15.00, 'expense', 'Compras', '2025-02-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Agua Mineral 01 Lt + 01 Arroz Chaufa + 01 Bebida', 20.00, 'expense', 'Viajes', '2025-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de Modelaje y Etiqueta Social 3.00 mts X 7.00 mts', 112.00, 'expense', 'Compras', '2025-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Piton para Aro Metalico de Llanta trasera Moto Boxe', 5.00, 'expense', 'Compras', '2025-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago de Mano de Obra Instalacion de Llanta sin camara, trasera d', 10.00, 'expense', 'Compras', '2025-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de Modelaje y Etiqueta Social 3.00 mts X 7.00 mts', 112.00, 'expense', 'Compras', '2025-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Colocacion de 10 Ojales Metalicos a Letrero Exterior de Modelaje y Etiquet', 10.00, 'expense', 'Compras', '2025-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 02 Tablones de Madera para fijar Letrero Exterior de Modelaje y ', 40.00, 'expense', 'Compras', '2025-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Menus + Pan 04 Unds', 27.00, 'expense', 'Viajes', '2025-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 20 Arandelas + 05 Tornillos de 5/8" + 05 Tornillos de 6/8" + 01 ', 16.80, 'expense', 'Compras', '2025-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 10 Tarugos Naranjas', 2.00, 'expense', 'Compras', '2025-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Grapadora Trupper+ 01 Caja de Grapas', 45.00, 'expense', 'Compras', '2025-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Martillo', 18.00, 'expense', 'Compras', '2025-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Lija 150 al Agua + 01 Bolsa Empaste 05 Kg', 8.00, 'expense', 'Servicios', '2025-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Selladora para Pared 01 Gl / Pago de la Diferencia', 14.00, 'expense', 'Ajustes', '2025-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.00, 'expense', 'Viajes', '2025-02-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago Mano de Obra Instalacion Panel Exterior de Modelaje y Etiqueta Person', 50.00, 'expense', 'Compras', '2025-02-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 40.00, 'expense', 'Transporte', '2025-02-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 04 Unds', 1.00, 'expense', 'Viajes', '2025-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 129.00, 'expense', 'Depósitos', '2025-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de Pastillas para Desparasitaje de Gatos', 12.00, 'expense', 'Gastos Varios', '2025-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Queques + 01 Bebida + Pan 05 Unds', 8.00, 'expense', 'Viajes', '2025-03-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Menus / Cuellar G Gustavo Adolfo', 16.00, 'expense', 'Viajes', '2025-03-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo', 34.90, 'expense', 'Comunicaciones', '2025-03-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 79.00, 'expense', 'Depósitos', '2025-03-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes / Ginocchio M Karla', 5.00, 'expense', 'Transporte', '2025-03-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 171.30, 'expense', 'Viajes', '2025-03-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales para Terceros - Compra de 01 Tonador de Liquidos / Cuellar G Gustavo Adolfo', 12.50, 'expense', 'Gastos Varios', '2025-03-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Traslado a Lomas de La Paz por Aniversario de Amigo Fallecido', 10.00, 'expense', 'Transporte', '2025-03-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 15.00, 'expense', 'Transporte', '2025-03-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Mano de Obra Colocacion de 02 Parches a rueda trasera Moto Boxer', 20.00, 'expense', 'Compras', '2025-03-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Mototaxi para Llevar Llanta + Camara de Repuesta para Motocicleta Boxer 150', 8.00, 'expense', 'Transporte', '2025-03-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes -Pasajes para recoger a Aeillen', 5.00, 'expense', 'Transporte', '2025-03-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 40.00, 'expense', 'Transporte', '2025-03-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.30, 'expense', 'Ajustes', '2025-03-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 59.00, 'expense', 'Gastos Varios', '2025-03-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 120.00, 'expense', 'Depósitos', '2025-03-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 13.00, 'expense', 'Viajes', '2025-03-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 943378708', 3.00, 'expense', 'Comunicaciones', '2025-03-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 40.00, 'expense', 'Depósitos', '2025-03-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.30, 'expense', 'Viajes', '2025-03-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 5.00, 'expense', 'Depósitos', '2025-03-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 unds + 01 Cancha + 01 Paquetes Galletas de Soda', 9.00, 'expense', 'Viajes', '2025-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Refaccion Zapatos Colocar Tacon a Zapato + Pegar Base de Zapato + Cambiar Sue', 50.00, 'expense', 'Gastos Varios', '2025-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 40.00, 'expense', 'Transporte', '2025-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Limones 50 Unds  + Ajos 01 Paquete', 7.50, 'expense', 'Viajes', '2025-03-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 150.00, 'expense', 'Depósitos', '2025-03-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds', 1.00, 'expense', 'Viajes', '2025-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.00, 'expense', 'Depósitos', '2025-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Mantequilla 100 gr', 4.50, 'expense', 'Viajes', '2025-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Pastillas Ibuprofeno 20 Unds / Cuellar G Gustavo Adolfo', 1.80, 'expense', 'Salud', '2025-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 70.00, 'expense', 'Depósitos', '2025-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds', 1.00, 'expense', 'Viajes', '2025-03-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Refaccion Zapatos Colocar Tacon a Zapato + Pegar Base de Zapato + Cambiar Sue', 30.00, 'expense', 'Gastos Varios', '2025-03-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Vino + 01 Bebida Sprote 03 Lt + 02 Paquetes Galletas Soda', 22.10, 'expense', 'Viajes', '2025-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 70.00, 'expense', 'Depósitos', '2025-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de 1a Cuota de Prestamto S/. 5,000 de Banco Compartamos', 538.00, 'expense', 'Préstamos', '2025-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo / Cuellar g Gustavo Adolfo', 20.00, 'expense', 'Gastos Varios', '2025-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 50.00, 'expense', 'Transporte', '2025-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Transferencia Yape de Cuellar G Gustavo Adolfo', 110.00, 'expense', 'Depósitos', '2025-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 02 Tarros de Leche + 01 Mantequilla 100 gr + 01 Tortis 90 gr', 12.60, 'expense', 'Viajes', '2025-03-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb y Mar 2025', 96.60, 'expense', 'Servicios', '2025-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Mar 2025', 3.40, 'expense', 'Servicios', '2025-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Cuota Mensual Win', 69.00, 'expense', 'Servicios', '2025-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Saco de Arroz 48 Kg + 01 Queque', 150.00, 'expense', 'Viajes', '2025-03-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos', 115.00, 'expense', 'Gastos Varios', '2025-03-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 100.00, 'expense', 'Depósitos', '2025-03-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 72.70, 'expense', 'Viajes', '2025-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Pollos + Huevos 90 Unds', 58.00, 'expense', 'Viajes', '2025-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Game Pass / Mar 2025 Cuellar G Gustavo Adolfo', 32.99, 'expense', 'Servicios', '2025-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds', 1.00, 'expense', 'Viajes', '2025-03-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Caldo de Pollo + 01 Arroz Chaufa', 30.00, 'expense', 'Viajes', '2025-03-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.00, 'expense', 'Depósitos', '2025-03-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 10 Unds + 01 Sobre Café Altomayp 15 gr', 4.80, 'expense', 'Viajes', '2025-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.00, 'expense', 'Depósitos', '2025-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 25', 500.00, 'expense', 'Gastos Varios', '2025-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Par Auriculares Inalambricos Lenovo / Saldo Pendiente ', 50.00, 'expense', 'Compras', '2025-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios - Trasnferencias a Terceros / Yape a Cuellar G Gustavo Adolfo', 7.00, 'expense', 'Depósitos', '2025-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Cancha', 2.00, 'expense', 'Viajes', '2025-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Viveres en Supermercados Mass', 15.80, 'expense', 'Viajes', '2025-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 50.00, 'expense', 'Transporte', '2025-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago de Mantenimiento + Cambio de Aceite + Cambio Manija + Insta', 150.00, 'expense', 'Compras', '2025-03-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra e Instalacion de 01 Bujia', 15.00, 'expense', 'Compras', '2025-03-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 15.80, 'expense', 'Viajes', '2025-03-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 150.00, 'expense', 'Depósitos', '2025-03-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 10.00, 'expense', 'Depósitos', '2025-03-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 70.00, 'expense', 'Depósitos', '2025-03-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 29.10, 'expense', 'Viajes', '2025-04-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 0.', 25.00, 'expense', 'Gastos Varios', '2025-04-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 26.00, 'expense', 'Depósitos', '2025-04-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 1.00, 'expense', 'Depósitos', '2025-04-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 40.00, 'expense', 'Depósitos', '2025-04-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Par Auriculares Inalambricos Lenovo / Saldo Pendiente ', 50.00, 'expense', 'Compras', '2025-04-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 50.00, 'expense', 'Transporte', '2025-04-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 11 Unds', 2.00, 'expense', 'Viajes', '2025-04-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Bebida + Pack 02 Bocaditos + Pan', 19.20, 'expense', 'Viajes', '2025-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 35.00, 'expense', 'Depósitos', '2025-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.40, 'expense', 'Ajustes', '2025-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo', 35.00, 'expense', 'Comunicaciones', '2025-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan', 2.00, 'expense', 'Viajes', '2025-04-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 130.00, 'expense', 'Depósitos', '2025-04-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Transferencia Yape de Cuellar G Gustavo Adolfo', 5.00, 'expense', 'Depósitos', '2025-04-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 25 Limones', 4.00, 'expense', 'Viajes', '2025-04-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 45.00, 'expense', 'Depósitos', '2025-04-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 22.00, 'expense', 'Préstamos', '2025-04-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 28.00, 'expense', 'Préstamos', '2025-04-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque', 10.00, 'expense', 'Viajes', '2025-04-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 50.00, 'expense', 'Transporte', '2025-04-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 20.00, 'expense', 'Depósitos', '2025-04-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 30.00, 'expense', 'Préstamos', '2025-04-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 15.00, 'expense', 'Depósitos', '2025-04-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.00, 'expense', 'Transporte', '2025-04-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.00, 'expense', 'Viajes', '2025-04-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 20.00, 'expense', 'Depósitos', '2025-04-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 02 Sacos Tierra para Gatos 25 Kg', 80.00, 'expense', 'Gastos Varios', '2025-04-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.10, 'expense', 'Ajustes', '2025-04-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2025-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Papas 01 Kg', 3.00, 'expense', 'Viajes', '2025-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 250.00, 'expense', 'Depósitos', '2025-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pollo Entero 03 Unds / Cuellar G Gustavo Adolfo', 56.00, 'expense', 'Viajes', '2025-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Paneton 750 gr + 02 Paquetes Galletas Soda + 01 Café 100 gr', 20.00, 'expense', 'Viajes', '2025-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 20.00, 'expense', 'Transporte', '2025-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Filtro + 02 Gomitas Integrales + 01 Empaquetadura Cula', 90.00, 'expense', 'Compras', '2025-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Cuellar G Gustavo Adolfo', 1.50, 'expense', 'Transporte', '2025-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 4.00, 'expense', 'Depósitos', '2025-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds +  Viveres en Mcdo Bs As + Viveres en Supermercados Mas', 76.00, 'expense', 'Viajes', '2025-04-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 01 Pasta Lavavajilla 800 gr', 3.60, 'expense', 'Gastos Varios', '2025-04-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 190.00, 'expense', 'Depósitos', '2025-04-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Consulta Ficha RENIEC / Silva Olivares Rina Cesia', 4.50, 'expense', 'Trámites', '2025-04-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 50.00, 'expense', 'Transporte', '2025-04-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds', 1.00, 'expense', 'Viajes', '2025-04-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra 02 Esponjas de Metal', 2.00, 'expense', 'Gastos Varios', '2025-04-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 30.00, 'expense', 'Depósitos', '2025-04-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo', 10.00, 'expense', 'Servicios', '2025-04-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de Acido Muriatico 01 Gl', 20.00, 'expense', 'Gastos Varios', '2025-04-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compr de Pan 08 Unds', 2.00, 'expense', 'Viajes', '2025-04-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 15.40, 'expense', 'Viajes', '2025-04-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pollo y Especias para Pollo Broaster / Cuellar G Gustavo Adolfo', 10.00, 'expense', 'Viajes', '2025-04-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2025-04-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Transporte de 02 Sacos Tierra para Gatos 25 Kg', 30.00, 'expense', 'Transporte', '2025-04-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2025-04-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo', 10.00, 'expense', 'Depósitos', '2025-04-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Arroz Chaufa', 14.00, 'expense', 'Viajes', '2025-04-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Wow Banco Compartamos', 400.00, 'expense', 'Depósitos', '2025-04-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Compras en Supermercado Mass', 32.81, 'expense', 'Viajes', '2025-04-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo', 55.00, 'expense', 'Depósitos', '2025-04-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Pan 10 Unds', 3.00, 'expense', 'Viajes', '2025-04-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo', 58.00, 'expense', 'Depósitos', '2025-04-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Cuellar G Gustavo Adolfo', 10.00, 'expense', 'Viajes', '2025-04-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Refaccion de Sistema de Arrastre + Ajustes Moto Boxer 150', 15.00, 'expense', 'Compras', '2025-04-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo', 45.00, 'expense', 'Depósitos', '2025-04-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pitahaya 01 Kg', 10.00, 'expense', 'Viajes', '2025-04-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo Pendiente S/. 30.=', 40.00, 'expense', 'Gastos Varios', '2025-04-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque', 10.00, 'expense', 'Viajes', '2025-04-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Ron Emperador', 21.50, 'expense', 'Gastos Varios', '2025-04-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra de 01 Bebida Sprite 1,50 Lt', 7.00, 'expense', 'Gastos Varios', '2025-04-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 45.00, 'expense', 'Depósitos', '2025-04-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - 02 Pastillas Gasiovet', 2.00, 'expense', 'Salud', '2025-04-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Lactulosa 80 ml + Simetoma 09 Unds', 21.30, 'expense', 'Salud', '2025-04-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Equipo Volutrol + 01 Equipo Autoadhesivo', 7.50, 'expense', 'Salud', '2025-04-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - 01 Jarabe Latulosa', 11.20, 'expense', 'Salud', '2025-04-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Game Pass / Abr 2025 Cuellar G Gustavo Adolfo', 32.99, 'expense', 'Servicios', '2025-04-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Cuellar G Gustavo Adolfo', 20.00, 'expense', 'Viajes', '2025-04-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Cambio de Manubrio + Mano de Obra', 37.00, 'expense', 'Compras', '2025-04-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Mcdo Bs As', 64.20, 'expense', 'Viajes', '2025-04-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.00, 'expense', 'Depósitos', '2025-04-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.00, 'expense', 'Viajes', '2025-04-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 37.00, 'expense', 'Depósitos', '2025-04-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Ceviche + Queso Fresco 500 gr', 31.00, 'expense', 'Viajes', '2025-05-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 100.00, 'expense', 'Depósitos', '2025-05-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios -Cambio de Aceite Moto Boxer 150', 31.00, 'expense', 'Compras', '2025-05-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds', 1.00, 'expense', 'Viajes', '2025-05-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 50.00, 'expense', 'Transporte', '2025-05-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Vienesas 01 kg', 10.00, 'expense', 'Viajes', '2025-05-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo Pendiente S/. 0.0.=', 30.00, 'expense', 'Gastos Varios', '2025-05-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 30.00, 'expense', 'Depósitos', '2025-05-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.00, 'expense', 'Viajes', '2025-05-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());