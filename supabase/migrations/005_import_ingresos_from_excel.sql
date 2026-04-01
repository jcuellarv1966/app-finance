-- SQL Script to import INGRESOS data from RegistroIngresosEgresos_2026.xls
-- Generated: 2026-04-01 09:21:19
--
-- IMPORTANT: Before running this script:
-- 1. Replace 'ad25f1b8-2247-45b4-9b12-e6991fb71899' with your actual Supabase user ID (UUID)
-- 2. Make sure you are authenticated in Supabase
--
-- Categories are assigned based on Consolidado sheet (A5:AI9):
--   - Remuneraciones: Ingresos por Remuneraciones / Intereses Devengados
--   - Alquileres de Locales: Alquileres de Locales
--   - TEC DATA: TEC DATA - Ingresos x Matriculas y Pensiones
--   - Prestamos de Terceros: Prestamos de Terceros
--   - Aportes de Terceros: Aportes de Terceros
--   - Otros Ingresos: For amounts that don't match Consolidado totals


-- Transactions for 2023-08
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 368.00, 'income', 'Remuneraciones', '2023-08-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2023-09
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 680.00, 'income', 'Remuneraciones', '2023-09-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 1837.60, 'income', 'Remuneraciones', '2023-09-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 43.60, 'income', 'Aportes de Terceros', '2023-09-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 8.50, 'income', 'Aportes de Terceros', '2023-09-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 370.00, 'income', 'Remuneraciones', '2023-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 373.00, 'income', 'Remuneraciones', '2023-09-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 188.80, 'income', 'Remuneraciones', '2023-09-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2023-10
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 293.50, 'income', 'Aportes de Terceros', '2023-10-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 681.30, 'income', 'Remuneraciones', '2023-10-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 1.50, 'income', 'Prestamos de Terceros', '2023-10-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 535.90, 'income', 'Aportes de Terceros', '2023-10-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 150.00, 'income', 'Aportes de Terceros', '2023-10-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 260.00, 'income', 'Aportes de Terceros', '2023-10-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 280.00, 'income', 'Aportes de Terceros', '2023-10-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 2464.00, 'income', 'Remuneraciones', '2023-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 200.00, 'income', 'Aportes de Terceros', '2023-10-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 112.00, 'income', 'Aportes de Terceros', '2023-10-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 538.00, 'income', 'Aportes de Terceros', '2023-10-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 311.85, 'income', 'Aportes de Terceros', '2023-10-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 459.45, 'income', 'Aportes de Terceros', '2023-10-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 412.50, 'income', 'Aportes de Terceros', '2023-10-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 280.00, 'income', 'Aportes de Terceros', '2023-10-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 266.00, 'income', 'Aportes de Terceros', '2023-10-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2023-11
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 99.40, 'income', 'Aportes de Terceros', '2023-11-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 3024.00, 'income', 'Remuneraciones', '2023-11-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 3873.10, 'income', 'Remuneraciones', '2023-11-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 222.28, 'income', 'Aportes de Terceros', '2023-11-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 300.00, 'income', 'Aportes de Terceros', '2023-11-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 12.00, 'income', 'Aportes de Terceros', '2023-11-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 319.10, 'income', 'Aportes de Terceros', '2023-11-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 224.70, 'income', 'Aportes de Terceros', '2023-11-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2023-11-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 98.80, 'income', 'Aportes de Terceros', '2023-11-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 300.00, 'income', 'Aportes de Terceros', '2023-11-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 200.00, 'income', 'Aportes de Terceros', '2023-11-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 81.90, 'income', 'Aportes de Terceros', '2023-11-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 215.00, 'income', 'Aportes de Terceros', '2023-11-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 720.20, 'income', 'Remuneraciones', '2023-11-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 375.00, 'income', 'Aportes de Terceros', '2023-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 554.50, 'income', 'Remuneraciones', '2023-11-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 110.00, 'income', 'Aportes de Terceros', '2023-11-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2023-12
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 100.00, 'income', 'Remuneraciones', '2023-12-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 155.80, 'income', 'Remuneraciones', '2023-12-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 110.00, 'income', 'Remuneraciones', '2023-12-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 365.00, 'income', 'Remuneraciones', '2023-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 136.70, 'income', 'Remuneraciones', '2023-12-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 40.00, 'income', 'Remuneraciones', '2023-12-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 15.00, 'income', 'Remuneraciones', '2023-12-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 2.00, 'income', 'Remuneraciones', '2023-12-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 45.00, 'income', 'Remuneraciones', '2023-12-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 105.14, 'income', 'Remuneraciones', '2023-12-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 521.00, 'income', 'Remuneraciones', '2023-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-01
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 5.00, 'income', 'Remuneraciones', '2024-01-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 13.00, 'income', 'Remuneraciones', '2024-01-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 200.00, 'income', 'Remuneraciones', '2024-01-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 100.00, 'income', 'Remuneraciones', '2024-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 75.50, 'income', 'Remuneraciones', '2024-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 1367.00, 'income', 'Aportes de Terceros', '2024-01-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 30.00, 'income', 'Remuneraciones', '2024-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 539.00, 'income', 'Remuneraciones', '2024-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 200.00, 'income', 'Remuneraciones', '2024-01-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-02
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 300.00, 'income', 'Aportes de Terceros', '2024-02-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 314.20, 'income', 'Aportes de Terceros', '2024-02-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 360.00, 'income', 'Aportes de Terceros', '2024-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 530.00, 'income', 'Aportes de Terceros', '2024-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 551.70, 'income', 'Aportes de Terceros', '2024-02-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-03
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 200.00, 'income', 'Aportes de Terceros', '2024-03-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2024-03-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 84.20, 'income', 'Aportes de Terceros', '2024-03-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 150.00, 'income', 'Aportes de Terceros', '2024-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 52.00, 'income', 'Aportes de Terceros', '2024-03-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 397.20, 'income', 'Remuneraciones', '2024-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 250.00, 'income', 'Aportes de Terceros', '2024-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 521.50, 'income', 'Remuneraciones', '2024-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 300.00, 'income', 'Aportes de Terceros', '2024-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 810.00, 'income', 'Remuneraciones', '2024-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 13.00, 'income', 'Aportes de Terceros', '2024-03-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-04
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 133.00, 'income', 'Aportes de Terceros', '2024-04-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 381.50, 'income', 'Remuneraciones', '2024-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 18.00, 'income', 'Aportes de Terceros', '2024-04-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-04-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-04-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 30.00, 'income', 'Aportes de Terceros', '2024-04-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 650.00, 'income', 'Remuneraciones', '2024-04-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 216.00, 'income', 'Aportes de Terceros', '2024-04-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 538.90, 'income', 'Remuneraciones', '2024-04-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-04-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 25.00, 'income', 'Aportes de Terceros', '2024-04-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 30.00, 'income', 'Aportes de Terceros', '2024-04-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 13.00, 'income', 'Aportes de Terceros', '2024-04-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-05
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2024-05-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 430.00, 'income', 'Remuneraciones', '2024-05-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 30.00, 'income', 'Aportes de Terceros', '2024-05-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 535.00, 'income', 'Remuneraciones', '2024-05-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 5.00, 'income', 'Aportes de Terceros', '2024-05-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 486.40, 'income', 'Remuneraciones', '2024-05-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-05-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 1016.00, 'income', 'Remuneraciones', '2024-05-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-05-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 900.00, 'income', 'Remuneraciones', '2024-05-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 200.00, 'income', 'Aportes de Terceros', '2024-05-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2024-05-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-05-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-06
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 400.00, 'income', 'Remuneraciones', '2024-06-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2024-06-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 170.00, 'income', 'Remuneraciones', '2024-06-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 15.00, 'income', 'Aportes de Terceros', '2024-06-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2024-06-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 110.80, 'income', 'Aportes de Terceros', '2024-06-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 549.03, 'income', 'Remuneraciones', '2024-06-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 25.00, 'income', 'Aportes de Terceros', '2024-06-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 60.00, 'income', 'Aportes de Terceros', '2024-06-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 571.00, 'income', 'Remuneraciones', '2024-06-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 300.00, 'income', 'Remuneraciones', '2024-06-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 4.00, 'income', 'Aportes de Terceros', '2024-06-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-06-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 130.90, 'income', 'Aportes de Terceros', '2024-06-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-07
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 148.20, 'income', 'Aportes de Terceros', '2024-07-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 67.70, 'income', 'Aportes de Terceros', '2024-07-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 660.00, 'income', 'Remuneraciones', '2024-07-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 43.00, 'income', 'Aportes de Terceros', '2024-07-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 209.71, 'income', 'Aportes de Terceros', '2024-07-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-07-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 471.70, 'income', 'Aportes de Terceros', '2024-07-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2024-07-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 539.00, 'income', 'Aportes de Terceros', '2024-07-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 153.00, 'income', 'Aportes de Terceros', '2024-07-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-08
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 232.84, 'income', 'Aportes de Terceros', '2024-08-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 40.00, 'income', 'Aportes de Terceros', '2024-08-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2024-08-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2024-08-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 243.00, 'income', 'Aportes de Terceros', '2024-08-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 109.70, 'income', 'Aportes de Terceros', '2024-08-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 519.00, 'income', 'Aportes de Terceros', '2024-08-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 69.00, 'income', 'Aportes de Terceros', '2024-08-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-08-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 573.00, 'income', 'Aportes de Terceros', '2024-08-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 507.00, 'income', 'Aportes de Terceros', '2024-08-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2024-08-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2024-08-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2024-08-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2024-08-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-09
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 126.80, 'income', 'Aportes de Terceros', '2024-09-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 4172.58, 'income', 'Prestamos de Terceros', '2024-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 85.30, 'income', 'Aportes de Terceros', '2024-09-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 120.00, 'income', 'Aportes de Terceros', '2024-09-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 140.00, 'income', 'Aportes de Terceros', '2024-09-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 304.73, 'income', 'Remuneraciones', '2024-09-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 30.00, 'income', 'Aportes de Terceros', '2024-09-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 304.00, 'income', 'Remuneraciones', '2024-09-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 20.00, 'income', 'Aportes de Terceros', '2024-09-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 32.00, 'income', 'Aportes de Terceros', '2024-09-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 35.00, 'income', 'Aportes de Terceros', '2024-09-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2024-09-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-10
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 75.80, 'income', 'Aportes de Terceros', '2024-10-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 220.10, 'income', 'Remuneraciones', '2024-10-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 5.00, 'income', 'Aportes de Terceros', '2024-10-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 18.00, 'income', 'Aportes de Terceros', '2024-10-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 3.00, 'income', 'Aportes de Terceros', '2024-10-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 30.00, 'income', 'Aportes de Terceros', '2024-10-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2024-10-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 387.00, 'income', 'Remuneraciones', '2024-10-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 40.00, 'income', 'Aportes de Terceros', '2024-10-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2024-10-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 60.00, 'income', 'Aportes de Terceros', '2024-10-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 60.00, 'income', 'Aportes de Terceros', '2024-10-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-11
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 11.50, 'income', 'Remuneraciones', '2024-11-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 51.56, 'income', 'Remuneraciones', '2024-11-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 1659.00, 'income', 'Aportes de Terceros', '2024-11-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 500.00, 'income', 'Remuneraciones', '2024-11-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 1.00, 'income', 'Remuneraciones', '2024-11-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 3.00, 'income', 'Remuneraciones', '2024-11-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 329.00, 'income', 'Remuneraciones', '2024-11-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 500.00, 'income', 'Remuneraciones', '2024-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 310.17, 'income', 'Remuneraciones', '2024-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 1.00, 'income', 'Remuneraciones', '2024-11-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 40.00, 'income', 'Remuneraciones', '2024-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 71.00, 'income', 'Remuneraciones', '2024-11-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 10.50, 'income', 'Remuneraciones', '2024-11-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2024-12
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 34.40, 'income', 'Prestamos de Terceros', '2024-12-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 100.00, 'income', 'Prestamos de Terceros', '2024-12-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 523.88, 'income', 'Remuneraciones', '2024-12-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 65.00, 'income', 'Prestamos de Terceros', '2024-12-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 50.00, 'income', 'Prestamos de Terceros', '2024-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 154.00, 'income', 'Prestamos de Terceros', '2024-12-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 20.00, 'income', 'Prestamos de Terceros', '2024-12-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 14.00, 'income', 'Prestamos de Terceros', '2024-12-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 110.00, 'income', 'Prestamos de Terceros', '2024-12-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 6.00, 'income', 'Prestamos de Terceros', '2024-12-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 10.00, 'income', 'Prestamos de Terceros', '2024-12-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 466.37, 'income', 'Remuneraciones', '2024-12-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 500.00, 'income', 'Remuneraciones', '2024-12-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 499.00, 'income', 'Remuneraciones', '2024-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 69.00, 'income', 'Prestamos de Terceros', '2024-12-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 210.00, 'income', 'Prestamos de Terceros', '2024-12-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 144.50, 'income', 'Prestamos de Terceros', '2024-12-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 50.00, 'income', 'Prestamos de Terceros', '2024-12-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 60.00, 'income', 'Prestamos de Terceros', '2024-12-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 110.00, 'income', 'Prestamos de Terceros', '2024-12-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 132.00, 'income', 'Prestamos de Terceros', '2024-12-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-01
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 90.00, 'income', 'TEC DATA', '2025-01-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 80.00, 'income', 'TEC DATA', '2025-01-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 10.00, 'income', 'TEC DATA', '2025-01-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 60.00, 'income', 'TEC DATA', '2025-01-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 60.00, 'income', 'TEC DATA', '2025-01-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-01-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-01-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 400.00, 'income', 'Prestamos de Terceros', '2025-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 130.00, 'income', 'TEC DATA', '2025-01-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-01-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 40.00, 'income', 'TEC DATA', '2025-01-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 76.00, 'income', 'TEC DATA', '2025-01-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 61.00, 'income', 'TEC DATA', '2025-01-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 40.00, 'income', 'TEC DATA', '2025-01-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 30.00, 'income', 'TEC DATA', '2025-01-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-01-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 70.00, 'income', 'TEC DATA', '2025-01-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 32.00, 'income', 'TEC DATA', '2025-01-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 376.00, 'income', 'Prestamos de Terceros', '2025-01-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 30.00, 'income', 'TEC DATA', '2025-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 60.00, 'income', 'TEC DATA', '2025-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Remuneraciones', 250.00, 'income', 'Remuneraciones', '2025-01-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 60.00, 'income', 'TEC DATA', '2025-01-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-01-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 60.00, 'income', 'TEC DATA', '2025-01-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 60.00, 'income', 'TEC DATA', '2025-01-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-01-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-01-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-02
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 62.00, 'income', 'Alquileres de Locales', '2025-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 350.00, 'income', 'Aportes de Terceros', '2025-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 60.00, 'income', 'Alquileres de Locales', '2025-02-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 69.50, 'income', 'Alquileres de Locales', '2025-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 60.00, 'income', 'Alquileres de Locales', '2025-02-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 110.00, 'income', 'Alquileres de Locales', '2025-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 20.00, 'income', 'Alquileres de Locales', '2025-02-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 46.00, 'income', 'Alquileres de Locales', '2025-02-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-02-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 45.00, 'income', 'Alquileres de Locales', '2025-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 75.00, 'income', 'Alquileres de Locales', '2025-02-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 80.00, 'income', 'Alquileres de Locales', '2025-02-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 80.00, 'income', 'Alquileres de Locales', '2025-02-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 70.00, 'income', 'Alquileres de Locales', '2025-02-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 70.00, 'income', 'Alquileres de Locales', '2025-02-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 60.00, 'income', 'Alquileres de Locales', '2025-02-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 387.00, 'income', 'Aportes de Terceros', '2025-02-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 70.00, 'income', 'Alquileres de Locales', '2025-02-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-02-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 54.50, 'income', 'Alquileres de Locales', '2025-02-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 75.00, 'income', 'Alquileres de Locales', '2025-02-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 36.50, 'income', 'Alquileres de Locales', '2025-02-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 40.00, 'income', 'Alquileres de Locales', '2025-02-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-03
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 40.00, 'income', 'TEC DATA', '2025-03-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 40.00, 'income', 'TEC DATA', '2025-03-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 130.00, 'income', 'Aportes de Terceros', '2025-03-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 35.00, 'income', 'TEC DATA', '2025-03-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 40.00, 'income', 'TEC DATA', '2025-03-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 20.00, 'income', 'TEC DATA', '2025-03-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 30.00, 'income', 'TEC DATA', '2025-03-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 30.00, 'income', 'TEC DATA', '2025-03-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 40.00, 'income', 'TEC DATA', '2025-03-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 40.00, 'income', 'TEC DATA', '2025-03-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 58.00, 'income', 'TEC DATA', '2025-03-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 50.00, 'income', 'TEC DATA', '2025-03-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 60.00, 'income', 'TEC DATA', '2025-03-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-04
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 85.00, 'income', 'Aportes de Terceros', '2025-04-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 130.00, 'income', 'Aportes de Terceros', '2025-04-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 78.00, 'income', 'Aportes de Terceros', '2025-04-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 26.00, 'income', 'Aportes de Terceros', '2025-04-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 105.00, 'income', 'Aportes de Terceros', '2025-04-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 75.00, 'income', 'Aportes de Terceros', '2025-04-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 105.00, 'income', 'Aportes de Terceros', '2025-04-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 80.00, 'income', 'Aportes de Terceros', '2025-04-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 90.00, 'income', 'Aportes de Terceros', '2025-04-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 53.00, 'income', 'Aportes de Terceros', '2025-04-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 75.00, 'income', 'Aportes de Terceros', '2025-04-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 75.00, 'income', 'Aportes de Terceros', '2025-04-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-04-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 79.00, 'income', 'Aportes de Terceros', '2025-04-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-05
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2025-05-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 80.00, 'income', 'Aportes de Terceros', '2025-05-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 60.00, 'income', 'Aportes de Terceros', '2025-05-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 60.00, 'income', 'Aportes de Terceros', '2025-05-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 70.00, 'income', 'Aportes de Terceros', '2025-05-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2025-05-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 57.50, 'income', 'Aportes de Terceros', '2025-05-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 280.00, 'income', 'Aportes de Terceros', '2025-05-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 124.90, 'income', 'Aportes de Terceros', '2025-05-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 80.00, 'income', 'Aportes de Terceros', '2025-05-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 76.00, 'income', 'Aportes de Terceros', '2025-05-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 89.00, 'income', 'Aportes de Terceros', '2025-05-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 80.00, 'income', 'Aportes de Terceros', '2025-05-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 99.00, 'income', 'Aportes de Terceros', '2025-05-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 70.50, 'income', 'Aportes de Terceros', '2025-05-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 75.50, 'income', 'Aportes de Terceros', '2025-05-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 52.00, 'income', 'Aportes de Terceros', '2025-05-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 95.00, 'income', 'Aportes de Terceros', '2025-05-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 81.00, 'income', 'Aportes de Terceros', '2025-05-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 85.00, 'income', 'Aportes de Terceros', '2025-05-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 40.00, 'income', 'Aportes de Terceros', '2025-05-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 60.00, 'income', 'Aportes de Terceros', '2025-05-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-05-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-06
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-06-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 40.00, 'income', 'Aportes de Terceros', '2025-06-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-06-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 50.00, 'income', 'Aportes de Terceros', '2025-06-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 200.00, 'income', 'Aportes de Terceros', '2025-06-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2025-06-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-07
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2025-07-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-08
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos de Terceros', 20.00, 'income', 'Prestamos de Terceros', '2025-08-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 50.00, 'income', 'Alquileres de Locales', '2025-08-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-09
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 100.00, 'income', 'Aportes de Terceros', '2025-09-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-10
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 500.00, 'income', 'Alquileres de Locales', '2025-10-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2025-10-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-11
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 500.00, 'income', 'Alquileres de Locales', '2025-11-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2025-12
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Aportes de Terceros', 10.00, 'income', 'Aportes de Terceros', '2025-12-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 2030.00, 'income', 'Alquileres de Locales', '2025-12-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 793.00, 'income', 'Alquileres de Locales', '2025-12-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2026-01
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 250.00, 'income', 'TEC DATA', '2026-01-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 300.00, 'income', 'TEC DATA', '2026-01-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1600.00, 'income', 'Alquileres de Locales', '2026-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'TEC DATA', 160.00, 'income', 'TEC DATA', '2026-01-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1400.00, 'income', 'Alquileres de Locales', '2026-01-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1000.00, 'income', 'Alquileres de Locales', '2026-01-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2026-02
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1000.00, 'income', 'Alquileres de Locales', '2026-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1000.00, 'income', 'Alquileres de Locales', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1000.00, 'income', 'Alquileres de Locales', '2026-02-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());

-- Transactions for 2026-03
--------------------------------------------------
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 500.00, 'income', 'Alquileres de Locales', '2026-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1000.00, 'income', 'Alquileres de Locales', '2026-03-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Locales', 1010.00, 'income', 'Alquileres de Locales', '2026-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls', NOW(), NOW());
