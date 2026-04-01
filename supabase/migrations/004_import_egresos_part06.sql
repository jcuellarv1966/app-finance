-- SQL Script para agregar transacciones de egresos (Lote 6/6)
-- Generado: 2026-03-31
--
-- IMPORTANTE: Reemplaza 'ad25f1b8-2247-45b4-9b12-e6991fb71899' con tu UUID real
--
-- Transacciones: 2501 - 2637
-- Total en este lote: 137

-- Transacciones de tipo 'expense' (gastos)
--------------------------------------------------

-- 2501. Habilitacion de Infraestructura - 02 Lijas 60 para Fe / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Lijas 60 para Fe / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel', 5.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-05', '02 Lijas 60 para Fe / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Lijas 60 para Fe / Materiales para Carpinteria Metalica / Puerta Acceso de 4to Nivel' AND date = '2026-02-05'
);

-- 2502. Viaticos - 01 Chaufa + 01 Bebida Personal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Chaufa + 01 Bebida Personal', 14.0, 'expense', 'Viaticos', '2026-02-06', '01 Chaufa + 01 Bebida Personal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Chaufa + 01 Bebida Personal' AND date = '2026-02-06'
);

-- 2503. Resarcimiento para Terceros - Reintegro de Alquileres - Por Akquikleres de Local que no se usa los Sabados Tardes / Rodriguez B Yerson
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Resarcimiento para Terceros - Reintegro de Alquileres - Por Akquikleres de Local que no se usa los Sabados Tardes / Rodriguez B Yerson', 200.0, 'expense', 'Resarcimiento para Terceros', '2026-02-06', 'Reintegro de Alquileres - Por Akquikleres de Local que no se usa los Sabados Tardes / Rodriguez B Yerson'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Resarcimiento para Terceros - Reintegro de Alquileres - Por Akquikleres de Local que no se usa los Sabados Tardes / Rodriguez B Yerson' AND date = '2026-02-06'
);

-- 2504. Habilitacion de Infraestructura - Pago Mano de Obra Demoliciones / Columneta 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Demoliciones / Columneta 3er Nivel', 130.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-06', 'Pago Mano de Obra Demoliciones / Columneta 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Demoliciones / Columneta 3er Nivel' AND date = '2026-02-06'
);

-- 2505. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 8.5, 'expense', 'Pasajes', '2026-02-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2026-02-07'
);

-- 2506. Viaticos - Compra 05 Unds de Pan + 01 Menu + Cancha Perlada 500 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 05 Unds de Pan + 01 Menu + Cancha Perlada 500 gr', 15.0, 'expense', 'Viaticos', '2026-02-07', 'Compra 05 Unds de Pan + 01 Menu + Cancha Perlada 500 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 05 Unds de Pan + 01 Menu + Cancha Perlada 500 gr' AND date = '2026-02-07'
);

-- 2507. Materiales de Oficina - 01 Lapicero Tinta Seca
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - 01 Lapicero Tinta Seca', 0.7, 'expense', 'Materiales de Oficina', '2026-02-07', '01 Lapicero Tinta Seca'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Oficina - 01 Lapicero Tinta Seca' AND date = '2026-02-07'
);

-- 2508. Equipos, Perifericos y Accesorios - 01 Remachadora con Accesorios / Instalacion de Campana Extractora Local Pequeño 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - 01 Remachadora con Accesorios / Instalacion de Campana Extractora Local Pequeño 2do Nivel', 27.5, 'expense', 'Equipos, Perifericos y Accesorios', '2026-02-07', '01 Remachadora con Accesorios / Instalacion de Campana Extractora Local Pequeño 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - 01 Remachadora con Accesorios / Instalacion de Campana Extractora Local Pequeño 2do Nivel' AND date = '2026-02-07'
);

-- 2509. Habilitacion de Infraestructura - 01 Disco Corte Asaki - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Disco Corte Asaki - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel', 4.5, 'expense', 'Habilitacion de Infraestructura', '2026-02-07', '01 Disco Corte Asaki - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Disco Corte Asaki - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel' AND date = '2026-02-07'
);

-- 2510. Habilitacion de Infraestructura - 01 Disco Flap  - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Disco Flap  - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel', 5.5, 'expense', 'Habilitacion de Infraestructura', '2026-02-07', '01 Disco Flap  - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Disco Flap  - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel' AND date = '2026-02-07'
);

-- 2511. Habilitacion de Infraestructura - 04 Bisagras de 2" - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 04 Bisagras de 2" - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel', 8.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-07', '04 Bisagras de 2" - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 04 Bisagras de 2" - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel' AND date = '2026-02-07'
);

-- 2512. Prestamos a Terceros - 04 Armmelas 2" / Materiales Instalacion de Campana Extractora Local Pequeño
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - 04 Armmelas 2" / Materiales Instalacion de Campana Extractora Local Pequeño', 8.0, 'expense', 'Prestamos a Terceros', '2026-02-07', '04 Armmelas 2" / Materiales Instalacion de Campana Extractora Local Pequeño'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - 04 Armmelas 2" / Materiales Instalacion de Campana Extractora Local Pequeño' AND date = '2026-02-07'
);

-- 2513. Prestamos a Terceros - 08 Tarugos Fisher / Materiales Instalacion de Campana Extractora Local Pequeño
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - 08 Tarugos Fisher / Materiales Instalacion de Campana Extractora Local Pequeño', 1.6, 'expense', 'Prestamos a Terceros', '2026-02-07', '08 Tarugos Fisher / Materiales Instalacion de Campana Extractora Local Pequeño'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - 08 Tarugos Fisher / Materiales Instalacion de Campana Extractora Local Pequeño' AND date = '2026-02-07'
);

-- 2514. Prestamos a Terceros - 01 Disco de Corte / Materiales Instalacion de Campana Extractora Local Pequeño
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - 01 Disco de Corte / Materiales Instalacion de Campana Extractora Local Pequeño', 4.5, 'expense', 'Prestamos a Terceros', '2026-02-07', '01 Disco de Corte / Materiales Instalacion de Campana Extractora Local Pequeño'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - 01 Disco de Corte / Materiales Instalacion de Campana Extractora Local Pequeño' AND date = '2026-02-07'
);

-- 2515. Prestamos a Terceros - 04 Arandelas / Materiales Instalacion de Campana Extractora Local Pequeño
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - 04 Arandelas / Materiales Instalacion de Campana Extractora Local Pequeño', 1.0, 'expense', 'Prestamos a Terceros', '2026-02-07', '04 Arandelas / Materiales Instalacion de Campana Extractora Local Pequeño'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - 04 Arandelas / Materiales Instalacion de Campana Extractora Local Pequeño' AND date = '2026-02-07'
);

-- 2516. Prestamos a Terceros - 04 Pernos 1/4" x 1/2" C/C / Materiales Instalacion de Campana Extractora Local Pequeño
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - 04 Pernos 1/4" x 1/2" C/C / Materiales Instalacion de Campana Extractora Local Pequeño', 2.8, 'expense', 'Prestamos a Terceros', '2026-02-07', '04 Pernos 1/4" x 1/2" C/C / Materiales Instalacion de Campana Extractora Local Pequeño'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - 04 Pernos 1/4" x 1/2" C/C / Materiales Instalacion de Campana Extractora Local Pequeño' AND date = '2026-02-07'
);

-- 2517. Prestamos a Terceros - 08 Mts de Cadena 3/16" / Materiales Instalacion de Campana Extractora Local Pequeño
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - 08 Mts de Cadena 3/16" / Materiales Instalacion de Campana Extractora Local Pequeño', 56.0, 'expense', 'Prestamos a Terceros', '2026-02-07', '08 Mts de Cadena 3/16" / Materiales Instalacion de Campana Extractora Local Pequeño'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - 08 Mts de Cadena 3/16" / Materiales Instalacion de Campana Extractora Local Pequeño' AND date = '2026-02-07'
);

-- 2518. Habilitacion de Infraestructura - 01 Plancha Drywall RH / Materiales Columneta 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Plancha Drywall RH / Materiales Columneta 3er Nivel', 44.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-07', '01 Plancha Drywall RH / Materiales Columneta 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Plancha Drywall RH / Materiales Columneta 3er Nivel' AND date = '2026-02-07'
);

-- 2519. Habilitacion de Infraestructura - 100 Tornillos 1 x 6 Punta Broca para Drywall / Materiales Columneta 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 100 Tornillos 1 x 6 Punta Broca para Drywall / Materiales Columneta 3er Nivel', 5.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-07', '100 Tornillos 1 x 6 Punta Broca para Drywall / Materiales Columneta 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 100 Tornillos 1 x 6 Punta Broca para Drywall / Materiales Columneta 3er Nivel' AND date = '2026-02-07'
);

-- 2520. Habilitacion de Infraestructura - 02 Parantes Metalicos / Materiales Columneta 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Parantes Metalicos / Materiales Columneta 3er Nivel', 23.6, 'expense', 'Habilitacion de Infraestructura', '2026-02-07', '02 Parantes Metalicos / Materiales Columneta 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Parantes Metalicos / Materiales Columneta 3er Nivel' AND date = '2026-02-07'
);

-- 2521. Habilitacion de Infraestructura - 200 Tornillos 1 x 6 Punta Broca para Drywall / Materiales Columneta 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 200 Tornillos 1 x 6 Punta Broca para Drywall / Materiales Columneta 3er Nivel', 10.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-07', '200 Tornillos 1 x 6 Punta Broca para Drywall / Materiales Columneta 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 200 Tornillos 1 x 6 Punta Broca para Drywall / Materiales Columneta 3er Nivel' AND date = '2026-02-07'
);

-- 2522. Habilitacion de Infraestructura - 100  Tornillos de 1" con Cabeza Punto Cruz / Materiales Columneta 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 100  Tornillos de 1" con Cabeza Punto Cruz / Materiales Columneta 3er Nivel', 7.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-07', '100  Tornillos de 1" con Cabeza Punto Cruz / Materiales Columneta 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 100  Tornillos de 1" con Cabeza Punto Cruz / Materiales Columneta 3er Nivel' AND date = '2026-02-07'
);

-- 2523. Habilitacion de Infraestructura - 01 Cinta Masketing 1" - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Cinta Masketing 1" - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel', 4.5, 'expense', 'Habilitacion de Infraestructura', '2026-02-07', '01 Cinta Masketing 1" - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Cinta Masketing 1" - Materiales Carpintera / Puerta Metalica acceso a 4to Nivel' AND date = '2026-02-07'
);

-- 2524. Habilitacion de Infraestructura - Acarreo de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 5.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-07', 'Acarreo de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarreo de Materiales' AND date = '2026-02-07'
);

-- 2525. Prestamos a Terceros - Pago de Mano de Obra Instalacion de Campana Extractora Local Pequeño 2do Nivel / A Cta 100 Pendiente 80
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pago de Mano de Obra Instalacion de Campana Extractora Local Pequeño 2do Nivel / A Cta 100 Pendiente 80', 100.0, 'expense', 'Prestamos a Terceros', '2026-02-07', 'Pago de Mano de Obra Instalacion de Campana Extractora Local Pequeño 2do Nivel / A Cta 100 Pendiente 80'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pago de Mano de Obra Instalacion de Campana Extractora Local Pequeño 2do Nivel / A Cta 100 Pendiente 80' AND date = '2026-02-07'
);

-- 2526. Habilitacion de Infraestructura - Pago de Mano de Obra Puerta Metalica acceso a 4to Nivel / A Cta 200 Pendiente 50
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Puerta Metalica acceso a 4to Nivel / A Cta 200 Pendiente 50', 200.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-07', 'Pago de Mano de Obra Puerta Metalica acceso a 4to Nivel / A Cta 200 Pendiente 50'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Puerta Metalica acceso a 4to Nivel / A Cta 200 Pendiente 50' AND date = '2026-02-07'
);

-- 2527. Habilitacion de Infraestructura - Pago de Mano de Obra Carpinteria / Puerta Metalica acceso a 4to Nivel - Calderon L Jhon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Carpinteria / Puerta Metalica acceso a 4to Nivel - Calderon L Jhon', 50.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-07', 'Pago de Mano de Obra Carpinteria / Puerta Metalica acceso a 4to Nivel - Calderon L Jhon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Carpinteria / Puerta Metalica acceso a 4to Nivel - Calderon L Jhon' AND date = '2026-02-07'
);

-- 2528. Esparcimiento - 1/2 Pollo a la Brasa + 01 Jarra de Jugo Maracuya
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - 1/2 Pollo a la Brasa + 01 Jarra de Jugo Maracuya', 59.0, 'expense', 'Esparcimiento', '2026-02-07', '1/2 Pollo a la Brasa + 01 Jarra de Jugo Maracuya'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - 1/2 Pollo a la Brasa + 01 Jarra de Jugo Maracuya' AND date = '2026-02-07'
);

-- 2529. Habilitacion de Infraestructura - 01 Picaporte N# 03 / Materiales para Carpinteria Metalica - Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Picaporte N# 03 / Materiales para Carpinteria Metalica - Puerta Acceso de 4to Nivel', 6.5, 'expense', 'Habilitacion de Infraestructura', '2026-02-08', '01 Picaporte N# 03 / Materiales para Carpinteria Metalica - Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Picaporte N# 03 / Materiales para Carpinteria Metalica - Puerta Acceso de 4to Nivel' AND date = '2026-02-08'
);

-- 2530. Habilitacion de Infraestructura - 01 Disco de Corte Norton / Materiales para Carpinteria Metalica - Puerta Acceso de 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Disco de Corte Norton / Materiales para Carpinteria Metalica - Puerta Acceso de 4to Nivel', 5.5, 'expense', 'Habilitacion de Infraestructura', '2026-02-08', '01 Disco de Corte Norton / Materiales para Carpinteria Metalica - Puerta Acceso de 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Disco de Corte Norton / Materiales para Carpinteria Metalica - Puerta Acceso de 4to Nivel' AND date = '2026-02-08'
);

-- 2531. Habilitacion de Infraestructura - Pago de Mano de Obra Puerta Metalica acceso a 4to Nivel / Pago de Saldo Pendiente
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Puerta Metalica acceso a 4to Nivel / Pago de Saldo Pendiente', 50.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-08', 'Pago de Mano de Obra Puerta Metalica acceso a 4to Nivel / Pago de Saldo Pendiente'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Puerta Metalica acceso a 4to Nivel / Pago de Saldo Pendiente' AND date = '2026-02-08'
);

-- 2532. Viaticos - Compra de 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Menu', 10.0, 'expense', 'Viaticos', '2026-02-09', 'Compra de 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Menu' AND date = '2026-02-09'
);

-- 2533. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 830.0, 'expense', 'Depositos Bancarios', '2026-02-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2026-02-09'
);

-- 2534. Prestamos a Terceros - Materiales para Instalacion de Campana Extractora Local Pequeño 2do Nivel / Inquilino Caballero M Luis Fernando
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materiales para Instalacion de Campana Extractora Local Pequeño 2do Nivel / Inquilino Caballero M Luis Fernando', 350.0, 'expense', 'Prestamos a Terceros', '2026-02-09', 'Materiales para Instalacion de Campana Extractora Local Pequeño 2do Nivel / Inquilino Caballero M Luis Fernando'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Materiales para Instalacion de Campana Extractora Local Pequeño 2do Nivel / Inquilino Caballero M Luis Fernando' AND date = '2026-02-09'
);

-- 2535. Prestamos a Terceros - Transporte de Materiales para Instalacion de Tuberiras Campana Extractora 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Transporte de Materiales para Instalacion de Tuberiras Campana Extractora 2do Nivel', 20.0, 'expense', 'Prestamos a Terceros', '2026-02-09', 'Transporte de Materiales para Instalacion de Tuberiras Campana Extractora 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Transporte de Materiales para Instalacion de Tuberiras Campana Extractora 2do Nivel' AND date = '2026-02-09'
);

-- 2536. Prestamos a Terceros - Materiales para Instalacion Campana + Tuberias Local Pequeño 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materiales para Instalacion Campana + Tuberias Local Pequeño 2do Nivel', 9.5, 'expense', 'Prestamos a Terceros', '2026-02-09', 'Materiales para Instalacion Campana + Tuberias Local Pequeño 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Materiales para Instalacion Campana + Tuberias Local Pequeño 2do Nivel' AND date = '2026-02-09'
);

-- 2537. Prestamos a Terceros - Pago Mano de Obra Instalacion de Tuberias de Camapana Extractora
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pago Mano de Obra Instalacion de Tuberias de Camapana Extractora', 150.0, 'expense', 'Prestamos a Terceros', '2026-02-09', 'Pago Mano de Obra Instalacion de Tuberias de Camapana Extractora'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pago Mano de Obra Instalacion de Tuberias de Camapana Extractora' AND date = '2026-02-09'
);

-- 2538. Viaticos - Compra de 01 Menu + 01 Bebida Inca Kola 625 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Menu + 01 Bebida Inca Kola 625 ml', 15.0, 'expense', 'Viaticos', '2026-02-10', 'Compra de 01 Menu + 01 Bebida Inca Kola 625 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Menu + 01 Bebida Inca Kola 625 ml' AND date = '2026-02-10'
);

-- 2539. Gastos Medicos - Medicinas Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Medicinas Cuellar V Jorge Eduardo', 4.3, 'expense', 'Gastos Medicos', '2026-02-10', 'Medicinas Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Medicinas Cuellar V Jorge Eduardo' AND date = '2026-02-10'
);

-- 2540. Viaticos - 01 Quinua + 01 Caldo de Gallina
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Quinua + 01 Caldo de Gallina', 16.5, 'expense', 'Viaticos', '2026-02-11', '01 Quinua + 01 Caldo de Gallina'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Quinua + 01 Caldo de Gallina' AND date = '2026-02-11'
);

-- 2541. Gastos Medicos - 01 Emoliente para el Higado
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - 01 Emoliente para el Higado', 4.0, 'expense', 'Gastos Medicos', '2026-02-11', '01 Emoliente para el Higado'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - 01 Emoliente para el Higado' AND date = '2026-02-11'
);

-- 2542. Llamadas Telefonicas - Recarga de Telefono / Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Telefono / Cuellar V Jorge Eduardo', 3.0, 'expense', 'Llamadas Telefonicas', '2026-02-11', 'Recarga de Telefono / Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Telefono / Cuellar V Jorge Eduardo' AND date = '2026-02-11'
);

-- 2543. Prestamos a Terceros - Pago Mano de Obra Instalacion de Tuberias de Camapana Extractora
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pago Mano de Obra Instalacion de Tuberias de Camapana Extractora', 250.0, 'expense', 'Prestamos a Terceros', '2026-02-11', 'Pago Mano de Obra Instalacion de Tuberias de Camapana Extractora'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pago Mano de Obra Instalacion de Tuberias de Camapana Extractora' AND date = '2026-02-11'
);

-- 2544. Prestamos a Terceros - Pago Mano de Obra Instalacion de Ducto de Ventilacion
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pago Mano de Obra Instalacion de Ducto de Ventilacion', 50.0, 'expense', 'Prestamos a Terceros', '2026-02-11', 'Pago Mano de Obra Instalacion de Ducto de Ventilacion'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pago Mano de Obra Instalacion de Ducto de Ventilacion' AND date = '2026-02-11'
);

-- 2545. Viaticos - Pan 03 Unds + 01 Menu en Vittorio + 01 Agua Mineral 03 Lts + 02 Galletas de Agua
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 03 Unds + 01 Menu en Vittorio + 01 Agua Mineral 03 Lts + 02 Galletas de Agua', 16.1, 'expense', 'Viaticos', '2026-02-12', 'Pan 03 Unds + 01 Menu en Vittorio + 01 Agua Mineral 03 Lts + 02 Galletas de Agua'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 03 Unds + 01 Menu en Vittorio + 01 Agua Mineral 03 Lts + 02 Galletas de Agua' AND date = '2026-02-12'
);

-- 2546. Habilitacion de Infraestructura - Pago Mano de Obra Retiro de Escombros
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Retiro de Escombros', 15.0, 'expense', 'Habilitacion de Infraestructura', '2026-02-12', 'Pago Mano de Obra Retiro de Escombros'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Retiro de Escombros' AND date = '2026-02-12'
);

-- 2547. Viaticos - Pan 05 Unds + 01 Tarro de Leche + 01 Menu Restaurant Lucmin
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Tarro de Leche + 01 Menu Restaurant Lucmin', 9.5, 'expense', 'Viaticos', '2026-02-13', 'Pan 05 Unds + 01 Tarro de Leche + 01 Menu Restaurant Lucmin'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 01 Tarro de Leche + 01 Menu Restaurant Lucmin' AND date = '2026-02-13'
);

-- 2548. Viaticos - Pan 05 Unds + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Menu', 11.0, 'expense', 'Viaticos', '2026-02-14', 'Pan 05 Unds + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 01 Menu' AND date = '2026-02-14'
);

-- 2549. Internet - Suscripcion SimpliPDF
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Suscripcion SimpliPDF', 3.66, 'expense', 'Internet', '2026-02-14', 'Suscripcion SimpliPDF'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Suscripcion SimpliPDF' AND date = '2026-02-14'
);

-- 2550. Internet - Suscripcion SimpliPDF
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Suscripcion SimpliPDF', 3.48, 'expense', 'Internet', '2026-02-14', 'Suscripcion SimpliPDF'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Suscripcion SimpliPDF' AND date = '2026-02-14'
);

-- 2551. Viaticos - 1/2 Jarra de Jugo Granadilla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 1/2 Jarra de Jugo Granadilla', 3.5, 'expense', 'Viaticos', '2026-02-15', '1/2 Jarra de Jugo Granadilla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 1/2 Jarra de Jugo Granadilla' AND date = '2026-02-15'
);

-- 2552. Viaticos - 01 Menu + 01 Jarra Jugo de Granadilla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Menu + 01 Jarra Jugo de Granadilla', 13.5, 'expense', 'Viaticos', '2026-02-16', '01 Menu + 01 Jarra Jugo de Granadilla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Menu + 01 Jarra Jugo de Granadilla' AND date = '2026-02-16'
);

-- 2553. Viaticos - 01 Jugo de Naranja + 01 Quinua + 1/2 Porcio de Arroz + 01 Jarra Jugo de Granadilla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Jugo de Naranja + 01 Quinua + 1/2 Porcio de Arroz + 01 Jarra Jugo de Granadilla', 12.0, 'expense', 'Viaticos', '2026-02-17', '01 Jugo de Naranja + 01 Quinua + 1/2 Porcio de Arroz + 01 Jarra Jugo de Granadilla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Jugo de Naranja + 01 Quinua + 1/2 Porcio de Arroz + 01 Jarra Jugo de Granadilla' AND date = '2026-02-17'
);

-- 2554. Gastos Medicos - Medicinales Herbales para Higado Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Medicinales Herbales para Higado Cuellar V Jorge Eduardo', 38.0, 'expense', 'Gastos Medicos', '2026-02-17', 'Medicinales Herbales para Higado Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Medicinales Herbales para Higado Cuellar V Jorge Eduardo' AND date = '2026-02-17'
);

-- 2555. Internet - Pago Suscripcion Mensual TeraBox Ampliacion 02 Tb Disco Virtual
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago Suscripcion Mensual TeraBox Ampliacion 02 Tb Disco Virtual', 14.52, 'expense', 'Internet', '2026-02-17', 'Pago Suscripcion Mensual TeraBox Ampliacion 02 Tb Disco Virtual'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago Suscripcion Mensual TeraBox Ampliacion 02 Tb Disco Virtual' AND date = '2026-02-17'
);

-- 2556. Depositos Bancarios - Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel  / Ramos V Teofano Magno
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel  / Ramos V Teofano Magno', 1000.0, 'expense', 'Depositos Bancarios', '2026-02-18', 'Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel  / Ramos V Teofano Magno'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel  / Ramos V Teofano Magno' AND date = '2026-02-18'
);

-- 2557. Internet - Pago Mano de Obra Traslado de Router Plan Win desde 2do Nivl a 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago Mano de Obra Traslado de Router Plan Win desde 2do Nivl a 4to Nivel', 50.0, 'expense', 'Internet', '2026-02-18', 'Pago Mano de Obra Traslado de Router Plan Win desde 2do Nivl a 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago Mano de Obra Traslado de Router Plan Win desde 2do Nivl a 4to Nivel' AND date = '2026-02-18'
);

-- 2558. Devolucion de Prestamos - Pago de 5a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de 5a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")', 265.0, 'expense', 'Devolucion de Prestamos', '2026-02-18', 'Pago de 5a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago de 5a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")' AND date = '2026-02-18'
);

-- 2559. Devolucion de Prestamos - 3a Cuota Prestamo Compartamos S/. 6,000.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - 3a Cuota Prestamo Compartamos S/. 6,000.00.=', 664.8, 'expense', 'Devolucion de Prestamos', '2026-02-18', '3a Cuota Prestamo Compartamos S/. 6,000.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - 3a Cuota Prestamo Compartamos S/. 6,000.00.=' AND date = '2026-02-18'
);

-- 2560. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 0.7, 'expense', 'Pasajes', '2026-02-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2026-02-19'
);

-- 2561. Viaticos - 01 Raspadilla + 01 Sopa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Raspadilla + 01 Sopa', 9.0, 'expense', 'Viaticos', '2026-02-19', '01 Raspadilla + 01 Sopa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Raspadilla + 01 Sopa' AND date = '2026-02-19'
);

-- 2562. Trámites - Pago por Organizaciones Politicas Banco de la Nacion
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago por Organizaciones Politicas Banco de la Nacion', 20.3, 'expense', 'Trámites', '2026-02-19', 'Pago por Organizaciones Politicas Banco de la Nacion'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Pago por Organizaciones Politicas Banco de la Nacion' AND date = '2026-02-19'
);

-- 2563. Viaticos - 01 Sopa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Sopa', 5.0, 'expense', 'Viaticos', '2026-02-20', '01 Sopa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Sopa' AND date = '2026-02-20'
);

-- 2564. Viaticos - 01 Sopa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Sopa', 5.0, 'expense', 'Viaticos', '2026-02-21', '01 Sopa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Sopa' AND date = '2026-02-21'
);

-- 2565. Viaticos - Pan 05 Unds + 01 Sopa Wantan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Sopa Wantan', 6.0, 'expense', 'Viaticos', '2026-02-22', 'Pan 05 Unds + 01 Sopa Wantan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 01 Sopa Wantan' AND date = '2026-02-22'
);

-- 2566. Viaticos - Pan 05 Unds + 01 Combinado + 01 Bebida Inka Kola 01 Lt + 01 Sopa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Combinado + 01 Bebida Inka Kola 01 Lt + 01 Sopa', 25.0, 'expense', 'Viaticos', '2026-02-23', 'Pan 05 Unds + 01 Combinado + 01 Bebida Inka Kola 01 Lt + 01 Sopa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 01 Combinado + 01 Bebida Inka Kola 01 Lt + 01 Sopa' AND date = '2026-02-23'
);

-- 2567. Viaticos - Pan 05 Unds + 01 Sopa + Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Sopa + Pan 05 Unds', 7.0, 'expense', 'Viaticos', '2026-02-24', 'Pan 05 Unds + 01 Sopa + Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 01 Sopa + Pan 05 Unds' AND date = '2026-02-24'
);

-- 2568. Viaticos - Pan 05 Unds + 02 Huevos + 01 Sopa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 02 Huevos + 01 Sopa', 6.8, 'expense', 'Viaticos', '2026-02-25', 'Pan 05 Unds + 02 Huevos + 01 Sopa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 02 Huevos + 01 Sopa' AND date = '2026-02-25'
);

-- 2569. Viaticos - Pan 03 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 03 Unds', 0.7, 'expense', 'Viaticos', '2026-02-26', 'Pan 03 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 03 Unds' AND date = '2026-02-26'
);

-- 2570. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2026-02-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2026-02-27'
);

-- 2571. Viaticos - Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-02-27', 'Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds' AND date = '2026-02-27'
);

-- 2572. Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2026
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2026', 3.4, 'expense', 'Pago de Servicios Publicos', '2026-02-27', 'Pago Consumo de Agua Potable Feb 2026'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2026' AND date = '2026-02-27'
);

-- 2573. Internet - Pago de Plan Win Feb 2026
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Win Feb 2026', 69.0, 'expense', 'Internet', '2026-02-27', 'Pago de Plan Win Feb 2026'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Plan Win Feb 2026' AND date = '2026-02-27'
);

-- 2574. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb 2026
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb 2026', 347.8, 'expense', 'Pago de Servicios Publicos', '2026-02-27', 'Pago Consumo de Energia Electrica Feb 2026'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb 2026' AND date = '2026-02-27'
);

-- 2575. Viaticos - Pan 05 Unds + 02 Huevos + 01 Sopa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 02 Huevos + 01 Sopa', 6.8, 'expense', 'Viaticos', '2026-02-28', 'Pan 05 Unds + 02 Huevos + 01 Sopa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 02 Huevos + 01 Sopa' AND date = '2026-02-28'
);

-- 2576. Viaticos - Pan 05 Unds + 02 Huevos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 02 Huevos', 1.8, 'expense', 'Viaticos', '2026-03-01', 'Pan 05 Unds + 02 Huevos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 02 Huevos' AND date = '2026-03-01'
);

-- 2577. Viaticos - Pan 05 Unds + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Menu', 11.0, 'expense', 'Viaticos', '2026-03-02', 'Pan 05 Unds + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 01 Menu' AND date = '2026-03-02'
);

-- 2578. Depositos Bancarios - Alquileres de Inmuebles - Escuela KFG 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres de Inmuebles - Escuela KFG 3er Nivel', 500.0, 'expense', 'Depositos Bancarios', '2026-03-02', 'Alquileres de Inmuebles - Escuela KFG 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Alquileres de Inmuebles - Escuela KFG 3er Nivel' AND date = '2026-03-02'
);

-- 2579. Llamadas Telefonicas - Recarga de Celular Claro 961862207
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 961862207', 3.0, 'expense', 'Llamadas Telefonicas', '2026-03-02', 'Recarga de Celular Claro 961862207'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Celular Claro 961862207' AND date = '2026-03-02'
);

-- 2580. Alquileres de Inmuebles - Devolucion de Mes Garantia Clases Taller de Oratoria
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Inmuebles - Devolucion de Mes Garantia Clases Taller de Oratoria', 500.0, 'expense', 'Alquileres de Inmuebles', '2026-03-02', 'Devolucion de Mes Garantia Clases Taller de Oratoria'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Alquileres de Inmuebles - Devolucion de Mes Garantia Clases Taller de Oratoria' AND date = '2026-03-02'
);

-- 2581. Alquileres de Inmuebles - Devolucion de Mes Garantia Clases Taller de Oratoria
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Inmuebles - Devolucion de Mes Garantia Clases Taller de Oratoria', 200.0, 'expense', 'Alquileres de Inmuebles', '2026-03-02', 'Devolucion de Mes Garantia Clases Taller de Oratoria'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Alquileres de Inmuebles - Devolucion de Mes Garantia Clases Taller de Oratoria' AND date = '2026-03-02'
);

-- 2582. Viaticos - Compras de Viveres en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras de Viveres en Supermercados Mass', 11.9, 'expense', 'Viaticos', '2026-03-03', 'Compras de Viveres en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras de Viveres en Supermercados Mass' AND date = '2026-03-03'
);

-- 2583. Viaticos - Compras de Viveres en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras de Viveres en Supermercados Mass', 24.6, 'expense', 'Viaticos', '2026-03-05', 'Compras de Viveres en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras de Viveres en Supermercados Mass' AND date = '2026-03-05'
);

-- 2584. Viaticos - Compra de 01 Sopa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Sopa', 5.0, 'expense', 'Viaticos', '2026-03-06', 'Compra de 01 Sopa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Sopa' AND date = '2026-03-06'
);

-- 2585. Viaticos - Compra de 01 Sopa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Sopa', 5.0, 'expense', 'Viaticos', '2026-03-07', 'Compra de 01 Sopa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Sopa' AND date = '2026-03-07'
);

-- 2586. Viaticos - Compra de 01 Sopa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Sopa', 5.0, 'expense', 'Viaticos', '2026-03-08', 'Compra de 01 Sopa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Sopa' AND date = '2026-03-08'
);

-- 2587. Viaticos - 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Menu', 10.0, 'expense', 'Viaticos', '2026-03-09', '01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Menu' AND date = '2026-03-09'
);

-- 2588. Depositos Bancarios - Retiro de Cta Ahorros M/N Interbank
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Retiro de Cta Ahorros M/N Interbank', 50.0, 'expense', 'Depositos Bancarios', '2026-03-09', 'Retiro de Cta Ahorros M/N Interbank'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Retiro de Cta Ahorros M/N Interbank' AND date = '2026-03-09'
);

-- 2589. Internet - Pago de Youtube Premium Velasquez A Juana Esperanza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Velasquez A Juana Esperanza', 10.0, 'expense', 'Internet', '2026-03-09', 'Pago de Youtube Premium Velasquez A Juana Esperanza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Youtube Premium Velasquez A Juana Esperanza' AND date = '2026-03-09'
);

-- 2590. Viaticos - 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Menu', 11.0, 'expense', 'Viaticos', '2026-03-10', '01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Menu' AND date = '2026-03-10'
);

-- 2591. Viaticos - Compra de 03 Tamales + 01 Sopa + 01 Chaufa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Tamales + 01 Sopa + 01 Chaufa', 21.0, 'expense', 'Viaticos', '2026-03-11', 'Compra de 03 Tamales + 01 Sopa + 01 Chaufa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 03 Tamales + 01 Sopa + 01 Chaufa' AND date = '2026-03-11'
);

-- 2592. Viaticos - Pan 05 Unds + 05 Platanos + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 05 Platanos + 01 Menu', 12.0, 'expense', 'Viaticos', '2026-03-12', 'Pan 05 Unds + 05 Platanos + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 05 Platanos + 01 Menu' AND date = '2026-03-12'
);

-- 2593. Viaticos - Pan 05 Unds + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Menu', 11.0, 'expense', 'Viaticos', '2026-03-13', 'Pan 05 Unds + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 01 Menu' AND date = '2026-03-13'
);

-- 2594. Depositos Bancarios - Alquileres de Inmuebles - Mes Adelantado Chifa Restaurant Lunney
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres de Inmuebles - Mes Adelantado Chifa Restaurant Lunney', 1000.0, 'expense', 'Depositos Bancarios', '2026-03-13', 'Alquileres de Inmuebles - Mes Adelantado Chifa Restaurant Lunney'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Alquileres de Inmuebles - Mes Adelantado Chifa Restaurant Lunney' AND date = '2026-03-13'
);

-- 2595. Devolucion de Prestamos - Prestamo Yape
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Yape', 212.26999999999998, 'expense', 'Devolucion de Prestamos', '2026-03-13', 'Prestamo Yape'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Prestamo Yape' AND date = '2026-03-13'
);

-- 2596. Pasajes - Traslado de Menajes de Escuela KFG para desfile en CC Merca2
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Traslado de Menajes de Escuela KFG para desfile en CC Merca2', 8.0, 'expense', 'Pasajes', '2026-03-14', 'Traslado de Menajes de Escuela KFG para desfile en CC Merca2'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Traslado de Menajes de Escuela KFG para desfile en CC Merca2' AND date = '2026-03-14'
);

-- 2597. Viaticos - Pan 05 Unds + 02 Tamales + 01 Sopa de Menu + 1/2 Lt de Jugo de Granadilla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 02 Tamales + 01 Sopa de Menu + 1/2 Lt de Jugo de Granadilla', 18.5, 'expense', 'Viaticos', '2026-03-14', 'Pan 05 Unds + 02 Tamales + 01 Sopa de Menu + 1/2 Lt de Jugo de Granadilla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 02 Tamales + 01 Sopa de Menu + 1/2 Lt de Jugo de Granadilla' AND date = '2026-03-14'
);

-- 2598. Pasajes - Visita a Discoteca Callao Club
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Visita a Discoteca Callao Club', 3.0, 'expense', 'Pasajes', '2026-03-15', 'Visita a Discoteca Callao Club'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Visita a Discoteca Callao Club' AND date = '2026-03-15'
);

-- 2599. Viaticos - Pan 05 Unds + 03 Tamales + Compras en Mcdo Bs As + 01 Raspadilla + 01 Sopa de Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 03 Tamales + Compras en Mcdo Bs As + 01 Raspadilla + 01 Sopa de Menu', 51.4, 'expense', 'Viaticos', '2026-03-15', 'Pan 05 Unds + 03 Tamales + Compras en Mcdo Bs As + 01 Raspadilla + 01 Sopa de Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 03 Tamales + Compras en Mcdo Bs As + 01 Raspadilla + 01 Sopa de Menu' AND date = '2026-03-15'
);

-- 2600. Internet - MobiTrace
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - MobiTrace', 6.55, 'expense', 'Internet', '2026-03-15', 'MobiTrace'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - MobiTrace' AND date = '2026-03-15'
);

-- 2601. Viaticos - Pan 05 Unds + 03 Paltas + 02 Tamales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 03 Paltas + 02 Tamales', 8.0, 'expense', 'Viaticos', '2026-03-16', 'Pan 05 Unds + 03 Paltas + 02 Tamales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 03 Paltas + 02 Tamales' AND date = '2026-03-16'
);

-- 2602. Internet - Suscripcion Semanal a Codewall Dijital Hizmeter
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Suscripcion Semanal a Codewall Dijital Hizmeter', 14.96, 'expense', 'Internet', '2026-03-16', 'Suscripcion Semanal a Codewall Dijital Hizmeter'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Suscripcion Semanal a Codewall Dijital Hizmeter' AND date = '2026-03-16'
);

-- 2603. Internet - Suscripcion Semanal a Codewall Dijital Hizmeter
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Suscripcion Semanal a Codewall Dijital Hizmeter', 27.65, 'expense', 'Internet', '2026-03-16', 'Suscripcion Semanal a Codewall Dijital Hizmeter'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Suscripcion Semanal a Codewall Dijital Hizmeter' AND date = '2026-03-16'
);

-- 2604. Internet - Pago de  Servicios Prestados por Terceros
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de  Servicios Prestados por Terceros', 60.0, 'expense', 'Internet', '2026-03-16', 'Pago de  Servicios Prestados por Terceros'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de  Servicios Prestados por Terceros' AND date = '2026-03-16'
);

-- 2605. Viaticos - Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-03-17', 'Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds' AND date = '2026-03-17'
);

-- 2606. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.5, 'expense', 'Pasajes', '2026-03-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2026-03-18'
);

-- 2607. Viaticos - Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-03-18', 'Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds' AND date = '2026-03-18'
);

-- 2608. Depositos Bancarios - Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel / Ramos V Teofano Magno
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel / Ramos V Teofano Magno', 1000.0, 'expense', 'Depositos Bancarios', '2026-03-18', 'Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel / Ramos V Teofano Magno'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Alquileres de Inmuebles - Local Chifa Way Sek 2do Nivel / Ramos V Teofano Magno' AND date = '2026-03-18'
);

-- 2609. Devolucion de Prestamos - Pago de Adelanto en Efectivo Bco Interbank / Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de Adelanto en Efectivo Bco Interbank / Cuellar V Jorge Eduardo', 1048.0, 'expense', 'Devolucion de Prestamos', '2026-03-18', 'Pago de Adelanto en Efectivo Bco Interbank / Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago de Adelanto en Efectivo Bco Interbank / Cuellar V Jorge Eduardo' AND date = '2026-03-18'
);

-- 2610. Devolucion de Prestamos - Pago de Adelanto en Efectivo Bco Interbank / Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de Adelanto en Efectivo Bco Interbank / Cuellar V Jorge Eduardo', 6.0, 'expense', 'Devolucion de Prestamos', '2026-03-18', 'Pago de Adelanto en Efectivo Bco Interbank / Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago de Adelanto en Efectivo Bco Interbank / Cuellar V Jorge Eduardo' AND date = '2026-03-18'
);

-- 2611. Costos por Envios de Dinero - Deposto de S/. 1,046.00.= en Ct Ahorros M/N Interbank
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Envios de Dinero - Deposto de S/. 1,046.00.= en Ct Ahorros M/N Interbank', 1.0, 'expense', 'Envios de Dinero', '2026-03-18', 'Deposto de S/. 1,046.00.= en Ct Ahorros M/N Interbank'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Envios de Dinero - Deposto de S/. 1,046.00.= en Ct Ahorros M/N Interbank' AND date = '2026-03-18'
);

-- 2612. Viaticos - Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-03-19', 'Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds' AND date = '2026-03-19'
);

-- 2613. Viaticos - Pan 05 Unds + 01 Sopa de Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 01 Sopa de Menu', 6.0, 'expense', 'Viaticos', '2026-03-20', 'Pan 05 Unds + 01 Sopa de Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 01 Sopa de Menu' AND date = '2026-03-20'
);

-- 2614. Llamadas Telefonicas - Recarga Celular 961 862 207
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 961 862 207', 3.0, 'expense', 'Llamadas Telefonicas', '2026-03-20', 'Recarga Celular 961 862 207'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 961 862 207' AND date = '2026-03-20'
);

-- 2615. Viaticos - Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-03-21', 'Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds' AND date = '2026-03-21'
);

-- 2616. Viaticos - Pan 03 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 03 Unds', 0.6, 'expense', 'Viaticos', '2026-03-22', 'Pan 03 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 03 Unds' AND date = '2026-03-22'
);

-- 2617. Viaticos - Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-03-23', 'Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds' AND date = '2026-03-23'
);

-- 2618. Materiales de Limpieza - 01 Jabon de Tocador
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Jabon de Tocador', 1.5, 'expense', 'Materiales de Limpieza', '2026-03-23', '01 Jabon de Tocador'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Jabon de Tocador' AND date = '2026-03-23'
);

-- 2619. Internet - Google Goozilla Family
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Google Goozilla Family', 3.66, 'expense', 'Internet', '2026-03-23', 'Google Goozilla Family'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Google Goozilla Family' AND date = '2026-03-23'
);

-- 2620. Internet - Google Finf my Phone
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Google Finf my Phone', 2.2, 'expense', 'Internet', '2026-03-23', 'Google Finf my Phone'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Google Finf my Phone' AND date = '2026-03-23'
);

-- 2621. Devolucion de Prestamos - Calderon L Jhon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Calderon L Jhon', 20.0, 'expense', 'Devolucion de Prestamos', '2026-03-23', 'Calderon L Jhon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Calderon L Jhon' AND date = '2026-03-23'
);

-- 2622. Viaticos - Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-03-24', 'Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds' AND date = '2026-03-24'
);

-- 2623. Viaticos - Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2026-03-25', 'Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds' AND date = '2026-03-25'
);

-- 2624. Viaticos - Pan 05 Unds + 1/2 Jarra Jugo de Granadilla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + 1/2 Jarra Jugo de Granadilla', 4.5, 'expense', 'Viaticos', '2026-03-26', 'Pan 05 Unds + 1/2 Jarra Jugo de Granadilla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + 1/2 Jarra Jugo de Granadilla' AND date = '2026-03-26'
);

-- 2625. Internet - Google Goozilla Family
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Google Goozilla Family', 44.63, 'expense', 'Internet', '2026-03-26', 'Google Goozilla Family'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Google Goozilla Family' AND date = '2026-03-26'
);

-- 2626. Viaticos - 05 Panes + 02 Tamales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 05 Panes + 02 Tamales', 5.0, 'expense', 'Viaticos', '2026-03-27', '05 Panes + 02 Tamales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 05 Panes + 02 Tamales' AND date = '2026-03-27'
);

-- 2627. Depositos Bancarios - Deposito de 02 Euros a Cuenta Wise, para habilitarla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito de 02 Euros a Cuenta Wise, para habilitarla', 12.04, 'expense', 'Depositos Bancarios', '2026-03-27', 'Deposito de 02 Euros a Cuenta Wise, para habilitarla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito de 02 Euros a Cuenta Wise, para habilitarla' AND date = '2026-03-27'
);

-- 2628. Llamadas Telefonicas - Recarga Celular 961 862 207
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 961 862 207', 3.0, 'expense', 'Llamadas Telefonicas', '2026-03-27', 'Recarga Celular 961 862 207'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 961 862 207' AND date = '2026-03-27'
);

-- 2629. Pasajes - De Iglesia Tabernaculo a Garatea / Ramos S Irma
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - De Iglesia Tabernaculo a Garatea / Ramos S Irma', 3.0, 'expense', 'Pasajes', '2026-03-28', 'De Iglesia Tabernaculo a Garatea / Ramos S Irma'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - De Iglesia Tabernaculo a Garatea / Ramos S Irma' AND date = '2026-03-28'
);

-- 2630. Viaticos - 05 Panes + 02 Huevos + 01 Chaufa  + 1/2 Lt Jugo de Granadilla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 05 Panes + 02 Huevos + 01 Chaufa  + 1/2 Lt Jugo de Granadilla', 11.8, 'expense', 'Viaticos', '2026-03-28', '05 Panes + 02 Huevos + 01 Chaufa  + 1/2 Lt Jugo de Granadilla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 05 Panes + 02 Huevos + 01 Chaufa  + 1/2 Lt Jugo de Granadilla' AND date = '2026-03-28'
);

-- 2631. Viaticos - 05 Panes + Compras en Mcdo. Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 05 Panes + Compras en Mcdo. Bs As', 31.0, 'expense', 'Viaticos', '2026-03-29', '05 Panes + Compras en Mcdo. Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 05 Panes + Compras en Mcdo. Bs As' AND date = '2026-03-29'
);

-- 2632. Viaticos - 1/2 Jarra de Jugo Granadilla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 1/2 Jarra de Jugo Granadilla', 3.5, 'expense', 'Viaticos', '2026-03-30', '1/2 Jarra de Jugo Granadilla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 1/2 Jarra de Jugo Granadilla' AND date = '2026-03-30'
);

-- 2633. Pago de Servicios Publicos - Consumo Energia Electrica Feb 2026 Chifa Way Sek / A Cta 235 Pendiente 00
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Consumo Energia Electrica Feb 2026 Chifa Way Sek / A Cta 235 Pendiente 00', 75.0, 'expense', 'Pago de Servicios Publicos', '2026-03-30', 'Consumo Energia Electrica Feb 2026 Chifa Way Sek / A Cta 235 Pendiente 00'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Consumo Energia Electrica Feb 2026 Chifa Way Sek / A Cta 235 Pendiente 00' AND date = '2026-03-30'
);

-- 2634. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Mar 2026
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Mar 2026', 376.4, 'expense', 'Pago de Servicios Publicos', '2026-03-30', 'Pago Consumo de Energia Electrica Mar 2026'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Mar 2026' AND date = '2026-03-30'
);

-- 2635. Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2024', 3.4, 'expense', 'Pago de Servicios Publicos', '2026-03-30', 'Pago Consumo de Agua Potable Jun 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2024' AND date = '2026-03-30'
);

-- 2636. Viaticos - 05 Panes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 05 Panes', 1.0, 'expense', 'Viaticos', '2026-03-31', '05 Panes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 05 Panes' AND date = '2026-03-31'
);

-- 2637. Internet - Pago de Plan Win Mar 2026
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Win Mar 2026', 69.0, 'expense', 'Internet', '2026-03-31', 'Pago de Plan Win Mar 2026'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Plan Win Mar 2026' AND date = '2026-03-31'
);
