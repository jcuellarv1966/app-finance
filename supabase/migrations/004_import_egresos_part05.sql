-- SQL Script para agregar transacciones de egresos (Lote 5/6)
-- Generado: 2026-03-31
--
-- IMPORTANTE: Reemplaza 'ad25f1b8-2247-45b4-9b12-e6991fb71899' con tu UUID real
--
-- Transacciones: 2001 - 2500
-- Total en este lote: 500

-- Transacciones de tipo 'expense' (gastos)
--------------------------------------------------

-- 2001. Habilitacion de Infraestructura - Compra 01 Piloto Truper / Instalaciones Electricas 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Piloto Truper / Instalaciones Electricas 2do Nivel', 9.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-12', 'Compra 01 Piloto Truper / Instalaciones Electricas 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Piloto Truper / Instalaciones Electricas 2do Nivel' AND date = '2025-09-12'
);

-- 2002. Habilitacion de Infraestructura - Movilidad para Transporte 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Movilidad para Transporte 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-12', 'Movilidad para Transporte 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Movilidad para Transporte 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal' AND date = '2025-09-12'
);

-- 2003. Habilitacion de Infraestructura - Pago de Mano de Obra / Viaticos - Materiales Colocacion de Ceramicos Fachada Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Viaticos - Materiales Colocacion de Ceramicos Fachada Azotea', 12.2, 'expense', 'Habilitacion de Infraestructura', '2025-09-12', 'Pago de Mano de Obra / Viaticos - Materiales Colocacion de Ceramicos Fachada Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra / Viaticos - Materiales Colocacion de Ceramicos Fachada Azotea' AND date = '2025-09-12'
);

-- 2004. Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As', 9.5, 'expense', 'Viaticos', '2025-09-13', 'Compra de Pan 05 Unds + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As' AND date = '2025-09-13'
);

-- 2005. Materiales de Limpieza - Compra de 01 Kg Periodicos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 01 Kg Periodicos', 4.0, 'expense', 'Materiales de Limpieza', '2025-09-13', 'Compra de 01 Kg Periodicos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 01 Kg Periodicos' AND date = '2025-09-13'
);

-- 2006. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 130.0, 'expense', 'Depositos Bancarios', '2025-09-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-09-13'
);

-- 2007. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 300.0, 'expense', 'Depositos Bancarios', '2025-09-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-09-13'
);

-- 2008. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 600.0, 'expense', 'Depositos Bancarios', '2025-09-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-09-13'
);

-- 2009. Habilitacion de Infraestructura - Compra 02 Pares de Guantes Antielectricos / Colocacion Ceramicos para Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Pares de Guantes Antielectricos / Colocacion Ceramicos para Fachada Principal', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Compra 02 Pares de Guantes Antielectricos / Colocacion Ceramicos para Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Pares de Guantes Antielectricos / Colocacion Ceramicos para Fachada Principal' AND date = '2025-09-13'
);

-- 2010. Habilitacion de Infraestructura - Compra 01 Lija 80 para Paredes / Pinturas 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Lija 80 para Paredes / Pinturas 2do Nivel', 2.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Compra 01 Lija 80 para Paredes / Pinturas 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Lija 80 para Paredes / Pinturas 2do Nivel' AND date = '2025-09-13'
);

-- 2011. Habilitacion de Infraestructura - Compra 01 Bolsa Pegamento Extrafuerte 25 Kg / Colocacion Ceramicos para Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Bolsa Pegamento Extrafuerte 25 Kg / Colocacion Ceramicos para Fachada Principal', 25.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Compra 01 Bolsa Pegamento Extrafuerte 25 Kg / Colocacion Ceramicos para Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Bolsa Pegamento Extrafuerte 25 Kg / Colocacion Ceramicos para Fachada Principal' AND date = '2025-09-13'
);

-- 2012. Habilitacion de Infraestructura - Compra 02 mts de Plastico / Colocacion Ceramicos para Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 mts de Plastico / Colocacion Ceramicos para Fachada Principal', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Compra 02 mts de Plastico / Colocacion Ceramicos para Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 mts de Plastico / Colocacion Ceramicos para Fachada Principal' AND date = '2025-09-13'
);

-- 2013. Habilitacion de Infraestructura - Compra 02 mts de Plastico / Colocacion Ceramicos para Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 mts de Plastico / Colocacion Ceramicos para Fachada Principal', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Compra 02 mts de Plastico / Colocacion Ceramicos para Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 mts de Plastico / Colocacion Ceramicos para Fachada Principal' AND date = '2025-09-13'
);

-- 2014. Habilitacion de Infraestructura - Compra 13 mts de Soga  / Colocacion Ceramicos para Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 13 mts de Soga  / Colocacion Ceramicos para Fachada Principal', 32.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Compra 13 mts de Soga  / Colocacion Ceramicos para Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 13 mts de Soga  / Colocacion Ceramicos para Fachada Principal' AND date = '2025-09-13'
);

-- 2015. Habilitacion de Infraestructura - Compra 01 Cinta de Embalaje / Colocacion Ceramicos para Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cinta de Embalaje / Colocacion Ceramicos para Fachada Principal', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Compra 01 Cinta de Embalaje / Colocacion Ceramicos para Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cinta de Embalaje / Colocacion Ceramicos para Fachada Principal' AND date = '2025-09-13'
);

-- 2016. Habilitacion de Infraestructura - Compra 01 Lija 40 para Fe / Materiales Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Lija 40 para Fe / Materiales Colocacion Ceramicos Fachada Principal', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Compra 01 Lija 40 para Fe / Materiales Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Lija 40 para Fe / Materiales Colocacion Ceramicos Fachada Principal' AND date = '2025-09-13'
);

-- 2017. Habilitacion de Infraestructura - Compra 03 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso Azotea', 45.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Compra 03 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso Azotea' AND date = '2025-09-13'
);

-- 2018. Habilitacion de Infraestructura - Movilidad para Transporte 03 Cuerpos de Andamios + 03 Bandejas Extras
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Movilidad para Transporte 03 Cuerpos de Andamios + 03 Bandejas Extras', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Movilidad para Transporte 03 Cuerpos de Andamios + 03 Bandejas Extras'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Movilidad para Transporte 03 Cuerpos de Andamios + 03 Bandejas Extras' AND date = '2025-09-13'
);

-- 2019. Habilitacion de Infraestructura - Pago de Mano de Obra Pintura de Murestes Azotea + Escaleras Metalicas 2do y 3er Niveles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Pintura de Murestes Azotea + Escaleras Metalicas 2do y 3er Niveles', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Pago de Mano de Obra Pintura de Murestes Azotea + Escaleras Metalicas 2do y 3er Niveles'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Pintura de Murestes Azotea + Escaleras Metalicas 2do y 3er Niveles' AND date = '2025-09-13'
);

-- 2020. Habilitacion de Infraestructura - Pago de Mano de Obra Pintura de Murestes Azotea + Escaleras Metalicas 2do y 3er Niveles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Pintura de Murestes Azotea + Escaleras Metalicas 2do y 3er Niveles', 280.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Pago de Mano de Obra Pintura de Murestes Azotea + Escaleras Metalicas 2do y 3er Niveles'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Pintura de Murestes Azotea + Escaleras Metalicas 2do y 3er Niveles' AND date = '2025-09-13'
);

-- 2021. Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal' AND date = '2025-09-13'
);

-- 2022. Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal', 300.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-13', 'Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal' AND date = '2025-09-13'
);

-- 2023. Prestamos a Terceros - Ginocchio M Karla / Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karla / Pasajes', 3.0, 'expense', 'Prestamos a Terceros', '2025-09-13', 'Ginocchio M Karla / Pasajes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karla / Pasajes' AND date = '2025-09-13'
);

-- 2024. Viaticos - Compra de Pan 04 Unds + 01 Queque
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 01 Queque', 11.0, 'expense', 'Viaticos', '2025-09-14', 'Compra de Pan 04 Unds + 01 Queque'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 01 Queque' AND date = '2025-09-14'
);

-- 2025. Mascotas - Compra 01 Tarro de Leche Bonle
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra 01 Tarro de Leche Bonle', 2.5, 'expense', 'Mascotas', '2025-09-14', 'Compra 01 Tarro de Leche Bonle'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra 01 Tarro de Leche Bonle' AND date = '2025-09-14'
);

-- 2026. Habilitacion de Infraestructura - Compra 01 Cinta Masking Tape / Materiales Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cinta Masking Tape / Materiales Colocacion Ceramicos Fachada Principal', 2.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-15', 'Compra 01 Cinta Masking Tape / Materiales Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cinta Masking Tape / Materiales Colocacion Ceramicos Fachada Principal' AND date = '2025-09-15'
);

-- 2027. Materiales de Oficina - Compra 01 Plumon Indeleble M
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - Compra 01 Plumon Indeleble M', 2.7, 'expense', 'Materiales de Oficina', '2025-09-16', 'Compra 01 Plumon Indeleble M'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Oficina - Compra 01 Plumon Indeleble M' AND date = '2025-09-16'
);

-- 2028. Mascotas - Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos', 114.0, 'expense', 'Mascotas', '2025-09-16', 'Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos' AND date = '2025-09-16'
);

-- 2029. Habilitacion de Infraestructura - Compra 13 mts de Soga  / Colocacion Ceramicos para Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 13 mts de Soga  / Colocacion Ceramicos para Fachada Principal', 32.2, 'expense', 'Habilitacion de Infraestructura', '2025-09-16', 'Compra 13 mts de Soga  / Colocacion Ceramicos para Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 13 mts de Soga  / Colocacion Ceramicos para Fachada Principal' AND date = '2025-09-16'
);

-- 2030. Habilitacion de Infraestructura - Compra 01 Lts Chema Primer / Materiales Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Lts Chema Primer / Materiales Colocacion Ceramicos Fachada Principal', 25.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-16', 'Compra 01 Lts Chema Primer / Materiales Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Lts Chema Primer / Materiales Colocacion Ceramicos Fachada Principal' AND date = '2025-09-16'
);

-- 2031. Habilitacion de Infraestructura - Movilidad para Transporte 02 Cuerpos de Andamios + 02 Bandejas Extras
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Movilidad para Transporte 02 Cuerpos de Andamios + 02 Bandejas Extras', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-16', 'Movilidad para Transporte 02 Cuerpos de Andamios + 02 Bandejas Extras'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Movilidad para Transporte 02 Cuerpos de Andamios + 02 Bandejas Extras' AND date = '2025-09-16'
);

-- 2032. Viaticos - Compra de Pan 04 Unds + 03 Sachets Mayonesa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 03 Sachets Mayonesa', 2.0, 'expense', 'Viaticos', '2025-09-17', 'Compra de Pan 04 Unds + 03 Sachets Mayonesa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 03 Sachets Mayonesa' AND date = '2025-09-17'
);

-- 2033. Habilitacion de Infraestructura - Compra 01 Cinta Masking Tape / Materiales Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cinta Masking Tape / Materiales Colocacion Ceramicos Fachada Principal', 2.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-17', 'Compra 01 Cinta Masking Tape / Materiales Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cinta Masking Tape / Materiales Colocacion Ceramicos Fachada Principal' AND date = '2025-09-17'
);

-- 2034. Habilitacion de Infraestructura - Compra 01 Cinta Masking Tape / Materiales Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cinta Masking Tape / Materiales Colocacion Ceramicos Fachada Principal', 4.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-17', 'Compra 01 Cinta Masking Tape / Materiales Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cinta Masking Tape / Materiales Colocacion Ceramicos Fachada Principal' AND date = '2025-09-17'
);

-- 2035. Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 830.00.= Pendiente S/. 670.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 830.00.= Pendiente S/. 670.00.=', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-17', 'Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 830.00.= Pendiente S/. 670.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 830.00.= Pendiente S/. 670.00.=' AND date = '2025-09-17'
);

-- 2036. Viaticos - Compra de Pan 04 Unds + 01 Kg Azucar + 01 Emoliente + 04 Unds Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 01 Kg Azucar + 01 Emoliente + 04 Unds Pan', 7.3, 'expense', 'Viaticos', '2025-09-18', 'Compra de Pan 04 Unds + 01 Kg Azucar + 01 Emoliente + 04 Unds Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 01 Kg Azucar + 01 Emoliente + 04 Unds Pan' AND date = '2025-09-18'
);

-- 2037. Gastos Medicos - Compra 01 Buscapina + 02 Sales de Andrews
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra 01 Buscapina + 02 Sales de Andrews', 3.0, 'expense', 'Gastos Medicos', '2025-09-18', 'Compra 01 Buscapina + 02 Sales de Andrews'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra 01 Buscapina + 02 Sales de Andrews' AND date = '2025-09-18'
);

-- 2038. Gastos Medicos - Compra 01 Pastilla para Dolor Estomago
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra 01 Pastilla para Dolor Estomago', 1.5, 'expense', 'Gastos Medicos', '2025-09-18', 'Compra 01 Pastilla para Dolor Estomago'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra 01 Pastilla para Dolor Estomago' AND date = '2025-09-18'
);

-- 2039. Habilitacion de Infraestructura - Movilidad para Retiro 03 Cuerpos de Andamios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Movilidad para Retiro 03 Cuerpos de Andamios', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-18', 'Movilidad para Retiro 03 Cuerpos de Andamios'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Movilidad para Retiro 03 Cuerpos de Andamios' AND date = '2025-09-18'
);

-- 2040. Pasajes - Transporte de 01 Refrigerador + 01 TV LED
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Transporte de 01 Refrigerador + 01 TV LED', 15.0, 'expense', 'Pasajes', '2025-09-19', 'Transporte de 01 Refrigerador + 01 TV LED'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Transporte de 01 Refrigerador + 01 TV LED' AND date = '2025-09-19'
);

-- 2041. Viaticos - Compras en Mcdo Bs As + 01 Aeropuerto + Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Mcdo Bs As + 01 Aeropuerto + Pan 04 Unds', 16.8, 'expense', 'Viaticos', '2025-09-19', 'Compras en Mcdo Bs As + 01 Aeropuerto + Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Mcdo Bs As + 01 Aeropuerto + Pan 04 Unds' AND date = '2025-09-19'
);

-- 2042. Esparcimiento - 03 Aeropuertos + 01 Bebida 1,50 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - 03 Aeropuertos + 01 Bebida 1,50 Lts', 43.0, 'expense', 'Esparcimiento', '2025-09-19', '03 Aeropuertos + 01 Bebida 1,50 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - 03 Aeropuertos + 01 Bebida 1,50 Lts' AND date = '2025-09-19'
);

-- 2043. Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 850.00.= Pendiente S/. 650.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 850.00.= Pendiente S/. 650.00.=', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-19', 'Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 850.00.= Pendiente S/. 650.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 850.00.= Pendiente S/. 650.00.=' AND date = '2025-09-19'
);

-- 2044. Habilitacion de Infraestructura - Movilidad para Retiro 02 Cuerpos de Andamios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Movilidad para Retiro 02 Cuerpos de Andamios', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-19', 'Movilidad para Retiro 02 Cuerpos de Andamios'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Movilidad para Retiro 02 Cuerpos de Andamios' AND date = '2025-09-19'
);

-- 2045. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 650.0, 'expense', 'Depositos Bancarios', '2025-09-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-09-20'
);

-- 2046. Habilitacion de Infraestructura - Compra 05 Perfiles de Aluminio 01 Mt / Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 05 Perfiles de Aluminio 01 Mt / Colocacion Ceramicos Fachada Principal', 57.6, 'expense', 'Habilitacion de Infraestructura', '2025-09-20', 'Compra 05 Perfiles de Aluminio 01 Mt / Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 05 Perfiles de Aluminio 01 Mt / Colocacion Ceramicos Fachada Principal' AND date = '2025-09-20'
);

-- 2047. Habilitacion de Infraestructura - Compra 05 Kg Fragua Blanca / Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 05 Kg Fragua Blanca / Colocacion Ceramicos Fachada Principal', 35.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-20', 'Compra 05 Kg Fragua Blanca / Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 05 Kg Fragua Blanca / Colocacion Ceramicos Fachada Principal' AND date = '2025-09-20'
);

-- 2048. Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / Pago Saldo Pendiente -Borde Fachada S/. 500.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / Pago Saldo Pendiente -Borde Fachada S/. 500.00.=', 650.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-20', 'Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / Pago Saldo Pendiente -Borde Fachada S/. 500.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / Pago Saldo Pendiente -Borde Fachada S/. 500.00.=' AND date = '2025-09-20'
);

-- 2049. Habilitacion de Infraestructura - Movilidad para Retiro 02 Cuerpos de Andamios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Movilidad para Retiro 02 Cuerpos de Andamios', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-20', 'Movilidad para Retiro 02 Cuerpos de Andamios'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Movilidad para Retiro 02 Cuerpos de Andamios' AND date = '2025-09-20'
);

-- 2050. Viaticos - Compra de Pan 04 Unds + 01 Porcion Budin
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 01 Porcion Budin', 3.0, 'expense', 'Viaticos', '2025-09-21', 'Compra de Pan 04 Unds + 01 Porcion Budin'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 01 Porcion Budin' AND date = '2025-09-21'
);

-- 2051. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.6, 'expense', 'Ajuste por Diferencia', '2025-09-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2025-09-21'
);

-- 2052. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 1420.0, 'expense', 'Depositos Bancarios', '2025-09-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-09-22'
);

-- 2053. Viaticos - Compra de Pan 04 Unds + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 01 Menu', 11.0, 'expense', 'Viaticos', '2025-09-23', 'Compra de Pan 04 Unds + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 01 Menu' AND date = '2025-09-23'
);

-- 2054. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 340.0, 'expense', 'Depositos Bancarios', '2025-09-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-09-23'
);

-- 2055. Materiales de Oficina - Compra de 01 Plumon Azul
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - Compra de 01 Plumon Azul', 1.0, 'expense', 'Materiales de Oficina', '2025-09-23', 'Compra de 01 Plumon Azul'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Oficina - Compra de 01 Plumon Azul' AND date = '2025-09-23'
);

-- 2056. Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2025', 3.5, 'expense', 'Pago de Servicios Publicos', '2025-09-23', 'Pago Consumo de Agua Potable Set 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2025' AND date = '2025-09-23'
);

-- 2057. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ago y Set 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ago y Set 2025', 76.9, 'expense', 'Pago de Servicios Publicos', '2025-09-23', 'Pago Consumo de Energia Electrica Ago y Set 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ago y Set 2025' AND date = '2025-09-23'
);

-- 2058. Habilitacion de Infraestructura - Compra 02 Perfiles de Aluminio 2.40 mts / Materiales Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Perfiles de Aluminio 2.40 mts / Materiales Colocacion Ceramicos Fachada Principal', 23.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-23', 'Compra 02 Perfiles de Aluminio 2.40 mts / Materiales Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Perfiles de Aluminio 2.40 mts / Materiales Colocacion Ceramicos Fachada Principal' AND date = '2025-09-23'
);

-- 2059. Habilitacion de Infraestructura - Compra 02 Curvas para Luz / Instalaciones Electricas Therma Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Curvas para Luz / Instalaciones Electricas Therma Baño Azotea', 1.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-23', 'Compra 02 Curvas para Luz / Instalaciones Electricas Therma Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Curvas para Luz / Instalaciones Electricas Therma Baño Azotea' AND date = '2025-09-23'
);

-- 2060. Habilitacion de Infraestructura - Compra 05 Grapas / Instalaciones Electricas Therma Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 05 Grapas / Instalaciones Electricas Therma Baño Azotea', 2.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-23', 'Compra 05 Grapas / Instalaciones Electricas Therma Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 05 Grapas / Instalaciones Electricas Therma Baño Azotea' AND date = '2025-09-23'
);

-- 2061. Habilitacion de Infraestructura - Compra 01 Tira de Borneras Electricas / Instalaciones Electricas Therma Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Tira de Borneras Electricas / Instalaciones Electricas Therma Baño Azotea', 4.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-23', 'Compra 01 Tira de Borneras Electricas / Instalaciones Electricas Therma Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Tira de Borneras Electricas / Instalaciones Electricas Therma Baño Azotea' AND date = '2025-09-23'
);

-- 2062. Habilitacion de Infraestructura - Compra Ceramicos Tiny 30 cm x 60 cm 1,44 m2 Fachada / Ceramicos para Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Ceramicos Tiny 30 cm x 60 cm 1,44 m2 Fachada / Ceramicos para Fachada Principal', 40.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-23', 'Compra Ceramicos Tiny 30 cm x 60 cm 1,44 m2 Fachada / Ceramicos para Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Ceramicos Tiny 30 cm x 60 cm 1,44 m2 Fachada / Ceramicos para Fachada Principal' AND date = '2025-09-23'
);

-- 2063. Habilitacion de Infraestructura - Compra 02 Perfiles de Aluminio 2.40 mts / Materiales Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Perfiles de Aluminio 2.40 mts / Materiales Colocacion Ceramicos Fachada Principal', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-23', 'Compra 02 Perfiles de Aluminio 2.40 mts / Materiales Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Perfiles de Aluminio 2.40 mts / Materiales Colocacion Ceramicos Fachada Principal' AND date = '2025-09-23'
);

-- 2064. Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 050.00.= Saldo Pendiente S/. 450.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 050.00.= Saldo Pendiente S/. 450.00.=', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-23', 'Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 050.00.= Saldo Pendiente S/. 450.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 050.00.= Saldo Pendiente S/. 450.00.=' AND date = '2025-09-23'
);

-- 2065. Habilitacion de Infraestructura - Pago por Alquiler de Andamios del 09 Set al 22 Set 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago por Alquiler de Andamios del 09 Set al 22 Set 2025', 740.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-23', 'Pago por Alquiler de Andamios del 09 Set al 22 Set 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago por Alquiler de Andamios del 09 Set al 22 Set 2025' AND date = '2025-09-23'
);

-- 2066. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 7.0, 'expense', 'Pasajes', '2025-09-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-09-24'
);

-- 2067. Viaticos - Compra de Pan 04 Unds + 0 Vaso de Maca + 03 Menus + 01 Jarra de Limonada + 03 Anticuchos + Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 0 Vaso de Maca + 03 Menus + 01 Jarra de Limonada + 03 Anticuchos + Compras en Supermercados Mass', 54.5, 'expense', 'Viaticos', '2025-09-24', 'Compra de Pan 04 Unds + 0 Vaso de Maca + 03 Menus + 01 Jarra de Limonada + 03 Anticuchos + Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 0 Vaso de Maca + 03 Menus + 01 Jarra de Limonada + 03 Anticuchos + Compras en Supermercados Mass' AND date = '2025-09-24'
);

-- 2068. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 38.0, 'expense', 'Depositos Bancarios', '2025-09-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-09-24'
);

-- 2069. Materiales de Limpieza - 02 Packs de PH + 08 Packs de Toallas de Papel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 02 Packs de PH + 08 Packs de Toallas de Papel', 35.2, 'expense', 'Materiales de Limpieza', '2025-09-24', '02 Packs de PH + 08 Packs de Toallas de Papel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 02 Packs de PH + 08 Packs de Toallas de Papel' AND date = '2025-09-24'
);

-- 2070. Materiales de Oficina - Compra de 01 Plumon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - Compra de 01 Plumon', 1.0, 'expense', 'Materiales de Oficina', '2025-09-24', 'Compra de 01 Plumon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Oficina - Compra de 01 Plumon' AND date = '2025-09-24'
);

-- 2071. Equipos, Perifericos y Accesorios - Comrpra de Case para HD SSD Crucial 02 Tb
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Comrpra de Case para HD SSD Crucial 02 Tb', 25.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-09-24', 'Comrpra de Case para HD SSD Crucial 02 Tb'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Comrpra de Case para HD SSD Crucial 02 Tb' AND date = '2025-09-24'
);

-- 2072. Equipos, Perifericos y Accesorios - Comrpra de Adaptador de puerto USB a USB tipo C
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Comrpra de Adaptador de puerto USB a USB tipo C', 7.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-09-24', 'Comrpra de Adaptador de puerto USB a USB tipo C'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Comrpra de Adaptador de puerto USB a USB tipo C' AND date = '2025-09-24'
);

-- 2073. Esparcimiento - Compra de 02 Vinos Borgoño Queirolo 750 ml + 02 Snacks
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra de 02 Vinos Borgoño Queirolo 750 ml + 02 Snacks', 41.5, 'expense', 'Esparcimiento', '2025-09-24', 'Compra de 02 Vinos Borgoño Queirolo 750 ml + 02 Snacks'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra de 02 Vinos Borgoño Queirolo 750 ml + 02 Snacks' AND date = '2025-09-24'
);

-- 2074. Esparcimiento - Compra de 02 Vinos Medio Diablo 750 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra de 02 Vinos Medio Diablo 750 ml', 28.5, 'expense', 'Esparcimiento', '2025-09-24', 'Compra de 02 Vinos Medio Diablo 750 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra de 02 Vinos Medio Diablo 750 ml' AND date = '2025-09-24'
);

-- 2075. Esparcimiento - Compra de 01 Bebida 1,50 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra de 01 Bebida 1,50 Lts', 7.5, 'expense', 'Esparcimiento', '2025-09-24', 'Compra de 01 Bebida 1,50 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra de 01 Bebida 1,50 Lts' AND date = '2025-09-24'
);

-- 2076. Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 100.00.= Saldo Pendiente S/. 400.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 100.00.= Saldo Pendiente S/. 400.00.=', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-24', 'Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 100.00.= Saldo Pendiente S/. 400.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / A Cta S/. 100.00.= Saldo Pendiente S/. 400.00.=' AND date = '2025-09-24'
);

-- 2077. Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / Lado Izquierdo - Pago de Saldo Pendte
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / Lado Izquierdo - Pago de Saldo Pendte', 400.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-24', 'Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / Lado Izquierdo - Pago de Saldo Pendte'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Colocacion de Ceramicos Fachada Principal / Lado Izquierdo - Pago de Saldo Pendte' AND date = '2025-09-24'
);

-- 2078. Habilitacion de Infraestructura - Pago por Alquiler de Andamios del 23 Set al 24 Set 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago por Alquiler de Andamios del 23 Set al 24 Set 2025', 80.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-24', 'Pago por Alquiler de Andamios del 23 Set al 24 Set 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago por Alquiler de Andamios del 23 Set al 24 Set 2025' AND date = '2025-09-24'
);

-- 2079. Habilitacion de Infraestructura - Movilidad para Retiro 04  Cuerpos de Andamios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Movilidad para Retiro 04  Cuerpos de Andamios', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-24', 'Movilidad para Retiro 04  Cuerpos de Andamios'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Movilidad para Retiro 04  Cuerpos de Andamios' AND date = '2025-09-24'
);

-- 2080. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2025-09-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-09-25'
);

-- 2081. Viaticos - Compra de Pan 04 Unds + 02 Vasos de Maca + 03 Sandwichs + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 02 Vasos de Maca + 03 Sandwichs + 01 Menu', 20.0, 'expense', 'Viaticos', '2025-09-25', 'Compra de Pan 04 Unds + 02 Vasos de Maca + 03 Sandwichs + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 02 Vasos de Maca + 03 Sandwichs + 01 Menu' AND date = '2025-09-25'
);

-- 2082. Equipos, Perifericos y Accesorios - Comrpra de 01 Cargador para Laptop Toshiba Intel Celernon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Comrpra de 01 Cargador para Laptop Toshiba Intel Celernon', 35.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-09-25', 'Comrpra de 01 Cargador para Laptop Toshiba Intel Celernon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Comrpra de 01 Cargador para Laptop Toshiba Intel Celernon' AND date = '2025-09-25'
);

-- 2083. Equipos, Perifericos y Accesorios - Comrpra de 02 Memorias RAM 04 Gb DDR3
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Comrpra de 02 Memorias RAM 04 Gb DDR3', 60.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-09-25', 'Comrpra de 02 Memorias RAM 04 Gb DDR3'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Comrpra de 02 Memorias RAM 04 Gb DDR3' AND date = '2025-09-25'
);

-- 2084. Equipos, Perifericos y Accesorios - Instalacion de Office 2010 en Laptop Toshiba Intel Celeron
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Instalacion de Office 2010 en Laptop Toshiba Intel Celeron', 5.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-09-25', 'Instalacion de Office 2010 en Laptop Toshiba Intel Celeron'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Instalacion de Office 2010 en Laptop Toshiba Intel Celeron' AND date = '2025-09-25'
);

-- 2085. Prestamos a Terceros - Ginocchio M Karla / Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karla / Viaticos', 20.0, 'expense', 'Prestamos a Terceros', '2025-09-25', 'Ginocchio M Karla / Viaticos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karla / Viaticos' AND date = '2025-09-25'
);

-- 2086. Viaticos - Compra de Pan 04 Unds + 01 Aeropuerto
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 01 Aeropuerto', 13.0, 'expense', 'Viaticos', '2025-09-26', 'Compra de Pan 04 Unds + 01 Aeropuerto'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 01 Aeropuerto' AND date = '2025-09-26'
);

-- 2087. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 180.0, 'expense', 'Depositos Bancarios', '2025-09-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-09-26'
);

-- 2088. Viaticos - Compra de Pan 08 Unds + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 08 Unds + 01 Menu', 12.0, 'expense', 'Viaticos', '2025-09-27', 'Compra de Pan 08 Unds + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 08 Unds + 01 Menu' AND date = '2025-09-27'
);

-- 2089. Viaticos - Compra de Pan 04 Unds + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + Compras en Mcdo Bs As', 24.0, 'expense', 'Viaticos', '2025-09-28', 'Compra de Pan 04 Unds + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + Compras en Mcdo Bs As' AND date = '2025-09-28'
);

-- 2090. Internet - Pago de Plan Win Set 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Win Set 2025', 69.0, 'expense', 'Internet', '2025-09-28', 'Pago de Plan Win Set 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Plan Win Set 2025' AND date = '2025-09-28'
);

-- 2091. Pasajes - Movilidad para traer Colchon y enseres
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Movilidad para traer Colchon y enseres', 20.0, 'expense', 'Pasajes', '2025-09-29', 'Movilidad para traer Colchon y enseres'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Movilidad para traer Colchon y enseres' AND date = '2025-09-29'
);

-- 2092. Viaticos - Compra de Pan 04 Unds + 03 Menus
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 03 Menus', 37.0, 'expense', 'Viaticos', '2025-09-29', 'Compra de Pan 04 Unds + 03 Menus'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 03 Menus' AND date = '2025-09-29'
);

-- 2093. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 514.0, 'expense', 'Depositos Bancarios', '2025-09-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-09-29'
);

-- 2094. Articulos Personales - Compra 01 Colchon 02 Plazas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra 01 Colchon 02 Plazas', 319.0, 'expense', 'Articulos Personales', '2025-09-29', 'Compra 01 Colchon 02 Plazas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra 01 Colchon 02 Plazas' AND date = '2025-09-29'
);

-- 2095. Articulos Personales - Compra 01 Juego Sabanas + 01 Almohada
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra 01 Juego Sabanas + 01 Almohada', 64.8, 'expense', 'Articulos Personales', '2025-09-29', 'Compra 01 Juego Sabanas + 01 Almohada'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra 01 Juego Sabanas + 01 Almohada' AND date = '2025-09-29'
);

-- 2096. Equipos, Perifericos y Accesorios - Compra 01 Smartphone Honor 8XC 256 Gb 5 G / Prestamo Personal a Ginocchio M Karla S/. 414.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Smartphone Honor 8XC 256 Gb 5 G / Prestamo Personal a Ginocchio M Karla S/. 414.00.=', 914.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-09-29', 'Compra 01 Smartphone Honor 8XC 256 Gb 5 G / Prestamo Personal a Ginocchio M Karla S/. 414.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Smartphone Honor 8XC 256 Gb 5 G / Prestamo Personal a Ginocchio M Karla S/. 414.00.=' AND date = '2025-09-29'
);

-- 2097. Esparcimiento - Compra 02 Vinos Borgoño Costa Blanca 750 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 02 Vinos Borgoño Costa Blanca 750 ml', 11.8, 'expense', 'Esparcimiento', '2025-09-29', 'Compra 02 Vinos Borgoño Costa Blanca 750 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 02 Vinos Borgoño Costa Blanca 750 ml' AND date = '2025-09-29'
);

-- 2098. Habilitacion de Infraestructura - Pago por Manufactura Puerta Contraplaca A Cta 250 Pendiente 300
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago por Manufactura Puerta Contraplaca A Cta 250 Pendiente 300', 250.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-29', 'Pago por Manufactura Puerta Contraplaca A Cta 250 Pendiente 300'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago por Manufactura Puerta Contraplaca A Cta 250 Pendiente 300' AND date = '2025-09-29'
);

-- 2099. Viaticos - 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Menu', 10.0, 'expense', 'Viaticos', '2025-09-30', '01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Menu' AND date = '2025-09-30'
);

-- 2100. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 200.0, 'expense', 'Depositos Bancarios', '2025-09-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-09-30'
);

-- 2101. Prestamos a Terceros - Ginocchio M Karla / Rentegro para Pedido Oriflame
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karla / Rentegro para Pedido Oriflame', 20.0, 'expense', 'Prestamos a Terceros', '2025-09-30', 'Ginocchio M Karla / Rentegro para Pedido Oriflame'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karla / Rentegro para Pedido Oriflame' AND date = '2025-09-30'
);

-- 2102. Habilitacion de Infraestructura - Pago por Manufactura Puerta Contraplaca A Cta 400 Pendiente 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago por Manufactura Puerta Contraplaca A Cta 400 Pendiente 150', 150.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-30', 'Pago por Manufactura Puerta Contraplaca A Cta 400 Pendiente 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago por Manufactura Puerta Contraplaca A Cta 400 Pendiente 150' AND date = '2025-09-30'
);

-- 2103. Viaticos - Compra de Pan 04 Unds + 01 Tarro Leche 390 gr + 01 Paquete 10 Unds Galletas GN
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 01 Tarro Leche 390 gr + 01 Paquete 10 Unds Galletas GN', 7.0, 'expense', 'Viaticos', '2025-10-01', 'Compra de Pan 04 Unds + 01 Tarro Leche 390 gr + 01 Paquete 10 Unds Galletas GN'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 01 Tarro Leche 390 gr + 01 Paquete 10 Unds Galletas GN' AND date = '2025-10-01'
);

-- 2104. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-10-03', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-10-03'
);

-- 2105. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.0, 'expense', 'Pasajes', '2025-10-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-10-04'
);

-- 2106. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-10-04', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-10-04'
);

-- 2107. Viaticos - Compra de Pan 08 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 08 Unds', 2.0, 'expense', 'Viaticos', '2025-10-05', 'Compra de Pan 08 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 08 Unds' AND date = '2025-10-05'
);

-- 2108. Viaticos - Compra de Pan 04 Unds + 01 Tarro Leche Bonle + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 01 Tarro Leche Bonle + Compras en Mcdo Bs As', 41.0, 'expense', 'Viaticos', '2025-10-06', 'Compra de Pan 04 Unds + 01 Tarro Leche Bonle + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 01 Tarro Leche Bonle + Compras en Mcdo Bs As' AND date = '2025-10-06'
);

-- 2109. Viaticos - Compra de Pan 05 Unds + 02 Cachangas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 02 Cachangas', 4.0, 'expense', 'Viaticos', '2025-10-07', 'Compra de Pan 05 Unds + 02 Cachangas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 02 Cachangas' AND date = '2025-10-07'
);

-- 2110. Materiales de Limpieza - 01 Jabon de Tocador
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Jabon de Tocador', 4.0, 'expense', 'Materiales de Limpieza', '2025-10-07', '01 Jabon de Tocador'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Jabon de Tocador' AND date = '2025-10-07'
);

-- 2111. Viaticos - Compra de Pan 05 Unds + 03 Sachets de Mayonesa + 01 Paquete x 06 Galletas Soda + 01 Tarro Leche Bonle
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 03 Sachets de Mayonesa + 01 Paquete x 06 Galletas Soda + 01 Tarro Leche Bonle', 8.0, 'expense', 'Viaticos', '2025-10-08', 'Compra de Pan 05 Unds + 03 Sachets de Mayonesa + 01 Paquete x 06 Galletas Soda + 01 Tarro Leche Bonle'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 03 Sachets de Mayonesa + 01 Paquete x 06 Galletas Soda + 01 Tarro Leche Bonle' AND date = '2025-10-08'
);

-- 2112. Devolucion de Prestamos - Pago de 1a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de 1a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")', 257.0, 'expense', 'Devolucion de Prestamos', '2025-10-08', 'Pago de 1a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago de 1a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")' AND date = '2025-10-08'
);

-- 2113. Pago de Servicios Publicos - Pago Consumo de Agua Potable Oct 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Oct 2025', 14.6, 'expense', 'Pago de Servicios Publicos', '2025-10-08', 'Pago Consumo de Agua Potable Oct 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Oct 2025' AND date = '2025-10-08'
);

-- 2114. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set y Oct 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set y Oct 2025', 81.8, 'expense', 'Pago de Servicios Publicos', '2025-10-08', 'Pago Consumo de Energia Electrica Set y Oct 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set y Oct 2025' AND date = '2025-10-08'
);

-- 2115. Viaticos - Compra de Pan 10 Unds + 01 Kg Azucar + Compras en Supermercado Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Unds + 01 Kg Azucar + Compras en Supermercado Mass', 22.2, 'expense', 'Viaticos', '2025-10-09', 'Compra de Pan 10 Unds + 01 Kg Azucar + Compras en Supermercado Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 10 Unds + 01 Kg Azucar + Compras en Supermercado Mass' AND date = '2025-10-09'
);

-- 2116. Viaticos - Compra de Pan 05 Unds + 01 Kg Pollo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Kg Pollo', 11.2, 'expense', 'Viaticos', '2025-10-10', 'Compra de Pan 05 Unds + 01 Kg Pollo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Kg Pollo' AND date = '2025-10-10'
);

-- 2117. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 500.0, 'expense', 'Depositos Bancarios', '2025-10-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-10-10'
);

-- 2118. Materiales de Limpieza - Compra 01 Escoba + 01 Mopa + 01 Lejia 02 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra 01 Escoba + 01 Mopa + 01 Lejia 02 Lts', 20.5, 'expense', 'Materiales de Limpieza', '2025-10-10', 'Compra 01 Escoba + 01 Mopa + 01 Lejia 02 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra 01 Escoba + 01 Mopa + 01 Lejia 02 Lts' AND date = '2025-10-10'
);

-- 2119. Articulos Personales - Compra 01 Cubrecama
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra 01 Cubrecama', 65.0, 'expense', 'Articulos Personales', '2025-10-10', 'Compra 01 Cubrecama'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra 01 Cubrecama' AND date = '2025-10-10'
);

-- 2120. Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As', 17.8, 'expense', 'Viaticos', '2025-10-11', 'Compra de Pan 05 Unds + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As' AND date = '2025-10-11'
);

-- 2121. Habilitacion de Infraestructura - Compra 01 Rodillo 04" / Materiales Pinturas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Rodillo 04" / Materiales Pinturas 3er Nivel', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-10-11', 'Compra 01 Rodillo 04" / Materiales Pinturas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Rodillo 04" / Materiales Pinturas 3er Nivel' AND date = '2025-10-11'
);

-- 2122. Habilitacion de Infraestructura - Compra 01 Brocha 02" / Materiales Pinturas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Brocha 02" / Materiales Pinturas 3er Nivel', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-10-11', 'Compra 01 Brocha 02" / Materiales Pinturas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Brocha 02" / Materiales Pinturas 3er Nivel' AND date = '2025-10-11'
);

-- 2123. Viaticos - Compra de Pan 04 Unds + 01 Snack
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 01 Snack', 6.9, 'expense', 'Viaticos', '2025-10-12', 'Compra de Pan 04 Unds + 01 Snack'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 01 Snack' AND date = '2025-10-12'
);

-- 2124. Prestamos a Terceros - Ginocchio M Karla / Ramo de Flores
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karla / Ramo de Flores', 15.0, 'expense', 'Prestamos a Terceros', '2025-10-12', 'Ginocchio M Karla / Ramo de Flores'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karla / Ramo de Flores' AND date = '2025-10-12'
);

-- 2125. Viaticos - 01 Ceviche de Anchoveta
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Ceviche de Anchoveta', 10.0, 'expense', 'Viaticos', '2025-10-13', '01 Ceviche de Anchoveta'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Ceviche de Anchoveta' AND date = '2025-10-13'
);

-- 2126. Devolucion de Prestamos - Ramo de Flores / Ginocchio M Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Ramo de Flores / Ginocchio M Karla', 12.0, 'expense', 'Devolucion de Prestamos', '2025-10-13', 'Ramo de Flores / Ginocchio M Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Ramo de Flores / Ginocchio M Karla' AND date = '2025-10-13'
);

-- 2127. Habilitacion de Infraestructura - Compra 01 Caja Rectangular / Materiales Electricos 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Caja Rectangular / Materiales Electricos 3er Nivel', 1.5, 'expense', 'Habilitacion de Infraestructura', '2025-10-13', 'Compra 01 Caja Rectangular / Materiales Electricos 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Caja Rectangular / Materiales Electricos 3er Nivel' AND date = '2025-10-13'
);

-- 2128. Habilitacion de Infraestructura - Compra 01 Tapa Ciega / Materiales Electricos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Tapa Ciega / Materiales Electricos 2do Nivel', 1.0, 'expense', 'Habilitacion de Infraestructura', '2025-10-13', 'Compra 01 Tapa Ciega / Materiales Electricos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Tapa Ciega / Materiales Electricos 2do Nivel' AND date = '2025-10-13'
);

-- 2129. Habilitacion de Infraestructura - Pago Mano de Obra Colocación de 01 Espejo / Vidrios 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Colocación de 01 Espejo / Vidrios 3er Nivel', 60.0, 'expense', 'Habilitacion de Infraestructura', '2025-10-13', 'Pago Mano de Obra Colocación de 01 Espejo / Vidrios 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Colocación de 01 Espejo / Vidrios 3er Nivel' AND date = '2025-10-13'
);

-- 2130. Habilitacion de Infraestructura - Compra 02 Tornillos / Materiales Electricos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Tornillos / Materiales Electricos 2do Nivel', 0.5, 'expense', 'Habilitacion de Infraestructura', '2025-10-13', 'Compra 02 Tornillos / Materiales Electricos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Tornillos / Materiales Electricos 2do Nivel' AND date = '2025-10-13'
);

-- 2131. Habilitacion de Infraestructura - Pago Mano de Obra Instalaciones Electricas 2do y 3er Niveles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Instalaciones Electricas 2do y 3er Niveles', 60.0, 'expense', 'Habilitacion de Infraestructura', '2025-10-13', 'Pago Mano de Obra Instalaciones Electricas 2do y 3er Niveles'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Instalaciones Electricas 2do y 3er Niveles' AND date = '2025-10-13'
);

-- 2132. Devolucion de Prestamos - Ginocchio Mutto Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Ginocchio Mutto Karla', 3.0, 'expense', 'Devolucion de Prestamos', '2025-10-13', 'Ginocchio Mutto Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Ginocchio Mutto Karla' AND date = '2025-10-13'
);

-- 2133. Viaticos - Compra de Pan 05 Unds + Huevos 30 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Huevos 30 Unds', 13.0, 'expense', 'Viaticos', '2025-10-14', 'Compra de Pan 05 Unds + Huevos 30 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Huevos 30 Unds' AND date = '2025-10-14'
);

-- 2134. Habilitacion de Infraestructura - Compra 01 Brocha 1" / Materiales Pinturas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Brocha 1" / Materiales Pinturas 3er Nivel', 8.0, 'expense', 'Habilitacion de Infraestructura', '2025-10-14', 'Compra 01 Brocha 1" / Materiales Pinturas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Brocha 1" / Materiales Pinturas 3er Nivel' AND date = '2025-10-14'
);

-- 2135. Viaticos - Compra de Pan 10 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Unds', 2.0, 'expense', 'Viaticos', '2025-10-15', 'Compra de Pan 10 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 10 Unds' AND date = '2025-10-15'
);

-- 2136. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-10-16', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-10-16'
);

-- 2137. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-10-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-10-17'
);

-- 2138. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 5.8999999999999995, 'expense', 'Materiales de Limpieza', '2025-10-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2025-10-17'
);

-- 2139. Esparcimiento
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento', 14.3, 'expense', 'Esparcimiento', '2025-10-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento' AND date = '2025-10-17'
);

-- 2140. Habilitacion de Infraestructura - Compra 01 Chapa de 02 Golpes / Materiales Carpinteria 4to. Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Chapa de 02 Golpes / Materiales Carpinteria 4to. Nivel', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-10-17', 'Compra 01 Chapa de 02 Golpes / Materiales Carpinteria 4to. Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Chapa de 02 Golpes / Materiales Carpinteria 4to. Nivel' AND date = '2025-10-17'
);

-- 2141. Habilitacion de Infraestructura - Compra 04 Clavos de Acero 2 1/2" / Materiales Carpinteria 4to. Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Clavos de Acero 2 1/2" / Materiales Carpinteria 4to. Nivel', 1.3, 'expense', 'Habilitacion de Infraestructura', '2025-10-17', 'Compra 04 Clavos de Acero 2 1/2" / Materiales Carpinteria 4to. Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Clavos de Acero 2 1/2" / Materiales Carpinteria 4to. Nivel' AND date = '2025-10-17'
);

-- 2142. Habilitacion de Infraestructura - Compra 06 Bisagras 2 1/2" / Materiales Carpinteria 4to. Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 06 Bisagras 2 1/2" / Materiales Carpinteria 4to. Nivel', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-10-17', 'Compra 06 Bisagras 2 1/2" / Materiales Carpinteria 4to. Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 06 Bisagras 2 1/2" / Materiales Carpinteria 4to. Nivel' AND date = '2025-10-17'
);

-- 2143. Habilitacion de Infraestructura - Compra 36 Tornillos para Bisagras / Materiales Carpinteria 4to. Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 36 Tornillos para Bisagras / Materiales Carpinteria 4to. Nivel', 1.2, 'expense', 'Habilitacion de Infraestructura', '2025-10-17', 'Compra 36 Tornillos para Bisagras / Materiales Carpinteria 4to. Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 36 Tornillos para Bisagras / Materiales Carpinteria 4to. Nivel' AND date = '2025-10-17'
);

-- 2144. Habilitacion de Infraestructura - Compra 02 Cerrojos 3" / Materiales Carpinteria 4to. Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Cerrojos 3" / Materiales Carpinteria 4to. Nivel', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-10-17', 'Compra 02 Cerrojos 3" / Materiales Carpinteria 4to. Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Cerrojos 3" / Materiales Carpinteria 4to. Nivel' AND date = '2025-10-17'
);

-- 2145. Habilitacion de Infraestructura - Compra 01 Broca para Porcelanato / Materiales Carpinteria 4to. Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Broca para Porcelanato / Materiales Carpinteria 4to. Nivel', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-10-17', 'Compra 01 Broca para Porcelanato / Materiales Carpinteria 4to. Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Broca para Porcelanato / Materiales Carpinteria 4to. Nivel' AND date = '2025-10-17'
);

-- 2146. Habilitacion de Infraestructura - Compra 12 Tornillos 3,50 x 20 mm / Materiales Carpinteria 4to. Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 12 Tornillos 3,50 x 20 mm / Materiales Carpinteria 4to. Nivel', 1.8, 'expense', 'Habilitacion de Infraestructura', '2025-10-17', 'Compra 12 Tornillos 3,50 x 20 mm / Materiales Carpinteria 4to. Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 12 Tornillos 3,50 x 20 mm / Materiales Carpinteria 4to. Nivel' AND date = '2025-10-17'
);

-- 2147. Habilitacion de Infraestructura - Compra 01 Chapa de Bola para SSHH / Materiales Carpinteria 3er. Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Chapa de Bola para SSHH / Materiales Carpinteria 3er. Nivel', 19.0, 'expense', 'Habilitacion de Infraestructura', '2025-10-17', 'Compra 01 Chapa de Bola para SSHH / Materiales Carpinteria 3er. Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Chapa de Bola para SSHH / Materiales Carpinteria 3er. Nivel' AND date = '2025-10-17'
);

-- 2148. Habilitacion de Infraestructura - Pago por Manufactura Puerta Contraplaca A Cta 150 Pendiente 000
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago por Manufactura Puerta Contraplaca A Cta 150 Pendiente 000', 150.0, 'expense', 'Habilitacion de Infraestructura', '2025-10-17', 'Pago por Manufactura Puerta Contraplaca A Cta 150 Pendiente 000'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago por Manufactura Puerta Contraplaca A Cta 150 Pendiente 000' AND date = '2025-10-17'
);

-- 2149. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-10-18', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-10-18'
);

-- 2150. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-10-19', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-10-19'
);

-- 2151. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-10-20', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-10-20'
);

-- 2152. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-10-21', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-10-21'
);

-- 2153. Viaticos - Compra de Pan 04 Unds + 01 Chicharron
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 01 Chicharron', 14.0, 'expense', 'Viaticos', '2025-10-22', 'Compra de Pan 04 Unds + 01 Chicharron'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 01 Chicharron' AND date = '2025-10-22'
);

-- 2154. Materiales de Limpieza - Compra de Ganchos para tender Ropa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de Ganchos para tender Ropa', 5.0, 'expense', 'Materiales de Limpieza', '2025-10-22', 'Compra de Ganchos para tender Ropa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de Ganchos para tender Ropa' AND date = '2025-10-22'
);

-- 2155. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-10-23', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-10-23'
);

-- 2156. Compra de 01 Balon de Gas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 55.0, 'expense', 'Compra de 01 Balon de Gas', '2025-10-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de 01 Balon de Gas' AND date = '2025-10-23'
);

-- 2157. Viaticos - Compra de Pan 08 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 08 Unds', 35.4, 'expense', 'Viaticos', '2025-10-24', 'Compra de Pan 08 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 08 Unds' AND date = '2025-10-24'
);

-- 2158. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-10-25', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-10-25'
);

-- 2159. Viaticos - Compra de Pan 03 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 03 Unds', 0.6, 'expense', 'Viaticos', '2025-10-26', 'Compra de Pan 03 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 03 Unds' AND date = '2025-10-26'
);

-- 2160. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.0, 'expense', 'Pasajes', '2025-10-31', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-10-31'
);

-- 2161. Viaticos - Compra de Pan 03 Unds + 01 Kg Azucar + 01 Margarina 100 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 03 Unds + 01 Kg Azucar + 01 Margarina 100 gr', 5.8, 'expense', 'Viaticos', '2025-11-01', 'Compra de Pan 03 Unds + 01 Kg Azucar + 01 Margarina 100 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 03 Unds + 01 Kg Azucar + 01 Margarina 100 gr' AND date = '2025-11-01'
);

-- 2162. Viaticos - Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Supermercados Mass', 112.89, 'expense', 'Viaticos', '2025-11-07', 'Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Supermercados Mass' AND date = '2025-11-07'
);

-- 2163. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 5.1, 'expense', 'Materiales de Limpieza', '2025-11-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2025-11-07'
);

-- 2164. Esparcimiento
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento', 50.1, 'expense', 'Esparcimiento', '2025-11-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento' AND date = '2025-11-07'
);

-- 2165. Viaticos - Compra de Pan 05 Und
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und', 1.0, 'expense', 'Viaticos', '2025-11-08', 'Compra de Pan 05 Und'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und' AND date = '2025-11-08'
);

-- 2166. Materiales de Oficina - 01Cinta de Embalaje
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - 01Cinta de Embalaje', 1.0, 'expense', 'Materiales de Oficina', '2025-11-08', '01Cinta de Embalaje'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Oficina - 01Cinta de Embalaje' AND date = '2025-11-08'
);

-- 2167. Viaticos - Compra de Pan 05 Und
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und', 1.0, 'expense', 'Viaticos', '2025-11-09', 'Compra de Pan 05 Und'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und' AND date = '2025-11-09'
);

-- 2168. Viaticos - Compra de Pan 05 Und
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und', 1.0, 'expense', 'Viaticos', '2025-11-10', 'Compra de Pan 05 Und'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und' AND date = '2025-11-10'
);

-- 2169. Devolucion de Prestamos - Cuellar V Monica T
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Cuellar V Monica T', 200.0, 'expense', 'Devolucion de Prestamos', '2025-11-10', 'Cuellar V Monica T'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Cuellar V Monica T' AND date = '2025-11-10'
);

-- 2170. Viaticos - Compra de Pan 05 Und
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und', 1.0, 'expense', 'Viaticos', '2025-11-11', 'Compra de Pan 05 Und'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und' AND date = '2025-11-11'
);

-- 2171. Viaticos -Compra de Pan 05 Und + 01 Chicharron
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + 01 Chicharron', 11.0, 'expense', 'Viaticos', '2025-11-12', 'Compra de Pan 05 Und + 01 Chicharron'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + 01 Chicharron' AND date = '2025-11-12'
);

-- 2172. Viaticos - Compra de Pan 05 Und
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und', 1.0, 'expense', 'Viaticos', '2025-11-13', 'Compra de Pan 05 Und'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und' AND date = '2025-11-13'
);

-- 2173. Propaganda y Publicidad - Letrero Exterior de 3.00 mts X 7.00 mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de 3.00 mts X 7.00 mts', 100.0, 'expense', 'Propaganda y Publicidad', '2025-11-13', 'Letrero Exterior de 3.00 mts X 7.00 mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero Exterior de 3.00 mts X 7.00 mts' AND date = '2025-11-13'
);

-- 2174. Viaticos - Pan + 01 Tarro de Leche
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + 01 Tarro de Leche', 3.5, 'expense', 'Viaticos', '2025-11-14', 'Pan + 01 Tarro de Leche'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan + 01 Tarro de Leche' AND date = '2025-11-14'
);

-- 2175. Propaganda y Publicidad - Letrero Exterior de 3.00 mts X 7.00 mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de 3.00 mts X 7.00 mts', 110.0, 'expense', 'Propaganda y Publicidad', '2025-11-14', 'Letrero Exterior de 3.00 mts X 7.00 mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero Exterior de 3.00 mts X 7.00 mts' AND date = '2025-11-14'
);

-- 2176. Depositos Bancarios - Alquiler de Locales Comerciales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquiler de Locales Comerciales', 300.0, 'expense', 'Depositos Bancarios', '2025-11-15', 'Alquiler de Locales Comerciales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Alquiler de Locales Comerciales' AND date = '2025-11-15'
);

-- 2177. Viaticos - Compra de Pan 05 Und + 02 Cachangas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + 02 Cachangas', 4.0, 'expense', 'Viaticos', '2025-11-16', 'Compra de Pan 05 Und + 02 Cachangas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + 02 Cachangas' AND date = '2025-11-16'
);

-- 2178. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2025-11-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-11-17'
);

-- 2179. Viaticos - Compra de Pan 05 Und
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und', 1.0, 'expense', 'Viaticos', '2025-11-17', 'Compra de Pan 05 Und'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und' AND date = '2025-11-17'
);

-- 2180. Propaganda y Publicidad - Letrero Exterior / Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior / Materiales', 28.0, 'expense', 'Propaganda y Publicidad', '2025-11-17', 'Letrero Exterior / Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero Exterior / Materiales' AND date = '2025-11-17'
);

-- 2181. Propaganda y Publicidad - Letrero Exterior / Materiales + Mano de Obra
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior / Materiales + Mano de Obra', 47.0, 'expense', 'Propaganda y Publicidad', '2025-11-17', 'Letrero Exterior / Materiales + Mano de Obra'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero Exterior / Materiales + Mano de Obra' AND date = '2025-11-17'
);

-- 2182. Propaganda y Publicidad - Letrero Exterior / Mano de Obra
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior / Mano de Obra', 103.0, 'expense', 'Propaganda y Publicidad', '2025-11-17', 'Letrero Exterior / Mano de Obra'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero Exterior / Mano de Obra' AND date = '2025-11-17'
);

-- 2183. Habilitacion de Infraestructura / Materiales Electricos / 01 Interruptor + 01 Tomacorriente + Saldo Pdte de 01 Silicona
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura', 8.3, 'expense', 'Habilitacion de Infraestructura', '2025-11-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura' AND date = '2025-11-17'
);

-- 2184. Habilitacion de Infraestructura / Materiales Electricos / Tomacorriente 03 puntos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura', 11.5, 'expense', 'Habilitacion de Infraestructura', '2025-11-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura' AND date = '2025-11-17'
);

-- 2185. Habilitacion de Infraestructura / Materiales Electricos - Diferencia por Tomacorriente 03 puntos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Diferencia por Tomacorriente 03 puntos', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-11-17', 'Diferencia por Tomacorriente 03 puntos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Diferencia por Tomacorriente 03 puntos' AND date = '2025-11-17'
);

-- 2186. Devolucion de Prestamos - Prestamo Yape S/. 200.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Yape S/. 200.00.=', 212.42, 'expense', 'Devolucion de Prestamos', '2025-11-17', 'Prestamo Yape S/. 200.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Prestamo Yape S/. 200.00.=' AND date = '2025-11-17'
);

-- 2187. Viaticos - Compra de Pan 05 Und + 01 Tarro de Leche
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + 01 Tarro de Leche', 3.5, 'expense', 'Viaticos', '2025-11-18', 'Compra de Pan 05 Und + 01 Tarro de Leche'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + 01 Tarro de Leche' AND date = '2025-11-18'
);

-- 2188. Propaganda y Publicidad -Impresión 16 millares Volantes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Impresión 16 millares Volantes', 200.0, 'expense', 'Propaganda y Publicidad', '2025-11-18', 'Impresión 16 millares Volantes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Impresión 16 millares Volantes' AND date = '2025-11-18'
);

-- 2189. Viaticos - Compra de Pan 05 Und + 01 Tarro de Leche +  Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + 01 Tarro de Leche +  Compras en Mcdo Bs As', 18.5, 'expense', 'Viaticos', '2025-11-19', 'Compra de Pan 05 Und + 01 Tarro de Leche +  Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + 01 Tarro de Leche +  Compras en Mcdo Bs As' AND date = '2025-11-19'
);

-- 2190. Propaganda y Publicidad - Letrero para Alquileres de Locales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero para Alquileres de Locales', 28.0, 'expense', 'Propaganda y Publicidad', '2025-11-19', 'Letrero para Alquileres de Locales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero para Alquileres de Locales' AND date = '2025-11-19'
);

-- 2191. Viaticos - Compra de Pan 05 Und + 01 Menu + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + 01 Menu + Compras en Mcdo Bs As', 50.0, 'expense', 'Viaticos', '2025-11-20', 'Compra de Pan 05 Und + 01 Menu + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + 01 Menu + Compras en Mcdo Bs As' AND date = '2025-11-20'
);

-- 2192. Corte de Pelo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 10.0, 'expense', 'Corte de Pelo', '2025-11-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Corte de Pelo' AND date = '2025-11-20'
);

-- 2193. Propaganda y Publicidad -Impresión 16 millares Volantes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Impresión 16 millares Volantes', 380.0, 'expense', 'Propaganda y Publicidad', '2025-11-20', 'Impresión 16 millares Volantes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Impresión 16 millares Volantes' AND date = '2025-11-20'
);

-- 2194. Propaganda y Publicidad - Letrero para Alquileres de Locales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero para Alquileres de Locales', 14.0, 'expense', 'Propaganda y Publicidad', '2025-11-20', 'Letrero para Alquileres de Locales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero para Alquileres de Locales' AND date = '2025-11-20'
);

-- 2195. Devolucion de Prestamos - Prestamo Yape 100
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Yape 100', 105.82, 'expense', 'Devolucion de Prestamos', '2025-11-20', 'Prestamo Yape 100'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Prestamo Yape 100' AND date = '2025-11-20'
);

-- 2196. Devolucion de Prestamos - Pago de 2a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13") + Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de 2a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13") + Compras en Supermercados Mass', 320.0, 'expense', 'Devolucion de Prestamos', '2025-11-20', 'Pago de 2a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13") + Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago de 2a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13") + Compras en Supermercados Mass' AND date = '2025-11-20'
);

-- 2197. Viaticos - Compra de Pan 05 Und
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und', 1.0, 'expense', 'Viaticos', '2025-11-21', 'Compra de Pan 05 Und'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und' AND date = '2025-11-21'
);

-- 2198. Viaticos - Compra de Pan 05 Und + 1,50 Kg Palta + 02 Filetes Atun
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + 1,50 Kg Palta + 02 Filetes Atun', 13.5, 'expense', 'Viaticos', '2025-11-22', 'Compra de Pan 05 Und + 1,50 Kg Palta + 02 Filetes Atun'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + 1,50 Kg Palta + 02 Filetes Atun' AND date = '2025-11-22'
);

-- 2199. Habilitacion de Infraestructura - Compra 02 Chapas Yale para Puertas de Aluminio / Materiales Carpinteria 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Chapas Yale para Puertas de Aluminio / Materiales Carpinteria 2do Nivel', 100.0, 'expense', 'Habilitacion de Infraestructura', '2025-11-22', 'Compra 02 Chapas Yale para Puertas de Aluminio / Materiales Carpinteria 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Chapas Yale para Puertas de Aluminio / Materiales Carpinteria 2do Nivel' AND date = '2025-11-22'
);

-- 2200. Habilitacion de Infraestructura - Compra 01 Chapa China para Puerta de Comedor - Cocina / Materiales Carpinteria 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Chapa China para Puerta de Comedor - Cocina / Materiales Carpinteria 2do Nivel', 32.0, 'expense', 'Habilitacion de Infraestructura', '2025-11-22', 'Compra 01 Chapa China para Puerta de Comedor - Cocina / Materiales Carpinteria 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Chapa China para Puerta de Comedor - Cocina / Materiales Carpinteria 2do Nivel' AND date = '2025-11-22'
);

-- 2201. Habilitacion de Infraestructura - Colocacion de 03 Chapas / Pago Mano de Obra Carpinteria 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Colocacion de 03 Chapas / Pago Mano de Obra Carpinteria 2do Nivel', 54.0, 'expense', 'Habilitacion de Infraestructura', '2025-11-22', 'Colocacion de 03 Chapas / Pago Mano de Obra Carpinteria 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Colocacion de 03 Chapas / Pago Mano de Obra Carpinteria 2do Nivel' AND date = '2025-11-22'
);

-- 2202. Habilitacion de Infraestructura - Colocacion de 02 Chapas / Pago Mano de Obra Carpinteria 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Colocacion de 02 Chapas / Pago Mano de Obra Carpinteria 3er Nivel', 36.0, 'expense', 'Habilitacion de Infraestructura', '2025-11-22', 'Colocacion de 02 Chapas / Pago Mano de Obra Carpinteria 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Colocacion de 02 Chapas / Pago Mano de Obra Carpinteria 3er Nivel' AND date = '2025-11-22'
);

-- 2203. Esparcimiento - 01 Rifa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - 01 Rifa', 5.0, 'expense', 'Esparcimiento', '2025-11-22', '01 Rifa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - 01 Rifa' AND date = '2025-11-22'
);

-- 2204. Viaticos - Compra de Pan 05 Und
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und', 1.0, 'expense', 'Viaticos', '2025-11-23', 'Compra de Pan 05 Und'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und' AND date = '2025-11-23'
);

-- 2205. Viaticos - Compra de Pan 05 Und
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und', 1.0, 'expense', 'Viaticos', '2025-11-24', 'Compra de Pan 05 Und'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und' AND date = '2025-11-24'
);

-- 2206. Llamadas Telefonicas - Recarga Celular 9 61862207
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 61862207', 3.0, 'expense', 'Llamadas Telefonicas', '2025-11-24', 'Recarga Celular 9 61862207'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 61862207' AND date = '2025-11-24'
);

-- 2207. Viaticos - Compra de Pan 05 Und + 02 Cachangas + Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + 02 Cachangas + Compras en Supermercados Mass', 9.97, 'expense', 'Viaticos', '2025-11-25', 'Compra de Pan 05 Und + 02 Cachangas + Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + 02 Cachangas + Compras en Supermercados Mass' AND date = '2025-11-25'
);

-- 2208. Propaganda y Publicidad - Pasajes Volanteros
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pasajes Volanteros', 5.0, 'expense', 'Propaganda y Publicidad', '2025-11-25', 'Pasajes Volanteros'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Pasajes Volanteros' AND date = '2025-11-25'
);

-- 2209. Propaganda y Publicidad - Viaticos Volanteros
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Viaticos Volanteros', 84.5, 'expense', 'Propaganda y Publicidad', '2025-11-25', 'Viaticos Volanteros'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Viaticos Volanteros' AND date = '2025-11-25'
);

-- 2210. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 4.0, 'expense', 'Materiales de Limpieza', '2025-11-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2025-11-25'
);

-- 2211. Esparcimiento
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento', 57.4, 'expense', 'Esparcimiento', '2025-11-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento' AND date = '2025-11-25'
);

-- 2212. Viaticos - Compra de Pan 05 Und
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und', 1.0, 'expense', 'Viaticos', '2025-11-26', 'Compra de Pan 05 Und'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und' AND date = '2025-11-26'
);

-- 2213. Viaticos - Compra de Pan 05 Und + 02 Cachangas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + 02 Cachangas', 4.0, 'expense', 'Viaticos', '2025-11-27', 'Compra de Pan 05 Und + 02 Cachangas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + 02 Cachangas' AND date = '2025-11-27'
);

-- 2214. Mascotas - Compra de 01 Saco MacCat 15 Kg Alimento para Gatos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 01 Saco MacCat 15 Kg Alimento para Gatos', 85.0, 'expense', 'Mascotas', '2025-11-27', 'Compra de 01 Saco MacCat 15 Kg Alimento para Gatos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de 01 Saco MacCat 15 Kg Alimento para Gatos' AND date = '2025-11-27'
);

-- 2215. Habilitacion de Infraestructura - 10 mts Cable No. 12 / Materiales Electricos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 10 mts Cable No. 12 / Materiales Electricos 2do Nivel', 28.0, 'expense', 'Habilitacion de Infraestructura', '2025-11-27', '10 mts Cable No. 12 / Materiales Electricos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 10 mts Cable No. 12 / Materiales Electricos 2do Nivel' AND date = '2025-11-27'
);

-- 2216. Habilitacion de Infraestructura - 01 Interruptor Simple / Materiales Electricos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Interruptor Simple / Materiales Electricos 2do Nivel', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-11-27', '01 Interruptor Simple / Materiales Electricos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Interruptor Simple / Materiales Electricos 2do Nivel' AND date = '2025-11-27'
);

-- 2217. Habilitacion de Infraestructura - 02 Canaletas / Materiales Electricos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Canaletas / Materiales Electricos 2do Nivel', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-11-27', '02 Canaletas / Materiales Electricos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Canaletas / Materiales Electricos 2do Nivel' AND date = '2025-11-27'
);

-- 2218. Habilitacion de Infraestructura - 01 Zoquete / Materiales Electricos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Zoquete / Materiales Electricos 2do Nivel', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-11-27', '01 Zoquete / Materiales Electricos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Zoquete / Materiales Electricos 2do Nivel' AND date = '2025-11-27'
);

-- 2219. Habilitacion de Infraestructura - Pago Mano de Obra / Instalaciones Electricas 2do Nvivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra / Instalaciones Electricas 2do Nvivel', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-11-27', 'Pago Mano de Obra / Instalaciones Electricas 2do Nvivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra / Instalaciones Electricas 2do Nvivel' AND date = '2025-11-27'
);

-- 2220. Viaticos - Compra de Pan 10 Und + 02 Papas Rellenas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Und + 02 Papas Rellenas', 6.5, 'expense', 'Viaticos', '2025-11-28', 'Compra de Pan 10 Und + 02 Papas Rellenas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 10 Und + 02 Papas Rellenas' AND date = '2025-11-28'
);

-- 2221. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2025', 70.8, 'expense', 'Pago de Servicios Publicos', '2025-11-28', 'Pago Consumo de Energia Electrica Oct y Nov 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2025' AND date = '2025-11-28'
);

-- 2222. Pago de Servicios Publicos - Pago Consumo de Agua Potable Nov 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Nov 2025', 3.5, 'expense', 'Pago de Servicios Publicos', '2025-11-28', 'Pago Consumo de Agua Potable Nov 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Nov 2025' AND date = '2025-11-28'
);

-- 2223. Internet - Pago de Plan Win Nov 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Win Nov 2025', 69.0, 'expense', 'Internet', '2025-11-28', 'Pago de Plan Win Nov 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Plan Win Nov 2025' AND date = '2025-11-28'
);

-- 2224. Viaticos - Compra de Pan 05 Und + 01 Kg Azucar + Compras en Supermercado Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + 01 Kg Azucar + Compras en Supermercado Mass', 20.1, 'expense', 'Viaticos', '2025-11-29', 'Compra de Pan 05 Und + 01 Kg Azucar + Compras en Supermercado Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + 01 Kg Azucar + Compras en Supermercado Mass' AND date = '2025-11-29'
);

-- 2225. Propaganda y Publicidad - Materiales para Letrero Alquiler de Locales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Materiales para Letrero Alquiler de Locales', 19.8, 'expense', 'Propaganda y Publicidad', '2025-11-29', 'Materiales para Letrero Alquiler de Locales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Materiales para Letrero Alquiler de Locales' AND date = '2025-11-29'
);

-- 2226. Propaganda y Publicidad - Pago Mano de Obra Colocacion Letrero Alquiler de Locales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago Mano de Obra Colocacion Letrero Alquiler de Locales', 50.0, 'expense', 'Propaganda y Publicidad', '2025-11-29', 'Pago Mano de Obra Colocacion Letrero Alquiler de Locales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Pago Mano de Obra Colocacion Letrero Alquiler de Locales' AND date = '2025-11-29'
);

-- 2227. Llamadas Telefonicas - Recarga Celular 9 61862207
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 61862207', 3.0, 'expense', 'Llamadas Telefonicas', '2025-11-29', 'Recarga Celular 9 61862207'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 61862207' AND date = '2025-11-29'
);

-- 2228. Viaticos - Compra de Pan 10 Und 
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Und', 2.0, 'expense', 'Viaticos', '2025-11-30', 'Compra de Pan 10 Und'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 10 Und' AND date = '2025-11-30'
);

-- 2229. Viaticos - Compra de Pan 05 Und + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + Compras en Mcdo Bs As', 15.0, 'expense', 'Viaticos', '2025-12-01', 'Compra de Pan 05 Und + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + Compras en Mcdo Bs As' AND date = '2025-12-01'
);

-- 2230. Viaticos - Compra de Pan 05 Und + Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + Compras en Supermercados Mass', 10.400000000000002, 'expense', 'Viaticos', '2025-12-02', 'Compra de Pan 05 Und + Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + Compras en Supermercados Mass' AND date = '2025-12-02'
);

-- 2231. Materiales de Limpieza - 01 Desodorante Dev 190 ml + Jabones de Tocador 03 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Desodorante Dev 190 ml + Jabones de Tocador 03 Unds', 10.6, 'expense', 'Materiales de Limpieza', '2025-12-02', '01 Desodorante Dev 190 ml + Jabones de Tocador 03 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Desodorante Dev 190 ml + Jabones de Tocador 03 Unds' AND date = '2025-12-02'
);

-- 2232. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2025-12-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-12-03'
);

-- 2233. Viaticos - Compra de Pan 05 Und + Compras en Mcdo La Perla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + Compras en Mcdo La Perla', 124.9, 'expense', 'Viaticos', '2025-12-03', 'Compra de Pan 05 Und + Compras en Mcdo La Perla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + Compras en Mcdo La Perla' AND date = '2025-12-03'
);

-- 2234. Transportes Interprovinciales - Pasaje Chimbote a Yuracmarca
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasaje Chimbote a Yuracmarca', 30.0, 'expense', 'Transportes Interprovinciales', '2025-12-03', 'Pasaje Chimbote a Yuracmarca'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasaje Chimbote a Yuracmarca' AND date = '2025-12-03'
);

-- 2235. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2025-12-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-12-04'
);

-- 2236. Viaticos - Compra de Pan 05 Und + 01 Tarro de Lecha + Fresas 01 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + 01 Tarro de Lecha + Fresas 01 Kg', 6.0, 'expense', 'Viaticos', '2025-12-04', 'Compra de Pan 05 Und + 01 Tarro de Lecha + Fresas 01 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + 01 Tarro de Lecha + Fresas 01 Kg' AND date = '2025-12-04'
);

-- 2237. Pasajes - Mototaxi desde Mcd Bs As hacia Casa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Mototaxi desde Mcd Bs As hacia Casa', 2.0, 'expense', 'Pasajes', '2025-12-05', 'Mototaxi desde Mcd Bs As hacia Casa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Mototaxi desde Mcd Bs As hacia Casa' AND date = '2025-12-05'
);

-- 2238. Viaticos - Compra de Pan 05 Und + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und + Compras en Mcdo Bs As', 77.8, 'expense', 'Viaticos', '2025-12-05', 'Compra de Pan 05 Und + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und + Compras en Mcdo Bs As' AND date = '2025-12-05'
);

-- 2239. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.0, 'expense', 'Pasajes', '2025-12-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-12-06'
);

-- 2240. Viaticos - Compra de Pan 05 Und  + Pan Integral 500 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Und  + Pan Integral 500 gr', 9.0, 'expense', 'Viaticos', '2025-12-06', 'Compra de Pan 05 Und  + Pan Integral 500 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Und  + Pan Integral 500 gr' AND date = '2025-12-06'
);

-- 2241. Internet - Pago de Youtube Premium Velasquez A Juana Esperanza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Velasquez A Juana Esperanza', 10.0, 'expense', 'Internet', '2025-12-06', 'Pago de Youtube Premium Velasquez A Juana Esperanza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Youtube Premium Velasquez A Juana Esperanza' AND date = '2025-12-06'
);

-- 2242. Viaticos - Compra de Pan de Maiz
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan de Maiz', 3.0, 'expense', 'Viaticos', '2025-12-07', 'Compra de Pan de Maiz'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan de Maiz' AND date = '2025-12-07'
);

-- 2243. Llamadas Telefonicas - Recarga Celular 9 61862207
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 61862207', 3.0, 'expense', 'Llamadas Telefonicas', '2025-12-07', 'Recarga Celular 9 61862207'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 61862207' AND date = '2025-12-07'
);

-- 2244. Materiales Educativos - Suscripcion Mensual a Scribd (Vence Mar 2025))
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Suscripcion Mensual a Scribd (Vence Mar 2025))', 28.01, 'expense', 'Materiales Educativos', '2025-12-07', 'Suscripcion Mensual a Scribd (Vence Mar 2025))'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales Educativos - Suscripcion Mensual a Scribd (Vence Mar 2025))' AND date = '2025-12-07'
);

-- 2245. Pasajes - Mototaxi Yuracmarca
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Mototaxi Yuracmarca', 2.0, 'expense', 'Pasajes', '2025-12-08', 'Mototaxi Yuracmarca'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Mototaxi Yuracmarca' AND date = '2025-12-08'
);

-- 2246. Viaticos - Compra de 01 Ceviche + Tarro de Leche + Pan 10 Unds + 01 Café Kirma + Compras en Supercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Ceviche + Tarro de Leche + Pan 10 Unds + 01 Café Kirma + Compras en Supercados Mass', 68.4, 'expense', 'Viaticos', '2025-12-08', 'Compra de 01 Ceviche + Tarro de Leche + Pan 10 Unds + 01 Café Kirma + Compras en Supercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Ceviche + Tarro de Leche + Pan 10 Unds + 01 Café Kirma + Compras en Supercados Mass' AND date = '2025-12-08'
);

-- 2247. Transportes Interprovinciales - Pasaje de Yuracmarca a Chimbote
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasaje de Yuracmarca a Chimbote', 25.0, 'expense', 'Transportes Interprovinciales', '2025-12-08', 'Pasaje de Yuracmarca a Chimbote'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasaje de Yuracmarca a Chimbote' AND date = '2025-12-08'
);

-- 2248. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 1400.0, 'expense', 'Depositos Bancarios', '2025-12-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-12-08'
);

-- 2249. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.1, 'expense', 'Ajuste por Diferencia', '2025-12-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2025-12-08'
);

-- 2250. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2025-12-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-12-09'
);

-- 2251. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-12-09', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2025-12-09'
);

-- 2252. Depositos Bancarios - Alquileres por Local 2do Nivel Chifa WAY SEK
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres por Local 2do Nivel Chifa WAY SEK', 590.0, 'expense', 'Depositos Bancarios', '2025-12-09', 'Alquileres por Local 2do Nivel Chifa WAY SEK'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Alquileres por Local 2do Nivel Chifa WAY SEK' AND date = '2025-12-09'
);

-- 2253. Equipos, Perifericos y Accesorios - Compra 01 Case para HD SSD 250 Gb
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Case para HD SSD 250 Gb', 25.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-12-09', 'Compra 01 Case para HD SSD 250 Gb'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Case para HD SSD 250 Gb' AND date = '2025-12-09'
);

-- 2254. Viaticos - Compra de 03 Menus
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Menus', 30.0, 'expense', 'Viaticos', '2025-12-10', 'Compra de 03 Menus'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 03 Menus' AND date = '2025-12-10'
);

-- 2255. Equipos, Perifericos y Accesorios - Compra de 01 Juego de Llaves Aldin
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Juego de Llaves Aldin', 9.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-12-10', 'Compra de 01 Juego de Llaves Aldin'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Juego de Llaves Aldin' AND date = '2025-12-10'
);

-- 2256. Equipos, Perifericos y Accesorios - Compra 04 Juegos de Tornillos para Pizarra
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 04 Juegos de Tornillos para Pizarra', 5.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-12-10', 'Compra 04 Juegos de Tornillos para Pizarra'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 04 Juegos de Tornillos para Pizarra' AND date = '2025-12-10'
);

-- 2257. Pago de Remuneraciones - Acarreo de Materiales + 01 Instalacion Rack de TV Ginocchio M Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Acarreo de Materiales + 01 Instalacion Rack de TV Ginocchio M Karla', 150.0, 'expense', 'Pago de Remuneraciones', '2025-12-10', 'Acarreo de Materiales + 01 Instalacion Rack de TV Ginocchio M Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Remuneraciones - Acarreo de Materiales + 01 Instalacion Rack de TV Ginocchio M Karla' AND date = '2025-12-10'
);

-- 2258. Materiales de Oficina - Compra 01 Cinta de Embalaje
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - Compra 01 Cinta de Embalaje', 4.5, 'expense', 'Materiales de Oficina', '2025-12-11', 'Compra 01 Cinta de Embalaje'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Oficina - Compra 01 Cinta de Embalaje' AND date = '2025-12-11'
);

-- 2259. Equipos, Perifericos y Accesorios - Compra 01 Anillo para Manguera de Cocina de Mesa a Gas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Anillo para Manguera de Cocina de Mesa a Gas', 1.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-12-11', 'Compra 01 Anillo para Manguera de Cocina de Mesa a Gas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Anillo para Manguera de Cocina de Mesa a Gas' AND date = '2025-12-11'
);

-- 2260. Habilitacion de Infraestructura - 15 Planchas Drywall ST / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 15 Planchas Drywall ST / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 495.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-11', '15 Planchas Drywall ST / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 15 Planchas Drywall ST / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-11'
);

-- 2261. Habilitacion de Infraestructura - 08 Esquineros Metalicos 0.3 x 3 mts/ Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 08 Esquineros Metalicos 0.3 x 3 mts/ Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 42.4, 'expense', 'Habilitacion de Infraestructura', '2025-12-11', '08 Esquineros Metalicos 0.3 x 3 mts/ Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 08 Esquineros Metalicos 0.3 x 3 mts/ Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-11'
);

-- 2262. Habilitacion de Infraestructura - 01 Cinta de Malla 2 1/2" / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Cinta de Malla 2 1/2" / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 15.5, 'expense', 'Habilitacion de Infraestructura', '2025-12-11', '01 Cinta de Malla 2 1/2" / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Cinta de Malla 2 1/2" / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-11'
);

-- 2263. Habilitacion de Infraestructura - 03 Cintas de Contacto Trupper / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 03 Cintas de Contacto Trupper / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 69.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-11', '03 Cintas de Contacto Trupper / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 03 Cintas de Contacto Trupper / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-11'
);

-- 2264. Habilitacion de Infraestructura - 01 Masilla para Paredes / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Masilla para Paredes / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 37.9, 'expense', 'Habilitacion de Infraestructura', '2025-12-11', '01 Masilla para Paredes / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Masilla para Paredes / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-11'
);

-- 2265. Habilitacion de Infraestructura - 08 Rieles 2 1/2 65 x 25 x 45 mm x 3 mts / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 08 Rieles 2 1/2 65 x 25 x 45 mm x 3 mts / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 76.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-11', '08 Rieles 2 1/2 65 x 25 x 45 mm x 3 mts / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 08 Rieles 2 1/2 65 x 25 x 45 mm x 3 mts / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-11'
);

-- 2266. Habilitacion de Infraestructura - 22 Parantes 2 1/2" 64 x 38 x 45 mm x 3 mts / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 22 Parantes 2 1/2" 64 x 38 x 45 mm x 3 mts / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 259.6, 'expense', 'Habilitacion de Infraestructura', '2025-12-11', '22 Parantes 2 1/2" 64 x 38 x 45 mm x 3 mts / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 22 Parantes 2 1/2" 64 x 38 x 45 mm x 3 mts / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-11'
);

-- 2267. Habilitacion de Infraestructura - 01 Bolsa Temple Latex Pato / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Bolsa Temple Latex Pato / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 32.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-11', '01 Bolsa Temple Latex Pato / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Bolsa Temple Latex Pato / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-11'
);

-- 2268. Habilitacion de Infraestructura -02 Cajas Tornillos Wafer 3 x1/2" / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Cajas Tornillos Wafer 3 x1/2" / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-11', '02 Cajas Tornillos Wafer 3 x1/2" / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Cajas Tornillos Wafer 3 x1/2" / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-11'
);

-- 2269. Habilitacion de Infraestructura - 01 Rodillo de 3" para Pintar / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Rodillo de 3" para Pintar / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 9.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-11', '01 Rodillo de 3" para Pintar / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Rodillo de 3" para Pintar / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-11'
);

-- 2270. Habilitacion de Infraestructura - Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel / A Cta 550 Saldo Pendiente 550
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel / A Cta 550 Saldo Pendiente 550', 550.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-11', 'Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel / A Cta 550 Saldo Pendiente 550'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel / A Cta 550 Saldo Pendiente 550' AND date = '2025-12-11'
);

-- 2271. Esparcimiento - Compra 02 Cuartos Pollos a la Brasa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 02 Cuartos Pollos a la Brasa', 39.0, 'expense', 'Esparcimiento', '2025-12-12', 'Compra 02 Cuartos Pollos a la Brasa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 02 Cuartos Pollos a la Brasa' AND date = '2025-12-12'
);

-- 2272. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.0, 'expense', 'Pasajes', '2025-12-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-12-13'
);

-- 2273. Viaticos - Compra de 04 Filetes de Atun + 05 Panes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 04 Filetes de Atun + 05 Panes', 11.0, 'expense', 'Viaticos', '2025-12-13', 'Compra de 04 Filetes de Atun + 05 Panes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 04 Filetes de Atun + 05 Panes' AND date = '2025-12-13'
);

-- 2274. Habilitacion de Infraestructura - 04 Cintas de Contacto Trupper / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 04 Cintas de Contacto Trupper / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 92.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-13', '04 Cintas de Contacto Trupper / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 04 Cintas de Contacto Trupper / Materiales para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-13'
);

-- 2275. Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As', 32.0, 'expense', 'Viaticos', '2025-12-14', 'Compra de Pan 05 Unds + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As' AND date = '2025-12-14'
);

-- 2276. Viaticos - Compra de Pan 05 Unds + Compras 
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Compras', 10.5, 'expense', 'Viaticos', '2025-12-15', 'Compra de Pan 05 Unds + Compras'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Compras' AND date = '2025-12-15'
);

-- 2277. Materiales de Limpieza - Espuma de Afeitar Gillette 312 gr 
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Espuma de Afeitar Gillette 312 gr', 38.9, 'expense', 'Materiales de Limpieza', '2025-12-15', 'Espuma de Afeitar Gillette 312 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Espuma de Afeitar Gillette 312 gr' AND date = '2025-12-15'
);

-- 2278. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-12-16', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2025-12-16'
);

-- 2279. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 793.0, 'expense', 'Depositos Bancarios', '2025-12-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-12-16'
);

-- 2280. Devolucion de Prestamos - Pago de 3a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de 3a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")', 266.5, 'expense', 'Devolucion de Prestamos', '2025-12-16', 'Pago de 3a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago de 3a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")' AND date = '2025-12-16'
);

-- 2281. Habilitacion de Infraestructura - Compra 50 Tornillios para Drywall / Materiales 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 50 Tornillios para Drywall / Materiales 02 Cuartos Terraza', 7.5, 'expense', 'Habilitacion de Infraestructura', '2025-12-16', 'Compra 50 Tornillios para Drywall / Materiales 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 50 Tornillios para Drywall / Materiales 02 Cuartos Terraza' AND date = '2025-12-16'
);

-- 2282. Habilitacion de Infraestructura - Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 80.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-16', 'Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-16'
);

-- 2283. Viaticos - Compra de Pan 05 Unds + 01 Tarro de Leche + 01 Kg Papa + 01 Paquete Gallestas San Jorge
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Tarro de Leche + 01 Kg Papa + 01 Paquete Gallestas San Jorge', 8.0, 'expense', 'Viaticos', '2025-12-17', 'Compra de Pan 05 Unds + 01 Tarro de Leche + 01 Kg Papa + 01 Paquete Gallestas San Jorge'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Tarro de Leche + 01 Kg Papa + 01 Paquete Gallestas San Jorge' AND date = '2025-12-17'
);

-- 2284. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2025-12-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-12-18'
);

-- 2285. Viaticos - Compra de Pan 05 Unds + 02 Ceviches + 01 Aeropuerto
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 02 Ceviches + 01 Aeropuerto', 45.0, 'expense', 'Viaticos', '2025-12-18', 'Compra de Pan 05 Unds + 02 Ceviches + 01 Aeropuerto'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 02 Ceviches + 01 Aeropuerto' AND date = '2025-12-18'
);

-- 2286. Articulos Personales - Copia de 02 llaves Puertas de 2do Nivel para Inquilino
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Copia de 02 llaves Puertas de 2do Nivel para Inquilino', 6.0, 'expense', 'Articulos Personales', '2025-12-18', 'Copia de 02 llaves Puertas de 2do Nivel para Inquilino'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Copia de 02 llaves Puertas de 2do Nivel para Inquilino' AND date = '2025-12-18'
);

-- 2287. Habilitacion de Infraestructura - Compra 21 mts Cable Electrico No 12 / Materiales Electricos 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 21 mts Cable Electrico No 12 / Materiales Electricos 02 Cuartos Terraza', 63.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Compra 21 mts Cable Electrico No 12 / Materiales Electricos 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 21 mts Cable Electrico No 12 / Materiales Electricos 02 Cuartos Terraza' AND date = '2025-12-18'
);

-- 2288. Habilitacion de Infraestructura - Compra 02 Cajas ectangulares / Materiales Electricos 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Cajas ectangulares / Materiales Electricos 02 Cuartos Terraza', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Compra 02 Cajas ectangulares / Materiales Electricos 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Cajas ectangulares / Materiales Electricos 02 Cuartos Terraza' AND date = '2025-12-18'
);

-- 2289. Habilitacion de Infraestructura - Compra 01 Desarmador Electrico / Materiales Electricos 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Desarmador Electrico / Materiales Electricos 02 Cuartos Terraza', 4.5, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Compra 01 Desarmador Electrico / Materiales Electricos 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Desarmador Electrico / Materiales Electricos 02 Cuartos Terraza' AND date = '2025-12-18'
);

-- 2290. Habilitacion de Infraestructura - Compra 01 Cinta Electrica / Materiales Electricos 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cinta Electrica / Materiales Electricos 02 Cuartos Terraza', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Compra 01 Cinta Electrica / Materiales Electricos 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cinta Electrica / Materiales Electricos 02 Cuartos Terraza' AND date = '2025-12-18'
);

-- 2291. Habilitacion de Infraestructura - Compra 04 Tubos para Luz / Materiales Electricos 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Tubos para Luz / Materiales Electricos 02 Cuartos Terraza', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Compra 04 Tubos para Luz / Materiales Electricos 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Tubos para Luz / Materiales Electricos 02 Cuartos Terraza' AND date = '2025-12-18'
);

-- 2292. Habilitacion de Infraestructura -Compra 04 Tornillos /  Materiales Electricos 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Tornillos /  Materiales Electricos 02 Cuartos Terraza', 0.8, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Compra 04 Tornillos /  Materiales Electricos 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Tornillos /  Materiales Electricos 02 Cuartos Terraza' AND date = '2025-12-18'
);

-- 2293. Habilitacion de Infraestructura - Compra 02 Puertas Opera 90 cm / Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Puertas Opera 90 cm / Materiales Carpinteria 02 Cuartos Terraza', 559.8, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Compra 02 Puertas Opera 90 cm / Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Puertas Opera 90 cm / Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-18'
);

-- 2294. Habilitacion de Infraestructura - Compra 02 Chapas Cerraduras para Puertas / Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Chapas Cerraduras para Puertas / Materiales Carpinteria 02 Cuartos Terraza', 73.8, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Compra 02 Chapas Cerraduras para Puertas / Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Chapas Cerraduras para Puertas / Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-18'
);

-- 2295. Habilitacion de Infraestructura - Compra 02 Juegos de Tornillos para Marcos de Puertas / Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Juegos de Tornillos para Marcos de Puertas / Materiales Carpinteria 02 Cuartos Terraza', 20.22, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Compra 02 Juegos de Tornillos para Marcos de Puertas / Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Juegos de Tornillos para Marcos de Puertas / Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-18'
);

-- 2296. Habilitacion de Infraestructura - Compra 02 Juegos de Tarugos / Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Juegos de Tarugos / Materiales Carpinteria 02 Cuartos Terraza', 18.36, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Compra 02 Juegos de Tarugos / Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Juegos de Tarugos / Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-18'
);

-- 2297. Habilitacion de Infraestructura - Compra 01 Bolsa / Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Bolsa / Materiales Carpinteria 02 Cuartos Terraza', 0.2, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Compra 01 Bolsa / Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Bolsa / Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-18'
);

-- 2298. Habilitacion de Infraestructura - Acarreo Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo Materiales Carpinteria 02 Cuartos Terraza', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Acarreo Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarreo Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-18'
);

-- 2299. Habilitacion de Infraestructura - Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel', 400.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-18', 'Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel' AND date = '2025-12-18'
);

-- 2300. Viaticos - 01 Bebida Ika Kola
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Bebida Ika Kola', 5.0, 'expense', 'Viaticos', '2025-12-19', '01 Bebida Ika Kola'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Bebida Ika Kola' AND date = '2025-12-19'
);

-- 2301. Habilitacion de Infraestructura - Compra 04 Tornillos / Materiales Electricos 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Tornillos / Materiales Electricos 02 Cuartos Terraza', 0.8, 'expense', 'Habilitacion de Infraestructura', '2025-12-19', 'Compra 04 Tornillos / Materiales Electricos 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Tornillos / Materiales Electricos 02 Cuartos Terraza' AND date = '2025-12-19'
);

-- 2302. Habilitacion de Infraestructura - Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel / Pago de Saldo Pendiente
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel / Pago de Saldo Pendiente', 70.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-19', 'Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel / Pago de Saldo Pendiente'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra  para Instalacion Paredes + Puertas de 02 Cuartos en 4to Nivel / Pago de Saldo Pendiente' AND date = '2025-12-19'
);

-- 2303. Habilitacion de Infraestructura - Mano de Obra Instalaciones Electricas 02 Cuartos 4to Nivel / A Cta 30 Saldo Pendiente 170
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra Instalaciones Electricas 02 Cuartos 4to Nivel / A Cta 30 Saldo Pendiente 170', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-19', 'Mano de Obra Instalaciones Electricas 02 Cuartos 4to Nivel / A Cta 30 Saldo Pendiente 170'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra Instalaciones Electricas 02 Cuartos 4to Nivel / A Cta 30 Saldo Pendiente 170' AND date = '2025-12-19'
);

-- 2304. Viaticos - Compra de Pan 05 Unds + 01 Aeropuerto + Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Aeropuerto + Compras en Supermercados Mass', 39.2, 'expense', 'Viaticos', '2025-12-20', 'Compra de Pan 05 Unds + 01 Aeropuerto + Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Aeropuerto + Compras en Supermercados Mass' AND date = '2025-12-20'
);

-- 2305. Viaticos - 01 Bidon de Agua 20 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Bidon de Agua 20 Lts', 7.0, 'expense', 'Viaticos', '2025-12-20', '01 Bidon de Agua 20 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Bidon de Agua 20 Lts' AND date = '2025-12-20'
);

-- 2306. Viaticos - 01 Botellon Vacio de Agua 20 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Botellon Vacio de Agua 20 Lts', 15.0, 'expense', 'Viaticos', '2025-12-20', '01 Botellon Vacio de Agua 20 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Botellon Vacio de Agua 20 Lts' AND date = '2025-12-20'
);

-- 2307. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 6.0, 'expense', 'Materiales de Limpieza', '2025-12-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2025-12-20'
);

-- 2308. Habilitacion de Infraestructura - Compra 04 Lijas para Paredes de Drywall / Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Lijas para Paredes de Drywall / Materiales Carpinteria 02 Cuartos Terraza', 9.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-20', 'Compra 04 Lijas para Paredes de Drywall / Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Lijas para Paredes de Drywall / Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-20'
);

-- 2309. Habilitacion de Infraestructura - Compra 01 Mascarilla para Lijar / Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Mascarilla para Lijar / Materiales Carpinteria 02 Cuartos Terraza', 21.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-20', 'Compra 01 Mascarilla para Lijar / Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Mascarilla para Lijar / Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-20'
);

-- 2310. Habilitacion de Infraestructura - Compra 01 Brocha 1 1/2" / Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Brocha 1 1/2" / Materiales Carpinteria 02 Cuartos Terraza', 4.5, 'expense', 'Habilitacion de Infraestructura', '2025-12-20', 'Compra 01 Brocha 1 1/2" / Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Brocha 1 1/2" / Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-20'
);

-- 2311. Habilitacion de Infraestructura - Mano de Obra Instalaciones Electricas 02 Cuartos 4to Nivel / A Cta 100 Saldo Pendiente 100
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra Instalaciones Electricas 02 Cuartos 4to Nivel / A Cta 100 Saldo Pendiente 100', 70.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-20', 'Mano de Obra Instalaciones Electricas 02 Cuartos 4to Nivel / A Cta 100 Saldo Pendiente 100'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra Instalaciones Electricas 02 Cuartos 4to Nivel / A Cta 100 Saldo Pendiente 100' AND date = '2025-12-20'
);

-- 2312. Devolucion de Prestamos - 1a Cuota de Prestamo Bco Compartamos (S/. 6,126.00.=)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - 1a Cuota de Prestamo Bco Compartamos (S/. 6,126.00.=)', 660.0, 'expense', 'Devolucion de Prestamos', '2025-12-20', '1a Cuota de Prestamo Bco Compartamos (S/. 6,126.00.=)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - 1a Cuota de Prestamo Bco Compartamos (S/. 6,126.00.=)' AND date = '2025-12-20'
);

-- 2313. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-12-21', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2025-12-21'
);

-- 2314. Viaticos - Compra de Pan 05 Unds + Limones 50 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Limones 50 Unds', 7.0, 'expense', 'Viaticos', '2025-12-22', 'Compra de Pan 05 Unds + Limones 50 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Limones 50 Unds' AND date = '2025-12-22'
);

-- 2315. Articulos Personales - Compra de 02 Tachos para Basura
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 02 Tachos para Basura', 18.0, 'expense', 'Articulos Personales', '2025-12-22', 'Compra de 02 Tachos para Basura'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 02 Tachos para Basura' AND date = '2025-12-22'
);

-- 2316. Articulos Personales - Copia de 01 Llave Cuarto de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Copia de 01 Llave Cuarto de Azotea', 3.0, 'expense', 'Articulos Personales', '2025-12-22', 'Copia de 01 Llave Cuarto de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Copia de 01 Llave Cuarto de Azotea' AND date = '2025-12-22'
);

-- 2317. Viaticos - Compra de Pan 10 Unds + 02 Ceviches + 01 Arroz Chaufa + 01 Combinado + 01 Bebida Inka Kola 500 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Unds + 02 Ceviches + 01 Arroz Chaufa + 01 Combinado + 01 Bebida Inka Kola 500 ml', 58.0, 'expense', 'Viaticos', '2025-12-23', 'Compra de Pan 10 Unds + 02 Ceviches + 01 Arroz Chaufa + 01 Combinado + 01 Bebida Inka Kola 500 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 10 Unds + 02 Ceviches + 01 Arroz Chaufa + 01 Combinado + 01 Bebida Inka Kola 500 ml' AND date = '2025-12-23'
);

-- 2318. Habilitacion de Infraestructura - Compra 01 Gl Cola Sintetica Lasser / Materiales Paredes 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Gl Cola Sintetica Lasser / Materiales Paredes 02 Cuartos Terraza', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-23', 'Compra 01 Gl Cola Sintetica Lasser / Materiales Paredes 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Gl Cola Sintetica Lasser / Materiales Paredes 02 Cuartos Terraza' AND date = '2025-12-23'
);

-- 2319. Habilitacion de Infraestructura - Compra 02 Lijas 220 / Materiales Paredes 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Lijas 220 / Materiales Paredes 02 Cuartos Terraza', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-23', 'Compra 02 Lijas 220 / Materiales Paredes 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Lijas 220 / Materiales Paredes 02 Cuartos Terraza' AND date = '2025-12-23'
);

-- 2320. Habilitacion de Infraestructura - Compra 02 Lijas 120 / Materiales Paredes 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Lijas 120 / Materiales Paredes 02 Cuartos Terraza', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-23', 'Compra 02 Lijas 120 / Materiales Paredes 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Lijas 120 / Materiales Paredes 02 Cuartos Terraza' AND date = '2025-12-23'
);

-- 2321. Habilitacion de Infraestructura - Compra 01 Rodillo de 09" / Materiales Paredes 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Rodillo de 09" / Materiales Paredes 02 Cuartos Terraza', 18.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-23', 'Compra 01 Rodillo de 09" / Materiales Paredes 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Rodillo de 09" / Materiales Paredes 02 Cuartos Terraza' AND date = '2025-12-23'
);

-- 2322. Habilitacion de Infraestructura - Compra 02 Gl Pinturas Lasser Blanco Ostra / Materiales Paredes 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Gl Pinturas Lasser Blanco Ostra / Materiales Paredes 02 Cuartos Terraza', 32.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-23', 'Compra 02 Gl Pinturas Lasser Blanco Ostra / Materiales Paredes 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Gl Pinturas Lasser Blanco Ostra / Materiales Paredes 02 Cuartos Terraza' AND date = '2025-12-23'
);

-- 2323. Habilitacion de Infraestructura - Mano de Obra Instalaciones Electricas 02 Cuartos 4to Nivel / A Cta 200 Saldo Pendiente 000
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra Instalaciones Electricas 02 Cuartos 4to Nivel / A Cta 200 Saldo Pendiente 000', 100.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-23', 'Mano de Obra Instalaciones Electricas 02 Cuartos 4to Nivel / A Cta 200 Saldo Pendiente 000'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra Instalaciones Electricas 02 Cuartos 4to Nivel / A Cta 200 Saldo Pendiente 000' AND date = '2025-12-23'
);

-- 2324. Viaticos - Compra de Pan 10 Unds + Compra 01 Tarro de Leche 155 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Unds + Compra 01 Tarro de Leche 155 gr', 4.5, 'expense', 'Viaticos', '2025-12-24', 'Compra de Pan 10 Unds + Compra 01 Tarro de Leche 155 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 10 Unds + Compra 01 Tarro de Leche 155 gr' AND date = '2025-12-24'
);

-- 2325. Materiales de Limpieza - Pago por Diferencia en Compras en Sodimac
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Pago por Diferencia en Compras en Sodimac', 0.8, 'expense', 'Materiales de Limpieza', '2025-12-24', 'Pago por Diferencia en Compras en Sodimac'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Pago por Diferencia en Compras en Sodimac' AND date = '2025-12-24'
);

-- 2326. Habilitacion de Infraestructura - Compra 01 Equipo para Hacer Hueco para Chapas de Bola / Materiales Carpinteria 02 Puertas Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Equipo para Hacer Hueco para Chapas de Bola / Materiales Carpinteria 02 Puertas Cuartos Terraza', 17.9, 'expense', 'Habilitacion de Infraestructura', '2025-12-24', 'Compra 01 Equipo para Hacer Hueco para Chapas de Bola / Materiales Carpinteria 02 Puertas Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Equipo para Hacer Hueco para Chapas de Bola / Materiales Carpinteria 02 Puertas Cuartos Terraza' AND date = '2025-12-24'
);

-- 2327. Habilitacion de Infraestructura - Acarrero Materiales Carpinteria 02 Puertas Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarrero Materiales Carpinteria 02 Puertas Cuartos Terraza', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-24', 'Acarrero Materiales Carpinteria 02 Puertas Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarrero Materiales Carpinteria 02 Puertas Cuartos Terraza' AND date = '2025-12-24'
);

-- 2328. Habilitacion de Infraestructura - Acarrero Materiales Carpinteria 02 Puertas Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarrero Materiales Carpinteria 02 Puertas Cuartos Terraza', 18.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-24', 'Acarrero Materiales Carpinteria 02 Puertas Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarrero Materiales Carpinteria 02 Puertas Cuartos Terraza' AND date = '2025-12-24'
);

-- 2329. Viaticos - Compra de Pan 05 Unds + 01 Tarro de Leche
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Tarro de Leche', 3.5, 'expense', 'Viaticos', '2025-12-25', 'Compra de Pan 05 Unds + 01 Tarro de Leche'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Tarro de Leche' AND date = '2025-12-25'
);

-- 2330. Internet - Pago de Plan Win Dic 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Win Dic 2025', 69.0, 'expense', 'Internet', '2025-12-25', 'Pago de Plan Win Dic 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Plan Win Dic 2025' AND date = '2025-12-25'
);

-- 2331. Pago de Servicios Publicos - Pago Consumo de Agua Potable Dic 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Dic 2025', 3.4, 'expense', 'Pago de Servicios Publicos', '2025-12-25', 'Pago Consumo de Agua Potable Dic 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Dic 2025' AND date = '2025-12-25'
);

-- 2332. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2025', 63.2, 'expense', 'Pago de Servicios Publicos', '2025-12-25', 'Pago Consumo de Energia Electrica Nov y Dic 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2025' AND date = '2025-12-25'
);

-- 2333. Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As +. Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As +. Compras en Supermercados Mass', 40.0, 'expense', 'Viaticos', '2025-12-26', 'Compra de Pan 05 Unds + Compras en Mcdo Bs As +. Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As +. Compras en Supermercados Mass' AND date = '2025-12-26'
);

-- 2334. Habilitacion de Infraestructura - Corte de Filo de 02 Puertas / Pago Mano de Obra Carpinteria 02 Puertas Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Corte de Filo de 02 Puertas / Pago Mano de Obra Carpinteria 02 Puertas Cuartos Terraza', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-26', 'Corte de Filo de 02 Puertas / Pago Mano de Obra Carpinteria 02 Puertas Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Corte de Filo de 02 Puertas / Pago Mano de Obra Carpinteria 02 Puertas Cuartos Terraza' AND date = '2025-12-26'
);

-- 2335. Viaticos - Compra de Pan 05 Unds + 01 Combinado + 01 Agua Mineral
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Combinado + 01 Agua Mineral', 15.0, 'expense', 'Viaticos', '2025-12-27', 'Compra de Pan 05 Unds + 01 Combinado + 01 Agua Mineral'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Combinado + 01 Agua Mineral' AND date = '2025-12-27'
);

-- 2336. Habilitacion de Infraestructura - Compra 12 Tornillos / Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 12 Tornillos / Materiales Carpinteria 02 Cuartos Terraza', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-27', 'Compra 12 Tornillos / Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 12 Tornillos / Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-27'
);

-- 2337. Habilitacion de Infraestructura - Compra 05 Clanos de Acero 1" / Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 05 Clanos de Acero 1" / Materiales Carpinteria 02 Cuartos Terraza', 1.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-27', 'Compra 05 Clanos de Acero 1" / Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 05 Clanos de Acero 1" / Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-27'
);

-- 2338. Habilitacion de Infraestructura - 03 Tapacantos / Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 03 Tapacantos / Materiales Carpinteria 02 Cuartos Terraza', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-27', '03 Tapacantos / Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 03 Tapacantos / Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-27'
);

-- 2339. Habilitacion de Infraestructura - 01 Chapa de Bola / Materiales Carpinteria 02 Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Chapa de Bola / Materiales Carpinteria 02 Cuartos Terraza', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-27', '01 Chapa de Bola / Materiales Carpinteria 02 Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Chapa de Bola / Materiales Carpinteria 02 Cuartos Terraza' AND date = '2025-12-27'
);

-- 2340. Habilitacion de Infraestructura - Agujeros para Chapas / Pago Mano de Obra Carpinteria 02 Puertas Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Agujeros para Chapas / Pago Mano de Obra Carpinteria 02 Puertas Cuartos Terraza', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-27', 'Agujeros para Chapas / Pago Mano de Obra Carpinteria 02 Puertas Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Agujeros para Chapas / Pago Mano de Obra Carpinteria 02 Puertas Cuartos Terraza' AND date = '2025-12-27'
);

-- 2341. Habilitacion de Infraestructura - Pago Mano de Obra Carpinteria Instalacion 02 Puertas Cuartos Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Carpinteria Instalacion 02 Puertas Cuartos Terraza', 80.0, 'expense', 'Habilitacion de Infraestructura', '2025-12-27', 'Pago Mano de Obra Carpinteria Instalacion 02 Puertas Cuartos Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Carpinteria Instalacion 02 Puertas Cuartos Terraza' AND date = '2025-12-27'
);

-- 2342. Viaticos - Compra de Pan 05 Unds + 02 Combinados + 01 Inka Cola 01 Lt + 01 Inka Cola 500 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 02 Combinados + 01 Inka Cola 01 Lt + 01 Inka Cola 500 ml', 37.0, 'expense', 'Viaticos', '2025-12-28', 'Compra de Pan 05 Unds + 02 Combinados + 01 Inka Cola 01 Lt + 01 Inka Cola 500 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 02 Combinados + 01 Inka Cola 01 Lt + 01 Inka Cola 500 ml' AND date = '2025-12-28'
);

-- 2343. Equipos, Perifericos y Accesorios - 01 Pala 2"
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - 01 Pala 2"', 4.5, 'expense', 'Equipos, Perifericos y Accesorios', '2025-12-28', '01 Pala 2"'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - 01 Pala 2"' AND date = '2025-12-28'
);

-- 2344. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-12-29', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2025-12-29'
);

-- 2345. Mascotas - Arena para Gatos 100 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Arena para Gatos 100 Kg', 75.0, 'expense', 'Mascotas', '2025-12-29', 'Arena para Gatos 100 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Arena para Gatos 100 Kg' AND date = '2025-12-29'
);

-- 2346. Viaticos - Compra 01 Bebida 03 Lts + 01 Snack 190 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Bebida 03 Lts + 01 Snack 190 gr', 10.0, 'expense', 'Viaticos', '2025-12-30', 'Compra 01 Bebida 03 Lts + 01 Snack 190 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Bebida 03 Lts + 01 Snack 190 gr' AND date = '2025-12-30'
);

-- 2347. Articulos Personales - 08 Tornillos + 08 Arandelas para Cama de 02 Plazas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - 08 Tornillos + 08 Arandelas para Cama de 02 Plazas', 15.0, 'expense', 'Articulos Personales', '2025-12-30', '08 Tornillos + 08 Arandelas para Cama de 02 Plazas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - 08 Tornillos + 08 Arandelas para Cama de 02 Plazas' AND date = '2025-12-30'
);

-- 2348. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-12-31', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2025-12-31'
);

-- 2349. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-01-01', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2026-01-01'
);

-- 2350. Viaticos - Compra de Pan 05 Unds + 02 Cachangas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 02 Cachangas', 4.0, 'expense', 'Viaticos', '2026-01-02', 'Compra de Pan 05 Unds + 02 Cachangas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 02 Cachangas' AND date = '2026-01-02'
);

-- 2351. Viaticos - Compra de Pan 05 Unds + 01 Combinado + 01 Bebida Inka Kola 625 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Combinado + 01 Bebida Inka Kola 625 ml', 18.0, 'expense', 'Viaticos', '2026-01-03', 'Compra de Pan 05 Unds + 01 Combinado + 01 Bebida Inka Kola 625 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Combinado + 01 Bebida Inka Kola 625 ml' AND date = '2026-01-03'
);

-- 2352. Viaticos - 01 Paneton 700 gr + 01 Pack con 30 Huevos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Paneton 700 gr + 01 Pack con 30 Huevos', 20.9, 'expense', 'Viaticos', '2026-01-04', '01 Paneton 700 gr + 01 Pack con 30 Huevos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Paneton 700 gr + 01 Pack con 30 Huevos' AND date = '2026-01-04'
);

-- 2353. Materiales de Limpieza - 01 Hisopo para SSHH
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Hisopo para SSHH', 5.5, 'expense', 'Materiales de Limpieza', '2026-01-04', '01 Hisopo para SSHH'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Hisopo para SSHH' AND date = '2026-01-04'
);

-- 2354. Articulos Personales - Copia de 04 llaves Puertas de 4to Nivel Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Copia de 04 llaves Puertas de 4to Nivel Terraza', 11.0, 'expense', 'Articulos Personales', '2026-01-04', 'Copia de 04 llaves Puertas de 4to Nivel Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Copia de 04 llaves Puertas de 4to Nivel Terraza' AND date = '2026-01-04'
);

-- 2355. Equipos, Perifericos y Accesorios - Manenimiento Sillas / 01 Punto de Soldadura
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Manenimiento Sillas / 01 Punto de Soldadura', 10.0, 'expense', 'Equipos, Perifericos y Accesorios', '2026-01-04', 'Manenimiento Sillas / 01 Punto de Soldadura'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Manenimiento Sillas / 01 Punto de Soldadura' AND date = '2026-01-04'
);

-- 2356. Viaticos - Compra de Pan 10 Unds + 01 Chicharron
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Unds + 01 Chicharron', 12.0, 'expense', 'Viaticos', '2026-01-05', 'Compra de Pan 10 Unds + 01 Chicharron'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 10 Unds + 01 Chicharron' AND date = '2026-01-05'
);

-- 2357. Viaticos - 01 Bebida Inca Kola 625 ml + 01 Aeropuerto
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Bebida Inca Kola 625 ml + 01 Aeropuerto', 15.0, 'expense', 'Viaticos', '2026-01-06', '01 Bebida Inca Kola 625 ml + 01 Aeropuerto'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Bebida Inca Kola 625 ml + 01 Aeropuerto' AND date = '2026-01-06'
);

-- 2358. Depositos Bancarios - Deposito  Yape Matricula + 1a Mensualidad / Oratoria y Liderazgo Personal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito  Yape Matricula + 1a Mensualidad / Oratoria y Liderazgo Personal', 250.0, 'expense', 'Depositos Bancarios', '2026-01-06', 'Deposito  Yape Matricula + 1a Mensualidad / Oratoria y Liderazgo Personal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito  Yape Matricula + 1a Mensualidad / Oratoria y Liderazgo Personal' AND date = '2026-01-06'
);

-- 2359. Mascotas - Acarreo de Arena para Gatos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Acarreo de Arena para Gatos', 67.0, 'expense', 'Mascotas', '2026-01-06', 'Acarreo de Arena para Gatos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Acarreo de Arena para Gatos' AND date = '2026-01-06'
);

-- 2360. Equipos, Perifericos y Accesorios - Materiales Tendedero de Ropa en Terraza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Materiales Tendedero de Ropa en Terraza', 15.0, 'expense', 'Equipos, Perifericos y Accesorios', '2026-01-06', 'Materiales Tendedero de Ropa en Terraza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Materiales Tendedero de Ropa en Terraza' AND date = '2026-01-06'
);

-- 2361. Habilitacion de Infraestructura - Vidrios Ventana Cuarto de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Vidrios Ventana Cuarto de 4to Nivel', 60.0, 'expense', 'Habilitacion de Infraestructura', '2026-01-06', 'Vidrios Ventana Cuarto de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Vidrios Ventana Cuarto de 4to Nivel' AND date = '2026-01-06'
);

-- 2362. Habilitacion de Infraestructura - Mano de Obra Punto de Soldadura peldaño de Escaleras Metalicas 2do a 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra Punto de Soldadura peldaño de Escaleras Metalicas 2do a 3er Nivel', 10.0, 'expense', 'Habilitacion de Infraestructura', '2026-01-06', 'Mano de Obra Punto de Soldadura peldaño de Escaleras Metalicas 2do a 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra Punto de Soldadura peldaño de Escaleras Metalicas 2do a 3er Nivel' AND date = '2026-01-06'
);

-- 2363. Habilitacion de Infraestructura - Vidrios Ventana Cuarto de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Vidrios Ventana Cuarto de 4to Nivel', 60.0, 'expense', 'Habilitacion de Infraestructura', '2026-01-07', 'Vidrios Ventana Cuarto de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Vidrios Ventana Cuarto de 4to Nivel' AND date = '2026-01-07'
);

-- 2364. Viaticos - Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Supermercados Mass', 12.3, 'expense', 'Viaticos', '2026-01-08', 'Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Supermercados Mass' AND date = '2026-01-08'
);

-- 2365. Equipos, Perifericos y Accesorios - Compra 01 Adaptador para Laptop Macbook Air M4
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Adaptador para Laptop Macbook Air M4', 35.0, 'expense', 'Equipos, Perifericos y Accesorios', '2026-01-08', 'Compra 01 Adaptador para Laptop Macbook Air M4'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Adaptador para Laptop Macbook Air M4' AND date = '2026-01-08'
);

-- 2366. Esparcimiento - Compra de 01 Ron Black derek 700 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra de 01 Ron Black derek 700 ml', 13.9, 'expense', 'Esparcimiento', '2026-01-08', 'Compra de 01 Ron Black derek 700 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra de 01 Ron Black derek 700 ml' AND date = '2026-01-08'
);

-- 2367. Pasajes - Mototaxi para Cevicheria
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Mototaxi para Cevicheria', 3.0, 'expense', 'Pasajes', '2026-01-09', 'Mototaxi para Cevicheria'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Mototaxi para Cevicheria' AND date = '2026-01-09'
);

-- 2368. Viaticos - Compra de Pan 10 Unds + 01 Combinado + 01 Ceviche + 01 Cerveza Pilsen
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Unds + 01 Combinado + 01 Ceviche + 01 Cerveza Pilsen', 53.0, 'expense', 'Viaticos', '2026-01-09', 'Compra de Pan 10 Unds + 01 Combinado + 01 Ceviche + 01 Cerveza Pilsen'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 10 Unds + 01 Combinado + 01 Ceviche + 01 Cerveza Pilsen' AND date = '2026-01-09'
);

-- 2369. Materiales de Limpieza- 01 Esponja + 01 Esponja Alambrada
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 2.0, 'expense', 'Materiales de Limpieza', '2026-01-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2026-01-09'
);

-- 2370. Gastos Medicos - 02 Sal de Andrees / Ginocchio M Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - 02 Sal de Andrees / Ginocchio M Karla', 1.6, 'expense', 'Gastos Medicos', '2026-01-09', '02 Sal de Andrees / Ginocchio M Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - 02 Sal de Andrees / Ginocchio M Karla' AND date = '2026-01-09'
);

-- 2371. Esparcimiento - 01 Ceviche + 01 Cerveza Pilsen
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - 01 Ceviche + 01 Cerveza Pilsen', 39.0, 'expense', 'Esparcimiento', '2026-01-09', '01 Ceviche + 01 Cerveza Pilsen'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - 01 Ceviche + 01 Cerveza Pilsen' AND date = '2026-01-09'
);

-- 2372. Viaticos - Compra 01 Tarro de Lecha + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Tarro de Lecha + Compras en Mcdo Bs As', 27.0, 'expense', 'Viaticos', '2026-01-10', 'Compra 01 Tarro de Lecha + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Tarro de Lecha + Compras en Mcdo Bs As' AND date = '2026-01-10'
);

-- 2373. Depositos Bancarios - Deposito  Yape Matricula + 1a Mensualidad / Oratoria y Liderazgo Personal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito  Yape Matricula + 1a Mensualidad / Oratoria y Liderazgo Personal', 300.0, 'expense', 'Depositos Bancarios', '2026-01-10', 'Deposito  Yape Matricula + 1a Mensualidad / Oratoria y Liderazgo Personal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito  Yape Matricula + 1a Mensualidad / Oratoria y Liderazgo Personal' AND date = '2026-01-10'
);

-- 2374. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-01-11', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2026-01-11'
);

-- 2375. Depositos Bancarios - Alquileres de Inmuebles - Alquiler de Local Medio Computo / 06 Semanas de Clases
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres de Inmuebles - Alquiler de Local Medio Computo / 06 Semanas de Clases', 1600.0, 'expense', 'Depositos Bancarios', '2026-01-11', 'Alquileres de Inmuebles - Alquiler de Local Medio Computo / 06 Semanas de Clases'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Alquileres de Inmuebles - Alquiler de Local Medio Computo / 06 Semanas de Clases' AND date = '2026-01-11'
);

-- 2376. Materiales de Oficina - 02 Packs de Stickers
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - 02 Packs de Stickers', 4.0, 'expense', 'Materiales de Oficina', '2026-01-11', '02 Packs de Stickers'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Oficina - 02 Packs de Stickers' AND date = '2026-01-11'
);

-- 2377. Articulos Personales - 01 Jarra de Vidrio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - 01 Jarra de Vidrio', 18.0, 'expense', 'Articulos Personales', '2026-01-11', '01 Jarra de Vidrio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - 01 Jarra de Vidrio' AND date = '2026-01-11'
);

-- 2378. Viaticos - Compra 02 Menus + 01 Procion de Wantans
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 02 Menus + 01 Procion de Wantans', 30.0, 'expense', 'Viaticos', '2026-01-12', 'Compra 02 Menus + 01 Procion de Wantans'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 02 Menus + 01 Procion de Wantans' AND date = '2026-01-12'
);

-- 2379. Esparcimiento
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento', 11.9, 'expense', 'Esparcimiento', '2026-01-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento' AND date = '2026-01-12'
);

-- 2380. Viaticos - 02 Cachangas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 02 Cachangas', 3.0, 'expense', 'Viaticos', '2026-01-13', '02 Cachangas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 02 Cachangas' AND date = '2026-01-13'
);

-- 2381. Viaticos - Compra de Pan 05 Unds + Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Compras en Supermercados Mass', 32.8, 'expense', 'Viaticos', '2026-01-14', 'Compra de Pan 05 Unds + Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Compras en Supermercados Mass' AND date = '2026-01-14'
);

-- 2382. Esparcimiento - Compra 01 Ron Cartavio 700 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Ron Cartavio 700 ml', 23.5, 'expense', 'Esparcimiento', '2026-01-14', 'Compra 01 Ron Cartavio 700 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 01 Ron Cartavio 700 ml' AND date = '2026-01-14'
);

-- 2383. Viaticos - Compra de Pan 10 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Unds', 2.0, 'expense', 'Viaticos', '2026-01-15', 'Compra de Pan 10 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 10 Unds' AND date = '2026-01-15'
);

-- 2384. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 180.0, 'expense', 'Depositos Bancarios', '2026-01-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2026-01-15'
);

-- 2385. Viaticos - Compra de Pan 10 Unds + 01 Tarro de Leche
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Unds + 01 Tarro de Leche', 4.5, 'expense', 'Viaticos', '2026-01-16', 'Compra de Pan 10 Unds + 01 Tarro de Leche'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 10 Unds + 01 Tarro de Leche' AND date = '2026-01-16'
);

-- 2386. Devolucion de Prestamos - Reposicion de Tarjeta Bco Continental de Cuellar V Monica Teresa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Reposicion de Tarjeta Bco Continental de Cuellar V Monica Teresa', 25.0, 'expense', 'Devolucion de Prestamos', '2026-01-16', 'Reposicion de Tarjeta Bco Continental de Cuellar V Monica Teresa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Reposicion de Tarjeta Bco Continental de Cuellar V Monica Teresa' AND date = '2026-01-16'
);

-- 2387. Viaticos - Compra de Pan 05 Unds + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Menu', 11.0, 'expense', 'Viaticos', '2026-01-17', 'Compra de Pan 05 Unds + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Menu' AND date = '2026-01-17'
);

-- 2388. Depositos Bancarios - Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel / Ramos V Teofano Magno
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel / Ramos V Teofano Magno', 1000.0, 'expense', 'Depositos Bancarios', '2026-01-17', 'Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel / Ramos V Teofano Magno'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel / Ramos V Teofano Magno' AND date = '2026-01-17'
);

-- 2389. Depositos Bancarios - Alquileres de Inmuebles - Cuarto 3er Nivel / Ramos V Teofano Magno
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres de Inmuebles - Cuarto 3er Nivel / Ramos V Teofano Magno', 400.0, 'expense', 'Depositos Bancarios', '2026-01-17', 'Alquileres de Inmuebles - Cuarto 3er Nivel / Ramos V Teofano Magno'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Alquileres de Inmuebles - Cuarto 3er Nivel / Ramos V Teofano Magno' AND date = '2026-01-17'
);

-- 2390. Pago de Servicios Publicos - Pago A Cta Energia Electrica Dic 2025 - Ene 2026 / Chifa Way Sek
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago A Cta Energia Electrica Dic 2025 - Ene 2026 / Chifa Way Sek', 140.0, 'expense', 'Pago de Servicios Publicos', '2026-01-17', 'Pago A Cta Energia Electrica Dic 2025 - Ene 2026 / Chifa Way Sek'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago A Cta Energia Electrica Dic 2025 - Ene 2026 / Chifa Way Sek' AND date = '2026-01-17'
);

-- 2391. Internet - Pago Suscripcion Anual Hostinger Cloud
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago Suscripcion Anual Hostinger Cloud', 331.8, 'expense', 'Internet', '2026-01-17', 'Pago Suscripcion Anual Hostinger Cloud'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago Suscripcion Anual Hostinger Cloud' AND date = '2026-01-17'
);

-- 2392. Internet - Pago Suscripcion Anual Hostinger Reserva de Dominio para Educa Digital
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago Suscripcion Anual Hostinger Reserva de Dominio para Educa Digital', 15.34, 'expense', 'Internet', '2026-01-17', 'Pago Suscripcion Anual Hostinger Reserva de Dominio para Educa Digital'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago Suscripcion Anual Hostinger Reserva de Dominio para Educa Digital' AND date = '2026-01-17'
);

-- 2393. Internet - Pago Suscripcion Anual Hostinger Reserva de Dominio para eShop
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago Suscripcion Anual Hostinger Reserva de Dominio para eShop', 5.1, 'expense', 'Internet', '2026-01-17', 'Pago Suscripcion Anual Hostinger Reserva de Dominio para eShop'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago Suscripcion Anual Hostinger Reserva de Dominio para eShop' AND date = '2026-01-17'
);

-- 2394. Internet - Pago Suscripcion Mensual TeraBox Ampliacion 02 Tb Disco Virtual
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago Suscripcion Mensual TeraBox Ampliacion 02 Tb Disco Virtual', 6.64, 'expense', 'Internet', '2026-01-17', 'Pago Suscripcion Mensual TeraBox Ampliacion 02 Tb Disco Virtual'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago Suscripcion Mensual TeraBox Ampliacion 02 Tb Disco Virtual' AND date = '2026-01-17'
);

-- 2395. Equipos, Perifericos y Accesorios - 01 Trajeta Memoria SD SanDisk 32 Gb
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - 01 Trajeta Memoria SD SanDisk 32 Gb', 26.0, 'expense', 'Equipos, Perifericos y Accesorios', '2026-01-17', '01 Trajeta Memoria SD SanDisk 32 Gb'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - 01 Trajeta Memoria SD SanDisk 32 Gb' AND date = '2026-01-17'
);

-- 2396. Viaticos - Compra de Pan 10 Unds + 1/4 de Pollo a la Brasa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Unds + 1/4 de Pollo a la Brasa', 20.0, 'expense', 'Viaticos', '2026-01-18', 'Compra de Pan 10 Unds + 1/4 de Pollo a la Brasa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 10 Unds + 1/4 de Pollo a la Brasa' AND date = '2026-01-18'
);

-- 2397. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Dic 2025 - Ene 2026
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Dic 2025 - Ene 2026', 196.6, 'expense', 'Pago de Servicios Publicos', '2026-01-18', 'Pago Consumo de Energia Electrica Dic 2025 - Ene 2026'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Dic 2025 - Ene 2026' AND date = '2026-01-18'
);

-- 2398. Internet - Pago de Plan Win Ene 2026
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Win Ene 2026', 69.0, 'expense', 'Internet', '2026-01-18', 'Pago de Plan Win Ene 2026'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Plan Win Ene 2026' AND date = '2026-01-18'
);

-- 2399. Devolucion de Prestamos - Pago de 4a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de 4a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")', 265.0, 'expense', 'Devolucion de Prestamos', '2026-01-18', 'Pago de 4a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago de 4a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")' AND date = '2026-01-18'
);

-- 2400. Viaticos - Compra de Pan 05 Unds + 01 Bebida Inca Kola 625 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Bebida Inca Kola 625 ml', 6.0, 'expense', 'Viaticos', '2026-01-19', 'Compra de Pan 05 Unds + 01 Bebida Inca Kola 625 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Bebida Inca Kola 625 ml' AND date = '2026-01-19'
);

-- 2401. Pago de Servicios Publicos - Pago Consumo de Agua Potable Ene 2026
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Ene 2026', 3.4, 'expense', 'Pago de Servicios Publicos', '2026-01-19', 'Pago Consumo de Agua Potable Ene 2026'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Ene 2026' AND date = '2026-01-19'
);

-- 2402. Devolucion de Prestamos - Pago 2a Cuota Prestamo Compartamos S/. 6,000.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago 2a Cuota Prestamo Compartamos S/. 6,000.00.=', 660.0, 'expense', 'Devolucion de Prestamos', '2026-01-19', 'Pago 2a Cuota Prestamo Compartamos S/. 6,000.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago 2a Cuota Prestamo Compartamos S/. 6,000.00.=' AND date = '2026-01-19'
);

-- 2403. Viaticos - Compra de Pan 05 Unds 
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-01-20', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2026-01-20'
);

-- 2404. Viaticos - Compra de Pan 05 Unds + 02 Tamales + 02 Menus + 01 Tapper de Plastico + 01 Arroz Chaufa con Carne
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 02 Tamales + 02 Menus + 01 Tapper de Plastico + 01 Arroz Chaufa con Carne', 40.0, 'expense', 'Viaticos', '2026-01-21', 'Compra de Pan 05 Unds + 02 Tamales + 02 Menus + 01 Tapper de Plastico + 01 Arroz Chaufa con Carne'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 02 Tamales + 02 Menus + 01 Tapper de Plastico + 01 Arroz Chaufa con Carne' AND date = '2026-01-21'
);

-- 2405. Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As + 1/2 Porcion de Wantan + 01 Bebida Inka Kola 625 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As + 1/2 Porcion de Wantan + 01 Bebida Inka Kola 625 ml', 55.2, 'expense', 'Viaticos', '2026-01-22', 'Compra de Pan 05 Unds + Compras en Mcdo Bs As + 1/2 Porcion de Wantan + 01 Bebida Inka Kola 625 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As + 1/2 Porcion de Wantan + 01 Bebida Inka Kola 625 ml' AND date = '2026-01-22'
);

-- 2406. Pasajes - Mototaxi de Ginocchio M Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Mototaxi de Ginocchio M Karla', 4.0, 'expense', 'Pasajes', '2026-01-23', 'Mototaxi de Ginocchio M Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Mototaxi de Ginocchio M Karla' AND date = '2026-01-23'
);

-- 2407. Viaticos - Compra de Pan 05 Unds + 01 Aeropuerto compartido de Ginocchio M Karla +  01 Bebida Coca Cola 01 Lt
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Aeropuerto compartido de Ginocchio M Karla +  01 Bebida Coca Cola 01 Lt', 19.0, 'expense', 'Viaticos', '2026-01-23', 'Compra de Pan 05 Unds + 01 Aeropuerto compartido de Ginocchio M Karla +  01 Bebida Coca Cola 01 Lt'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Aeropuerto compartido de Ginocchio M Karla +  01 Bebida Coca Cola 01 Lt' AND date = '2026-01-23'
);

-- 2408. Habilitacion de Infraestructura - Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Colocacion de Puerta Madera 02 Hojas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Colocacion de Puerta Madera 02 Hojas', 44.66, 'expense', 'Habilitacion de Infraestructura', '2026-01-23', 'Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Colocacion de Puerta Madera 02 Hojas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Colocacion de Puerta Madera 02 Hojas' AND date = '2026-01-23'
);

-- 2409. Habilitacion de Infraestructura - Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Colocacion de Puerta Madera 02 Hojas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Colocacion de Puerta Madera 02 Hojas', 500.0, 'expense', 'Habilitacion de Infraestructura', '2026-01-23', 'Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Colocacion de Puerta Madera 02 Hojas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Colocacion de Puerta Madera 02 Hojas' AND date = '2026-01-23'
);

-- 2410. Habilitacion de Infraestructura - Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Colocacion de Puerta Madera 02 Hojas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Colocacion de Puerta Madera 02 Hojas', 55.0, 'expense', 'Habilitacion de Infraestructura', '2026-01-23', 'Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Colocacion de Puerta Madera 02 Hojas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra  01 Puerta Metalica 02 Hojas + Refaccion y Colocacion de Puerta Madera 02 Hojas' AND date = '2026-01-23'
);

-- 2411. Alquileres de Inmuebles - Suite en Cabaña Dorada / Playa El Dorado
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Inmuebles - Suite en Cabaña Dorada / Playa El Dorado', 200.0, 'expense', 'Alquileres de Inmuebles', '2026-01-24', 'Suite en Cabaña Dorada / Playa El Dorado'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Alquileres de Inmuebles - Suite en Cabaña Dorada / Playa El Dorado' AND date = '2026-01-24'
);

-- 2412. Pasajes - Pasajes a Playa El Dorado
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Pasajes a Playa El Dorado', 15.0, 'expense', 'Pasajes', '2026-01-25', 'Pasajes a Playa El Dorado'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Pasajes a Playa El Dorado' AND date = '2026-01-25'
);

-- 2413. Viaticos - Compra 01 Aceite Vegetal 01 Lt
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Aceite Vegetal 01 Lt', 10.5, 'expense', 'Viaticos', '2026-01-25', 'Compra 01 Aceite Vegetal 01 Lt'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Aceite Vegetal 01 Lt' AND date = '2026-01-25'
);

-- 2414. Articulos Personales - Compra 01 Par Lentes de Sol
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra 01 Par Lentes de Sol', 30.0, 'expense', 'Articulos Personales', '2026-01-25', 'Compra 01 Par Lentes de Sol'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra 01 Par Lentes de Sol' AND date = '2026-01-25'
);

-- 2415. Esparcimiento - Compra 01 Pack Cervezas Malta 06 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Pack Cervezas Malta 06 Unds', 23.5, 'expense', 'Esparcimiento', '2026-01-25', 'Compra 01 Pack Cervezas Malta 06 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 01 Pack Cervezas Malta 06 Unds' AND date = '2026-01-25'
);

-- 2416. Pasajes - Pasajes desde Playa El Dorado + Pasajes a Casa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Pasajes desde Playa El Dorado + Pasajes a Casa', 6.0, 'expense', 'Pasajes', '2026-01-26', 'Pasajes desde Playa El Dorado + Pasajes a Casa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Pasajes desde Playa El Dorado + Pasajes a Casa' AND date = '2026-01-26'
);

-- 2417. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-01-26', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2026-01-26'
);

-- 2418. Devolucion de Prestamos - Credito Yape del 27 Dic 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Credito Yape del 27 Dic 2025', 84.9, 'expense', 'Devolucion de Prestamos', '2026-01-26', 'Credito Yape del 27 Dic 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Credito Yape del 27 Dic 2025' AND date = '2026-01-26'
);

-- 2419. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-01-27', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2026-01-27'
);

-- 2420. Viaticos - Compra de Pan 05 Unds + 01 Tarro de Leche + 02 Aji Escabeches
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Tarro de Leche + 02 Aji Escabeches', 4.0, 'expense', 'Viaticos', '2026-01-28', 'Compra de Pan 05 Unds + 01 Tarro de Leche + 02 Aji Escabeches'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Tarro de Leche + 02 Aji Escabeches' AND date = '2026-01-28'
);

-- 2421. Habilitacion de Infraestructura - Reposicion de Canaleta para Gonzales R Richard
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Reposicion de Canaleta para Gonzales R Richard', 45.0, 'expense', 'Habilitacion de Infraestructura', '2026-01-28', 'Reposicion de Canaleta para Gonzales R Richard'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Reposicion de Canaleta para Gonzales R Richard' AND date = '2026-01-28'
);

-- 2422. Viaticos - Compra de Pan 05 Unds + 02 Cachangas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 02 Cachangas', 4.0, 'expense', 'Viaticos', '2026-01-29', 'Compra de Pan 05 Unds + 02 Cachangas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 02 Cachangas' AND date = '2026-01-29'
);

-- 2423. Habilitacion de Infraestructura - 02 Clavos de 2 1/2" + 09 Tornillos Autoperforantes de 1" / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Clavos de 2 1/2" + 09 Tornillos Autoperforantes de 1" / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel', 2.8, 'expense', 'Habilitacion de Infraestructura', '2026-01-29', '02 Clavos de 2 1/2" + 09 Tornillos Autoperforantes de 1" / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Clavos de 2 1/2" + 09 Tornillos Autoperforantes de 1" / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel' AND date = '2026-01-29'
);

-- 2424. Habilitacion de Infraestructura - 01 Lija 80 + 01 Lija 120 / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Lija 80 + 01 Lija 120 / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel', 5.5, 'expense', 'Habilitacion de Infraestructura', '2026-01-29', '01 Lija 80 + 01 Lija 120 / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Lija 80 + 01 Lija 120 / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel' AND date = '2026-01-29'
);

-- 2425. Habilitacion de Infraestructura - 01 Tubo 2 x 2" 1.5 mm 6 mts +  06 Bisagras / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Tubo 2 x 2" 1.5 mm 6 mts +  06 Bisagras / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel', 86.0, 'expense', 'Habilitacion de Infraestructura', '2026-01-29', '01 Tubo 2 x 2" 1.5 mm 6 mts +  06 Bisagras / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Tubo 2 x 2" 1.5 mm 6 mts +  06 Bisagras / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel' AND date = '2026-01-29'
);

-- 2426. Habilitacion de Infraestructura - 02 Picaportes / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Picaportes / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel', 16.0, 'expense', 'Habilitacion de Infraestructura', '2026-01-29', '02 Picaportes / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Picaportes / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel' AND date = '2026-01-29'
);

-- 2427. Viaticos - Compra de Pan 05 Unds 
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-01-30', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2026-01-30'
);

-- 2428. Habilitacion de Infraestructura - 03 Bisagras + 18 Tornillos / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 03 Bisagras + 18 Tornillos / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel', 15.5, 'expense', 'Habilitacion de Infraestructura', '2026-01-30', '03 Bisagras + 18 Tornillos / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 03 Bisagras + 18 Tornillos / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel' AND date = '2026-01-30'
);

-- 2429. Habilitacion de Infraestructura - 03 Bisagras + 18 Tornillos / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 03 Bisagras + 18 Tornillos / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel', 1.0, 'expense', 'Habilitacion de Infraestructura', '2026-01-30', '03 Bisagras + 18 Tornillos / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 03 Bisagras + 18 Tornillos / Materiales Carpinteria - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel' AND date = '2026-01-30'
);

-- 2430. Habilitacion de Infraestructura - Pago de Mano de Obra - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel', 80.0, 'expense', 'Habilitacion de Infraestructura', '2026-01-30', 'Pago de Mano de Obra - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra - Colocacion de Puerta Intermedia en Pasadizo 4to Nivel' AND date = '2026-01-30'
);

-- 2431. Devolucion de Prestamos - Ginocchio M Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Ginocchio M Karla', 23.0, 'expense', 'Devolucion de Prestamos', '2026-01-30', 'Ginocchio M Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Ginocchio M Karla' AND date = '2026-01-30'
);

-- 2432. Viaticos - Compra de Pan 05 Unds + 01 Aeropuerto + 01 Inca Kola 625 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Aeropuerto + 01 Inca Kola 625 ml', 18.0, 'expense', 'Viaticos', '2026-01-31', 'Compra de Pan 05 Unds + 01 Aeropuerto + 01 Inca Kola 625 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Aeropuerto + 01 Inca Kola 625 ml' AND date = '2026-01-31'
);

-- 2433. Depositos Bancarios - Alquiler de Inmuebles / Restaurant Chifa Lucmin
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquiler de Inmuebles / Restaurant Chifa Lucmin', 1000.0, 'expense', 'Depositos Bancarios', '2026-01-31', 'Alquiler de Inmuebles / Restaurant Chifa Lucmin'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Alquiler de Inmuebles / Restaurant Chifa Lucmin' AND date = '2026-01-31'
);

-- 2434. Viaticos - Compra de Pan 05 Unds + 01 Bebida Cool 03 Lts + 01 Snack Piqueo 190 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Bebida Cool 03 Lts + 01 Snack Piqueo 190 gr', 11.8, 'expense', 'Viaticos', '2026-02-01', 'Compra de Pan 05 Unds + 01 Bebida Cool 03 Lts + 01 Snack Piqueo 190 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Bebida Cool 03 Lts + 01 Snack Piqueo 190 gr' AND date = '2026-02-01'
);

-- 2435. Viaticos - Compra de Pan 05 Unds + 01 Porcion deWantan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Porcion deWantan', 11.0, 'expense', 'Viaticos', '2026-02-02', 'Compra de Pan 05 Unds + 01 Porcion deWantan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Porcion deWantan' AND date = '2026-02-02'
);

-- 2436. Depositos Bancarios - Alquiler de Inmuebles / Restaurant Chifa Lucmin
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquiler de Inmuebles / Restaurant Chifa Lucmin', 1000.0, 'expense', 'Depositos Bancarios', '2026-02-02', 'Alquiler de Inmuebles / Restaurant Chifa Lucmin'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Alquiler de Inmuebles / Restaurant Chifa Lucmin' AND date = '2026-02-02'
);

-- 2437. Llamadas Telefonicas - Recarga Celular 9 61862207
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 61862207', 3.0, 'expense', 'Llamadas Telefonicas', '2026-02-02', 'Recarga Celular 9 61862207'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 61862207' AND date = '2026-02-02'
);

-- 2438. Habilitacion de Infraestructura - Reposicion de Canaleta para Gonzales R Richard
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Reposicion de Canaleta para Gonzales R Richard', 25.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', 'Reposicion de Canaleta para Gonzales R Richard'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Reposicion de Canaleta para Gonzales R Richard' AND date = '2026-02-02'
);

-- 2439. Habilitacion de Infraestructura - 01 Cincel corte Concreto / Materiales para Demolicion de Murete 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Cincel corte Concreto / Materiales para Demolicion de Murete 2do Nivel', 19.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', '01 Cincel corte Concreto / Materiales para Demolicion de Murete 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Cincel corte Concreto / Materiales para Demolicion de Murete 2do Nivel' AND date = '2026-02-02'
);

-- 2440. Habilitacion de Infraestructura - 01 Bonflex / Materiales Carpinteria Metalica Puerta Acceso 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Bonflex / Materiales Carpinteria Metalica Puerta Acceso 4to Nivel', 15.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', '01 Bonflex / Materiales Carpinteria Metalica Puerta Acceso 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Bonflex / Materiales Carpinteria Metalica Puerta Acceso 4to Nivel' AND date = '2026-02-02'
);

-- 2441. Habilitacion de Infraestructura - 01 Disco Corte Segmentado Norton / Materiales para Demolicion de Murete 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Disco Corte Segmentado Norton / Materiales para Demolicion de Murete 2do Nivel', 17.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', '01 Disco Corte Segmentado Norton / Materiales para Demolicion de Murete 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Disco Corte Segmentado Norton / Materiales para Demolicion de Murete 2do Nivel' AND date = '2026-02-02'
);

-- 2442. Habilitacion de Infraestructura - Retiro de Escombros / 04 Sacos de Rafia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Retiro de Escombros / 04 Sacos de Rafia', 6.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', 'Retiro de Escombros / 04 Sacos de Rafia'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Retiro de Escombros / 04 Sacos de Rafia' AND date = '2026-02-02'
);

-- 2443. Habilitacion de Infraestructura - Retiro de Escombros / 04 Sacos de Rafia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Retiro de Escombros / 04 Sacos de Rafia', 6.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', 'Retiro de Escombros / 04 Sacos de Rafia'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Retiro de Escombros / 04 Sacos de Rafia' AND date = '2026-02-02'
);

-- 2444. Habilitacion de Infraestructura - 01 Caja Ceramicos Porcelananto Negro / Ceramicos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Caja Ceramicos Porcelananto Negro / Ceramicos 2do Nivel', 52.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', '01 Caja Ceramicos Porcelananto Negro / Ceramicos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Caja Ceramicos Porcelananto Negro / Ceramicos 2do Nivel' AND date = '2026-02-02'
);

-- 2445. Habilitacion de Infraestructura - 01 Bolsa Pegamento Trebol 20 Kg / Ceramicos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Bolsa Pegamento Trebol 20 Kg / Ceramicos 2do Nivel', 18.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', '01 Bolsa Pegamento Trebol 20 Kg / Ceramicos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Bolsa Pegamento Trebol 20 Kg / Ceramicos 2do Nivel' AND date = '2026-02-02'
);

-- 2446. Habilitacion de Infraestructura - 01 Pegamento Oatey 32 Oz / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Pegamento Oatey 32 Oz / Materiales Sanitarios / 2do Nivel - Local Comercial', 45.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', '01 Pegamento Oatey 32 Oz / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Pegamento Oatey 32 Oz / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-02'
);

-- 2447. Habilitacion de Infraestructura - 02 Tubos de 1/2" para Agua / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Tubos de 1/2" para Agua / Materiales Sanitarios / 2do Nivel - Local Comercial', 20.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', '02 Tubos de 1/2" para Agua / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Tubos de 1/2" para Agua / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-02'
);

-- 2448. Habilitacion de Infraestructura - 08 Uniones de 1/2" / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 08 Uniones de 1/2" / Materiales Sanitarios / 2do Nivel - Local Comercial', 12.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', '08 Uniones de 1/2" / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 08 Uniones de 1/2" / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-02'
);

-- 2449. Habilitacion de Infraestructura - 08 Codos 90 grados 1/2" / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 08 Codos 90 grados 1/2" / Materiales Sanitarios / 2do Nivel - Local Comercial', 12.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', '08 Codos 90 grados 1/2" / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 08 Codos 90 grados 1/2" / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-02'
);

-- 2450. Habilitacion de Infraestructura - 01 Llave de Paso / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Llave de Paso / Materiales Sanitarios / 2do Nivel - Local Comercial', 15.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', '01 Llave de Paso / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Llave de Paso / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-02'
);

-- 2451. Habilitacion de Infraestructura - Pasajes para Acarreo de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pasajes para Acarreo de Materiales', 5.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', 'Pasajes para Acarreo de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pasajes para Acarreo de Materiales' AND date = '2026-02-02'
);

-- 2452. Habilitacion de Infraestructura - Acarreo de Escombros
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Escombros', 50.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', 'Acarreo de Escombros'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarreo de Escombros' AND date = '2026-02-02'
);

-- 2453. Habilitacion de Infraestructura - Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + Instalaciones Sanitarias + Colocacion Campana
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + Instalaciones Sanitarias + Colocacion Campana', 500.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', 'Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + Instalaciones Sanitarias + Colocacion Campana'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + Instalaciones Sanitarias + Colocacion Campana' AND date = '2026-02-02'
);

-- 2454. Habilitacion de Infraestructura - Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + Instalaciones Sanitarias + Colocacion Campana
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + Instalaciones Sanitarias + Colocacion Campana', 200.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', 'Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + Instalaciones Sanitarias + Colocacion Campana'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + Instalaciones Sanitarias + Colocacion Campana' AND date = '2026-02-02'
);

-- 2455. Habilitacion de Infraestructura - Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + Instalaciones Sanitarias + Colocacion Campana
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + Instalaciones Sanitarias + Colocacion Campana', 78.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-02', 'Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + Instalaciones Sanitarias + Colocacion Campana'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Retiro 04 Paños Vidrio + Demolicion Murete + Instalaciones Sanitarias + Colocacion Campana' AND date = '2026-02-02'
);

-- 2456. Viaticos - Compra de Pan 05 Unds + 02 Ceviches + 02 Helados
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 02 Ceviches + 02 Helados', 37.0, 'expense', 'Viaticos', '2026-02-03', 'Compra de Pan 05 Unds + 02 Ceviches + 02 Helados'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 02 Ceviches + 02 Helados' AND date = '2026-02-03'
);

-- 2457. Habilitacion de Infraestructura - 01 Tee de 4" a 2" / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Tee de 4" a 2" / Materiales Sanitarios / 2do Nivel - Local Comercial', 10.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '01 Tee de 4" a 2" / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Tee de 4" a 2" / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2458. Habilitacion de Infraestructura - 01 Tubo 2" / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Tubo 2" / Materiales Sanitarios / 2do Nivel - Local Comercial', 10.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '01 Tubo 2" / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Tubo 2" / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2459. Habilitacion de Infraestructura - 01 Abrazadera / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Abrazadera / Materiales Sanitarios / 2do Nivel - Local Comercial', 4.5, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '01 Abrazadera / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Abrazadera / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2460. Habilitacion de Infraestructura - 02 Tarugos Naranja / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Tarugos Naranja / Materiales Sanitarios / 2do Nivel - Local Comercial', 0.4, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '02 Tarugos Naranja / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Tarugos Naranja / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2461. Habilitacion de Infraestructura - 02 Spack de 6 x 40 / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Spack de 6 x 40 / Materiales Sanitarios / 2do Nivel - Local Comercial', 0.5, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '02 Spack de 6 x 40 / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Spack de 6 x 40 / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2462. Habilitacion de Infraestructura - 02 Codos 2" 45 grados / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Codos 2" 45 grados / Materiales Sanitarios / 2do Nivel - Local Comercial', 4.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '02 Codos 2" 45 grados / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Codos 2" 45 grados / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2463. Habilitacion de Infraestructura - 01 Gl Thinner Super Chemica / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Gl Thinner Super Chemica / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 28.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '01 Gl Thinner Super Chemica / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Gl Thinner Super Chemica / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-03'
);

-- 2464. Habilitacion de Infraestructura - 01 Gl Pintura Super Gloss Aluminio Fino / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Gl Pintura Super Gloss Aluminio Fino / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 76.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '01 Gl Pintura Super Gloss Aluminio Fino / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Gl Pintura Super Gloss Aluminio Fino / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-03'
);

-- 2465. Habilitacion de Infraestructura - 01 Chapa Forte 240 / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Chapa Forte 240 / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 69.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '01 Chapa Forte 240 / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Chapa Forte 240 / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-03'
);

-- 2466. Habilitacion de Infraestructura - 01 Enchufe - Materiales Electricos / Corte y desbaste Instalaciones Sanitarias 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Enchufe - Materiales Electricos / Corte y desbaste Instalaciones Sanitarias 2do Nivel', 1.5, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '01 Enchufe - Materiales Electricos / Corte y desbaste Instalaciones Sanitarias 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Enchufe - Materiales Electricos / Corte y desbaste Instalaciones Sanitarias 2do Nivel' AND date = '2026-02-03'
);

-- 2467. Habilitacion de Infraestructura - 01 Angulo 3/4 x 1/8" - Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Angulo 3/4 x 1/8" - Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 24.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '01 Angulo 3/4 x 1/8" - Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Angulo 3/4 x 1/8" - Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-03'
);

-- 2468. Habilitacion de Infraestructura - 02 Discos Flap - Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Discos Flap - Materiales Sanitarios / 2do Nivel - Local Comercial', 10.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '02 Discos Flap - Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Discos Flap - Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2469. Habilitacion de Infraestructura - 01 Reduccion de 3/4" a 1/2" - Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Reduccion de 3/4" a 1/2" - Materiales Sanitarios / 2do Nivel - Local Comercial', 2.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '01 Reduccion de 3/4" a 1/2" - Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Reduccion de 3/4" a 1/2" - Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2470. Habilitacion de Infraestructura - 01 Seccion de Tubo 2" - Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Seccion de Tubo 2" - Materiales Sanitarios / 2do Nivel - Local Comercial', 4.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '01 Seccion de Tubo 2" - Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Seccion de Tubo 2" - Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2471. Habilitacion de Infraestructura - 01 Fresa de 05" - Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Fresa de 05" - Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 23.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '01 Fresa de 05" - Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Fresa de 05" - Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-03'
);

-- 2472. Habilitacion de Infraestructura - 02 Discos de Corte 4 1/2" - Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Discos de Corte 4 1/2" - Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 10.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '02 Discos de Corte 4 1/2" - Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Discos de Corte 4 1/2" - Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-03'
);

-- 2473. Habilitacion de Infraestructura - 02 Abrazaderas 2" / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Abrazaderas 2" / Materiales Sanitarios / 2do Nivel - Local Comercial', 8.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '02 Abrazaderas 2" / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Abrazaderas 2" / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2474. Habilitacion de Infraestructura - 02 Codos 90 grados 2" / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Codos 90 grados 2" / Materiales Sanitarios / 2do Nivel - Local Comercial', 4.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '02 Codos 90 grados 2" / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Codos 90 grados 2" / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2475. Habilitacion de Infraestructura - 03 Codos 90 grados 2" / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 03 Codos 90 grados 2" / Materiales Sanitarios / 2do Nivel - Local Comercial', 6.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '03 Codos 90 grados 2" / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 03 Codos 90 grados 2" / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2476. Habilitacion de Infraestructura - 01 Tee 2" / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Tee 2" / Materiales Sanitarios / 2do Nivel - Local Comercial', 3.5, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', '01 Tee 2" / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Tee 2" / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-03'
);

-- 2477. Habilitacion de Infraestructura - Mano de Obra - Vidrios Retiro e Instalacion para Campana + Ducto  2do Nivel / A Cta 100 Pendiente 100
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra - Vidrios Retiro e Instalacion para Campana + Ducto  2do Nivel / A Cta 100 Pendiente 100', 100.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-03', 'Mano de Obra - Vidrios Retiro e Instalacion para Campana + Ducto  2do Nivel / A Cta 100 Pendiente 100'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra - Vidrios Retiro e Instalacion para Campana + Ducto  2do Nivel / A Cta 100 Pendiente 100' AND date = '2026-02-03'
);

-- 2478. Habilitacion de Infraestructura - 01 Saco de Rafia / Materiales para Acarreo de Materiales / Ceramicos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Saco de Rafia / Materiales para Acarreo de Materiales / Ceramicos 2do Nivel', 1.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '01 Saco de Rafia / Materiales para Acarreo de Materiales / Ceramicos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Saco de Rafia / Materiales para Acarreo de Materiales / Ceramicos 2do Nivel' AND date = '2026-02-04'
);

-- 2479. Habilitacion de Infraestructura - 08 Kg de Cemento / Materiales Sanitarios + Ceramicos / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 08 Kg de Cemento / Materiales Sanitarios + Ceramicos / 2do Nivel - Local Comercial', 4.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '08 Kg de Cemento / Materiales Sanitarios + Ceramicos / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 08 Kg de Cemento / Materiales Sanitarios + Ceramicos / 2do Nivel - Local Comercial' AND date = '2026-02-04'
);

-- 2480. Habilitacion de Infraestructura - 01 Lata de Arena Fina / Materiales Sanitarios + Ceramicos / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Lata de Arena Fina / Materiales Sanitarios + Ceramicos / 2do Nivel - Local Comercial', 7.5, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '01 Lata de Arena Fina / Materiales Sanitarios + Ceramicos / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Lata de Arena Fina / Materiales Sanitarios + Ceramicos / 2do Nivel - Local Comercial' AND date = '2026-02-04'
);

-- 2481. Habilitacion de Infraestructura - 01 Cachimbo de 04 a 02" / Materiales Sanitarios + Ceramicos / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Cachimbo de 04 a 02" / Materiales Sanitarios + Ceramicos / 2do Nivel - Local Comercial', 4.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '01 Cachimbo de 04 a 02" / Materiales Sanitarios + Ceramicos / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Cachimbo de 04 a 02" / Materiales Sanitarios + Ceramicos / 2do Nivel - Local Comercial' AND date = '2026-02-04'
);

-- 2482. Habilitacion de Infraestructura -01 Badilejo /  Materiales para Ceramicos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Badilejo /  Materiales para Ceramicos 2do Nivel', 9.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '01 Badilejo /  Materiales para Ceramicos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Badilejo /  Materiales para Ceramicos 2do Nivel' AND date = '2026-02-04'
);

-- 2483. Habilitacion de Infraestructura - 02 Trampas para Lavadero / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Trampas para Lavadero / Materiales Sanitarios / 2do Nivel - Local Comercial', 31.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '02 Trampas para Lavadero / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Trampas para Lavadero / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-04'
);

-- 2484. Habilitacion de Infraestructura - 02 Tarugos Naranja / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Tarugos Naranja / Materiales Sanitarios / 2do Nivel - Local Comercial', 0.4, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '02 Tarugos Naranja / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Tarugos Naranja / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-04'
);

-- 2485. Habilitacion de Infraestructura - 02 Discos de Corte / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Discos de Corte / Materiales Sanitarios / 2do Nivel - Local Comercial', 10.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '02 Discos de Corte / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Discos de Corte / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-04'
);

-- 2486. Habilitacion de Infraestructura - 01 Mt Tubo de 2" / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Mt Tubo de 2" / Materiales Sanitarios / 2do Nivel - Local Comercial', 4.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '01 Mt Tubo de 2" / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Mt Tubo de 2" / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-04'
);

-- 2487. Habilitacion de Infraestructura - 01 Disco de Corte 4" Norton para Madera / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Disco de Corte 4" Norton para Madera / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 12.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '01 Disco de Corte 4" Norton para Madera / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Disco de Corte 4" Norton para Madera / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-04'
);

-- 2488. Habilitacion de Infraestructura - 01 Tubo de 03 x 1 1//2" / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Tubo de 03 x 1 1//2" / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 35.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '01 Tubo de 03 x 1 1//2" / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Tubo de 03 x 1 1//2" / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-04'
);

-- 2489. Habilitacion de Infraestructura - 02 Picaportes N# 04 / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Picaportes N# 04 / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 20.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '02 Picaportes N# 04 / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Picaportes N# 04 / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-04'
);

-- 2490. Habilitacion de Infraestructura - 01 Picaportes N# 03 / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Picaportes N# 03 / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 9.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '01 Picaportes N# 03 / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Picaportes N# 03 / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-04'
);

-- 2491. Habilitacion de Infraestructura - 01 Perfil de Aluminio / Materiales para Ceramicos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Perfil de Aluminio / Materiales para Ceramicos 2do Nivel', 11.5, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '01 Perfil de Aluminio / Materiales para Ceramicos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Perfil de Aluminio / Materiales para Ceramicos 2do Nivel' AND date = '2026-02-04'
);

-- 2492. Habilitacion de Infraestructura - 01 Abrazadera 03" / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Abrazadera 03" / Materiales Sanitarios / 2do Nivel - Local Comercial', 5.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '01 Abrazadera 03" / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Abrazadera 03" / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-04'
);

-- 2493. Habilitacion de Infraestructura - 02 Tarugos Naranjas / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Tarugos Naranjas / Materiales Sanitarios / 2do Nivel - Local Comercial', 0.4, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '02 Tarugos Naranjas / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Tarugos Naranjas / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-04'
);

-- 2494. Habilitacion de Infraestructura - 02 Tornillos 5 x 60 / Materiales Sanitarios / 2do Nivel - Local Comercial
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Tornillos 5 x 60 / Materiales Sanitarios / 2do Nivel - Local Comercial', 0.5, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', '02 Tornillos 5 x 60 / Materiales Sanitarios / 2do Nivel - Local Comercial'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Tornillos 5 x 60 / Materiales Sanitarios / 2do Nivel - Local Comercial' AND date = '2026-02-04'
);

-- 2495. Habilitacion de Infraestructura - Pasajes para Acarreo de Materiales / Ceramicos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pasajes para Acarreo de Materiales / Ceramicos 2do Nivel', 3.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-04', 'Pasajes para Acarreo de Materiales / Ceramicos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pasajes para Acarreo de Materiales / Ceramicos 2do Nivel' AND date = '2026-02-04'
);

-- 2496. Pasajes - Mototaxi desde Mcd Bs As hacia Casa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Mototaxi desde Mcd Bs As hacia Casa', 2.6, 'expense', 'Pasajes', '2026-02-05', 'Mototaxi desde Mcd Bs As hacia Casa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Mototaxi desde Mcd Bs As hacia Casa' AND date = '2026-02-05'
);

-- 2497. Viaticos - Compra 10 Unds de Pan + Cachitos + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 10 Unds de Pan + Cachitos + Compras en Mcdo Bs As', 33.0, 'expense', 'Viaticos', '2026-02-05', 'Compra 10 Unds de Pan + Cachitos + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 10 Unds de Pan + Cachitos + Compras en Mcdo Bs As' AND date = '2026-02-05'
);

-- 2498. Mascotas - Compra 01 Saco de Comida Gatos x 15 Kg MiMascot 
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra 01 Saco de Comida Gatos x 15 Kg MiMascot', 85.0, 'expense', 'Mascotas', '2026-02-05', 'Compra 01 Saco de Comida Gatos x 15 Kg MiMascot'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra 01 Saco de Comida Gatos x 15 Kg MiMascot' AND date = '2026-02-05'
);

-- 2499. Habilitacion de Infraestructura - 01 Gl Pintura Base Gris / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Gl Pintura Base Gris / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 60.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-05', '01 Gl Pintura Base Gris / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Gl Pintura Base Gris / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-05'
);

-- 2500. Habilitacion de Infraestructura - 01 Masilla Bonflex / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Masilla Bonflex / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 15.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-05', '01 Masilla Bonflex / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Masilla Bonflex / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-05'
);
