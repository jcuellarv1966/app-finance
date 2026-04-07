-- SQL Script to normalize all historical expense categories
-- Target categories from RegistroIngresosEgresos_2026.xls (Resumen A5:A41)

-- 1. Pasajes / Transporte
UPDATE public.transactions
SET category = 'Pasajes'
WHERE type = 'expense' 
AND (category ILIKE 'Pasaje%' OR category ILIKE 'Transporte%')
AND category != 'Transportes Interprovinciales';

-- 2. Viaticos / Comida
UPDATE public.transactions
SET category = 'Viaticos'
WHERE type = 'expense' 
AND (category ILIKE 'Viatico%' OR category ILIKE 'Comida%' OR category ILIKE 'Alimentacion%' OR category ILIKE 'Alimentación%');

-- 3. Articulos Personales / Compras / Varios
UPDATE public.transactions
SET category = 'Articulos Personales'
WHERE type = 'expense' 
AND (category ILIKE 'Articulo%Personal%' OR category ILIKE 'Compra%' OR category ILIKE 'Varios%')
AND category NOT IN ('Articulos Personales para Terceros', 'Compra de 01 Balon de Gas', 'Compra de US$');

-- 4. Gastos Medicos / Salud
UPDATE public.transactions
SET category = 'Gastos Medicos'
WHERE type = 'expense' 
AND (category ILIKE 'Gasto%Medico%' OR category ILIKE 'Salud%' OR category ILIKE 'Farmacia%' OR category ILIKE 'Medicina%');

-- 5. Esparcimiento / Ocio
UPDATE public.transactions
SET category = 'Esparcimiento'
WHERE type = 'expense' 
AND (category ILIKE 'Esparcimiento%' OR category ILIKE 'Ocio%' OR category ILIKE 'Diversion%' OR category ILIKE 'Diversión%');

-- 6. Pago de Servicios Publicos / Servicios
UPDATE public.transactions
SET category = 'Pago de Servicios Publicos'
WHERE type = 'expense' 
AND (category ILIKE 'Servicio%' OR category ILIKE 'Luz%' OR category ILIKE 'Agua%')
AND category NOT IN ('Servicios de Lavanderia', 'Llamadas Telefonicas');

-- 7. Alquileres de Inmuebles
UPDATE public.transactions
SET category = 'Alquileres de Inmuebles'
WHERE type = 'expense' 
AND (category ILIKE 'Alquiler%');

-- 8. Materiales Educativos / Estudios
UPDATE public.transactions
SET category = 'Materiales Educativos'
WHERE type = 'expense' 
AND (category ILIKE 'Material%Educativo%' OR category ILIKE 'Estudio%' OR category ILIKE 'Educacion%' OR category ILIKE 'Educación%');

-- 9. Otros específicos que ya coinciden pero por si acaso hay variaciones
UPDATE public.transactions SET category = 'Llamadas Telefonicas' WHERE type = 'expense' AND category ILIKE 'Telefono%';
UPDATE public.transactions SET category = 'Materiales de Limpieza' WHERE type = 'expense' AND category ILIKE 'Limpieza%';
UPDATE public.transactions SET category = 'Servicios de Lavanderia' WHERE type = 'expense' AND category ILIKE 'Lavanderia%';
UPDATE public.transactions SET category = 'Materiales de Oficina' WHERE type = 'expense' AND category ILIKE 'Oficina%';

-- Verify current unique categories to see if more mapping is needed
-- SELECT category, count(*) FROM public.transactions WHERE type = 'expense' GROUP BY category;
