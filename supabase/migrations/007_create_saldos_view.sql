-- SQL Script to create Saldos (Balances) view
-- Generated: 2026-04-01
--
-- This view calculates daily balances based on income and expense transactions
-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
--
-- Usage:
-- 1. Go to Supabase SQL Editor
-- 2. Copy and paste this script
-- 3. Execute to create the view

-- ============================================
-- Create Saldos View
-- ============================================
-- This view shows daily balances calculated from transactions

CREATE OR REPLACE VIEW public.saldos_view AS
WITH daily_transactions AS (
  -- Aggregate income and expenses by date
  SELECT 
    date,
    SUM(CASE WHEN type = 'income' THEN amount ELSE 0 END) as total_ingresos,
    SUM(CASE WHEN type = 'expense' THEN amount ELSE 0 END) as total_egresos
  FROM public.transactions
  WHERE type IN ('income', 'expense')
  GROUP BY date
),
daily_balances AS (
  -- Calculate daily balance and running total
  SELECT 
    date,
    total_ingresos,
    total_egresos,
    (total_ingresos - total_egresos) as saldo_diario,
    SUM(total_ingresos - total_egresos) OVER (
      ORDER BY date 
      ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) as saldo_acumulado
  FROM daily_transactions
)
SELECT 
  date as fecha,
  COALESCE(total_ingresos, 0) as ingresos,
  COALESCE(total_egresos, 0) as egresos,
  COALESCE(saldo_diario, 0) as saldo_diario,
  COALESCE(saldo_acumulado, 0) as saldo_acumulado
FROM daily_balances
ORDER BY date;

-- ============================================
-- Create index for better performance
-- ============================================

CREATE INDEX IF NOT EXISTS transactions_date_type_idx 
ON public.transactions(date, type);

-- ============================================
-- Alternative: Create materialized view for better performance
-- ============================================
-- Uncomment if you want to use a materialized view instead
-- (requires manual refresh after data changes)

-- CREATE MATERIALIZED VIEW IF NOT EXISTS public.saldos_materialized AS
-- WITH daily_transactions AS (
--   SELECT 
--     date,
--     SUM(CASE WHEN type = 'income' THEN amount ELSE 0 END) as total_ingresos,
--     SUM(CASE WHEN type = 'expense' THEN amount ELSE 0 END) as total_egresos
--   FROM public.transactions
--   WHERE type IN ('income', 'expense')
--   GROUP BY date
-- ),
-- daily_balances AS (
--   SELECT 
--     date,
--     total_ingresos,
--     total_egresos,
--     (total_ingresos - total_egresos) as saldo_diario,
--     SUM(total_ingresos - total_egresos) OVER (
--       ORDER BY date 
--       ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
--     ) as saldo_acumulado
--   FROM daily_transactions
-- )
-- SELECT 
--   date as fecha,
--   COALESCE(total_ingresos, 0) as ingresos,
--   COALESCE(total_egresos, 0) as egresos,
--   COALESCE(saldo_diario, 0) as saldo_diario,
--   COALESCE(saldo_acumulado, 0) as saldo_acumulado
-- FROM daily_balances
-- ORDER BY date;

-- Create unique index for materialized view refresh
-- CREATE UNIQUE INDEX IF NOT EXISTS saldos_materialized_fecha_idx 
-- ON public.saldos_materialized(fecha);

-- Function to refresh materialized view
-- CREATE OR REPLACE FUNCTION public.refresh_saldos_view()
-- RETURNS void AS $$
-- BEGIN
--   REFRESH MATERIALIZED VIEW public.saldos_materialized;
-- END;
-- $$ LANGUAGE plpgsql;

-- ============================================
-- Query examples
-- ============================================

-- Get all balances
-- SELECT * FROM public.saldos_view;

-- Get balances for current month
-- SELECT * FROM public.saldos_view 
-- WHERE fecha >= date_trunc('month', CURRENT_DATE);

-- Get latest balance
-- SELECT * FROM public.saldos_view 
-- ORDER BY fecha DESC 
-- LIMIT 1;

-- Get summary
-- SELECT 
--   COUNT(*) as total_dias,
--   SUM(ingresos) as total_ingresos,
--   SUM(egresos) as total_egresos,
--   MAX(saldo_acumulado) as saldo_final
-- FROM public.saldos_view;
