-- SQL Script to normalize all historical income categories
-- Target categories from RegistroIngresosEgresos_2026.xls (Consolidado A4:A9)
-- 1. Ingresos por Remuneraciones / Intereses Devengados
-- 2. Alquileres de Locales
-- 3. TEC DATA - Ingresos x Matriculas y Pensiones
-- 4. Prestamos de Terceros
-- 5. Aportes de Terceros

-- 1. Normalize Remuneraciones / Sueldos
UPDATE public.transactions
SET category = 'Ingresos por Remuneraciones / Intereses Devengados'
WHERE type = 'income' 
AND (
    category ILIKE 'Sueldo%' OR 
    category ILIKE 'Remunera%' OR 
    category ILIKE 'Salario%' OR 
    category ILIKE 'Interese%' OR
    category = 'Remuneraciones' OR
    category = 'Sueldo'
);

-- 2. Normalize Alquileres
UPDATE public.transactions
SET category = 'Alquileres de Locales'
WHERE type = 'income' 
AND (
    category ILIKE 'Alquiler%' OR 
    category ILIKE 'Renta%' OR
    category = 'Local'
);

-- 3. Normalize TEC DATA
UPDATE public.transactions
SET category = 'TEC DATA - Ingresos x Matriculas y Pensiones'
WHERE type = 'income' 
AND (
    category ILIKE 'TEC DATA%' OR 
    category ILIKE 'Matricula%' OR 
    category ILIKE 'Pension%'
);

-- 4. Normalize Préstamos
UPDATE public.transactions
SET category = 'Prestamos de Terceros'
WHERE type = 'income' 
AND (
    category ILIKE 'Prestam%' OR
    category = 'Crédito' OR
    category = 'Credito'
);

-- 5. Normalize Aportes
UPDATE public.transactions
SET category = 'Aportes de Terceros'
WHERE type = 'income' 
AND (
    category ILIKE 'Aporte%' OR 
    category ILIKE 'Donacion%' OR
    category ILIKE 'Donación%'
);

-- Verify after update (can be run separately)
-- SELECT category, count(*) FROM public.transactions WHERE type = 'income' GROUP BY category;
