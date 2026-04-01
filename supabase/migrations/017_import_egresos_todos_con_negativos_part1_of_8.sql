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

-- PART 1 OF 8
-- INSERTs 1 to 400

INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 18.50, 'expense', 'Transporte', '2023-08-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales -Trasnporte de 03 Cajas + 02 Maletas de Lima a Chimbote', 165.00, 'expense', 'Transporte', '2023-08-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ropa y Accesorios  - Compra de 01 Buzo', 30.00, 'expense', 'Compras', '2023-08-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 24.50, 'expense', 'Viajes', '2023-08-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Refaccion de Conector de Celular + Compra 01 Cable USB', 30.00, 'expense', 'Compras', '2023-08-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 18.00, 'expense', 'Viajes', '2023-09-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 16.00, 'expense', 'Transporte', '2023-09-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 16.00, 'expense', 'Viajes', '2023-09-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 50.00, 'expense', 'Viajes', '2023-09-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Partide Defuncion Zegarra M Irene Juliana', 12.00, 'expense', 'Trámites', '2023-09-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - 01 Mica +  Scanneo de 02 Folios', 3.00, 'expense', 'Trámites', '2023-09-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Compra de 01 Chip Claro', 7.00, 'expense', 'Comunicaciones', '2023-09-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 20.00, 'expense', 'Transporte', '2023-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Partida de Matrimonio / Municipalidad Distrital del Santa', 18.60, 'expense', 'Trámites', '2023-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Certificado Negativo de Testamento / SUNARP', 12.00, 'expense', 'Trámites', '2023-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Certificado Negativo de Sucesion Intestada / SUNARP', 12.00, 'expense', 'Trámites', '2023-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Ficha RENIEC', 4.50, 'expense', 'Trámites', '2023-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Contitucion de Sucesion Intestada / Notaria Magan', 450.00, 'expense', 'Trámites', '2023-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 11.40, 'expense', 'Viajes', '2023-09-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 7.70, 'expense', 'Transporte', '2023-09-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Costos por Envios de Dinero -  Envio de US$ 417 a Cta Cte Bco Santander M/N pago de Tarjeta en Pesos', 2.20, 'expense', 'Gastos Varios', '2023-09-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2023', 4.40, 'expense', 'Servicios', '2023-09-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ago y Set 2023', 40.00, 'expense', 'Servicios', '2023-09-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Instalaciones Sanitarias SSHH 2do Nivel - Mae', 50.00, 'expense', 'Gastos Varios', '2023-09-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.00, 'expense', 'Transporte', '2023-09-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 13.50, 'expense', 'Viajes', '2023-09-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas - Compra 01 Balon Vacio + Surido de GLP', 126.00, 'expense', 'Gastos Varios', '2023-09-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas - Compra 01 Valvula + Manguera + 02 Abrazaderas', 18.00, 'expense', 'Gastos Varios', '2023-09-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Refrigerador LG', 1499.00, 'expense', 'Compras', '2023-09-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Taxi para Acarreo de Refrigerador LG desde Tiendas EFE hacia Casa', 15.00, 'expense', 'Transporte', '2023-09-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 7.70, 'expense', 'Transporte', '2023-09-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 172.20, 'expense', 'Viajes', '2023-09-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos -  01 Bebida de 03 Lts', 7.50, 'expense', 'Viajes', '2023-09-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Lima', 40.00, 'expense', 'Transporte', '2023-09-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.50, 'expense', 'Transporte', '2023-09-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 943378708', 3.00, 'expense', 'Comunicaciones', '2023-09-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes -Taxi Estacionamiento', 5.00, 'expense', 'Transporte', '2023-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Taxi desde Aeropuerto hacia Plaza Norte', 50.00, 'expense', 'Transporte', '2023-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte (02 Personas)', 10.00, 'expense', 'Transporte', '2023-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago de Colocacion Equipajes en Bus Lima a Chimbote', 1.50, 'expense', 'Transporte', '2023-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Lima a Chimbote (02 Persona)', 60.00, 'expense', 'Transporte', '2023-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago por Traslado de Equipos en Bus Interprovincial desde Lima a Chi', 40.00, 'expense', 'Transporte', '2023-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Taxi desde Cruce Nuevo Chimbote hacia Casa', 5.00, 'expense', 'Transporte', '2023-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.00, 'expense', 'Viajes', '2023-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 7.00, 'expense', 'Transporte', '2023-09-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 55.00, 'expense', 'Viajes', '2023-09-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 10.00, 'expense', 'Transporte', '2023-09-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 7.00, 'expense', 'Viajes', '2023-09-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Pack 02 Desodorantes para Axilas', 24.00, 'expense', 'Gastos Varios', '2023-09-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios - 01 Estante para Ropa / Cuellar G Gustavo ', 460.00, 'expense', 'Compras', '2023-09-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.90, 'expense', 'Viajes', '2023-09-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - 01 Sarten', 25.00, 'expense', 'Compras', '2023-09-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales para Empastado 3er Nivel', 24.00, 'expense', 'Gastos Varios', '2023-09-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 8.00, 'expense', 'Viajes', '2023-09-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales para Empastado 3er Nivel', 13.80, 'expense', 'Gastos Varios', '2023-09-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.00, 'expense', 'Transporte', '2023-09-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2023-09-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales para Pintura Paredes 3er Nivel', 55.00, 'expense', 'Gastos Varios', '2023-09-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 6.00, 'expense', 'Viajes', '2023-09-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 15.00, 'expense', 'Viajes', '2023-09-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 20.00, 'expense', 'Transporte', '2023-10-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 168.90, 'expense', 'Viajes', '2023-10-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Jugo Naranja 03 Lts', 6.50, 'expense', 'Viajes', '2023-10-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 08 Cajas Sinolit CPP + 03 Cintas Metricas', 444.50, 'expense', 'Gastos Varios', '2023-10-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 7.00, 'expense', 'Gastos Varios', '2023-10-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 1.30, 'expense', 'Ajustes', '2023-10-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 10.00, 'expense', 'Viajes', '2023-10-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Refaccion de Conector de Celular', 20.00, 'expense', 'Compras', '2023-10-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Bateria para Celular Samsung J2', 30.00, 'expense', 'Compras', '2023-10-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Ensamblaje de Bicicleta', 15.00, 'expense', 'Compras', '2023-10-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 04 Cajas Sinolit CPP', 214.00, 'expense', 'Gastos Varios', '2023-10-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 5.00, 'expense', 'Gastos Varios', '2023-10-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nive', 80.00, 'expense', 'Gastos Varios', '2023-10-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 124.80, 'expense', 'Viajes', '2023-10-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Mantenimiento Correctivo de Printer EPSON L120', 45.00, 'expense', 'Compras', '2023-10-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nive', 320.00, 'expense', 'Gastos Varios', '2023-10-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set y Oct 2023', 36.10, 'expense', 'Servicios', '2023-10-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Caja Fosforos', 0.30, 'expense', 'Viajes', '2023-10-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 03 Esponjas', 3.00, 'expense', 'Gastos Varios', '2023-10-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Gonzales Milagros', 3.00, 'expense', 'Préstamos', '2023-10-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2023', 14.50, 'expense', 'Servicios', '2023-10-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set  2023 / Velasquez A Juana', 23.20, 'expense', 'Servicios', '2023-10-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set  2023 / Velasquez A Juana', 33.50, 'expense', 'Servicios', '2023-10-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 45.81, 'expense', 'Viajes', '2023-10-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Llamadas Telefonicas -Recarga de Celular Claro / Cuellar G Gustavo A', 5.00, 'expense', 'Préstamos', '2023-10-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios - Compra 02 Espejos Retrovisores Motociclet', 28.00, 'expense', 'Transporte', '2023-10-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.89, 'expense', 'Transporte', '2023-10-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 10.00, 'expense', 'Transporte', '2023-10-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materiales Educativos - Pago de Curso Conciliacion Familia / Cuellar G Gustav', 250.00, 'expense', 'Préstamos', '2023-10-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 10.00, 'expense', 'Transporte', '2023-10-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.01, 'expense', 'Viajes', '2023-10-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materiales Educativos - Pago de Certificacion de Curso Conciliacion Familia /', 181.00, 'expense', 'Préstamos', '2023-10-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Trámites -  Duplicado de Tarjeta Debito Banco de la Nacion', 12.10, 'expense', 'Trámites', '2023-10-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Conpra de 10 Lijas para Empastado de 3er Nivel - Parte Delantera', 23.00, 'expense', 'Gastos Varios', '2023-10-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Conpra de 25 Lijas Circulares para Empastado de 3er Nivel - Parte ', 25.00, 'expense', 'Gastos Varios', '2023-10-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.90, 'expense', 'Transporte', '2023-10-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-10-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 5.00, 'expense', 'Comunicaciones', '2023-10-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 50.45, 'expense', 'Transporte', '2023-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Conpra de 08 Lijas para Empastado de 3er Nivel - Parte Delantera', 15.20, 'expense', 'Gastos Varios', '2023-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Caja Sinolit CPP / Empastado de Pasadizo + Accesos 3e', 53.90, 'expense', 'Gastos Varios', '2023-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 3.45, 'expense', 'Gastos Varios', '2023-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nive', 100.00, 'expense', 'Gastos Varios', '2023-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pago de Capital + S/. 200.00.= Intereses Mensuales Deuda por Motocicleta / Cu', 400.00, 'expense', 'Transporte', '2023-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios - Pago de Saldo Pendiente Deuda por Motocic', 1850.00, 'expense', 'Transporte', '2023-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.50, 'expense', 'Transporte', '2023-10-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-10-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado de Pasadizo y Accesos 3e', 200.00, 'expense', 'Gastos Varios', '2023-10-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 13.00, 'expense', 'Viajes', '2023-10-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros -Adelanto para Tramite Licencia de Conducir B2C / Cuellar G Gustavo Adolfo', 100.00, 'expense', 'Préstamos', '2023-10-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-10-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-10-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Tramites Examen Psicologico Certificacion Curso Conciliacion / Cuellar G Gust', 50.00, 'expense', 'Trámites', '2023-10-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Gastos Medicos Medicinas Cuellar G Gustavo A', 50.00, 'expense', 'Salud', '2023-10-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales', 304.50, 'expense', 'Gastos Varios', '2023-10-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 3.00, 'expense', 'Gastos Varios', '2023-10-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2023-10-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Tramite Pago Saldo Pendiente Licencia de Conducir B2 / Cuellar G Gustavo A', 160.00, 'expense', 'Préstamos', '2023-10-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Envio desde Yungay hasta Chimbote de Licencia de Conduir B2 / Cuellar G Gusta', 10.00, 'expense', 'Préstamos', '2023-10-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasaje Chimbote a Lima', 85.00, 'expense', 'Transporte', '2023-10-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.90, 'expense', 'Viajes', '2023-10-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas -Recarga de Celular Claro / Cuellar V Jorge E', 5.00, 'expense', 'Comunicaciones', '2023-10-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales', 217.50, 'expense', 'Gastos Varios', '2023-10-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios Auto Siniestrado / Cuellar G Gustavo A', 345.00, 'expense', 'Compras', '2023-10-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios Mantenimiento Motocicleta Siniestrada / Cue', 52.00, 'expense', 'Transporte', '2023-10-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 13.00, 'expense', 'Transporte', '2023-10-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-10-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Pack 05 Maquinas de Afeitar Shick Exacta 03 Hojas + 01 Paquete Fosfors', 21.49, 'expense', 'Gastos Varios', '2023-10-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 05 Curitas / Cuellar V Jorge', 0.50, 'expense', 'Salud', '2023-10-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios - Costo de Transaccion Interbancaria', 4.00, 'expense', 'Gastos Varios', '2023-10-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Saldo Pendiente Pinturas Parte Delantera + Pasadizos + Acceso', 200.00, 'expense', 'Gastos Varios', '2023-10-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 21.50, 'expense', 'Transporte', '2023-10-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 23.00, 'expense', 'Viajes', '2023-10-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 05 Curitas / Cuellar V Jorge', 1.00, 'expense', 'Salud', '2023-10-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Empastado + Lijado + Pintado de Accesos Escalera + Muretes de', 100.00, 'expense', 'Gastos Varios', '2023-10-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.90, 'expense', 'Viajes', '2023-10-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos -  Compra de 01 Paquete rabanitos', 2.30, 'expense', 'Viajes', '2023-10-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 10 Curitas / Cuellar V Jorge', 1.00, 'expense', 'Salud', '2023-10-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materiales Educativos - Pago x 12 Meses Cuota CAL / Cuellar G Gustavo A', 210.00, 'expense', 'Préstamos', '2023-10-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materiales Educativos - Pago x Seminario Curso Conciliacion', 20.00, 'expense', 'Préstamos', '2023-10-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 6.20, 'expense', 'Transporte', '2023-10-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasaje Interprovincial Lima a Chimbote', 40.00, 'expense', 'Transporte', '2023-10-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte (01 Persona)', 5.00, 'expense', 'Transporte', '2023-10-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.10, 'expense', 'Viajes', '2023-10-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Fotocopia de DNI', 0.40, 'expense', 'Préstamos', '2023-10-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Tramites Certificado de Habilitacion', 38.00, 'expense', 'Trámites', '2023-10-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Constancia de Habilitacion', 5.00, 'expense', 'Préstamos', '2023-10-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.40, 'expense', 'Viajes', '2023-10-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales', 255.60, 'expense', 'Gastos Varios', '2023-10-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 4.00, 'expense', 'Gastos Varios', '2023-10-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.00, 'expense', 'Transporte', '2023-11-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 48.00, 'expense', 'Viajes', '2023-11-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.40, 'expense', 'Ajustes', '2023-11-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios - Mantenimiento de Motocicleta Refaccion de', 50.00, 'expense', 'Transporte', '2023-11-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Bolsa Plastica', 0.20, 'expense', 'Viajes', '2023-11-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios - Costo de Transaccion Interbancaria', 0.50, 'expense', 'Gastos Varios', '2023-11-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Corte de Pelo / Cuellar G Gustavo A', 20.00, 'expense', 'Préstamos', '2023-11-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nive', 100.00, 'expense', 'Gastos Varios', '2023-11-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 0.80, 'expense', 'Transporte', '2023-11-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.50, 'expense', 'Viajes', '2023-11-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de US$', 3.80, 'expense', 'Gastos Varios', '2023-11-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 6570.00, 'expense', 'Depósitos', '2023-11-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nive', 200.00, 'expense', 'Gastos Varios', '2023-11-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 6.00, 'expense', 'Transporte', '2023-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 251.10, 'expense', 'Viajes', '2023-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Deterjente Lavavajillas 900 gr', 10.00, 'expense', 'Gastos Varios', '2023-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - 01 Pelador de Papas', 2.00, 'expense', 'Compras', '2023-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Compra 1/4 Gl Barniz ´01 Lija al Agua 150', 29.80, 'expense', 'Compras', '2023-11-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 78.10, 'expense', 'Viajes', '2023-11-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 144.18, 'expense', 'Gastos Varios', '2023-11-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de Certificado Antecedentes Penales', 52.80, 'expense', 'Trámites', '2023-11-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 04 Lijas 150', 8.00, 'expense', 'Gastos Varios', '2023-11-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nive', 150.00, 'expense', 'Gastos Varios', '2023-11-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2023-11-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de Acta de Defuncion / Zegarra M Irene J', 12.00, 'expense', 'Trámites', '2023-11-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 02 Escobillones + 01 Trapeador', 40.60, 'expense', 'Gastos Varios', '2023-11-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Pala + 01 Esponja + Varios', 213.70, 'expense', 'Gastos Varios', '2023-11-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - 12 Colgadores para tender Ropa', 9.90, 'expense', 'Compras', '2023-11-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales', 97.00, 'expense', 'Gastos Varios', '2023-11-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-11-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Bolsa Plastica + Varios', 59.90, 'expense', 'Gastos Varios', '2023-11-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Saldo Pdte 2a Semana Pintura de Paredes, Vigasy Muretes 2d', 150.00, 'expense', 'Gastos Varios', '2023-11-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Conpra de 25 Lijas Circulares para Empastado de 2do Nivel', 15.00, 'expense', 'Gastos Varios', '2023-11-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 5.00, 'expense', 'Gastos Varios', '2023-11-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-11-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 8.90, 'expense', 'Viajes', '2023-11-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - 01 Colador + 01 Exprimidor de Limones', 30.00, 'expense', 'Gastos Varios', '2023-11-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 45.00, 'expense', 'Gastos Varios', '2023-11-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2023', 60.50, 'expense', 'Servicios', '2023-11-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2023 / Velasquez A Juana', 14.90, 'expense', 'Servicios', '2023-11-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2023 / Velasquez A Juana', 23.40, 'expense', 'Servicios', '2023-11-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2023 / Cuellar V Jorge E', 30.90, 'expense', 'Servicios', '2023-11-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Final Pintura de Paredes, Vigasy Muretes 2do Nivel / Maestro ', 300.00, 'expense', 'Gastos Varios', '2023-11-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo A', 10.00, 'expense', 'Transporte', '2023-11-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-11-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Cambio de Promotro de CETPRO TEC DATA', 150.00, 'expense', 'Trámites', '2023-11-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - 02 Fotocopias de FUTs', 0.40, 'expense', 'Trámites', '2023-11-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-11-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.50, 'expense', 'Viajes', '2023-11-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pago Bitel / Cuellar G Gustavo A', 31.90, 'expense', 'Préstamos', '2023-11-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Fuente de Vidrio', 22.00, 'expense', 'Gastos Varios', '2023-11-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-11-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 7.00, 'expense', 'Transporte', '2023-11-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.50, 'expense', 'Viajes', '2023-11-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-11-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.50, 'expense', 'Transporte', '2023-11-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2023-11-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Bareria para Laptop HP 240 G7', 110.00, 'expense', 'Compras', '2023-11-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de 3.60 mts X 7.20 mts', 100.00, 'expense', 'Compras', '2023-11-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 5.00, 'expense', 'Comunicaciones', '2023-11-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-11-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 02 Periodicos', 2.00, 'expense', 'Gastos Varios', '2023-11-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles Motocicleta / Cuellar G Gustavo A', 10.00, 'expense', 'Transporte', '2023-11-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.00, 'expense', 'Viajes', '2023-11-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 01 Kg Periodicos', 5.00, 'expense', 'Gastos Varios', '2023-11-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros MN BCP', 530.00, 'expense', 'Depósitos', '2023-11-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de 3.60 mts X 7.20 mts', 188.00, 'expense', 'Compras', '2023-11-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.00, 'expense', 'Transporte', '2023-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Trujillo', 33.00, 'expense', 'Transporte', '2023-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 6.00, 'expense', 'Viajes', '2023-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Alfajor + 01 Bebida 03 Lts Kola Real', 25.00, 'expense', 'Viajes', '2023-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Impresión de 06 Millares A4 todo color offset tira y retira papel cpuche 1', 350.00, 'expense', 'Compras', '2023-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2023-11-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 14.00, 'expense', 'Transporte', '2023-11-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Trujillo', 33.00, 'expense', 'Transporte', '2023-11-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Lima', 35.00, 'expense', 'Transporte', '2023-11-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.50, 'expense', 'Viajes', '2023-11-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas -Recarga de Celular Claro 943378708', 6.00, 'expense', 'Comunicaciones', '2023-11-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Costos por Envios de Dinero - Retiro en Efectivo', 1.00, 'expense', 'Gastos Varios', '2023-11-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de US$ 5.00.= para Fedatacion d Carta Poder em Consulado de Chile', 19.00, 'expense', 'Trámites', '2023-11-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Impresión de 06 Millares A4 todo color offset tira y retira papel cpuche 1', 350.00, 'expense', 'Compras', '2023-11-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.50, 'expense', 'Transporte', '2023-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Lima', 40.00, 'expense', 'Transporte', '2023-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte', 5.00, 'expense', 'Transporte', '2023-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.20, 'expense', 'Viajes', '2023-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Correo Certificado envio Carta Poder a Chile, para cobro de Finiquito', 26.00, 'expense', 'Trámites', '2023-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina  Compra de 01 Sobre Manila + 01 Lapicero', 1.60, 'expense', 'Gastos Varios', '2023-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Fotocopias - Copia de Carta Poder', 2.00, 'expense', 'Gastos Varios', '2023-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.50, 'expense', 'Viajes', '2023-11-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-11-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago en Municipalidad por Letrero Exterior', 104.90, 'expense', 'Compras', '2023-11-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Busqueda de Ficha RENIEC / Monica Habriela Delfin Yzaguirre', 4.50, 'expense', 'Trámites', '2023-11-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas -Recarga de Celular Claro 943378708', 5.00, 'expense', 'Comunicaciones', '2023-11-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2023-12-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.10, 'expense', 'Viajes', '2023-12-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 11.50, 'expense', 'Viajes', '2023-12-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Cinta Asilante Electricos', 3.00, 'expense', 'Compras', '2023-12-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2023-12-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 42.00, 'expense', 'Gastos Varios', '2023-12-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 12 Packs de Tornillos + Capuchones + Arandelas Grandes, Medianas', 40.00, 'expense', 'Compras', '2023-12-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago de Mano de Obra Instalacion de Lextrero Exterior de Verano 2024', 50.00, 'expense', 'Compras', '2023-12-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2023-12-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.50, 'expense', 'Viajes', '2023-12-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes Recarga de Combustible / Cuellat G Gsutavo A', 10.00, 'expense', 'Transporte', '2023-12-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.00, 'expense', 'Transporte', '2023-12-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 110.20, 'expense', 'Viajes', '2023-12-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP', 220.00, 'expense', 'Depósitos', '2023-12-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Refaccion de Letrero Exterior Verano 2024', 35.00, 'expense', 'Compras', '2023-12-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 03 Fusibles para Estabilizadores', 3.00, 'expense', 'Compras', '2023-12-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Mica para Casco de Motocicleta - Cuellar ', 5.00, 'expense', 'Transporte', '2023-12-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-12-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 12 Tarugos + 10 Arandelas Medianas + 10 Tornillos de 3"', 12.00, 'expense', 'Compras', '2023-12-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 04 Tarugos + 04 Arandelas Medianas', 5.50, 'expense', 'Compras', '2023-12-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago de Mano de Obra Instalacion de Lextrero Exterior de Verano 2024', 33.50, 'expense', 'Compras', '2023-12-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 30.50, 'expense', 'Viajes', '2023-12-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 8.50, 'expense', 'Viajes', '2023-12-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.00, 'expense', 'Transporte', '2023-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 12.00, 'expense', 'Viajes', '2023-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas -Recarga de Celular Claro 943378708', 5.00, 'expense', 'Comunicaciones', '2023-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Bicicleta Usada', 150.00, 'expense', 'Compras', '2023-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Aro 26" + 01 Camara para Rueda', 50.00, 'expense', 'Compras', '2023-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Aro 26" + 01 Descarrilador + Ampliacion Cadena + 01', 35.00, 'expense', 'Compras', '2023-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Refaccion Rueda  + Mantenimiento Motocicl', 105.00, 'expense', 'Transporte', '2023-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.00, 'expense', 'Viajes', '2023-12-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-12-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Colocacion de Mapa Nuevo Chimbote en Muro Vidrio', 21.80, 'expense', 'Compras', '2023-12-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.30, 'expense', 'Transporte', '2023-12-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 126.70, 'expense', 'Viajes', '2023-12-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Llamadas Telefonicas Recarga Celular / Cuellar G Gustavo A', 5.00, 'expense', 'Préstamos', '2023-12-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Refaccion Rueda  + Mantenimiento Motocicl', 10.00, 'expense', 'Transporte', '2023-12-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-12-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Cuchara para Helados + 01 Exprimidor de Limones', 20.00, 'expense', 'Compras', '2023-12-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Consulta Psiquiatria / Cuellar V Jorge', 15.00, 'expense', 'Salud', '2023-12-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-12-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-12-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Compra + instalacion Rueda Motocicleta - ', 17.00, 'expense', 'Transporte', '2023-12-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2023-12-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2023-12-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 04 Conectores RJ45 + 01 Caja Chiches 07 para Concreto', 12.50, 'expense', 'Compras', '2023-12-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Reparacion de PCs', 25.00, 'expense', 'Compras', '2023-12-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-12-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-12-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-12-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-12-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 66.64, 'expense', 'Viajes', '2023-12-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.00, 'expense', 'Transporte', '2023-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Nov 2023 / Nuevo RUS', 20.00, 'expense', 'Gastos Varios', '2023-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes + Tramites + Esparcimiento / Cuellar G Gustavo A', 50.00, 'expense', 'Transporte', '2023-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 87.00, 'expense', 'Viajes', '2023-12-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 7.00, 'expense', 'Gastos Varios', '2023-12-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2023', 64.80, 'expense', 'Servicios', '2023-12-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Nov 2023 / Cuellar V Jorge E', 25.20, 'expense', 'Servicios', '2023-12-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.00, 'expense', 'Transporte', '2023-12-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Gastos Medicos / Cuellar G Gustavo A', 50.00, 'expense', 'Salud', '2023-12-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2023-12-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Adaptador para Cable Power de Monitor Samsung Oddys', 3.00, 'expense', 'Compras', '2023-12-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2023-12-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 5.00, 'expense', 'Comunicaciones', '2024-01-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 13.00, 'expense', 'Viajes', '2024-01-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-01-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 7.00, 'expense', 'Transporte', '2024-01-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 273.00, 'expense', 'Viajes', '2024-01-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 7.30, 'expense', 'Viajes', '2024-01-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-01-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.00, 'expense', 'Viajes', '2024-01-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Reparacion de MatherBoard + Cambio 02 Bisagras Laptop HP GT 240', 250.00, 'expense', 'Compras', '2024-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.50, 'expense', 'Viajes', '2024-01-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Dic 2023', 5.20, 'expense', 'Servicios', '2024-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2023', 70.30, 'expense', 'Servicios', '2024-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.20, 'expense', 'Ajustes', '2024-01-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP / Cuellar V Jorge Eduardo', 1350.00, 'expense', 'Depósitos', '2024-01-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - 01 Mascarilla', 0.50, 'expense', 'Salud', '2024-01-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-01-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Paquete Fosforos + Pan', 3.50, 'expense', 'Viajes', '2024-01-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 9.50, 'expense', 'Viajes', '2024-01-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.50, 'expense', 'Viajes', '2024-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Dic 2023 / Nuevo RUS', 20.00, 'expense', 'Gastos Varios', '2024-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.00, 'expense', 'Transporte', '2024-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo', 530.00, 'expense', 'Depósitos', '2024-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 165.00, 'expense', 'Viajes', '2024-01-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-01-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.80, 'expense', 'Viajes', '2024-01-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.00, 'expense', 'Viajes', '2024-01-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-01-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.00, 'expense', 'Viajes', '2024-01-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.50, 'expense', 'Viajes', '2024-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2024-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.00, 'expense', 'Viajes', '2024-02-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.50, 'expense', 'Viajes', '2024-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.20, 'expense', 'Ajustes', '2024-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 21.30, 'expense', 'Viajes', '2024-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-02-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 20 mts Cable UTP Cat 5 + 02 Conectores BNC', 22.00, 'expense', 'Compras', '2024-02-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Gelatinas 120 gr', 7.60, 'expense', 'Viajes', '2024-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Ene 2024', 4.40, 'expense', 'Servicios', '2024-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Dic 2023 y Ene 2024', 78.90, 'expense', 'Servicios', '2024-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 8.00, 'expense', 'Viajes', '2024-02-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.00, 'expense', 'Viajes', '2024-02-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.00, 'expense', 'Transporte', '2024-02-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 192.40, 'expense', 'Viajes', '2024-02-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 121.80, 'expense', 'Gastos Varios', '2024-02-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-02-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.00, 'expense', 'Viajes', '2024-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Copia de 03 llaves Puertas de Azotea', 9.00, 'expense', 'Gastos Varios', '2024-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales Electrcios para 2do y 3er Nivel + Pozo a Tier', 360.00, 'expense', 'Gastos Varios', '2024-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.00, 'expense', 'Transporte', '2024-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Ene 2024 / Nuevo RUS', 20.00, 'expense', 'Gastos Varios', '2024-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - 01 Cable USB para Smartphone', 10.00, 'expense', 'Compras', '2024-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales Electrcios para 2do y 3er Nivel + Pozo a Tier', 407.50, 'expense', 'Gastos Varios', '2024-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra 02 Electricistas', 250.00, 'expense', 'Gastos Varios', '2024-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.80, 'expense', 'Viajes', '2024-02-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 44.40, 'expense', 'Viajes', '2024-02-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo', 7.00, 'expense', 'Transporte', '2024-02-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP', 500.00, 'expense', 'Depósitos', '2024-02-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.50, 'expense', 'Viajes', '2024-02-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-02-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 40.40, 'expense', 'Viajes', '2024-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 6.30, 'expense', 'Viajes', '2024-03-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 28.40, 'expense', 'Viajes', '2024-03-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.80, 'expense', 'Viajes', '2024-03-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 57.80, 'expense', 'Viajes', '2024-03-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2024', 9.60, 'expense', 'Servicios', '2024-03-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb y Mar 2023', 84.20, 'expense', 'Servicios', '2024-03-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 14.50, 'expense', 'Viajes', '2024-03-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.20, 'expense', 'Ajustes', '2024-03-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.50, 'expense', 'Viajes', '2024-03-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 208.80, 'expense', 'Viajes', '2024-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Rollo Papel Toalla + 01 Paquete 100 Unds', 3.80, 'expense', 'Gastos Varios', '2024-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.00, 'expense', 'Viajes', '2024-03-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 52.00, 'expense', 'Gastos Varios', '2024-03-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)', NOW(), NOW());