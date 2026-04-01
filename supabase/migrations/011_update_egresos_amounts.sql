-- SQL Script to UPDATE incorrect expense amounts
-- Generated: 2026-04-01 11:32:25
--
-- Source: Comparison between Excel (Egresos sheet) and Supabase transactions table
-- Total records to update: 1
-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
--
-- IMPORTANT: 
-- 1. Review all changes before executing
-- 2. Make sure you have a backup
-- 3. Test in development first if possible


-- Updates for 2023-09
--------------------------------------------------
-- Excel: S/ 14.00 vs Supabase: S/ 0.00 (Diferencia: S/ 14.00)
UPDATE public.transactions
SET 
  amount = 14.00,
  updated_at = NOW()
WHERE 
  id = 'd89a9012-c2fb-40ad-920f-23b4d4247f34';


-- ============================================
-- SUMMARY
-- ============================================
-- Total records updated: 1
-- Total amount correction: S/ 14.00
--
-- Updated IDs:
-- d89a9012-c2fb-40ad-920f-23b4d4247f34: 2023-09-01 - Pasajes
