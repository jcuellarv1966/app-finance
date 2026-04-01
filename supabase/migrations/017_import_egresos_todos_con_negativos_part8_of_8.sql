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

-- PART 8 OF 8
-- INSERTs 2801 to 2999

INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -257.00, 'expense', 'Devoluciones', '2025-08-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1000.00, 'expense', 'Devoluciones', '2025-08-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -3261.00, 'expense', 'Devoluciones', '2025-08-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -63.00, 'expense', 'Devoluciones', '2025-08-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -3626.40, 'expense', 'Devoluciones', '2025-08-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -2037.53, 'expense', 'Devoluciones', '2025-08-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1472.00, 'expense', 'Devoluciones', '2025-08-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -25.00, 'expense', 'Devoluciones', '2025-08-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Calderon L Jhon Saldo Pendiente S/. 90.00.=', -10.00, 'expense', 'Préstamos', '2025-08-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1072.90, 'expense', 'Devoluciones', '2025-08-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -564.90, 'expense', 'Devoluciones', '2025-08-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -3417.50, 'expense', 'Devoluciones', '2025-08-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -505.60, 'expense', 'Devoluciones', '2025-08-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -288.40, 'expense', 'Devoluciones', '2025-08-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -3922.68, 'expense', 'Devoluciones', '2025-08-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -616.90, 'expense', 'Devoluciones', '2025-08-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -178.50, 'expense', 'Devoluciones', '2025-08-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -654.90, 'expense', 'Devoluciones', '2025-08-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -298.00, 'expense', 'Devoluciones', '2025-08-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -207.50, 'expense', 'Devoluciones', '2025-08-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -928.00, 'expense', 'Devoluciones', '2025-08-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 300.00.= (TC S/. 3,53.=)', -1059.00, 'expense', 'Devoluciones', '2025-08-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -808.90, 'expense', 'Devoluciones', '2025-08-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -572.00, 'expense', 'Devoluciones', '2025-09-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -680.00, 'expense', 'Devoluciones', '2025-09-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -293.00, 'expense', 'Devoluciones', '2025-09-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1894.00, 'expense', 'Devoluciones', '2025-09-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -392.50, 'expense', 'Devoluciones', '2025-09-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -2384.00, 'expense', 'Devoluciones', '2025-09-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -31.30, 'expense', 'Devoluciones', '2025-09-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -359.50, 'expense', 'Devoluciones', '2025-09-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -222.00, 'expense', 'Devoluciones', '2025-09-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 300.00.= (TC S/. 3,48.=)', -1044.00, 'expense', 'Devoluciones', '2025-09-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -396.50, 'expense', 'Devoluciones', '2025-09-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -328.00, 'expense', 'Devoluciones', '2025-09-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 200.00.= (TC S/. 3,48.=)', -696.00, 'expense', 'Devoluciones', '2025-09-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -39.40, 'expense', 'Devoluciones', '2025-09-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1705.00, 'expense', 'Devoluciones', '2025-09-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 260.00.= (TC S/. 3,48.=)', -904.80, 'expense', 'Devoluciones', '2025-09-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -18.50, 'expense', 'Devoluciones', '2025-09-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -3.00, 'expense', 'Devoluciones', '2025-09-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -71.20, 'expense', 'Devoluciones', '2025-09-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 40.00.= (TC S/. 3,46.=)', -138.40, 'expense', 'Devoluciones', '2025-09-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -36.50, 'expense', 'Devoluciones', '2025-09-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1.50, 'expense', 'Devoluciones', '2025-09-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 40.00.= (TC S/. 3,46.=)', -138.40, 'expense', 'Devoluciones', '2025-09-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -650.00, 'expense', 'Devoluciones', '2025-09-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 20.00.= (TC S/. 3,48.=)', -69.60, 'expense', 'Devoluciones', '2025-09-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 200.00.= (TC S/. 3,47.=)', -694.00, 'expense', 'Devoluciones', '2025-09-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 400.00.= (TC S/. 3,48.=)', -1392.00, 'expense', 'Devoluciones', '2025-09-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 100.00.= (TC S/. 3,48.=)', -348.00, 'expense', 'Devoluciones', '2025-09-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -962.40, 'expense', 'Devoluciones', '2025-09-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -720.70, 'expense', 'Devoluciones', '2025-09-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 20.00.= (TC S/. 3,50.=)', -70.00, 'expense', 'Devoluciones', '2025-09-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 100.00.= (TC S/. 3,48.=)', -348.00, 'expense', 'Devoluciones', '2025-09-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios - Banco Interbank', -90.00, 'expense', 'Devoluciones', '2025-09-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - US$ 320.00.= (TC S/. 3,48.=)', -1113.60, 'expense', 'Devoluciones', '2025-09-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -69.00, 'expense', 'Devoluciones', '2025-09-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1070.00, 'expense', 'Devoluciones', '2025-09-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -170.00, 'expense', 'Devoluciones', '2025-09-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Calderon L  Jhon', -100.00, 'expense', 'Préstamos', '2025-10-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1.00, 'expense', 'Devoluciones', '2025-10-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1.00, 'expense', 'Devoluciones', '2025-10-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', -5.80, 'expense', 'Ajustes', '2025-10-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -353.40, 'expense', 'Devoluciones', '2025-10-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -100.00, 'expense', 'Devoluciones', '2025-10-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -15.00, 'expense', 'Devoluciones', '2025-10-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -11.90, 'expense', 'Devoluciones', '2025-10-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -145.00, 'expense', 'Devoluciones', '2025-10-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -29.00, 'expense', 'Devoluciones', '2025-10-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Ginocchio Mutto Karla', -8.00, 'expense', 'Préstamos', '2025-10-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -284.50, 'expense', 'Devoluciones', '2025-10-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -13.00, 'expense', 'Devoluciones', '2025-10-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -56.00, 'expense', 'Devoluciones', '2025-10-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -37.00, 'expense', 'Devoluciones', '2025-10-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -168.09, 'expense', 'Devoluciones', '2025-11-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -200.00, 'expense', 'Devoluciones', '2025-11-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1.00, 'expense', 'Devoluciones', '2025-11-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -10.00, 'expense', 'Devoluciones', '2025-11-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -101.00, 'expense', 'Devoluciones', '2025-11-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -130.00, 'expense', 'Devoluciones', '2025-11-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -420.22, 'expense', 'Devoluciones', '2025-11-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia - Reintegro por Devoluciones de Materiales Electricos', -15.00, 'expense', 'Devoluciones', '2025-11-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -200.00, 'expense', 'Devoluciones', '2025-11-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -28.00, 'expense', 'Devoluciones', '2025-11-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -819.82, 'expense', 'Devoluciones', '2025-11-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -222.00, 'expense', 'Devoluciones', '2025-11-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1.00, 'expense', 'Devoluciones', '2025-11-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -3.00, 'expense', 'Devoluciones', '2025-11-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -156.87, 'expense', 'Devoluciones', '2025-11-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -92.00, 'expense', 'Devoluciones', '2025-11-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -143.30, 'expense', 'Devoluciones', '2025-11-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -89.10, 'expense', 'Devoluciones', '2025-11-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -2.00, 'expense', 'Devoluciones', '2025-11-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1.00, 'expense', 'Devoluciones', '2025-12-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -200.00, 'expense', 'Devoluciones', '2025-12-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1.00, 'expense', 'Devoluciones', '2025-12-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -90.00, 'expense', 'Devoluciones', '2025-12-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -10.00, 'expense', 'Devoluciones', '2025-12-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -31.01, 'expense', 'Devoluciones', '2025-12-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -48.70, 'expense', 'Devoluciones', '2025-12-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -25.00, 'expense', 'Devoluciones', '2025-12-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -194.00, 'expense', 'Devoluciones', '2025-12-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1636.40, 'expense', 'Devoluciones', '2025-12-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', -0.30, 'expense', 'Ajustes', '2025-12-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -39.00, 'expense', 'Devoluciones', '2025-12-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -142.00, 'expense', 'Devoluciones', '2025-12-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -48.40, 'expense', 'Devoluciones', '2025-12-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -354.00, 'expense', 'Devoluciones', '2025-12-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -20.00, 'expense', 'Devoluciones', '2025-12-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1222.68, 'expense', 'Devoluciones', '2025-12-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -105.80, 'expense', 'Devoluciones', '2025-12-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -821.70, 'expense', 'Devoluciones', '2025-12-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1.00, 'expense', 'Devoluciones', '2025-12-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -51.00, 'expense', 'Devoluciones', '2025-12-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -246.00, 'expense', 'Devoluciones', '2025-12-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -35.90, 'expense', 'Devoluciones', '2025-12-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -138.10, 'expense', 'Devoluciones', '2025-12-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -45.00, 'expense', 'Devoluciones', '2025-12-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -134.00, 'expense', 'Devoluciones', '2025-12-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -86.00, 'expense', 'Devoluciones', '2025-12-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -76.00, 'expense', 'Devoluciones', '2025-12-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -17.00, 'expense', 'Devoluciones', '2026-01-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -47.40, 'expense', 'Devoluciones', '2026-01-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -10.00, 'expense', 'Devoluciones', '2026-01-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -167.00, 'expense', 'Devoluciones', '2026-01-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -60.00, 'expense', 'Devoluciones', '2026-01-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -61.20, 'expense', 'Devoluciones', '2026-01-08', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -122.00, 'expense', 'Devoluciones', '2026-01-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -10.00, 'expense', 'Devoluciones', '2026-01-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -20.00, 'expense', 'Devoluciones', '2026-01-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -65.00, 'expense', 'Devoluciones', '2026-01-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -55.30, 'expense', 'Devoluciones', '2026-01-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -35.00, 'expense', 'Devoluciones', '2026-01-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -534.88, 'expense', 'Devoluciones', '2026-01-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Yape hacia Cta BCP  - Ramos V Teofano Magno', -20.00, 'expense', 'Préstamos', '2026-01-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -530.60, 'expense', 'Devoluciones', '2026-01-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -668.40, 'expense', 'Devoluciones', '2026-01-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -45.00, 'expense', 'Devoluciones', '2026-01-21', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ramos V Teofano Magno', -10.00, 'expense', 'Préstamos', '2026-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -40.00, 'expense', 'Devoluciones', '2026-01-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -621.66, 'expense', 'Devoluciones', '2026-01-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -200.00, 'expense', 'Devoluciones', '2026-01-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -110.00, 'expense', 'Devoluciones', '2026-01-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -84.90, 'expense', 'Devoluciones', '2026-01-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -45.00, 'expense', 'Devoluciones', '2026-01-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -110.30, 'expense', 'Devoluciones', '2026-01-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -120.50, 'expense', 'Devoluciones', '2026-01-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -18.00, 'expense', 'Devoluciones', '2026-01-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -11.80, 'expense', 'Devoluciones', '2026-02-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1109.00, 'expense', 'Devoluciones', '2026-02-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -434.40, 'expense', 'Devoluciones', '2026-02-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -167.30, 'expense', 'Devoluciones', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Velasquez A Juana / Youtube Premium', -10.00, 'expense', 'Préstamos', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia - Nota de Credito Ferretria FERROMAS', -9.00, 'expense', 'Ajustes', '2026-02-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -170.00, 'expense', 'Devoluciones', '2026-02-05', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -344.00, 'expense', 'Devoluciones', '2026-02-06', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -542.90, 'expense', 'Devoluciones', '2026-02-07', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -559.50, 'expense', 'Devoluciones', '2026-02-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -318.00, 'expense', 'Devoluciones', '2026-02-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -30.50, 'expense', 'Devoluciones', '2026-02-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -29.50, 'expense', 'Devoluciones', '2026-02-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -18.14, 'expense', 'Devoluciones', '2026-02-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -3.50, 'expense', 'Devoluciones', '2026-02-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -13.50, 'expense', 'Devoluciones', '2026-02-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -52.02, 'expense', 'Devoluciones', '2026-02-17', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -979.80, 'expense', 'Devoluciones', '2026-02-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -40.00, 'expense', 'Devoluciones', '2026-02-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1.00, 'expense', 'Devoluciones', '2026-02-22', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -24.00, 'expense', 'Devoluciones', '2026-02-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -6.00, 'expense', 'Devoluciones', '2026-02-24', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -6.80, 'expense', 'Devoluciones', '2026-02-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -425.20, 'expense', 'Devoluciones', '2026-02-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -6.80, 'expense', 'Devoluciones', '2026-02-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1.80, 'expense', 'Devoluciones', '2026-03-01', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -714.00, 'expense', 'Devoluciones', '2026-03-02', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -11.90, 'expense', 'Devoluciones', '2026-03-03', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios - Retiro de Cta Ahorros M/N Interbank', -40.00, 'expense', 'Devoluciones', '2026-03-04', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -20.00, 'expense', 'Devoluciones', '2026-03-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios - Retiro de Cta Ahorros M/N Interbank', -50.00, 'expense', 'Devoluciones', '2026-03-09', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -11.00, 'expense', 'Devoluciones', '2026-03-10', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -21.00, 'expense', 'Devoluciones', '2026-03-11', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -27.00, 'expense', 'Devoluciones', '2026-03-12', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -212.27, 'expense', 'Devoluciones', '2026-03-13', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -73.50, 'expense', 'Devoluciones', '2026-03-14', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -14.55, 'expense', 'Devoluciones', '2026-03-15', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -110.61, 'expense', 'Devoluciones', '2026-03-16', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1049.00, 'expense', 'Devoluciones', '2026-03-18', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Local Chifa Lunney 2do Nivel  / Caballero Luis + A Cta Energia Electric', -20.00, 'expense', 'Servicios', '2026-03-19', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -8.00, 'expense', 'Devoluciones', '2026-03-20', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -25.86, 'expense', 'Devoluciones', '2026-03-23', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -1.00, 'expense', 'Devoluciones', '2026-03-25', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -49.13, 'expense', 'Devoluciones', '2026-03-26', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -20.04, 'expense', 'Devoluciones', '2026-03-27', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -14.80, 'expense', 'Devoluciones', '2026-03-28', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -11.00, 'expense', 'Devoluciones', '2026-03-29', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -419.20, 'expense', 'Devoluciones', '2026-03-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Google Geoz', -39.10, 'expense', 'Servicios', '2026-03-30', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios', -70.00, 'expense', 'Devoluciones', '2026-03-31', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5 - Negativo)', NOW(), NOW());