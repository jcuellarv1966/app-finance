-- SQL Script to import INGRESOS data from RegistroIngresosEgresos_2026.xls
-- Generated: 2026-04-05 22:52:18
--
-- Source: Ingresos sheet, rows A4:B978
-- Categories: From Supabase categories table (type='income')
-- Categorization: Based on Consolidado sheet monthly totals
--
-- IMPORTANT: Before running this script:
-- 1. Replace 'ad25f1b8-2247-45b4-9b12-e6991fb71899' with your actual Supabase user ID (UUID)
-- 2. Make sure you are authenticated in Supabase
-- 3. Ensure income categories exist in categories table
--    (run insert_ingresos_categories.sql first if needed)

BEGIN;


-- Transactions for 2023-08
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 368.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-08-30', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 34', NOW(), NOW());

-- Transactions for 2023-09
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 680.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-09-04', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 39', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 1837.60, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-09-08', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 43', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 43.60, 'income', 'Aportes de Terceros', '2023-09-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 45', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 8.50, 'income', 'Aportes de Terceros', '2023-09-13', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 48', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 370.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-09-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 56', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 373.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-09-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 59', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 188.80, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-09-26', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 61', NOW(), NOW());

-- Transactions for 2023-10
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 293.50, 'income', 'Aportes de Terceros', '2023-10-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 66', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 681.30, 'income', 'Aportes de Terceros', '2023-10-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 67', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 1.50, 'income', 'Prestamos de Terceros', '2023-10-05', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 70', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 535.90, 'income', 'Aportes de Terceros', '2023-10-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 71', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 150.00, 'income', 'Aportes de Terceros', '2023-10-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 74', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 260.00, 'income', 'Aportes de Terceros', '2023-10-15', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 80', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 280.00, 'income', 'Aportes de Terceros', '2023-10-16', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 81', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 2464.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-10-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 83', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 200.00, 'income', 'Aportes de Terceros', '2023-10-20', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 85', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 112.00, 'income', 'Aportes de Terceros', '2023-10-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 86', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 538.00, 'income', 'Aportes de Terceros', '2023-10-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 88', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 311.85, 'income', 'Aportes de Terceros', '2023-10-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 89', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 459.45, 'income', 'Aportes de Terceros', '2023-10-25', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 90', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 412.50, 'income', 'Aportes de Terceros', '2023-10-26', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 91', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 280.00, 'income', 'Aportes de Terceros', '2023-10-29', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 94', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 266.00, 'income', 'Aportes de Terceros', '2023-10-31', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 96', NOW(), NOW());

-- Transactions for 2023-11
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 99.40, 'income', 'Aportes de Terceros', '2023-11-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 97', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 3024.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-11-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 98', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 3873.10, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-11-03', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 99', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 222.28, 'income', 'Aportes de Terceros', '2023-11-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 102', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 300.00, 'income', 'Aportes de Terceros', '2023-11-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 103', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 12.00, 'income', 'Aportes de Terceros', '2023-11-08', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 104', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 319.10, 'income', 'Aportes de Terceros', '2023-11-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 105', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 224.70, 'income', 'Aportes de Terceros', '2023-11-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 106', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2023-11-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 108', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 98.80, 'income', 'Aportes de Terceros', '2023-11-13', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 109', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 300.00, 'income', 'Aportes de Terceros', '2023-11-14', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 110', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 200.00, 'income', 'Aportes de Terceros', '2023-11-15', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 111', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 81.90, 'income', 'Aportes de Terceros', '2023-11-17', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 113', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 215.00, 'income', 'Aportes de Terceros', '2023-11-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 117', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 720.20, 'income', 'Aportes de Terceros', '2023-11-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 119', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 375.00, 'income', 'Aportes de Terceros', '2023-11-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 120', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 554.50, 'income', 'Aportes de Terceros', '2023-11-27', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 123', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 110.00, 'income', 'Aportes de Terceros', '2023-11-30', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 126', NOW(), NOW());

-- Transactions for 2023-12
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 100.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-12-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 127', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 155.80, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-12-05', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 131', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 110.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-12-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 132', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 365.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-12-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 135', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 136.70, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-12-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 138', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 40.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-12-13', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 139', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 15.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-12-15', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 141', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 2.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-12-16', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 142', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 45.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-12-17', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 143', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 105.14, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-12-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 148', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 521.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2023-12-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 149', NOW(), NOW());

-- Transactions for 2024-01
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 5.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-01-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 158', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 13.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-01-03', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 160', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 200.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-01-05', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 162', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 100.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-01-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 166', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 75.50, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-01-11', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 168', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 1367.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-01-19', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 176', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 30.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-01-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 179', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 539.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-01-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 180', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 200.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-01-25', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 182', NOW(), NOW());

-- Transactions for 2024-02
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 300.00, 'income', 'Aportes de Terceros', '2024-02-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 194', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 314.20, 'income', 'Aportes de Terceros', '2024-02-17', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 205', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 360.00, 'income', 'Aportes de Terceros', '2024-02-20', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 208', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 530.00, 'income', 'Aportes de Terceros', '2024-02-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 209', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 551.70, 'income', 'Aportes de Terceros', '2024-02-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 211', NOW(), NOW());

-- Transactions for 2024-03
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 200.00, 'income', 'Aportes de Terceros', '2024-03-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 218', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2024-03-04', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 221', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 84.20, 'income', 'Aportes de Terceros', '2024-03-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 224', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 150.00, 'income', 'Aportes de Terceros', '2024-03-14', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 231', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 52.00, 'income', 'Aportes de Terceros', '2024-03-17', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 234', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 397.20, 'income', 'Aportes de Terceros', '2024-03-19', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 236', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 250.00, 'income', 'Aportes de Terceros', '2024-03-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 238', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 521.50, 'income', 'Aportes de Terceros', '2024-03-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 240', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 300.00, 'income', 'Aportes de Terceros', '2024-03-25', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 242', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-03-27', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 244', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 810.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-03-28', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 245', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 13.00, 'income', 'Aportes de Terceros', '2024-03-29', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 246', NOW(), NOW());

-- Transactions for 2024-04
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 133.00, 'income', 'Aportes de Terceros', '2024-04-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 249', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 381.50, 'income', 'Aportes de Terceros', '2024-04-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 254', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 18.00, 'income', 'Aportes de Terceros', '2024-04-08', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 256', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-04-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 258', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-04-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 260', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 30.00, 'income', 'Aportes de Terceros', '2024-04-15', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 263', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 650.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-04-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 266', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 216.00, 'income', 'Aportes de Terceros', '2024-04-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 269', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 538.90, 'income', 'Aportes de Terceros', '2024-04-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 271', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-04-25', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 273', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 25.00, 'income', 'Aportes de Terceros', '2024-04-27', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 275', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 30.00, 'income', 'Aportes de Terceros', '2024-04-28', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 276', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 13.00, 'income', 'Aportes de Terceros', '2024-04-30', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 278', NOW(), NOW());

-- Transactions for 2024-05
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2024-05-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 280', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 430.00, 'income', 'Aportes de Terceros', '2024-05-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 287', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 30.00, 'income', 'Aportes de Terceros', '2024-05-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 288', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 535.00, 'income', 'Aportes de Terceros', '2024-05-11', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 289', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 5.00, 'income', 'Aportes de Terceros', '2024-05-13', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 291', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 486.40, 'income', 'Aportes de Terceros', '2024-05-17', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 295', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-05-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 296', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 1016.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-05-20', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 298', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-05-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 300', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 900.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-05-25', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 303', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 200.00, 'income', 'Aportes de Terceros', '2024-05-27', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 305', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2024-05-28', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 306', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-05-29', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 307', NOW(), NOW());

-- Transactions for 2024-06
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 400.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-06-05', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 314', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2024-06-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 315', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 170.00, 'income', 'Aportes de Terceros', '2024-06-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 318', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 15.00, 'income', 'Aportes de Terceros', '2024-06-13', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 322', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2024-06-15', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 324', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 110.80, 'income', 'Aportes de Terceros', '2024-06-17', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 326', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 549.03, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-06-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 327', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 25.00, 'income', 'Aportes de Terceros', '2024-06-19', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 328', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 60.00, 'income', 'Aportes de Terceros', '2024-06-20', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 329', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 571.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-06-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 330', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 300.00, 'income', 'Aportes de Terceros', '2024-06-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 331', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 4.00, 'income', 'Aportes de Terceros', '2024-06-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 332', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-06-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 333', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 130.90, 'income', 'Aportes de Terceros', '2024-06-26', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 335', NOW(), NOW());

-- Transactions for 2024-07
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 148.20, 'income', 'Aportes de Terceros', '2024-07-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 340', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 67.70, 'income', 'Aportes de Terceros', '2024-07-05', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 344', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 660.00, 'income', 'Aportes de Terceros', '2024-07-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 349', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 43.00, 'income', 'Aportes de Terceros', '2024-07-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 351', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 209.71, 'income', 'Aportes de Terceros', '2024-07-16', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 355', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-07-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 357', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 471.70, 'income', 'Aportes de Terceros', '2024-07-19', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 358', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2024-07-20', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 359', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 539.00, 'income', 'Aportes de Terceros', '2024-07-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 361', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 153.00, 'income', 'Aportes de Terceros', '2024-07-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 362', NOW(), NOW());

-- Transactions for 2024-08
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 232.84, 'income', 'Aportes de Terceros', '2024-08-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 372', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 40.00, 'income', 'Aportes de Terceros', '2024-08-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 380', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2024-08-11', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 381', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2024-08-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 382', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 243.00, 'income', 'Aportes de Terceros', '2024-08-13', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 383', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 109.70, 'income', 'Aportes de Terceros', '2024-08-14', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 384', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 519.00, 'income', 'Aportes de Terceros', '2024-08-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 388', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 69.00, 'income', 'Aportes de Terceros', '2024-08-19', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 389', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-08-20', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 390', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 573.00, 'income', 'Aportes de Terceros', '2024-08-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 392', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 507.00, 'income', 'Aportes de Terceros', '2024-08-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 393', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2024-08-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 394', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2024-08-26', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 396', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2024-08-27', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 397', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2024-08-28', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 398', NOW(), NOW());

-- Transactions for 2024-09
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 126.80, 'income', 'Aportes de Terceros', '2024-09-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 403', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 4172.58, 'income', 'Prestamos de Terceros', '2024-09-05', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 406', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 85.30, 'income', 'Aportes de Terceros', '2024-09-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 408', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 120.00, 'income', 'Aportes de Terceros', '2024-09-08', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 409', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 140.00, 'income', 'Aportes de Terceros', '2024-09-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 411', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 304.73, 'income', 'Aportes de Terceros', '2024-09-11', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 412', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 30.00, 'income', 'Aportes de Terceros', '2024-09-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 413', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 304.00, 'income', 'Aportes de Terceros', '2024-09-16', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 417', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-09-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 422', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 32.00, 'income', 'Aportes de Terceros', '2024-09-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 423', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 35.00, 'income', 'Aportes de Terceros', '2024-09-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 424', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2024-09-26', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 427', NOW(), NOW());

-- Transactions for 2024-10
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 75.80, 'income', 'Aportes de Terceros', '2024-10-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 438', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 220.10, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-10-08', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 439', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 5.00, 'income', 'Aportes de Terceros', '2024-10-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 440', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 18.00, 'income', 'Aportes de Terceros', '2024-10-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 441', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 3.00, 'income', 'Aportes de Terceros', '2024-10-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 443', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 30.00, 'income', 'Aportes de Terceros', '2024-10-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 449', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2024-10-19', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 450', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 387.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-10-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 452', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 40.00, 'income', 'Aportes de Terceros', '2024-10-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 454', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2024-10-27', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 458', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 60.00, 'income', 'Aportes de Terceros', '2024-10-28', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 459', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 60.00, 'income', 'Aportes de Terceros', '2024-10-29', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 460', NOW(), NOW());

-- Transactions for 2024-11
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 11.50, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 463', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 51.56, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 464', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 1659.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-04', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 466', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 500.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 468', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 1.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-14', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 476', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 3.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-19', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 481', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 329.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 483', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 500.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 486', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 310.17, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-25', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 487', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 1.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-26', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 488', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 40.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-28', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 490', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 71.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-29', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 491', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 10.50, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-11-30', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 492', NOW(), NOW());

-- Transactions for 2024-12
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 34.40, 'income', 'Prestamos de Terceros', '2024-12-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 493', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 100.00, 'income', 'Prestamos de Terceros', '2024-12-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 498', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 523.88, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-12-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 499', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 65.00, 'income', 'Prestamos de Terceros', '2024-12-08', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 500', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 50.00, 'income', 'Prestamos de Terceros', '2024-12-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 501', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 154.00, 'income', 'Prestamos de Terceros', '2024-12-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 502', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 20.00, 'income', 'Prestamos de Terceros', '2024-12-11', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 503', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 14.00, 'income', 'Prestamos de Terceros', '2024-12-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 504', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 110.00, 'income', 'Prestamos de Terceros', '2024-12-16', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 508', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 6.00, 'income', 'Prestamos de Terceros', '2024-12-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 510', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 10.00, 'income', 'Prestamos de Terceros', '2024-12-20', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 512', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 466.37, 'income', 'Prestamos de Terceros', '2024-12-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 513', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 500.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-12-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 514', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ingresos por Remuneraciones / Intereses Devengados', 499.00, 'income', 'Ingresos por Remuneraciones / Intereses Devengados', '2024-12-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 515', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 69.00, 'income', 'Prestamos de Terceros', '2024-12-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 516', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 210.00, 'income', 'Prestamos de Terceros', '2024-12-26', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 518', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 144.50, 'income', 'Prestamos de Terceros', '2024-12-27', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 519', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 50.00, 'income', 'Prestamos de Terceros', '2024-12-28', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 520', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 60.00, 'income', 'Prestamos de Terceros', '2024-12-29', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 521', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 110.00, 'income', 'Prestamos de Terceros', '2024-12-30', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 522', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 132.00, 'income', 'Prestamos de Terceros', '2024-12-31', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 523', NOW(), NOW());

-- Transactions for 2025-01
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 90.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 524', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 80.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 525', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 10.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-03', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 526', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 60.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-04', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 527', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 60.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-05', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 528', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 529', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 530', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 400.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 532', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 130.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 533', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-11', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 534', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 535', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 40.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-13', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 536', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 76.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-14', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 537', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 61.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-15', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 538', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 40.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-16', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 539', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 30.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-17', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 540', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 541', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 70.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-19', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 542', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 32.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-20', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 543', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 376.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 544', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 30.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 545', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 60.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 546', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 250.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 547', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 60.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-25', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 548', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-26', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 549', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 60.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-27', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 550', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 60.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-28', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 551', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-29', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 552', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-30', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 553', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-01-31', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 554', NOW(), NOW());

-- Transactions for 2025-02
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 62.00, 'income', 'Alquileres de Locales', '2025-02-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 555', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-02-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 556', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-02-03', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 557', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 350.00, 'income', 'Alquileres de Locales', '2025-02-04', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 558', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-02-05', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 559', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 60.00, 'income', 'Alquileres de Locales', '2025-02-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 560', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 69.50, 'income', 'Alquileres de Locales', '2025-02-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 561', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 60.00, 'income', 'Alquileres de Locales', '2025-02-08', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 562', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 110.00, 'income', 'Alquileres de Locales', '2025-02-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 563', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 20.00, 'income', 'Alquileres de Locales', '2025-02-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 564', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 46.00, 'income', 'Alquileres de Locales', '2025-02-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 566', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-02-13', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 567', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 45.00, 'income', 'Alquileres de Locales', '2025-02-14', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 568', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 75.00, 'income', 'Alquileres de Locales', '2025-02-15', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 569', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 80.00, 'income', 'Alquileres de Locales', '2025-02-16', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 570', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 80.00, 'income', 'Alquileres de Locales', '2025-02-17', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 571', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 70.00, 'income', 'Alquileres de Locales', '2025-02-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 572', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 70.00, 'income', 'Alquileres de Locales', '2025-02-19', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 573', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 60.00, 'income', 'Alquileres de Locales', '2025-02-20', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 574', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 387.00, 'income', 'Alquileres de Locales', '2025-02-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 575', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 70.00, 'income', 'Alquileres de Locales', '2025-02-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 576', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-02-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 577', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 54.50, 'income', 'Alquileres de Locales', '2025-02-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 578', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 75.00, 'income', 'Alquileres de Locales', '2025-02-25', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 579', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 36.50, 'income', 'Alquileres de Locales', '2025-02-26', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 580', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-02-27', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 581', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 40.00, 'income', 'Alquileres de Locales', '2025-02-28', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 582', NOW(), NOW());

-- Transactions for 2025-03
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 583', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 584', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 40.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-03', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 585', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 40.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-04', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 586', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 130.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-05', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 587', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 35.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 588', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 589', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 40.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-08', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 590', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 591', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 20.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 592', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 30.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-11', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 593', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 30.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 594', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 40.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-13', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 595', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-14', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 596', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 40.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-15', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 597', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-16', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 598', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-17', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 599', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 600', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-19', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 601', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-20', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 602', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 603', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 604', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 605', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 58.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 606', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-25', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 607', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-26', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 608', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-27', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 609', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-28', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 610', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-29', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 611', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 50.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-30', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 612', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 60.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2025-03-31', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 613', NOW(), NOW());

-- Transactions for 2025-04
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 614', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 615', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-03', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 616', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-04', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 617', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-05', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 618', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 85.00, 'income', 'Aportes de Terceros', '2025-04-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 619', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 620', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-08', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 621', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 623', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-11', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 624', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 130.00, 'income', 'Aportes de Terceros', '2025-04-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 625', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 78.00, 'income', 'Aportes de Terceros', '2025-04-13', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 626', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 26.00, 'income', 'Aportes de Terceros', '2025-04-14', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 627', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 105.00, 'income', 'Aportes de Terceros', '2025-04-15', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 628', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 75.00, 'income', 'Aportes de Terceros', '2025-04-16', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 629', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 105.00, 'income', 'Aportes de Terceros', '2025-04-17', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 630', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 80.00, 'income', 'Aportes de Terceros', '2025-04-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 631', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 90.00, 'income', 'Aportes de Terceros', '2025-04-19', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 632', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-20', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 633', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-21', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 634', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 53.00, 'income', 'Aportes de Terceros', '2025-04-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 635', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 75.00, 'income', 'Aportes de Terceros', '2025-04-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 636', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 75.00, 'income', 'Aportes de Terceros', '2025-04-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 637', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-25', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 638', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-29', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 642', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 79.00, 'income', 'Aportes de Terceros', '2025-04-30', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 643', NOW(), NOW());

-- Transactions for 2025-05
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2025-05-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 644', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 80.00, 'income', 'Aportes de Terceros', '2025-05-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 645', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 60.00, 'income', 'Aportes de Terceros', '2025-05-03', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 646', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 60.00, 'income', 'Aportes de Terceros', '2025-05-04', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 647', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 70.00, 'income', 'Aportes de Terceros', '2025-05-05', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 648', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2025-05-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 649', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 57.50, 'income', 'Aportes de Terceros', '2025-05-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 650', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 280.00, 'income', 'Aportes de Terceros', '2025-05-08', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 651', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 124.90, 'income', 'Aportes de Terceros', '2025-05-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 652', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 80.00, 'income', 'Aportes de Terceros', '2025-05-10', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 653', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 76.00, 'income', 'Aportes de Terceros', '2025-05-11', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 654', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 89.00, 'income', 'Aportes de Terceros', '2025-05-12', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 655', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 80.00, 'income', 'Aportes de Terceros', '2025-05-13', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 656', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 99.00, 'income', 'Aportes de Terceros', '2025-05-14', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 657', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 70.50, 'income', 'Aportes de Terceros', '2025-05-15', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 658', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 75.50, 'income', 'Aportes de Terceros', '2025-05-16', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 659', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-17', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 660', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 661', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 52.00, 'income', 'Aportes de Terceros', '2025-05-19', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 662', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-22', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 665', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 95.00, 'income', 'Aportes de Terceros', '2025-05-23', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 666', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 81.00, 'income', 'Aportes de Terceros', '2025-05-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 667', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 85.00, 'income', 'Aportes de Terceros', '2025-05-25', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 668', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 40.00, 'income', 'Aportes de Terceros', '2025-05-26', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 669', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 60.00, 'income', 'Aportes de Terceros', '2025-05-27', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 670', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-28', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 671', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-29', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 672', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-30', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 673', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-31', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 674', NOW(), NOW());

-- Transactions for 2025-06
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-06-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 675', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 40.00, 'income', 'Aportes de Terceros', '2025-06-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 676', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-06-03', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 677', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-06-04', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 678', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 200.00, 'income', 'Aportes de Terceros', '2025-06-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 683', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2025-06-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 692', NOW(), NOW());

-- Transactions for 2025-07
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2025-07-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 722', NOW(), NOW());

-- Transactions for 2025-08
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 20.00, 'income', 'Prestamos de Terceros', '2025-08-24', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 759', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-08-31', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 766', NOW(), NOW());

-- Transactions for 2025-09
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2025-09-29', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 795', NOW(), NOW());

-- Transactions for 2025-10
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 500.00, 'income', 'Alquileres de Locales', '2025-10-09', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 805', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2025-10-31', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 827', NOW(), NOW());

-- Transactions for 2025-11
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 500.00, 'income', 'Alquileres de Locales', '2025-11-15', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 842', NOW(), NOW());

-- Transactions for 2025-12
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2025-12-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 864', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 2030.00, 'income', 'Alquileres de Locales', '2025-12-08', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 865', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 793.00, 'income', 'Aportes de Terceros', '2025-12-16', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 873', NOW(), NOW());

-- Transactions for 2026-01
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 250.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2026-01-06', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 894', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 300.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2026-01-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 895', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1600.00, 'income', 'Alquileres de Locales', '2026-01-11', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 899', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 160.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2026-01-14', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 902', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 1400.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2026-01-17', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 905', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA - Ingresos x Matriculas y Pensiones', 1000.00, 'income', 'TEC DATA - Ingresos x Matriculas y Pensiones', '2026-01-31', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 919', NOW(), NOW());

-- Transactions for 2026-02
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1000.00, 'income', 'Alquileres de Locales', '2026-02-01', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 920', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1000.00, 'income', 'Alquileres de Locales', '2026-02-07', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 926', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1000.00, 'income', 'Alquileres de Locales', '2026-02-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 937', NOW(), NOW());

-- Transactions for 2026-03
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 500.00, 'income', 'Alquileres de Locales', '2026-03-02', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 949', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1000.00, 'income', 'Alquileres de Locales', '2026-03-13', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 960', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1010.00, 'income', 'Alquileres de Locales', '2026-03-18', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Ingresos row 965', NOW(), NOW());

COMMIT;

-- Total records imported: 373
-- Rows skipped (empty/zero importe): 602
