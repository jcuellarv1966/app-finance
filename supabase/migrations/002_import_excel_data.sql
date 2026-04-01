-- SQL Script to import data from RegistroIngresosEgresos_2026.xls
-- Generated: 2026-03-30 22:35:40
--
-- IMPORTANT: Before running this script:
-- 1. Replace 'ad25f1b8-2247-45b4-9b12-e6991fb71899' with your actual Supabase user ID (UUID)
-- 2. Make sure you are authenticated in Supabase
--
-- Categories are auto-assigned based on amount patterns:
--   - Sueldo: Regular payments on common pay dates (1st, 5th, 10th, 15th, 20th, 25th, 30th)
--   - Venta: Large irregular amounts (>$600)
--   - Inversión: Medium-large amounts on non-payday dates
--   - Regalo: Small amounts around holidays
--   - Otros: All other miscellaneous income

-- Transactions for 2023-08
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-08-30', 368.00, 'income', 'Venta', '2023-08-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2023-09
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-09-04', 680.00, 'income', 'Venta', '2023-09-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-09-08', 1837.60, 'income', 'Venta', '2023-09-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-09-10', 43.60, 'income', 'Otros', '2023-09-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-09-13', 8.50, 'income', 'Otros', '2023-09-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-09-21', 370.00, 'income', 'Venta', '2023-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-09-24', 373.00, 'income', 'Venta', '2023-09-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-09-26', 188.80, 'income', 'Otros', '2023-09-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2023-10
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-01', 293.50, 'income', 'Sueldo', '2023-10-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-02', 681.30, 'income', 'Venta', '2023-10-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-05', 1.50, 'income', 'Otros', '2023-10-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-06', 535.90, 'income', 'Otros', '2023-10-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-09', 150.00, 'income', 'Otros', '2023-10-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-15', 260.00, 'income', 'Sueldo', '2023-10-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-16', 280.00, 'income', 'Otros', '2023-10-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-18', 2464.00, 'income', 'Venta', '2023-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-20', 200.00, 'income', 'Otros', '2023-10-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-21', 112.00, 'income', 'Otros', '2023-10-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-23', 538.00, 'income', 'Otros', '2023-10-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-24', 311.85, 'income', 'Otros', '2023-10-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-25', 459.45, 'income', 'Sueldo', '2023-10-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-26', 412.50, 'income', 'Otros', '2023-10-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-29', 280.00, 'income', 'Otros', '2023-10-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-10-31', 266.00, 'income', 'Otros', '2023-10-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2023-11
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-01', 99.40, 'income', 'Otros', '2023-11-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-02', 3024.00, 'income', 'Venta', '2023-11-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-03', 3873.10, 'income', 'Venta', '2023-11-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-06', 222.28, 'income', 'Otros', '2023-11-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-07', 300.00, 'income', 'Otros', '2023-11-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-08', 12.00, 'income', 'Otros', '2023-11-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-09', 319.10, 'income', 'Otros', '2023-11-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-10', 224.70, 'income', 'Otros', '2023-11-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-12', 100.00, 'income', 'Otros', '2023-11-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-13', 98.80, 'income', 'Otros', '2023-11-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-14', 300.00, 'income', 'Otros', '2023-11-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-15', 200.00, 'income', 'Sueldo', '2023-11-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-17', 81.90, 'income', 'Otros', '2023-11-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-21', 215.00, 'income', 'Otros', '2023-11-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-23', 720.20, 'income', 'Venta', '2023-11-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-24', 375.00, 'income', 'Venta', '2023-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-27', 554.50, 'income', 'Otros', '2023-11-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-11-30', 110.00, 'income', 'Otros', '2023-11-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2023-12
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-12-01', 100.00, 'income', 'Otros', '2023-12-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-12-05', 155.80, 'income', 'Otros', '2023-12-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-12-06', 110.00, 'income', 'Otros', '2023-12-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-12-09', 365.00, 'income', 'Venta', '2023-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-12-12', 136.70, 'income', 'Otros', '2023-12-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-12-13', 40.00, 'income', 'Otros', '2023-12-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-12-15', 15.00, 'income', 'Otros', '2023-12-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-12-16', 2.00, 'income', 'Otros', '2023-12-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-12-17', 45.00, 'income', 'Otros', '2023-12-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-12-22', 105.14, 'income', 'Otros', '2023-12-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2023-12-23', 521.00, 'income', 'Otros', '2023-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-01
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-01-01', 5.00, 'income', 'Otros', '2024-01-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-01-03', 13.00, 'income', 'Otros', '2024-01-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-01-05', 200.00, 'income', 'Otros', '2024-01-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-01-09', 100.00, 'income', 'Otros', '2024-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-01-11', 75.50, 'income', 'Otros', '2024-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-01-19', 1367.00, 'income', 'Inversión', '2024-01-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-01-22', 30.00, 'income', 'Otros', '2024-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-01-23', 539.00, 'income', 'Otros', '2024-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-01-25', 200.00, 'income', 'Otros', '2024-01-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-02
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-02-06', 300.00, 'income', 'Otros', '2024-02-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-02-17', 314.20, 'income', 'Otros', '2024-02-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-02-20', 360.00, 'income', 'Venta', '2024-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-02-21', 530.00, 'income', 'Otros', '2024-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-02-23', 551.70, 'income', 'Otros', '2024-02-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-03
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-03-01', 200.00, 'income', 'Sueldo', '2024-03-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-03-04', 50.00, 'income', 'Otros', '2024-03-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-03-07', 84.20, 'income', 'Otros', '2024-03-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-03-14', 150.00, 'income', 'Otros', '2024-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-03-17', 52.00, 'income', 'Otros', '2024-03-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-03-19', 397.20, 'income', 'Venta', '2024-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-03-21', 250.00, 'income', 'Otros', '2024-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-03-23', 521.50, 'income', 'Otros', '2024-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-03-25', 300.00, 'income', 'Otros', '2024-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-03-27', 20.00, 'income', 'Otros', '2024-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-03-28', 810.00, 'income', 'Inversión', '2024-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-03-29', 13.00, 'income', 'Otros', '2024-03-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-04
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-01', 133.00, 'income', 'Otros', '2024-04-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-06', 381.50, 'income', 'Venta', '2024-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-08', 18.00, 'income', 'Otros', '2024-04-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-10', 20.00, 'income', 'Otros', '2024-04-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-12', 20.00, 'income', 'Otros', '2024-04-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-15', 30.00, 'income', 'Otros', '2024-04-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-18', 650.00, 'income', 'Venta', '2024-04-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-21', 216.00, 'income', 'Otros', '2024-04-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-23', 538.90, 'income', 'Otros', '2024-04-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-25', 20.00, 'income', 'Otros', '2024-04-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-27', 25.00, 'income', 'Otros', '2024-04-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-28', 30.00, 'income', 'Otros', '2024-04-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-04-30', 13.00, 'income', 'Otros', '2024-04-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-05
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-02', 10.00, 'income', 'Otros', '2024-05-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-09', 430.00, 'income', 'Otros', '2024-05-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-10', 30.00, 'income', 'Otros', '2024-05-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-11', 535.00, 'income', 'Otros', '2024-05-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-13', 5.00, 'income', 'Otros', '2024-05-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-17', 486.40, 'income', 'Otros', '2024-05-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-18', 20.00, 'income', 'Otros', '2024-05-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-20', 1016.00, 'income', 'Sueldo', '2024-05-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-22', 20.00, 'income', 'Otros', '2024-05-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-25', 900.00, 'income', 'Sueldo', '2024-05-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-27', 200.00, 'income', 'Otros', '2024-05-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-28', 100.00, 'income', 'Otros', '2024-05-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-05-29', 20.00, 'income', 'Otros', '2024-05-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-06
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-05', 400.00, 'income', 'Sueldo', '2024-06-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-06', 50.00, 'income', 'Otros', '2024-06-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-09', 170.00, 'income', 'Otros', '2024-06-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-13', 15.00, 'income', 'Otros', '2024-06-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-15', 10.00, 'income', 'Otros', '2024-06-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-17', 110.80, 'income', 'Otros', '2024-06-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-18', 549.03, 'income', 'Otros', '2024-06-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-19', 25.00, 'income', 'Otros', '2024-06-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-20', 60.00, 'income', 'Otros', '2024-06-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-21', 571.00, 'income', 'Otros', '2024-06-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-22', 300.00, 'income', 'Otros', '2024-06-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-23', 4.00, 'income', 'Otros', '2024-06-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-24', 20.00, 'income', 'Otros', '2024-06-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-06-26', 130.90, 'income', 'Otros', '2024-06-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-07
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-07-01', 148.20, 'income', 'Otros', '2024-07-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-07-05', 67.70, 'income', 'Otros', '2024-07-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-07-10', 660.00, 'income', 'Sueldo', '2024-07-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-07-12', 43.00, 'income', 'Otros', '2024-07-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-07-16', 209.71, 'income', 'Otros', '2024-07-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-07-18', 20.00, 'income', 'Otros', '2024-07-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-07-19', 471.70, 'income', 'Otros', '2024-07-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-07-20', 10.00, 'income', 'Otros', '2024-07-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-07-22', 539.00, 'income', 'Otros', '2024-07-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-07-23', 153.00, 'income', 'Otros', '2024-07-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-08
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-02', 232.84, 'income', 'Otros', '2024-08-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-10', 40.00, 'income', 'Otros', '2024-08-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-11', 50.00, 'income', 'Otros', '2024-08-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-12', 100.00, 'income', 'Otros', '2024-08-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-13', 243.00, 'income', 'Otros', '2024-08-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-14', 109.70, 'income', 'Otros', '2024-08-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-18', 519.00, 'income', 'Otros', '2024-08-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-19', 69.00, 'income', 'Otros', '2024-08-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-20', 20.00, 'income', 'Otros', '2024-08-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-22', 573.00, 'income', 'Otros', '2024-08-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-23', 507.00, 'income', 'Otros', '2024-08-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-24', 50.00, 'income', 'Regalo', '2024-08-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-26', 100.00, 'income', 'Otros', '2024-08-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-27', 10.00, 'income', 'Otros', '2024-08-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-08-28', 50.00, 'income', 'Otros', '2024-08-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-09
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-09-02', 126.80, 'income', 'Otros', '2024-09-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-09-05', 4172.58, 'income', 'Venta', '2024-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-09-07', 85.30, 'income', 'Otros', '2024-09-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-09-08', 120.00, 'income', 'Otros', '2024-09-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-09-10', 140.00, 'income', 'Otros', '2024-09-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-09-11', 304.73, 'income', 'Otros', '2024-09-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-09-12', 30.00, 'income', 'Otros', '2024-09-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-09-16', 304.00, 'income', 'Otros', '2024-09-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-09-21', 20.00, 'income', 'Otros', '2024-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-09-22', 32.00, 'income', 'Otros', '2024-09-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-09-23', 35.00, 'income', 'Otros', '2024-09-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-09-26', 50.00, 'income', 'Otros', '2024-09-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-10
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-10-07', 75.80, 'income', 'Otros', '2024-10-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-10-08', 220.10, 'income', 'Otros', '2024-10-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-10-09', 5.00, 'income', 'Otros', '2024-10-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-10-10', 18.00, 'income', 'Otros', '2024-10-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-10-12', 3.00, 'income', 'Otros', '2024-10-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-10-18', 30.00, 'income', 'Otros', '2024-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-10-19', 100.00, 'income', 'Otros', '2024-10-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-10-21', 387.00, 'income', 'Venta', '2024-10-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-10-23', 40.00, 'income', 'Otros', '2024-10-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-10-27', 10.00, 'income', 'Otros', '2024-10-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-10-28', 60.00, 'income', 'Otros', '2024-10-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-10-29', 60.00, 'income', 'Otros', '2024-10-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-11
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-01', 11.50, 'income', 'Otros', '2024-11-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-02', 51.56, 'income', 'Otros', '2024-11-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-04', 1659.00, 'income', 'Venta', '2024-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-06', 500.00, 'income', 'Otros', '2024-11-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-14', 1.00, 'income', 'Otros', '2024-11-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-19', 3.00, 'income', 'Otros', '2024-11-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-21', 329.00, 'income', 'Otros', '2024-11-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-24', 500.00, 'income', 'Otros', '2024-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-25', 310.17, 'income', 'Otros', '2024-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-26', 1.00, 'income', 'Otros', '2024-11-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-28', 40.00, 'income', 'Otros', '2024-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-29', 71.00, 'income', 'Otros', '2024-11-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-11-30', 10.50, 'income', 'Otros', '2024-11-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-12
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-01', 34.40, 'income', 'Otros', '2024-12-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-06', 100.00, 'income', 'Otros', '2024-12-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-07', 523.88, 'income', 'Otros', '2024-12-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-08', 65.00, 'income', 'Otros', '2024-12-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-09', 50.00, 'income', 'Otros', '2024-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-10', 154.00, 'income', 'Otros', '2024-12-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-11', 20.00, 'income', 'Otros', '2024-12-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-12', 14.00, 'income', 'Otros', '2024-12-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-16', 110.00, 'income', 'Otros', '2024-12-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-18', 6.00, 'income', 'Otros', '2024-12-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-20', 10.00, 'income', 'Otros', '2024-12-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-21', 466.37, 'income', 'Otros', '2024-12-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-22', 500.00, 'income', 'Otros', '2024-12-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-23', 499.00, 'income', 'Otros', '2024-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-24', 69.00, 'income', 'Regalo', '2024-12-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-26', 210.00, 'income', 'Otros', '2024-12-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-27', 144.50, 'income', 'Otros', '2024-12-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-28', 50.00, 'income', 'Otros', '2024-12-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-29', 60.00, 'income', 'Otros', '2024-12-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-30', 110.00, 'income', 'Otros', '2024-12-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2024-12-31', 132.00, 'income', 'Regalo', '2024-12-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-01
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-01', 90.00, 'income', 'Otros', '2025-01-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-02', 80.00, 'income', 'Otros', '2025-01-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-03', 10.00, 'income', 'Otros', '2025-01-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-04', 60.00, 'income', 'Otros', '2025-01-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-05', 60.00, 'income', 'Otros', '2025-01-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-06', 50.00, 'income', 'Otros', '2025-01-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-07', 50.00, 'income', 'Otros', '2025-01-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-09', 400.00, 'income', 'Otros', '2025-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-10', 130.00, 'income', 'Otros', '2025-01-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-11', 50.00, 'income', 'Otros', '2025-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-12', 50.00, 'income', 'Otros', '2025-01-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-13', 40.00, 'income', 'Otros', '2025-01-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-14', 76.00, 'income', 'Otros', '2025-01-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-15', 61.00, 'income', 'Otros', '2025-01-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-16', 40.00, 'income', 'Otros', '2025-01-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-17', 30.00, 'income', 'Otros', '2025-01-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-18', 50.00, 'income', 'Otros', '2025-01-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-19', 70.00, 'income', 'Otros', '2025-01-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-20', 32.00, 'income', 'Otros', '2025-01-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-21', 376.00, 'income', 'Venta', '2025-01-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-22', 30.00, 'income', 'Otros', '2025-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-23', 60.00, 'income', 'Otros', '2025-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-24', 250.00, 'income', 'Otros', '2025-01-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-25', 60.00, 'income', 'Regalo', '2025-01-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-26', 50.00, 'income', 'Otros', '2025-01-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-27', 60.00, 'income', 'Otros', '2025-01-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-28', 60.00, 'income', 'Otros', '2025-01-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-29', 50.00, 'income', 'Otros', '2025-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-30', 50.00, 'income', 'Otros', '2025-01-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-01-31', 50.00, 'income', 'Regalo', '2025-01-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-02
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-01', 62.00, 'income', 'Otros', '2025-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-02', 50.00, 'income', 'Otros', '2025-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-03', 50.00, 'income', 'Otros', '2025-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-04', 350.00, 'income', 'Venta', '2025-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-05', 50.00, 'income', 'Otros', '2025-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-06', 60.00, 'income', 'Otros', '2025-02-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-07', 69.50, 'income', 'Otros', '2025-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-08', 60.00, 'income', 'Otros', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-09', 110.00, 'income', 'Otros', '2025-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-10', 20.00, 'income', 'Otros', '2025-02-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-12', 46.00, 'income', 'Otros', '2025-02-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-13', 50.00, 'income', 'Otros', '2025-02-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-14', 45.00, 'income', 'Otros', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-15', 75.00, 'income', 'Otros', '2025-02-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-16', 80.00, 'income', 'Otros', '2025-02-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-17', 80.00, 'income', 'Otros', '2025-02-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-18', 70.00, 'income', 'Otros', '2025-02-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-19', 70.00, 'income', 'Otros', '2025-02-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-20', 60.00, 'income', 'Otros', '2025-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-21', 387.00, 'income', 'Venta', '2025-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-22', 70.00, 'income', 'Otros', '2025-02-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-23', 50.00, 'income', 'Otros', '2025-02-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-24', 54.50, 'income', 'Regalo', '2025-02-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-25', 75.00, 'income', 'Regalo', '2025-02-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-26', 36.50, 'income', 'Otros', '2025-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-27', 50.00, 'income', 'Otros', '2025-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-02-28', 40.00, 'income', 'Otros', '2025-02-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-03
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-01', 50.00, 'income', 'Otros', '2025-03-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-02', 50.00, 'income', 'Otros', '2025-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-03', 40.00, 'income', 'Otros', '2025-03-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-04', 40.00, 'income', 'Otros', '2025-03-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-05', 130.00, 'income', 'Otros', '2025-03-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-06', 35.00, 'income', 'Otros', '2025-03-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-07', 50.00, 'income', 'Otros', '2025-03-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-08', 40.00, 'income', 'Otros', '2025-03-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-09', 50.00, 'income', 'Otros', '2025-03-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-10', 20.00, 'income', 'Otros', '2025-03-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-11', 30.00, 'income', 'Otros', '2025-03-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-12', 30.00, 'income', 'Otros', '2025-03-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-13', 40.00, 'income', 'Otros', '2025-03-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-14', 50.00, 'income', 'Otros', '2025-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-15', 40.00, 'income', 'Otros', '2025-03-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-16', 50.00, 'income', 'Otros', '2025-03-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-17', 50.00, 'income', 'Otros', '2025-03-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-18', 50.00, 'income', 'Otros', '2025-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-19', 50.00, 'income', 'Otros', '2025-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-20', 50.00, 'income', 'Otros', '2025-03-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-21', 50.00, 'income', 'Otros', '2025-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-22', 50.00, 'income', 'Otros', '2025-03-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-23', 50.00, 'income', 'Otros', '2025-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-24', 58.00, 'income', 'Regalo', '2025-03-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-25', 50.00, 'income', 'Regalo', '2025-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-26', 50.00, 'income', 'Otros', '2025-03-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-27', 50.00, 'income', 'Otros', '2025-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-28', 50.00, 'income', 'Otros', '2025-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-29', 50.00, 'income', 'Otros', '2025-03-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-30', 50.00, 'income', 'Otros', '2025-03-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-03-31', 60.00, 'income', 'Regalo', '2025-03-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-04
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-01', 50.00, 'income', 'Otros', '2025-04-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-02', 50.00, 'income', 'Otros', '2025-04-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-03', 50.00, 'income', 'Otros', '2025-04-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-04', 50.00, 'income', 'Otros', '2025-04-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-05', 50.00, 'income', 'Otros', '2025-04-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-06', 85.00, 'income', 'Otros', '2025-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-07', 50.00, 'income', 'Otros', '2025-04-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-08', 50.00, 'income', 'Otros', '2025-04-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-10', 50.00, 'income', 'Otros', '2025-04-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-11', 50.00, 'income', 'Otros', '2025-04-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-12', 130.00, 'income', 'Otros', '2025-04-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-13', 78.00, 'income', 'Otros', '2025-04-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-14', 26.00, 'income', 'Otros', '2025-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-15', 105.00, 'income', 'Otros', '2025-04-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-16', 75.00, 'income', 'Otros', '2025-04-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-17', 105.00, 'income', 'Otros', '2025-04-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-18', 80.00, 'income', 'Otros', '2025-04-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-19', 90.00, 'income', 'Otros', '2025-04-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-20', 50.00, 'income', 'Otros', '2025-04-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-21', 50.00, 'income', 'Otros', '2025-04-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-22', 53.00, 'income', 'Otros', '2025-04-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-23', 75.00, 'income', 'Otros', '2025-04-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-24', 75.00, 'income', 'Regalo', '2025-04-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-25', 50.00, 'income', 'Regalo', '2025-04-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-29', 50.00, 'income', 'Otros', '2025-04-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-04-30', 79.00, 'income', 'Otros', '2025-04-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-05
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-01', 100.00, 'income', 'Otros', '2025-05-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-02', 80.00, 'income', 'Otros', '2025-05-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-03', 60.00, 'income', 'Otros', '2025-05-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-04', 60.00, 'income', 'Otros', '2025-05-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-05', 70.00, 'income', 'Otros', '2025-05-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-06', 100.00, 'income', 'Otros', '2025-05-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-07', 57.50, 'income', 'Otros', '2025-05-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-08', 280.00, 'income', 'Otros', '2025-05-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-09', 124.90, 'income', 'Otros', '2025-05-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-10', 80.00, 'income', 'Otros', '2025-05-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-11', 76.00, 'income', 'Otros', '2025-05-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-12', 89.00, 'income', 'Otros', '2025-05-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-13', 80.00, 'income', 'Otros', '2025-05-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-14', 99.00, 'income', 'Otros', '2025-05-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-15', 70.50, 'income', 'Otros', '2025-05-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-16', 75.50, 'income', 'Otros', '2025-05-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-17', 50.00, 'income', 'Otros', '2025-05-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-18', 50.00, 'income', 'Otros', '2025-05-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-19', 52.00, 'income', 'Otros', '2025-05-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-22', 50.00, 'income', 'Otros', '2025-05-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-23', 95.00, 'income', 'Otros', '2025-05-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-24', 81.00, 'income', 'Regalo', '2025-05-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-25', 85.00, 'income', 'Regalo', '2025-05-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-26', 40.00, 'income', 'Otros', '2025-05-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-27', 60.00, 'income', 'Otros', '2025-05-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-28', 50.00, 'income', 'Otros', '2025-05-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-29', 50.00, 'income', 'Otros', '2025-05-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-30', 50.00, 'income', 'Otros', '2025-05-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-05-31', 50.00, 'income', 'Regalo', '2025-05-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-06
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-06-01', 50.00, 'income', 'Otros', '2025-06-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-06-02', 40.00, 'income', 'Otros', '2025-06-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-06-03', 50.00, 'income', 'Otros', '2025-06-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-06-04', 50.00, 'income', 'Otros', '2025-06-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-06-09', 200.00, 'income', 'Otros', '2025-06-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-06-18', 100.00, 'income', 'Otros', '2025-06-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-07
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-07-18', 10.00, 'income', 'Otros', '2025-07-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-08
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-08-24', 20.00, 'income', 'Otros', '2025-08-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-08-31', 50.00, 'income', 'Regalo', '2025-08-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-09
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-09-29', 100.00, 'income', 'Otros', '2025-09-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-10
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-10-09', 500.00, 'income', 'Otros', '2025-10-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-10-31', 10.00, 'income', 'Otros', '2025-10-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-11
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-11-15', 500.00, 'income', 'Sueldo', '2025-11-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-12
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-12-07', 10.00, 'income', 'Otros', '2025-12-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-12-08', 2030.00, 'income', 'Venta', '2025-12-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2025-12-16', 793.00, 'income', 'Venta', '2025-12-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2026-01
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2026-01-06', 250.00, 'income', 'Otros', '2026-01-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2026-01-07', 300.00, 'income', 'Otros', '2026-01-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2026-01-11', 1600.00, 'income', 'Venta', '2026-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2026-01-14', 160.00, 'income', 'Otros', '2026-01-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2026-01-17', 1400.00, 'income', 'Inversión', '2026-01-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2026-01-31', 1000.00, 'income', 'Inversión', '2026-01-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2026-02
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2026-02-01', 1000.00, 'income', 'Sueldo', '2026-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2026-02-07', 1000.00, 'income', 'Inversión', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2026-02-18', 1000.00, 'income', 'Inversión', '2026-02-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2026-03
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2026-03-02', 500.00, 'income', 'Otros', '2026-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2026-03-13', 1000.00, 'income', 'Inversión', '2026-03-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Registro 2026-03-18', 1010.00, 'income', 'Inversión', '2026-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
