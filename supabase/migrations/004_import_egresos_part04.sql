-- SQL Script para agregar transacciones de egresos (Lote 4/6)
-- Generado: 2026-03-31
--
-- IMPORTANTE: Reemplaza 'ad25f1b8-2247-45b4-9b12-e6991fb71899' con tu UUID real
--
-- Transacciones: 1501 - 2000
-- Total en este lote: 500

-- Transacciones de tipo 'expense' (gastos)
--------------------------------------------------

-- 1501. Habilitacion de Infraestructura - Compra de 04 Cintas de 2" / Pintura de Paredes, Columnas y Vigas  3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 04 Cintas de 2" / Pintura de Paredes, Columnas y Vigas  3er Nivel', 32.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-22', 'Compra de 04 Cintas de 2" / Pintura de Paredes, Columnas y Vigas  3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 04 Cintas de 2" / Pintura de Paredes, Columnas y Vigas  3er Nivel' AND date = '2025-07-22'
);

-- 1502. Habilitacion de Infraestructura - Azotea Sistema Directo de 27,60 mts Ventanales Lunas Bronce Polarizadas de 08 mm con Aluminio Intermedio Nova
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Azotea Sistema Directo de 27,60 mts Ventanales Lunas Bronce Polarizadas de 08 mm con Aluminio Intermedio Nova', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-22', 'Azotea Sistema Directo de 27,60 mts Ventanales Lunas Bronce Polarizadas de 08 mm con Aluminio Intermedio Nova'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Azotea Sistema Directo de 27,60 mts Ventanales Lunas Bronce Polarizadas de 08 mm con Aluminio Intermedio Nova' AND date = '2025-07-22'
);

-- 1503. Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 150.00.= Saldo Pendiente S/. 2350.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 150.00.= Saldo Pendiente S/. 2350.00.=', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-22', 'Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 150.00.= Saldo Pendiente S/. 2350.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 150.00.= Saldo Pendiente S/. 2350.00.=' AND date = '2025-07-22'
);

-- 1504. Habilitacion de Infraestructura - Compra de Rodillo de 09" / Pintura de Paredes, Columnas y Vigas  3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Rodillo de 09" / Pintura de Paredes, Columnas y Vigas  3er Nivel', 18.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-22', 'Compra de Rodillo de 09" / Pintura de Paredes, Columnas y Vigas  3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Rodillo de 09" / Pintura de Paredes, Columnas y Vigas  3er Nivel' AND date = '2025-07-22'
);

-- 1505. Viaticos - Compra de Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan', 3.0, 'expense', 'Viaticos', '2025-07-23', 'Compra de Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan' AND date = '2025-07-23'
);

-- 1506. Materiales de Limpieza - Compra de 02 Recogedores de Basura
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 02 Recogedores de Basura', 4.0, 'expense', 'Materiales de Limpieza', '2025-07-23', 'Compra de 02 Recogedores de Basura'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 02 Recogedores de Basura' AND date = '2025-07-23'
);

-- 1507. Habilitacion de Infraestructura - Compra de 02 Cintas de 02" / Pintura de Paredes, Columnas y Vigas  3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 02 Cintas de 02" / Pintura de Paredes, Columnas y Vigas  3er Nivel', 16.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-23', 'Compra de 02 Cintas de 02" / Pintura de Paredes, Columnas y Vigas  3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 02 Cintas de 02" / Pintura de Paredes, Columnas y Vigas  3er Nivel' AND date = '2025-07-23'
);

-- 1508. Habilitacion de Infraestructura - Compra de 08 mts Plastico + 03 mts Plastico + 02 Lijas 150 / Pintura de Paredes, Columnas y Vigas  3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 08 mts Plastico + 03 mts Plastico + 02 Lijas 150 / Pintura de Paredes, Columnas y Vigas  3er Nivel', 44.4, 'expense', 'Habilitacion de Infraestructura', '2025-07-23', 'Compra de 08 mts Plastico + 03 mts Plastico + 02 Lijas 150 / Pintura de Paredes, Columnas y Vigas  3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 08 mts Plastico + 03 mts Plastico + 02 Lijas 150 / Pintura de Paredes, Columnas y Vigas  3er Nivel' AND date = '2025-07-23'
);

-- 1509. Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 450.00.= Saldo Pendiente S/. 2050.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 450.00.= Saldo Pendiente S/. 2050.00.=', 300.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-23', 'Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 450.00.= Saldo Pendiente S/. 2050.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 450.00.= Saldo Pendiente S/. 2050.00.=' AND date = '2025-07-23'
);

-- 1510. Viaticos - Compras en Sipermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Sipermercados Mass', 18.5, 'expense', 'Viaticos', '2025-07-24', 'Compras en Sipermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Sipermercados Mass' AND date = '2025-07-24'
);

-- 1511. Materiales de Limpieza - 02 Paños
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 02 Paños', 2.0, 'expense', 'Materiales de Limpieza', '2025-07-24', '02 Paños'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 02 Paños' AND date = '2025-07-24'
);

-- 1512. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Jun y Jul 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Jun y Jul 2025', 164.2, 'expense', 'Pago de Servicios Publicos', '2025-07-24', 'Pago Consumo de Energia Electrica Jun y Jul 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Jun y Jul 2025' AND date = '2025-07-24'
);

-- 1513. Pago de Servicios Publicos - Pago Consumo de Agua Potable Jul 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jul 2025', 22.9, 'expense', 'Pago de Servicios Publicos', '2025-07-24', 'Pago Consumo de Agua Potable Jul 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jul 2025' AND date = '2025-07-24'
);

-- 1514. Internet - Pago de Plan Win Jul 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Win Jul 2025', 69.0, 'expense', 'Internet', '2025-07-24', 'Pago de Plan Win Jul 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Plan Win Jul 2025' AND date = '2025-07-24'
);

-- 1515. Habilitacion de Infraestructura - Compra de 02 Cintas 2" / Pintura de Paredes, Columnas y Vigas  2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 02 Cintas 2" / Pintura de Paredes, Columnas y Vigas  2do Nivel', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-24', 'Compra de 02 Cintas 2" / Pintura de Paredes, Columnas y Vigas  2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 02 Cintas 2" / Pintura de Paredes, Columnas y Vigas  2do Nivel' AND date = '2025-07-24'
);

-- 1516. Habilitacion de Infraestructura - Compra de 01 Bolsa Temple Sinolit + 01 Rodillo de 9" / Pintura de Paredes, Columnas y Vigas  2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Bolsa Temple Sinolit + 01 Rodillo de 9" / Pintura de Paredes, Columnas y Vigas  2do Nivel', 26.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-24', 'Compra de 01 Bolsa Temple Sinolit + 01 Rodillo de 9" / Pintura de Paredes, Columnas y Vigas  2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Bolsa Temple Sinolit + 01 Rodillo de 9" / Pintura de Paredes, Columnas y Vigas  2do Nivel' AND date = '2025-07-24'
);

-- 1517. Habilitacion de Infraestructura - Compra de 02 Cintas 2" / Pintura de Paredes, Columnas y Vigas  2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 02 Cintas 2" / Pintura de Paredes, Columnas y Vigas  2do Nivel', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-24', 'Compra de 02 Cintas 2" / Pintura de Paredes, Columnas y Vigas  2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 02 Cintas 2" / Pintura de Paredes, Columnas y Vigas  2do Nivel' AND date = '2025-07-24'
);

-- 1518. Habilitacion de Infraestructura - Compra de 03 Cintas 2" / Pintura de Paredes, Columnas y Vigas  2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 03 Cintas 2" / Pintura de Paredes, Columnas y Vigas  2do Nivel', 22.5, 'expense', 'Habilitacion de Infraestructura', '2025-07-24', 'Compra de 03 Cintas 2" / Pintura de Paredes, Columnas y Vigas  2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 03 Cintas 2" / Pintura de Paredes, Columnas y Vigas  2do Nivel' AND date = '2025-07-24'
);

-- 1519. Habilitacion de Infraestructura - Compra de 01 Rodillo de 9" / Pintura de Paredes, Columnas y Vigas  2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Rodillo de 9" / Pintura de Paredes, Columnas y Vigas  2do Nivel', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-24', 'Compra de 01 Rodillo de 9" / Pintura de Paredes, Columnas y Vigas  2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Rodillo de 9" / Pintura de Paredes, Columnas y Vigas  2do Nivel' AND date = '2025-07-24'
);

-- 1520. Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 500.00.= Saldo Pendiente S/. 2000.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 500.00.= Saldo Pendiente S/. 2000.00.=', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-24', 'Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 500.00.= Saldo Pendiente S/. 2000.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 500.00.= Saldo Pendiente S/. 2000.00.=' AND date = '2025-07-24'
);

-- 1521. Habilitacion de Infraestructura - Azotea 27,60 mts Ventanales Lunas Bronce Polarizadas de 08 mm Sistema Nova - A Cta 1,000.00.= Pendte S/. 6,700.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Azotea 27,60 mts Ventanales Lunas Bronce Polarizadas de 08 mm Sistema Nova - A Cta 1,000.00.= Pendte S/. 6,700.00.=', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-24', 'Azotea 27,60 mts Ventanales Lunas Bronce Polarizadas de 08 mm Sistema Nova - A Cta 1,000.00.= Pendte S/. 6,700.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Azotea 27,60 mts Ventanales Lunas Bronce Polarizadas de 08 mm Sistema Nova - A Cta 1,000.00.= Pendte S/. 6,700.00.=' AND date = '2025-07-24'
);

-- 1522. Habilitacion de Infraestructura - Azotea 27,60 mts Ventanales Lunas Bronce Polarizadas de 08 mm Sistema Nova - A Cta 1,100.00.= Pendte S/. 6,600.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Azotea 27,60 mts Ventanales Lunas Bronce Polarizadas de 08 mm Sistema Nova - A Cta 1,100.00.= Pendte S/. 6,600.00.=', 100.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-24', 'Azotea 27,60 mts Ventanales Lunas Bronce Polarizadas de 08 mm Sistema Nova - A Cta 1,100.00.= Pendte S/. 6,600.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Azotea 27,60 mts Ventanales Lunas Bronce Polarizadas de 08 mm Sistema Nova - A Cta 1,100.00.= Pendte S/. 6,600.00.=' AND date = '2025-07-24'
);

-- 1523. Viaticos - Compra de Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan', 1.5, 'expense', 'Viaticos', '2025-07-25', 'Compra de Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan' AND date = '2025-07-25'
);

-- 1524. Habilitacion de Infraestructura - Compra de 01 Rodillo de 9" - Reintegro / Pintura de Paredes, Columnas y Vigas  2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Rodillo de 9" - Reintegro / Pintura de Paredes, Columnas y Vigas  2do Nivel', 2.5, 'expense', 'Habilitacion de Infraestructura', '2025-07-25', 'Compra de 01 Rodillo de 9" - Reintegro / Pintura de Paredes, Columnas y Vigas  2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Rodillo de 9" - Reintegro / Pintura de Paredes, Columnas y Vigas  2do Nivel' AND date = '2025-07-25'
);

-- 1525. Viaticos - Compra de Pan 05 Unds + Aceite Vegetal 03 Lts + Palta 03 Kg + Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Aceite Vegetal 03 Lts + Palta 03 Kg + Pan 04 Unds', 31.4, 'expense', 'Viaticos', '2025-07-26', 'Compra de Pan 05 Unds + Aceite Vegetal 03 Lts + Palta 03 Kg + Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Aceite Vegetal 03 Lts + Palta 03 Kg + Pan 04 Unds' AND date = '2025-07-26'
);

-- 1526. Materiales de Limpieza - Detergente 3,50 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Detergente 3,50 Kg', 16.9, 'expense', 'Materiales de Limpieza', '2025-07-26', 'Detergente 3,50 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Detergente 3,50 Kg' AND date = '2025-07-26'
);

-- 1527. Habilitacion de Infraestructura - Compra de 03 Cintas 2" / Pintura de Paredes, Columnas, Vigas y Techos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 03 Cintas 2" / Pintura de Paredes, Columnas, Vigas y Techos 2do Nivel', 22.5, 'expense', 'Habilitacion de Infraestructura', '2025-07-26', 'Compra de 03 Cintas 2" / Pintura de Paredes, Columnas, Vigas y Techos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 03 Cintas 2" / Pintura de Paredes, Columnas, Vigas y Techos 2do Nivel' AND date = '2025-07-26'
);

-- 1528. Habilitacion de Infraestructura - Compra de 03 Cintas 2" + 02 Lijas 150 / Pintura de Paredes, Columnas, Vigas y Techos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 03 Cintas 2" + 02 Lijas 150 / Pintura de Paredes, Columnas, Vigas y Techos 2do Nivel', 27.5, 'expense', 'Habilitacion de Infraestructura', '2025-07-26', 'Compra de 03 Cintas 2" + 02 Lijas 150 / Pintura de Paredes, Columnas, Vigas y Techos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 03 Cintas 2" + 02 Lijas 150 / Pintura de Paredes, Columnas, Vigas y Techos 2do Nivel' AND date = '2025-07-26'
);

-- 1529. Habilitacion de Infraestructura - Compra de 01 Tomacorriente / Instalaciones Electricas 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Tomacorriente / Instalaciones Electricas 2do Nivel', 9.5, 'expense', 'Habilitacion de Infraestructura', '2025-07-26', 'Compra de 01 Tomacorriente / Instalaciones Electricas 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Tomacorriente / Instalaciones Electricas 2do Nivel' AND date = '2025-07-26'
);

-- 1530. Habilitacion de Infraestructura - Compra de 01 Balde Pintura Blanco 20 Lts / Pintura de Paredes, Columnas, Vigas y Techos 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Balde Pintura Blanco 20 Lts / Pintura de Paredes, Columnas, Vigas y Techos 2do Nivel', 135.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-26', 'Compra de 01 Balde Pintura Blanco 20 Lts / Pintura de Paredes, Columnas, Vigas y Techos 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Balde Pintura Blanco 20 Lts / Pintura de Paredes, Columnas, Vigas y Techos 2do Nivel' AND date = '2025-07-26'
);

-- 1531. Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 1,600.00.= Pendte S/. 6,100.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 1,600.00.= Pendte S/. 6,100.00.=', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-26', 'Sistema Directo Ventanales Azotea - A Cta 1,600.00.= Pendte S/. 6,100.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 1,600.00.= Pendte S/. 6,100.00.=' AND date = '2025-07-26'
);

-- 1532. Habilitacion de Infraestructura - Compra de 01 Juego de Discos para Moladora / Azotea Estructuras Metalicas 14 Parantes Metalicos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Juego de Discos para Moladora / Azotea Estructuras Metalicas 14 Parantes Metalicos', 7.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-26', 'Compra de 01 Juego de Discos para Moladora / Azotea Estructuras Metalicas 14 Parantes Metalicos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Juego de Discos para Moladora / Azotea Estructuras Metalicas 14 Parantes Metalicos' AND date = '2025-07-26'
);

-- 1533. Habilitacion de Infraestructura - Compra de 01 Juego de Discos para Moladora / Azotea Estructuras Metalicas 14 Parantes Metalicos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Juego de Discos para Moladora / Azotea Estructuras Metalicas 14 Parantes Metalicos', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-26', 'Compra de 01 Juego de Discos para Moladora / Azotea Estructuras Metalicas 14 Parantes Metalicos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Juego de Discos para Moladora / Azotea Estructuras Metalicas 14 Parantes Metalicos' AND date = '2025-07-26'
);

-- 1534. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 8.0, 'expense', 'Pasajes', '2025-07-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-07-27'
);

-- 1535. Viaticos - 03 Cafes + Pan + 01 Menu + 01 Cancha
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 03 Cafes + Pan + 01 Menu + 01 Cancha', 18.0, 'expense', 'Viaticos', '2025-07-27', '03 Cafes + Pan + 01 Menu + 01 Cancha'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 03 Cafes + Pan + 01 Menu + 01 Cancha' AND date = '2025-07-27'
);

-- 1536. Llamadas Telefonicas - Recarga Celular 9 43378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 3.0, 'expense', 'Llamadas Telefonicas', '2025-07-27', 'Recarga Celular 9 43378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 43378708' AND date = '2025-07-27'
);

-- 1537. Habilitacion de Infraestructura - Compra de Materiales para Azotea - Vidrios Pintura de 14 Parantes Verticales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales para Azotea - Vidrios Pintura de 14 Parantes Verticales', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-27', 'Compra de Materiales para Azotea - Vidrios Pintura de 14 Parantes Verticales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Materiales para Azotea - Vidrios Pintura de 14 Parantes Verticales' AND date = '2025-07-27'
);

-- 1538. Habilitacion de Infraestructura - Compra de 01 Gl de Pintura Base Roja + Waype 500 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Gl de Pintura Base Roja + Waype 500 gr', 133.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-27', 'Compra de 01 Gl de Pintura Base Roja + Waype 500 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Gl de Pintura Base Roja + Waype 500 gr' AND date = '2025-07-27'
);

-- 1539. Habilitacion de Infraestructura - Compra de Materiales para Azotea - Vidrios Pintura de 14 Parantes Verticales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales para Azotea - Vidrios Pintura de 14 Parantes Verticales', 126.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-27', 'Compra de Materiales para Azotea - Vidrios Pintura de 14 Parantes Verticales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Materiales para Azotea - Vidrios Pintura de 14 Parantes Verticales' AND date = '2025-07-27'
);

-- 1540. Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 600.00.= Saldo Pendiente S/. 1900.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 600.00.= Saldo Pendiente S/. 1900.00.=', 100.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-27', 'Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 600.00.= Saldo Pendiente S/. 1900.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 600.00.= Saldo Pendiente S/. 1900.00.=' AND date = '2025-07-27'
);

-- 1541. Habilitacion de Infraestructura / Azotea - Mano de Obra Pintura de Parantes Verticales Metalicos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra Pintura de Parantes Verticales Metalicos', 100.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-27', 'Mano de Obra Pintura de Parantes Verticales Metalicos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra Pintura de Parantes Verticales Metalicos' AND date = '2025-07-27'
);

-- 1542. Viaticos - Compra de Pan + 01 Menu + Azucar 01 Kg + Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Menu + Azucar 01 Kg + Pan', 16.0, 'expense', 'Viaticos', '2025-07-28', 'Compra de Pan + 01 Menu + Azucar 01 Kg + Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Menu + Azucar 01 Kg + Pan' AND date = '2025-07-28'
);

-- 1543. Materiales de Limpieza - 02 Mopas para Trapear
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 02 Mopas para Trapear', 12.0, 'expense', 'Materiales de Limpieza', '2025-07-28', '02 Mopas para Trapear'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 02 Mopas para Trapear' AND date = '2025-07-28'
);

-- 1544. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 52.5, 'expense', 'Viaticos', '2025-07-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-07-29'
);

-- 1545. Combustibles - Motocicleta Boxer 150 2019
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles - Motocicleta Boxer 150 2019', 10.0, 'expense', 'Combustibles', '2025-07-29', 'Motocicleta Boxer 150 2019'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles - Motocicleta Boxer 150 2019' AND date = '2025-07-29'
);

-- 1546. Esparcimiento - Compra de 01 Ron Cartavio 1,24 Lts + 01 Cajetilla Cigarros
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra de 01 Ron Cartavio 1,24 Lts + 01 Cajetilla Cigarros', 49.8, 'expense', 'Esparcimiento', '2025-07-29', 'Compra de 01 Ron Cartavio 1,24 Lts + 01 Cajetilla Cigarros'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra de 01 Ron Cartavio 1,24 Lts + 01 Cajetilla Cigarros' AND date = '2025-07-29'
);

-- 1547. Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.1,100.00.= Saldo Pendiente S/. 1,400.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.1,100.00.= Saldo Pendiente S/. 1,400.00.=', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-29', 'Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.1,100.00.= Saldo Pendiente S/. 1,400.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.1,100.00.= Saldo Pendiente S/. 1,400.00.=' AND date = '2025-07-29'
);

-- 1548. Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.1,600.00.= Saldo Pendiente S/. 0,900.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.1,600.00.= Saldo Pendiente S/. 0,900.00.=', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-29', 'Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.1,600.00.= Saldo Pendiente S/. 0,900.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.1,600.00.= Saldo Pendiente S/. 0,900.00.=' AND date = '2025-07-29'
);

-- 1549. Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.2,100.00.= Saldo Pendiente S/. 0,400.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.2,100.00.= Saldo Pendiente S/. 0,400.00.=', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-29', 'Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.2,100.00.= Saldo Pendiente S/. 0,400.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.2,100.00.= Saldo Pendiente S/. 0,400.00.=' AND date = '2025-07-29'
);

-- 1550. Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.0,400.00.= Saldo Pendiente S/. 0,000.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.0,400.00.= Saldo Pendiente S/. 0,000.00.=', 400.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-29', 'Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.0,400.00.= Saldo Pendiente S/. 0,000.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/.0,400.00.= Saldo Pendiente S/. 0,000.00.=' AND date = '2025-07-29'
);

-- 1551. Habilitacion de Infraestructura / Azotea - Mano de ObraPintura de Parantes Verticales Metalicos - A Cta. S/. 150.00.= Pendiente S/. 050.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de ObraPintura de Parantes Verticales Metalicos - A Cta. S/. 150.00.= Pendiente S/. 050.00.=', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-29', 'Mano de ObraPintura de Parantes Verticales Metalicos - A Cta. S/. 150.00.= Pendiente S/. 050.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de ObraPintura de Parantes Verticales Metalicos - A Cta. S/. 150.00.= Pendiente S/. 050.00.=' AND date = '2025-07-29'
);

-- 1552. Equipos, Perifericos y Accesorios - 01 Dron E09 + 01 Camara  HD 1080 + 01 Tripode + 01 Pantalla de Proyeccion
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - 01 Dron E09 + 01 Camara  HD 1080 + 01 Tripode + 01 Pantalla de Proyeccion', 97.07000000000001, 'expense', 'Equipos, Perifericos y Accesorios', '2025-07-29', '01 Dron E09 + 01 Camara  HD 1080 + 01 Tripode + 01 Pantalla de Proyeccion'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - 01 Dron E09 + 01 Camara  HD 1080 + 01 Tripode + 01 Pantalla de Proyeccion' AND date = '2025-07-29'
);

-- 1553. Viaticos - Compra de Pan + 01 Agua sin Gas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Agua sin Gas', 4.9, 'expense', 'Viaticos', '2025-07-30', 'Compra de Pan + 01 Agua sin Gas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Agua sin Gas' AND date = '2025-07-30'
);

-- 1554. Materiales Educativos - Suscripcion Anual a Stocdocu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Suscripcion Anual a Stocdocu', 128.21, 'expense', 'Materiales Educativos', '2025-07-30', 'Suscripcion Anual a Stocdocu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales Educativos - Suscripcion Anual a Stocdocu' AND date = '2025-07-30'
);

-- 1555. Materiales de Limpieza - Compras en Ferromas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compras en Ferromas', 105.5, 'expense', 'Materiales de Limpieza', '2025-07-30', 'Compras en Ferromas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compras en Ferromas' AND date = '2025-07-30'
);

-- 1556. Materiales de Limpieza - Compra de 03 Rollos de Papel Secante Nova
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 03 Rollos de Papel Secante Nova', 6.6000000000000005, 'expense', 'Materiales de Limpieza', '2025-07-30', 'Compra de 03 Rollos de Papel Secante Nova'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 03 Rollos de Papel Secante Nova' AND date = '2025-07-30'
);

-- 1557. Esparcimiento - Compra de 01 Ron 120 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra de 01 Ron 120 ml', 5.9, 'expense', 'Esparcimiento', '2025-07-30', 'Compra de 01 Ron 120 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra de 01 Ron 120 ml' AND date = '2025-07-30'
);

-- 1558. Prestamos a Terceros - Ginocchio M Karlas / Suscripcion Mensual a Canvas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karlas / Suscripcion Mensual a Canvas', 25.0, 'expense', 'Prestamos a Terceros', '2025-07-30', 'Ginocchio M Karlas / Suscripcion Mensual a Canvas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karlas / Suscripcion Mensual a Canvas' AND date = '2025-07-30'
);

-- 1559. Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 2,100.00.= Pendte S/. 6,500.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 2,100.00.= Pendte S/. 6,500.00.=', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-30', 'Sistema Directo Ventanales Azotea - A Cta 2,100.00.= Pendte S/. 6,500.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 2,100.00.= Pendte S/. 6,500.00.=' AND date = '2025-07-30'
);

-- 1560. Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 2,600.00.= Pendte S/. 6,000.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 2,600.00.= Pendte S/. 6,000.00.=', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-30', 'Sistema Directo Ventanales Azotea - A Cta 2,600.00.= Pendte S/. 6,000.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 2,600.00.= Pendte S/. 6,000.00.=' AND date = '2025-07-30'
);

-- 1561. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.0, 'expense', 'Pasajes', '2025-07-31', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-07-31'
);

-- 1562. Viaticos - Compra de Pan + Chizitos de Queso 200gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + Chizitos de Queso 200gr', 6.9, 'expense', 'Viaticos', '2025-07-31', 'Compra de Pan + Chizitos de Queso 200gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + Chizitos de Queso 200gr' AND date = '2025-07-31'
);

-- 1563. Pago de Remuneraciones - Limpieza de Locales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Limpieza de Locales', 50.0, 'expense', 'Pago de Remuneraciones', '2025-07-31', 'Limpieza de Locales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Remuneraciones - Limpieza de Locales' AND date = '2025-07-31'
);

-- 1564. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 22.0, 'expense', 'Pasajes', '2025-08-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-08-01'
);

-- 1565. Viaticos - Compra de Pan + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Menu', 12.0, 'expense', 'Viaticos', '2025-08-01', 'Compra de Pan + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Menu' AND date = '2025-08-01'
);

-- 1566. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 14.8, 'expense', 'Viaticos', '2025-08-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-08-02'
);

-- 1567. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 27.9, 'expense', 'Materiales de Limpieza', '2025-08-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2025-08-02'
);

-- 1568. Mascotas - Compra de 02 Sacos Tierra para Gatos 50 Kg c/u
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 02 Sacos Tierra para Gatos 50 Kg c/u', 100.0, 'expense', 'Mascotas', '2025-08-02', 'Compra de 02 Sacos Tierra para Gatos 50 Kg c/u'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de 02 Sacos Tierra para Gatos 50 Kg c/u' AND date = '2025-08-02'
);

-- 1569. Articulos Personales - Compras en TEMU / 01 Robot Aspiradora + 05 Tapetes de Goma
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compras en TEMU / 01 Robot Aspiradora + 05 Tapetes de Goma', 54.92, 'expense', 'Articulos Personales', '2025-08-02', 'Compras en TEMU / 01 Robot Aspiradora + 05 Tapetes de Goma'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compras en TEMU / 01 Robot Aspiradora + 05 Tapetes de Goma' AND date = '2025-08-02'
);

-- 1570. Articulos Personales - Compras en TEMU / 03 jJegos de Protectores Antiadhrentes + 01 Cabezal de Ducha Alta Presion
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compras en TEMU / 03 jJegos de Protectores Antiadhrentes + 01 Cabezal de Ducha Alta Presion', 15.71, 'expense', 'Articulos Personales', '2025-08-02', 'Compras en TEMU / 03 jJegos de Protectores Antiadhrentes + 01 Cabezal de Ducha Alta Presion'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compras en TEMU / 03 jJegos de Protectores Antiadhrentes + 01 Cabezal de Ducha Alta Presion' AND date = '2025-08-02'
);

-- 1571. Viaticos - Compra de Pan + 01 Leche 390 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Leche 390 gr', 4.0, 'expense', 'Viaticos', '2025-08-03', 'Compra de Pan + 01 Leche 390 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Leche 390 gr' AND date = '2025-08-03'
);

-- 1572. Articulos Personales - Compras en TEMU / 01 Organizador + 01 Juego de Comedor + 01 Sofa de 02 Cuerpos + 01 Armario + 01 Drone + 01 Iphone
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compras en TEMU / 01 Organizador + 01 Juego de Comedor + 01 Sofa de 02 Cuerpos + 01 Armario + 01 Drone + 01 Iphone', 453.67, 'expense', 'Articulos Personales', '2025-08-03', 'Compras en TEMU / 01 Organizador + 01 Juego de Comedor + 01 Sofa de 02 Cuerpos + 01 Armario + 01 Drone + 01 Iphone'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compras en TEMU / 01 Organizador + 01 Juego de Comedor + 01 Sofa de 02 Cuerpos + 01 Armario + 01 Drone + 01 Iphone' AND date = '2025-08-03'
);

-- 1573. Articulos Personales - Compras en TEMU / 01 Sofa de 03 Cuerpos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compras en TEMU / 01 Sofa de 03 Cuerpos', 192.95, 'expense', 'Articulos Personales', '2025-08-03', 'Compras en TEMU / 01 Sofa de 03 Cuerpos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compras en TEMU / 01 Sofa de 03 Cuerpos' AND date = '2025-08-03'
);

-- 1574. Mascotas - Compra de 01 Biberon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 01 Biberon', 8.5, 'expense', 'Mascotas', '2025-08-03', 'Compra de 01 Biberon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de 01 Biberon' AND date = '2025-08-03'
);

-- 1575. Mascotas - Eutanasia de Gato
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Eutanasia de Gato', 40.0, 'expense', 'Mascotas', '2025-08-03', 'Eutanasia de Gato'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Eutanasia de Gato' AND date = '2025-08-03'
);

-- 1576. Viaticos - Compra de Pan + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Menu', 11.0, 'expense', 'Viaticos', '2025-08-04', 'Compra de Pan + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Menu' AND date = '2025-08-04'
);

-- 1577. Prestamos a Terceros - Ginocchio M Karla - Linea Telefonica
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karla - Linea Telefonica', 40.0, 'expense', 'Prestamos a Terceros', '2025-08-04', 'Ginocchio M Karla - Linea Telefonica'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karla - Linea Telefonica' AND date = '2025-08-04'
);

-- 1578. Pago de Remuneraciones - Pago por Colocacion de Estante + Clavija
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Pago por Colocacion de Estante + Clavija', 20.0, 'expense', 'Pago de Remuneraciones', '2025-08-04', 'Pago por Colocacion de Estante + Clavija'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Remuneraciones - Pago por Colocacion de Estante + Clavija' AND date = '2025-08-04'
);

-- 1579. Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 4,600.00.= Pendte S/. 4,750.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 4,600.00.= Pendte S/. 4,750.00.=', 2000.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-04', 'Sistema Directo Ventanales Azotea - A Cta 4,600.00.= Pendte S/. 4,750.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 4,600.00.= Pendte S/. 4,750.00.=' AND date = '2025-08-04'
);

-- 1580. Viaticos - Compra de Pan + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Menu', 13.0, 'expense', 'Viaticos', '2025-08-05', 'Compra de Pan + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Menu' AND date = '2025-08-05'
);

-- 1581. Gastos Medicos - Compra de 03 Sueros +  Laser antimicotico
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 03 Sueros +  Laser antimicotico', 114.9, 'expense', 'Gastos Medicos', '2025-08-05', 'Compra de 03 Sueros +  Laser antimicotico'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra de 03 Sueros +  Laser antimicotico' AND date = '2025-08-05'
);

-- 1582. Trámites - Impresion + Fotocopia Recibo de Energia Electrica Jul 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Impresion + Fotocopia Recibo de Energia Electrica Jul 2025', 0.8999999999999999, 'expense', 'Trámites', '2025-08-05', 'Impresion + Fotocopia Recibo de Energia Electrica Jul 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Impresion + Fotocopia Recibo de Energia Electrica Jul 2025' AND date = '2025-08-05'
);

-- 1583. Mascotas - Pasajes para ir a Veterinario
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Pasajes para ir a Veterinario', 5.0, 'expense', 'Mascotas', '2025-08-05', 'Pasajes para ir a Veterinario'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Pasajes para ir a Veterinario' AND date = '2025-08-05'
);

-- 1584. Mascotas - 02 Pastillas para Despulgar
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - 02 Pastillas para Despulgar', 60.0, 'expense', 'Mascotas', '2025-08-05', '02 Pastillas para Despulgar'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - 02 Pastillas para Despulgar' AND date = '2025-08-05'
);

-- 1585. Viaticos - Compra de Pan + Compras en Mcdo Bs As + Compras en Metro
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + Compras en Mcdo Bs As + Compras en Metro', 63.9, 'expense', 'Viaticos', '2025-08-06', 'Compra de Pan + Compras en Mcdo Bs As + Compras en Metro'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + Compras en Mcdo Bs As + Compras en Metro' AND date = '2025-08-06'
);

-- 1586. Materiales de Limpieza - Dentrifico Pack 03 Colgate 100 ml + Talco para Pies 200 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Dentrifico Pack 03 Colgate 100 ml + Talco para Pies 200 gr', 38.2, 'expense', 'Materiales de Limpieza', '2025-08-06', 'Dentrifico Pack 03 Colgate 100 ml + Talco para Pies 200 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Dentrifico Pack 03 Colgate 100 ml + Talco para Pies 200 gr' AND date = '2025-08-06'
);

-- 1587. Esparcimiento / Compra Pack 06 Latas Vodka c/. Maracuya + 01 Ron Don Roque + 01 Bebida 1,50 Lt
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento', 51.0, 'expense', 'Esparcimiento', '2025-08-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento' AND date = '2025-08-06'
);

-- 1588. Devolucion de Prestamos - Prestamo Yape
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Yape', 309.48, 'expense', 'Devolucion de Prestamos', '2025-08-06', 'Prestamo Yape'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Prestamo Yape' AND date = '2025-08-06'
);

-- 1589. Prestamos a Terceros - Ginocchio M Karla / Medicnas para Terceros Creatina
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karla / Medicnas para Terceros Creatina', 129.0, 'expense', 'Prestamos a Terceros', '2025-08-07', 'Ginocchio M Karla / Medicnas para Terceros Creatina'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karla / Medicnas para Terceros Creatina' AND date = '2025-08-07'
);

-- 1590. Esparcimiento - Compra de 01 Bebida 03 Lt
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra de 01 Bebida 03 Lt', 13.0, 'expense', 'Esparcimiento', '2025-08-07', 'Compra de 01 Bebida 03 Lt'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra de 01 Bebida 03 Lt' AND date = '2025-08-07'
);

-- 1591. Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 5,350.00.= Pendte S/. 4,000.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 5,350.00.= Pendte S/. 4,000.00.=', 750.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-07', 'Sistema Directo Ventanales Azotea - A Cta 5,350.00.= Pendte S/. 4,000.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 5,350.00.= Pendte S/. 4,000.00.=' AND date = '2025-08-07'
);

-- 1592. Viaticos - Compra de Pan + Tomates 03 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + Tomates 03 Kg', 7.0, 'expense', 'Viaticos', '2025-08-08', 'Compra de Pan + Tomates 03 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + Tomates 03 Kg' AND date = '2025-08-08'
);

-- 1593. Mascotas - Compra 01 Saco de Comida Gatos x 09 Kg 
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra 01 Saco de Comida Gatos x 09 Kg', 58.0, 'expense', 'Mascotas', '2025-08-08', 'Compra 01 Saco de Comida Gatos x 09 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra 01 Saco de Comida Gatos x 09 Kg' AND date = '2025-08-08'
);

-- 1594. Equipos, Perifericos y Accesorios - 01 Cinta Metrica 05 mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - 01 Cinta Metrica 05 mts', 10.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-08', '01 Cinta Metrica 05 mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - 01 Cinta Metrica 05 mts' AND date = '2025-08-08'
);

-- 1595. Viaticos - Compra de Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan', 1.0, 'expense', 'Viaticos', '2025-08-09', 'Compra de Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan' AND date = '2025-08-09'
);

-- 1596. Mascotas - Acarreo de Arena para Gatos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Acarreo de Arena para Gatos', 68.0, 'expense', 'Mascotas', '2025-08-09', 'Acarreo de Arena para Gatos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Acarreo de Arena para Gatos' AND date = '2025-08-09'
);

-- 1597. Viaticos - Compra de Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan', 2.5, 'expense', 'Viaticos', '2025-08-10', 'Compra de Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan' AND date = '2025-08-10'
);

-- 1598. Devolucion de Prestamos - Pago de 1a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de 1a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")', 257.0, 'expense', 'Devolucion de Prestamos', '2025-08-10', 'Pago de 1a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago de 1a Cuota Tarjeta Credito Bco Interbank / Cuellar V Jorge Eduardo (Laptop Macbbok Air M4 13")' AND date = '2025-08-10'
);

-- 1599. Viaticos - 01 Menu + Azucar 01 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Menu + Azucar 01 Kg', 13.0, 'expense', 'Viaticos', '2025-08-11', '01 Menu + Azucar 01 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Menu + Azucar 01 Kg' AND date = '2025-08-11'
);

-- 1600. Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 6,350.00.= Pendte S/. 3,000.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 6,350.00.= Pendte S/. 3,000.00.=', 1000.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-11', 'Sistema Directo Ventanales Azotea - A Cta 6,350.00.= Pendte S/. 3,000.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 6,350.00.= Pendte S/. 3,000.00.=' AND date = '2025-08-11'
);

-- 1601. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.6, 'expense', 'Pasajes', '2025-08-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-08-12'
);

-- 1602. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 16.0, 'expense', 'Viaticos', '2025-08-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-08-12'
);

-- 1603. Habilitacion de Infraestructura - Materiales para Cielo Raso Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Materiales para Cielo Raso Departamento Azotea', 2211.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-12', 'Materiales para Cielo Raso Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Materiales para Cielo Raso Departamento Azotea' AND date = '2025-08-12'
);

-- 1604. Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura Parantes Metalicos Azotea / Pago Final
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura Parantes Metalicos Azotea / Pago Final', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-12', 'Pago de Mano de Obra por Pintura Parantes Metalicos Azotea / Pago Final'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura Parantes Metalicos Azotea / Pago Final' AND date = '2025-08-12'
);

-- 1605. Habilitacion de Infraestructura - Materiales Electricos para Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Materiales Electricos para Departamento Azotea', 1000.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-12', 'Materiales Electricos para Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Materiales Electricos para Departamento Azotea' AND date = '2025-08-12'
);

-- 1606. Viaticos - 01 Cachanga + 01 Arroz Chaufa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Cachanga + 01 Arroz Chaufa', 14.5, 'expense', 'Viaticos', '2025-08-13', '01 Cachanga + 01 Arroz Chaufa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Cachanga + 01 Arroz Chaufa' AND date = '2025-08-13'
);

-- 1607. Habilitacion de Infraestructura / Pago de Mano de Obra - Azotea Baños A Cta S/. 50.00.= Pendte S/. 3450.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Azotea Baños A Cta S/. 50.00.= Pendte S/. 3450.00.=', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-13', 'Azotea Baños A Cta S/. 50.00.= Pendte S/. 3450.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Azotea Baños A Cta S/. 50.00.= Pendte S/. 3450.00.=' AND date = '2025-08-13'
);

-- 1608. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.0, 'expense', 'Pasajes', '2025-08-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-08-14'
);

-- 1609. Viaticos - Compra de Pan + Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + Compras en Supermercados Mass', 12.1, 'expense', 'Viaticos', '2025-08-14', 'Compra de Pan + Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + Compras en Supermercados Mass' AND date = '2025-08-14'
);

-- 1610. Habilitacion de Infraestructura - 04 Planchas Drywall RH / Materiales Baño de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 04 Planchas Drywall RH / Materiales Baño de Azotea', 180.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '04 Planchas Drywall RH / Materiales Baño de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 04 Planchas Drywall RH / Materiales Baño de Azotea' AND date = '2025-08-14'
);

-- 1611. Habilitacion de Infraestructura - 15 Parantes 2 1/2" 64 x 38 x 45 mm x 3 mts / Materiales Baño de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 15 Parantes 2 1/2" 64 x 38 x 45 mm x 3 mts / Materiales Baño de Azotea', 150.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '15 Parantes 2 1/2" 64 x 38 x 45 mm x 3 mts / Materiales Baño de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 15 Parantes 2 1/2" 64 x 38 x 45 mm x 3 mts / Materiales Baño de Azotea' AND date = '2025-08-14'
);

-- 1612. Habilitacion de Infraestructura - 04 Rieles 2 1/2 65 x 25 x 45 mm x 3 mts / Matriales Baño de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 04 Rieles 2 1/2 65 x 25 x 45 mm x 3 mts / Matriales Baño de Azotea', 36.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '04 Rieles 2 1/2 65 x 25 x 45 mm x 3 mts / Matriales Baño de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 04 Rieles 2 1/2 65 x 25 x 45 mm x 3 mts / Matriales Baño de Azotea' AND date = '2025-08-14'
);

-- 1613. Habilitacion de Infraestructura - 03 Planchas Drywall ST / Materiales Baño de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 03 Planchas Drywall ST / Materiales Baño de Azotea', 99.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '03 Planchas Drywall ST / Materiales Baño de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 03 Planchas Drywall ST / Materiales Baño de Azotea' AND date = '2025-08-14'
);

-- 1614. Habilitacion de Infraestructura -250 Tornillos Wafer 3 x1/2" / Materiales Baño de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 250 Tornillos Wafer 3 x1/2" / Materiales Baño de Azotea', 8.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '250 Tornillos Wafer 3 x1/2" / Materiales Baño de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 250 Tornillos Wafer 3 x1/2" / Materiales Baño de Azotea' AND date = '2025-08-14'
);

-- 1615. Habilitacion de Infraestructura - 500 Tornillos Plancha 6 x 1" / Materiales Baño de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 500 Tornillos Plancha 6 x 1" / Materiales Baño de Azotea', 13.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '500 Tornillos Plancha 6 x 1" / Materiales Baño de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 500 Tornillos Plancha 6 x 1" / Materiales Baño de Azotea' AND date = '2025-08-14'
);

-- 1616. Habilitacion de Infraestructura - 01 Cinta de Malla 2 1/2" / Materiales Baño de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Cinta de Malla 2 1/2" / Materiales Baño de Azotea', 15.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '01 Cinta de Malla 2 1/2" / Materiales Baño de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Cinta de Malla 2 1/2" / Materiales Baño de Azotea' AND date = '2025-08-14'
);

-- 1617. Habilitacion de Infraestructura - 03 Esquineros Metalicos 0.3 x 3 mts /Materiales Baño de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 03 Esquineros Metalicos 0.3 x 3 mts /Materiales Baño de Azotea', 16.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '03 Esquineros Metalicos 0.3 x 3 mts /Materiales Baño de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 03 Esquineros Metalicos 0.3 x 3 mts /Materiales Baño de Azotea' AND date = '2025-08-14'
);

-- 1618. Habilitacion de Infraestructura / Pago de Mano de Obra - Azotea Baños A Cta S/. 100.00.= Pendte S/. 3400.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Azotea Baños A Cta S/. 100.00.= Pendte S/. 3400.00.=', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', 'Azotea Baños A Cta S/. 100.00.= Pendte S/. 3400.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Azotea Baños A Cta S/. 100.00.= Pendte S/. 3400.00.=' AND date = '2025-08-14'
);

-- 1619. Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 9,350.00.= Pendte S/. 0,000.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 9,350.00.= Pendte S/. 0,000.00.=', 3000.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', 'Sistema Directo Ventanales Azotea - A Cta 9,350.00.= Pendte S/. 0,000.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Sistema Directo Ventanales Azotea - A Cta 9,350.00.= Pendte S/. 0,000.00.=' AND date = '2025-08-14'
);

-- 1620. Habilitacion de Infraestructura - 06 Codos de Luz 3/4" / Materiales Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 06 Codos de Luz 3/4" / Materiales Baño Azotea', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '06 Codos de Luz 3/4" / Materiales Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 06 Codos de Luz 3/4" / Materiales Baño Azotea' AND date = '2025-08-14'
);

-- 1621. Habilitacion de Infraestructura - 02 Discos de Corte / Materiales Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 02 Discos de Corte / Materiales Baño Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '02 Discos de Corte / Materiales Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 02 Discos de Corte / Materiales Baño Azotea' AND date = '2025-08-14'
);

-- 1622. Habilitacion de Infraestructura - 01 Saco de Yeso 10 Kg / Materiales Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Saco de Yeso 10 Kg / Materiales Baño Azotea', 6.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '01 Saco de Yeso 10 Kg / Materiales Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Saco de Yeso 10 Kg / Materiales Baño Azotea' AND date = '2025-08-14'
);

-- 1623. Habilitacion de Infraestructura - 01 Bolsa Pegamento para Mayolicas/ Materiales Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 01 Bolsa Pegamento para Mayolicas/ Materiales Baño Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '01 Bolsa Pegamento para Mayolicas/ Materiales Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 01 Bolsa Pegamento para Mayolicas/ Materiales Baño Azotea' AND date = '2025-08-14'
);

-- 1624. Habilitacion de Infraestructura - 20 Clavos de 1 1/2" / Materiales Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 20 Clavos de 1 1/2" / Materiales Baño Azotea', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '20 Clavos de 1 1/2" / Materiales Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 20 Clavos de 1 1/2" / Materiales Baño Azotea' AND date = '2025-08-14'
);

-- 1625. Habilitacion de Infraestructura - 04 Tubos de Luz 3/4" / Materiales Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - 04 Tubos de Luz 3/4" / Materiales Baño Azotea', 12.8, 'expense', 'Habilitacion de Infraestructura', '2025-08-14', '04 Tubos de Luz 3/4" / Materiales Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - 04 Tubos de Luz 3/4" / Materiales Baño Azotea' AND date = '2025-08-14'
);

-- 1626. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.0, 'expense', 'Pasajes', '2025-08-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-08-15'
);

-- 1627. Viaticos - Compra de Pan + Limones 25 Unds + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + Limones 25 Unds + 01 Menu', 15.0, 'expense', 'Viaticos', '2025-08-15', 'Compra de Pan + Limones 25 Unds + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + Limones 25 Unds + 01 Menu' AND date = '2025-08-15'
);

-- 1628. Equipos, Perifericos y Accesorios - Compra de 01 Terma Avalon 4500 w Marca Rotoplas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Terma Avalon 4500 w Marca Rotoplas', 289.9, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-15', 'Compra de 01 Terma Avalon 4500 w Marca Rotoplas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Terma Avalon 4500 w Marca Rotoplas' AND date = '2025-08-15'
);

-- 1629. Equipos, Perifericos y Accesorios - Compra de 02 Escritorios de 120 x 70 x 50 + 02 Sillones Gerenciales Negros
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 02 Escritorios de 120 x 70 x 50 + 02 Sillones Gerenciales Negros', 1159.6, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-15', 'Compra de 02 Escritorios de 120 x 70 x 50 + 02 Sillones Gerenciales Negros'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 02 Escritorios de 120 x 70 x 50 + 02 Sillones Gerenciales Negros' AND date = '2025-08-15'
);

-- 1630. Habilitacion de Infraestructura - Pago Mano Obra Paredes Baño de Azotea (A Cta. 110.00.=)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano Obra Paredes Baño de Azotea (A Cta. 110.00.=)', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-15', 'Pago Mano Obra Paredes Baño de Azotea (A Cta. 110.00.=)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano Obra Paredes Baño de Azotea (A Cta. 110.00.=)' AND date = '2025-08-15'
);

-- 1631. Habilitacion de Infraestructura - Compra de 04 Tubos de Luz /Materiales Electricos  para Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 04 Tubos de Luz /Materiales Electricos  para Azotea', 12.8, 'expense', 'Habilitacion de Infraestructura', '2025-08-15', 'Compra de 04 Tubos de Luz /Materiales Electricos  para Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 04 Tubos de Luz /Materiales Electricos  para Azotea' AND date = '2025-08-15'
);

-- 1632. Habilitacion de Infraestructura - Compra de 04 Cajas Rectangulares /Materiales Electricos  para Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 04 Cajas Rectangulares /Materiales Electricos  para Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-15', 'Compra de 04 Cajas Rectangulares /Materiales Electricos  para Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 04 Cajas Rectangulares /Materiales Electricos  para Azotea' AND date = '2025-08-15'
);

-- 1633. Habilitacion de Infraestructura - Pago Mano Obra Paredes Baño de Azotea (A Cta. 140.00.=)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano Obra Paredes Baño de Azotea (A Cta. 140.00.=)', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-15', 'Pago Mano Obra Paredes Baño de Azotea (A Cta. 140.00.=)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano Obra Paredes Baño de Azotea (A Cta. 140.00.=)' AND date = '2025-08-15'
);

-- 1634. Equipos, Perifericos y Accesorios - Movilidad para Transnporte de Compras en Sodimac
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Movilidad para Transnporte de Compras en Sodimac', 40.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-15', 'Movilidad para Transnporte de Compras en Sodimac'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Movilidad para Transnporte de Compras en Sodimac' AND date = '2025-08-15'
);

-- 1635. Habilitacion de Infraestructura - Compra de 01 Cinta Aislante / Materiales Electricos para Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Cinta Aislante / Materiales Electricos para Azotea', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-15', 'Compra de 01 Cinta Aislante / Materiales Electricos para Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Cinta Aislante / Materiales Electricos para Azotea' AND date = '2025-08-15'
);

-- 1636. Habilitacion de Infraestructura - Pago Mano de Obra - Paredes de Baño Azotea (Pago de Saldo Pendte de S/. 450.00.=)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra - Paredes de Baño Azotea (Pago de Saldo Pendte de S/. 450.00.=)', 310.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-15', 'Pago Mano de Obra - Paredes de Baño Azotea (Pago de Saldo Pendte de S/. 450.00.=)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra - Paredes de Baño Azotea (Pago de Saldo Pendte de S/. 450.00.=)' AND date = '2025-08-15'
);

-- 1637. Habilitacion de Infraestructura - Compra 02 Interruptores Tomacorrientes Mixtos / Materiales Electricos para Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Interruptores Tomacorrientes Mixtos / Materiales Electricos para Azotea', 11.53, 'expense', 'Habilitacion de Infraestructura', '2025-08-15', 'Compra 02 Interruptores Tomacorrientes Mixtos / Materiales Electricos para Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Interruptores Tomacorrientes Mixtos / Materiales Electricos para Azotea' AND date = '2025-08-15'
);

-- 1638. Habilitacion de Infraestructura - Compra 01 Tomacorriente Doble / Materiales Electricos para Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Tomacorriente Doble / Materiales Electricos para Azotea', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-15', 'Compra 01 Tomacorriente Doble / Materiales Electricos para Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Tomacorriente Doble / Materiales Electricos para Azotea' AND date = '2025-08-15'
);

-- 1639. Habilitacion de Infraestructura - Compra 03 Cajas Octogonales / Materiales Electricos para Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 Cajas Octogonales / Materiales Electricos para Azotea', 7.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-15', 'Compra 03 Cajas Octogonales / Materiales Electricos para Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 Cajas Octogonales / Materiales Electricos para Azotea' AND date = '2025-08-15'
);

-- 1640. Habilitacion de Infraestructura - Compra 12 Curvas para Luz Electrica / Materiales Electricos para Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 12 Curvas para Luz Electrica / Materiales Electricos para Azotea', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-15', 'Compra 12 Curvas para Luz Electrica / Materiales Electricos para Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 12 Curvas para Luz Electrica / Materiales Electricos para Azotea' AND date = '2025-08-15'
);

-- 1641. Habilitacion de Infraestructura - Compra 06 Tubos 3/4" / Materiales Electricos para Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 06 Tubos 3/4" / Materiales Electricos para Azotea', 19.2, 'expense', 'Habilitacion de Infraestructura', '2025-08-15', 'Compra 06 Tubos 3/4" / Materiales Electricos para Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 06 Tubos 3/4" / Materiales Electricos para Azotea' AND date = '2025-08-15'
);

-- 1642. Equipos, Perifericos y Accesorios - Pago Mano de Obra - Armado 02 Escritorios + 02 Sillones
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago Mano de Obra - Armado 02 Escritorios + 02 Sillones', 90.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-15', 'Pago Mano de Obra - Armado 02 Escritorios + 02 Sillones'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago Mano de Obra - Armado 02 Escritorios + 02 Sillones' AND date = '2025-08-15'
);

-- 1643. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.5, 'expense', 'Pasajes', '2025-08-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-08-16'
);

-- 1644. Viaticos - Compra de 01 Pack Snacks Bells + 01 Bebida Coca Cola 1,50 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Pack Snacks Bells + 01 Bebida Coca Cola 1,50 Lts', 19.2, 'expense', 'Viaticos', '2025-08-16', 'Compra de 01 Pack Snacks Bells + 01 Bebida Coca Cola 1,50 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Pack Snacks Bells + 01 Bebida Coca Cola 1,50 Lts' AND date = '2025-08-16'
);

-- 1645. Habilitacion de Infraestructura - Compra 01 Bolsa Pegamento para Mayolicas / Materiales Electricos Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Bolsa Pegamento para Mayolicas / Materiales Electricos Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-16', 'Compra 01 Bolsa Pegamento para Mayolicas / Materiales Electricos Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Bolsa Pegamento para Mayolicas / Materiales Electricos Azotea' AND date = '2025-08-16'
);

-- 1646. Habilitacion de Infraestructura - Compra 01 Bolsa Yeso 10 Kg / Materiales Electricos Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Bolsa Yeso 10 Kg / Materiales Electricos Azotea', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-16', 'Compra 01 Bolsa Yeso 10 Kg / Materiales Electricos Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Bolsa Yeso 10 Kg / Materiales Electricos Azotea' AND date = '2025-08-16'
);

-- 1647. Habilitacion de Infraestructura - Compra 01 Parente Construtek 64 x 30 x 0,45 x 3 mts / Paredes de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Parente Construtek 64 x 30 x 0,45 x 3 mts / Paredes de Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-16', 'Compra 01 Parente Construtek 64 x 30 x 0,45 x 3 mts / Paredes de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Parente Construtek 64 x 30 x 0,45 x 3 mts / Paredes de Azotea' AND date = '2025-08-16'
);

-- 1648. Habilitacion de Infraestructura - Compra 02 Angulos Esquineros / Cielo Raso de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Angulos Esquineros / Cielo Raso de Azotea', 10.6, 'expense', 'Habilitacion de Infraestructura', '2025-08-16', 'Compra 02 Angulos Esquineros / Cielo Raso de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Angulos Esquineros / Cielo Raso de Azotea' AND date = '2025-08-16'
);

-- 1649. Habilitacion de Infraestructura - Compra 01 Parente Construtek 64 x 30 x 0,45 x 3 mts / Paresdes de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Parente Construtek 64 x 30 x 0,45 x 3 mts / Paresdes de Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-16', 'Compra 01 Parente Construtek 64 x 30 x 0,45 x 3 mts / Paresdes de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Parente Construtek 64 x 30 x 0,45 x 3 mts / Paresdes de Azotea' AND date = '2025-08-16'
);

-- 1650. Habilitacion de Infraestructura - Compra 02 Angulos Perimetrales / Cielo Raso de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Angulos Perimetrales / Cielo Raso de Azotea', 16.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-16', 'Compra 02 Angulos Perimetrales / Cielo Raso de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Angulos Perimetrales / Cielo Raso de Azotea' AND date = '2025-08-16'
);

-- 1651. Habilitacion de Infraestructura - Compra de 02 Focos LED 48 w
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 02 Focos LED 48 w', 36.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-16', 'Compra de 02 Focos LED 48 w'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 02 Focos LED 48 w' AND date = '2025-08-16'
);

-- 1652. Habilitacion de Infraestructura - Compra de 01 Panel Luminoso Brook 32 w
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Panel Luminoso Brook 32 w', 55.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-16', 'Compra de 01 Panel Luminoso Brook 32 w'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Panel Luminoso Brook 32 w' AND date = '2025-08-16'
);

-- 1653. Habilitacion de Infraestructura - Compra de 04 Tapas Redondas / Materiales Electricos para Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 04 Tapas Redondas / Materiales Electricos para Azotea', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-16', 'Compra de 04 Tapas Redondas / Materiales Electricos para Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 04 Tapas Redondas / Materiales Electricos para Azotea' AND date = '2025-08-16'
);

-- 1654. Habilitacion de Infraestructura - Pago Mano de Obra Cielo Raso con Bloquetas de Vinyl 50 mts 2
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Cielo Raso con Bloquetas de Vinyl 50 mts 2', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-16', 'Pago Mano de Obra Cielo Raso con Bloquetas de Vinyl 50 mts 2'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Cielo Raso con Bloquetas de Vinyl 50 mts 2' AND date = '2025-08-16'
);

-- 1655. Habilitacion de Infraestructura - Pago Mano de Obra Cielo Raso con Bloquetas de Vinyl 50 mts 2
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Cielo Raso con Bloquetas de Vinyl 50 mts 2', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-16', 'Pago Mano de Obra Cielo Raso con Bloquetas de Vinyl 50 mts 2'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Cielo Raso con Bloquetas de Vinyl 50 mts 2' AND date = '2025-08-16'
);

-- 1656. Habilitacion de Infraestructura - Pago Mano de Obra Instalaciones Electricas de Azotea + Departamento + Baño
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Instalaciones Electricas de Azotea + Departamento + Baño', 300.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-16', 'Pago Mano de Obra Instalaciones Electricas de Azotea + Departamento + Baño'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Instalaciones Electricas de Azotea + Departamento + Baño' AND date = '2025-08-16'
);

-- 1657. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.5, 'expense', 'Ajuste por Diferencia', '2025-08-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2025-08-16'
);

-- 1658. Viaticos - 01 Arroz Chaufa + 01 Aeropuerto
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Arroz Chaufa + 01 Aeropuerto', 25.0, 'expense', 'Viaticos', '2025-08-17', '01 Arroz Chaufa + 01 Aeropuerto'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Arroz Chaufa + 01 Aeropuerto' AND date = '2025-08-17'
);

-- 1659. Viaticos - Compra de Pan + 01 Lt de Quinua
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Lt de Quinua', 6.0, 'expense', 'Viaticos', '2025-08-18', 'Compra de Pan + 01 Lt de Quinua'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Lt de Quinua' AND date = '2025-08-18'
);

-- 1660. Habilitacion de Infraestructura - Compra 100 Tornillos de 5 x 1"
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 100 Tornillos de 5 x 1"', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 100 Tornillos de 5 x 1"'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 100 Tornillos de 5 x 1"' AND date = '2025-08-18'
);

-- 1661. Habilitacion de Infraestructura - Compra de 01 Lavatorio Cocina Monaco 120 cm x 40 x cm x 70 cm
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Lavatorio Cocina Monaco 120 cm x 40 x cm x 70 cm', 80.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra de 01 Lavatorio Cocina Monaco 120 cm x 40 x cm x 70 cm'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Lavatorio Cocina Monaco 120 cm x 40 x cm x 70 cm' AND date = '2025-08-18'
);

-- 1662. Habilitacion de Infraestructura - Compra 04 Sacos para Desmonte
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Sacos para Desmonte', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 04 Sacos para Desmonte'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Sacos para Desmonte' AND date = '2025-08-18'
);

-- 1663. Habilitacion de Infraestructura - Compra 01 Codo de Luz 1/2"
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Codo de Luz 1/2"', 0.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 01 Codo de Luz 1/2"'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Codo de Luz 1/2"' AND date = '2025-08-18'
);

-- 1664. Prestamos a Terceros - Ginocchio M Karla / Medicnas para Terceros Hormonas Shaddai
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karla / Medicnas para Terceros Hormonas Shaddai', 100.0, 'expense', 'Prestamos a Terceros', '2025-08-18', 'Ginocchio M Karla / Medicnas para Terceros Hormonas Shaddai'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karla / Medicnas para Terceros Hormonas Shaddai' AND date = '2025-08-18'
);

-- 1665. Habilitacion de Infraestructura - Pago Mano de Obra A Cta de Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra A Cta de Instalaciones Sanitarias Departamento Azotea', 150.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Pago Mano de Obra A Cta de Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra A Cta de Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1666. Habilitacion de Infraestructura - Compra 02 Tubos de Abasto 4"
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Tubos de Abasto 4"', 28.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 02 Tubos de Abasto 4"'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Tubos de Abasto 4"' AND date = '2025-08-18'
);

-- 1667. Habilitacion de Infraestructura - Compra 01 Llave de Ducha
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Llave de Ducha', 18.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 01 Llave de Ducha'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Llave de Ducha' AND date = '2025-08-18'
);

-- 1668. Equipos, Perifericos y Accesorios - Compra de 01 Llave Stilson
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Llave Stilson', 35.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-18', 'Compra de 01 Llave Stilson'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Llave Stilson' AND date = '2025-08-18'
);

-- 1669. Habilitacion de Infraestructura - Compra 02 Tubos de 2" Desague
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Tubos de 2" Desague', 18.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 02 Tubos de 2" Desague'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Tubos de 2" Desague' AND date = '2025-08-18'
);

-- 1670. Habilitacion de Infraestructura - Compra 02 Mangueras Corrugadas / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Mangueras Corrugadas / Instalaciones Sanitarias Departamento Azotea', 36.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 02 Mangueras Corrugadas / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Mangueras Corrugadas / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1671. Habilitacion de Infraestructura - Compra 01 Cachimbo 4" / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cachimbo 4" / Instalaciones Sanitarias Departamento Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 01 Cachimbo 4" / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cachimbo 4" / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1672. Habilitacion de Infraestructura - Compra 02 Adaptadores 2" / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Adaptadores 2" / Instalaciones Sanitarias Departamento Azotea', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 02 Adaptadores 2" / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Adaptadores 2" / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1673. Habilitacion de Infraestructura - Compra 04 Codos 4" x 90° / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Codos 4" x 90° / Instalaciones Sanitarias Departamento Azotea', 26.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 04 Codos 4" x 90° / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Codos 4" x 90° / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1674. Habilitacion de Infraestructura - Compra 16 Codos 1/2 x 60 / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 16 Codos 1/2 x 60 / Instalaciones Sanitarias Departamento Azotea', 16.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 16 Codos 1/2 x 60 / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 16 Codos 1/2 x 60 / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1675. Habilitacion de Infraestructura - Compra 07 Codos Bronce 1/2 Pesados / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 07 Codos Bronce 1/2 Pesados / Instalaciones Sanitarias Departamento Azotea', 63.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 07 Codos Bronce 1/2 Pesados / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 07 Codos Bronce 1/2 Pesados / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1676. Habilitacion de Infraestructura - Compra 03 Tees 1/2 Bronce / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 Tees 1/2 Bronce / Instalaciones Sanitarias Departamento Azotea', 21.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 03 Tees 1/2 Bronce / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 Tees 1/2 Bronce / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1677. Habilitacion de Infraestructura - Compra 16 Adaptadores 1/2 Plastica / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 16 Adaptadores 1/2 Plastica / Instalaciones Sanitarias Departamento Azotea', 22.4, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 16 Adaptadores 1/2 Plastica / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 16 Adaptadores 1/2 Plastica / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1678. Habilitacion de Infraestructura - Compra 10 Codos 2" x 90 / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 10 Codos 2" x 90 / Instalaciones Sanitarias Departamento Azotea', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 10 Codos 2" x 90 / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 10 Codos 2" x 90 / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1679. Habilitacion de Infraestructura - Compra 03 Tubos de 4" / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 Tubos de 4" / Instalaciones Sanitarias Departamento Azotea', 55.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 03 Tubos de 4" / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 Tubos de 4" / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1680. Habilitacion de Infraestructura - Compra 02 Tubos 4 x 2 DSG / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Tubos 4 x 2 DSG / Instalaciones Sanitarias Departamento Azotea', 18.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 02 Tubos 4 x 2 DSG / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Tubos 4 x 2 DSG / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1681. Habilitacion de Infraestructura - Compra 02 Yees 2" / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Yees 2" / Instalaciones Sanitarias Departamento Azotea', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 02 Yees 2" / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Yees 2" / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1682. Habilitacion de Infraestructura - Compra 02 Uniones 2" DSG / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Uniones 2" DSG / Instalaciones Sanitarias Departamento Azotea', 4.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 02 Uniones 2" DSG / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Uniones 2" DSG / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1683. Habilitacion de Infraestructura - Compra 02 Tubos 1/2" S/P Plastica / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Tubos 1/2" S/P Plastica / Instalaciones Sanitarias Departamento Azotea', 36.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 02 Tubos 1/2" S/P Plastica / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Tubos 1/2" S/P Plastica / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1684. Habilitacion de Infraestructura - Compra 05 Cintas Teflon / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 05 Cintas Teflon / Instalaciones Sanitarias Departamento Azotea', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 05 Cintas Teflon / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 05 Cintas Teflon / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1685. Habilitacion de Infraestructura - Compra 01 Pegamento Oatey 32 Oz / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Pegamento Oatey 32 Oz / Instalaciones Sanitarias Departamento Azotea', 46.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 01 Pegamento Oatey 32 Oz / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Pegamento Oatey 32 Oz / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1686. Habilitacion de Infraestructura - Compra 04 Tubos de Abasto 1/2 x 50 Bronce / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Tubos de Abasto 1/2 x 50 Bronce / Instalaciones Sanitarias Departamento Azotea', 32.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 04 Tubos de Abasto 1/2 x 50 Bronce / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Tubos de Abasto 1/2 x 50 Bronce / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1687. Habilitacion de Infraestructura - Compra 02 Kit Trampa para Lavatorio Trebol / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Kit Trampa para Lavatorio Trebol / Instalaciones Sanitarias Departamento Azotea', 36.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 02 Kit Trampa para Lavatorio Trebol / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Kit Trampa para Lavatorio Trebol / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1688. Habilitacion de Infraestructura - Compra 02 Sikaflex / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Sikaflex / Instalaciones Sanitarias Departamento Azotea', 70.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 02 Sikaflex / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Sikaflex / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1689. Habilitacion de Infraestructura - Compra 02 Trampas Flexibles para Lavatorio Hardman / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Trampas Flexibles para Lavatorio Hardman / Instalaciones Sanitarias Departamento Azotea', 28.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 02 Trampas Flexibles para Lavatorio Hardman / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Trampas Flexibles para Lavatorio Hardman / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1690. Habilitacion de Infraestructura - Compra 01 Valvula Esferica M/Redondo / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Valvula Esferica M/Redondo / Instalaciones Sanitarias Departamento Azotea', 17.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 01 Valvula Esferica M/Redondo / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Valvula Esferica M/Redondo / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1691. Habilitacion de Infraestructura - Compra 03 Tees 1/2" / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 Tees 1/2" / Instalaciones Sanitarias Departamento Azotea', 4.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 03 Tees 1/2" / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 Tees 1/2" / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1692. Habilitacion de Infraestructura - Compra 05 Tapones de 1/2" / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 05 Tapones de 1/2" / Instalaciones Sanitarias Departamento Azotea', 6.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-18', 'Compra 05 Tapones de 1/2" / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 05 Tapones de 1/2" / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-18'
);

-- 1693. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.7, 'expense', 'Pasajes', '2025-08-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-08-19'
);

-- 1694. Viaticos - 01 Menu + Pan 08 Unds + 03 Tamales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Menu + Pan 08 Unds + 03 Tamales', 18.0, 'expense', 'Viaticos', '2025-08-19', '01 Menu + Pan 08 Unds + 03 Tamales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Menu + Pan 08 Unds + 03 Tamales' AND date = '2025-08-19'
);

-- 1695. Habilitacion de Infraestructura - Compra 04 Casetones 120 cm x 30 cm x 12 cm / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Casetones 120 cm x 30 cm x 12 cm / Instalaciones Sanitarias Departamento Azotea', 44.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 04 Casetones 120 cm x 30 cm x 12 cm / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Casetones 120 cm x 30 cm x 12 cm / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1696. Habilitacion de Infraestructura - Compra 04 Carretillas Arena Gruesa / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Carretillas Arena Gruesa / Instalaciones Sanitarias Departamento Azotea', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 04 Carretillas Arena Gruesa / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Carretillas Arena Gruesa / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1697. Habilitacion de Infraestructura - Compra 02 Bolsas de Cemento / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Bolsas de Cemento / Instalaciones Sanitarias Departamento Azotea', 61.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 02 Bolsas de Cemento / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Bolsas de Cemento / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1698. Habilitacion de Infraestructura - Compra 56 Ladrillos Pandereta / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 56 Ladrillos Pandereta / Instalaciones Sanitarias Departamento Azotea', 42.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 56 Ladrillos Pandereta / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 56 Ladrillos Pandereta / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1699. Habilitacion de Infraestructura - Compra 01 Bolsa de Cemento / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Bolsa de Cemento / Instalaciones Sanitarias Departamento Azotea', 30.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 01 Bolsa de Cemento / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Bolsa de Cemento / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1700. Habilitacion de Infraestructura - Compra 01 Varilla de Fe 8 mm / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Varilla de Fe 8 mm / Instalaciones Sanitarias Departamento Azotea', 16.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 01 Varilla de Fe 8 mm / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Varilla de Fe 8 mm / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1701. Habilitacion de Infraestructura - Acarreo de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Acarreo de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarreo de Materiales' AND date = '2025-08-19'
);

-- 1702. Habilitacion de Infraestructura - Compra 04 Casetones 120 cm x 30 cm x 12 cm / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Casetones 120 cm x 30 cm x 12 cm / Instalaciones Sanitarias Departamento Azotea', 44.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 04 Casetones 120 cm x 30 cm x 12 cm / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Casetones 120 cm x 30 cm x 12 cm / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1703. Habilitacion de Infraestructura - Compra 08 Parantes Construtek 64 x 30 x 0,45 x 3 mts / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 08 Parantes Construtek 64 x 30 x 0,45 x 3 mts / Instalaciones Sanitarias Departamento Azotea', 88.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 08 Parantes Construtek 64 x 30 x 0,45 x 3 mts / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 08 Parantes Construtek 64 x 30 x 0,45 x 3 mts / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1704. Habilitacion de Infraestructura - Compra 01 Riel 2 1/2 65 x 25 x 45 mm x 3 mts / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Riel 2 1/2 65 x 25 x 45 mm x 3 mts / Instalaciones Sanitarias Departamento Azotea', 9.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 01 Riel 2 1/2 65 x 25 x 45 mm x 3 mts / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Riel 2 1/2 65 x 25 x 45 mm x 3 mts / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1705. Habilitacion de Infraestructura - Compra 01 Plancha Drywall RH / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Plancha Drywall RH / Instalaciones Sanitarias Departamento Azotea', 44.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 01 Plancha Drywall RH / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Plancha Drywall RH / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1706. Habilitacion de Infraestructura - Compra 250 Tornillos Plancha 6 x 1" / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 250 Tornillos Plancha 6 x 1" / Instalaciones Sanitarias Departamento Azotea', 7.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 250 Tornillos Plancha 6 x 1" / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 250 Tornillos Plancha 6 x 1" / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1707. Habilitacion de Infraestructura - Compra 250 Tornillos Wafer 3 x1/2" / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 250 Tornillos Wafer 3 x1/2" / Instalaciones Sanitarias Departamento Azotea', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 250 Tornillos Wafer 3 x1/2" / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 250 Tornillos Wafer 3 x1/2" / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1708. Habilitacion de Infraestructura - Compra 01 Caja Masilla 20 Kg para Drywall / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Caja Masilla 20 Kg para Drywall / Instalaciones Sanitarias Departamento Azotea', 38.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 01 Caja Masilla 20 Kg para Drywall / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Caja Masilla 20 Kg para Drywall / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1709. Habilitacion de Infraestructura - Mano de Obra Ventanales Azotea / Retiro y Colocacion con Recorte de Paño Fijo de Sistema Directo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra Ventanales Azotea / Retiro y Colocacion con Recorte de Paño Fijo de Sistema Directo', 60.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Mano de Obra Ventanales Azotea / Retiro y Colocacion con Recorte de Paño Fijo de Sistema Directo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra Ventanales Azotea / Retiro y Colocacion con Recorte de Paño Fijo de Sistema Directo' AND date = '2025-08-19'
);

-- 1710. Habilitacion de Infraestructura - Compra 02 Tees de 1/2" / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Tees de 1/2" / Instalaciones Sanitarias Departamento Azotea', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 02 Tees de 1/2" / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Tees de 1/2" / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1711. Habilitacion de Infraestructura - Compra 06 Grapas / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 06 Grapas / Instalaciones Sanitarias Departamento Azotea', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 06 Grapas / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 06 Grapas / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1712. Habilitacion de Infraestructura - Compra 02 Uniones de 2/3" / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Uniones de 2/3" / Instalaciones Sanitarias Departamento Azotea', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 02 Uniones de 2/3" / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Uniones de 2/3" / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1713. Habilitacion de Infraestructura - Compra 01 Disco de Corte para Fe / Instalaciones Sanitarias Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Disco de Corte para Fe / Instalaciones Sanitarias Departamento Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-19', 'Compra 01 Disco de Corte para Fe / Instalaciones Sanitarias Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Disco de Corte para Fe / Instalaciones Sanitarias Departamento Azotea' AND date = '2025-08-19'
);

-- 1714. Esparcimiento - Compra 01 Ron Roque 700 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Ron Roque 700 ml', 13.7, 'expense', 'Esparcimiento', '2025-08-19', 'Compra 01 Ron Roque 700 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 01 Ron Roque 700 ml' AND date = '2025-08-19'
);

-- 1715. Esparcimiento - Compra 01 Bebida Coca Cola 1,50 Lt
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Bebida Coca Cola 1,50 Lt', 7.0, 'expense', 'Esparcimiento', '2025-08-19', 'Compra 01 Bebida Coca Cola 1,50 Lt'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 01 Bebida Coca Cola 1,50 Lt' AND date = '2025-08-19'
);

-- 1716. Esparcimiento - Compra Pack Maracuya con Vodka 06 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra Pack Maracuya con Vodka 06 Unds', 29.9, 'expense', 'Esparcimiento', '2025-08-19', 'Compra Pack Maracuya con Vodka 06 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra Pack Maracuya con Vodka 06 Unds' AND date = '2025-08-19'
);

-- 1717. Esparcimiento - Compra 01 Snack Tortees 90 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Snack Tortees 90 gr', 2.3, 'expense', 'Esparcimiento', '2025-08-19', 'Compra 01 Snack Tortees 90 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 01 Snack Tortees 90 gr' AND date = '2025-08-19'
);

-- 1718. Viaticos - 02 Ceviches de Anchoveta con Chicharron de Pota + 01 Cerveza + Pan 08 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 02 Ceviches de Anchoveta con Chicharron de Pota + 01 Cerveza + Pan 08 Unds', 30.0, 'expense', 'Viaticos', '2025-08-20', '02 Ceviches de Anchoveta con Chicharron de Pota + 01 Cerveza + Pan 08 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 02 Ceviches de Anchoveta con Chicharron de Pota + 01 Cerveza + Pan 08 Unds' AND date = '2025-08-20'
);

-- 1719. Equipos, Perifericos y Accesorios - Mantenimiento Sillas / Compra 01 Thinner 03 Lts + 02 Lijas 40 para Fe + 02 Brochas 2" + 03 Mts Plastico
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Mantenimiento Sillas / Compra 01 Thinner 03 Lts + 02 Lijas 40 para Fe + 02 Brochas 2" + 03 Mts Plastico', 41.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-20', 'Mantenimiento Sillas / Compra 01 Thinner 03 Lts + 02 Lijas 40 para Fe + 02 Brochas 2" + 03 Mts Plastico'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Mantenimiento Sillas / Compra 01 Thinner 03 Lts + 02 Lijas 40 para Fe + 02 Brochas 2" + 03 Mts Plastico' AND date = '2025-08-20'
);

-- 1720. Habilitacion de Infraestructura - Compra 01 Tubo 1/2" para Agua / Azotea Instalaciones Sanitarias
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Tubo 1/2" para Agua / Azotea Instalaciones Sanitarias', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 01 Tubo 1/2" para Agua / Azotea Instalaciones Sanitarias'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Tubo 1/2" para Agua / Azotea Instalaciones Sanitarias' AND date = '2025-08-20'
);

-- 1721. Habilitacion de Infraestructura - Compra 01 Yee de 4" a 2" / Azotea Instalaciones Sanitarias
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Yee de 4" a 2" / Azotea Instalaciones Sanitarias', 9.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 01 Yee de 4" a 2" / Azotea Instalaciones Sanitarias'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Yee de 4" a 2" / Azotea Instalaciones Sanitarias' AND date = '2025-08-20'
);

-- 1722. Habilitacion de Infraestructura - Compra 02 Tees de 2"/ Azotea Instalaciones Sanitarias
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Tees de 2"/ Azotea Instalaciones Sanitarias', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 02 Tees de 2"/ Azotea Instalaciones Sanitarias'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Tees de 2"/ Azotea Instalaciones Sanitarias' AND date = '2025-08-20'
);

-- 1723. Equipos, Perifericos y Accesorios - Compra Vidrios de 08 mm Biselados para 02 Mesas de Atencion / A cta S/. 105.00.= Saldo Pendte S/. 105.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Vidrios de 08 mm Biselados para 02 Mesas de Atencion / A cta S/. 105.00.= Saldo Pendte S/. 105.00.=', 105.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-20', 'Compra Vidrios de 08 mm Biselados para 02 Mesas de Atencion / A cta S/. 105.00.= Saldo Pendte S/. 105.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra Vidrios de 08 mm Biselados para 02 Mesas de Atencion / A cta S/. 105.00.= Saldo Pendte S/. 105.00.=' AND date = '2025-08-20'
);

-- 1724. Habilitacion de Infraestructura - Compra 01 Ducha Española / Aparatos Sanitarios Baño Departameto Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Ducha Española / Aparatos Sanitarios Baño Departameto Azotea', 26.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 01 Ducha Española / Aparatos Sanitarios Baño Departameto Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Ducha Española / Aparatos Sanitarios Baño Departameto Azotea' AND date = '2025-08-20'
);

-- 1725. Habilitacion de Infraestructura - Compra 01 Niple Bronce / Azotea Instalaciones Sanitarias
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Niple Bronce / Azotea Instalaciones Sanitarias', 9.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 01 Niple Bronce / Azotea Instalaciones Sanitarias'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Niple Bronce / Azotea Instalaciones Sanitarias' AND date = '2025-08-20'
);

-- 1726. Habilitacion de Infraestructura - Compra Union 1/2" / Azotea Instalaciones Sanitarias
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Union 1/2" / Azotea Instalaciones Sanitarias', 1.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra Union 1/2" / Azotea Instalaciones Sanitarias'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Union 1/2" / Azotea Instalaciones Sanitarias' AND date = '2025-08-20'
);

-- 1727. Habilitacion de Infraestructura - Compra 01 Cinta Teflon / Azotea Instalaciones Sanitarias
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cinta Teflon / Azotea Instalaciones Sanitarias', 1.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 01 Cinta Teflon / Azotea Instalaciones Sanitarias'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cinta Teflon / Azotea Instalaciones Sanitarias' AND date = '2025-08-20'
);

-- 1728. Habilitacion de Infraestructura - Compra Union 1/2" / Azotea Instalaciones Sanitarias
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Union 1/2" / Azotea Instalaciones Sanitarias', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra Union 1/2" / Azotea Instalaciones Sanitarias'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Union 1/2" / Azotea Instalaciones Sanitarias' AND date = '2025-08-20'
);

-- 1729. Equipos, Perifericos y Accesorios - Manenimiento Sillas / 01 Punto de Soldadura
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Manenimiento Sillas / 01 Punto de Soldadura', 15.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-20', 'Manenimiento Sillas / 01 Punto de Soldadura'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Manenimiento Sillas / 01 Punto de Soldadura' AND date = '2025-08-20'
);

-- 1730. Habilitacion de Infraestructura - Compra 01 Pegamento Oatey 32 oz / Azotea Instalaciones Sanitarias
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Pegamento Oatey 32 oz / Azotea Instalaciones Sanitarias', 46.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 01 Pegamento Oatey 32 oz / Azotea Instalaciones Sanitarias'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Pegamento Oatey 32 oz / Azotea Instalaciones Sanitarias' AND date = '2025-08-20'
);

-- 1731. Habilitacion de Infraestructura - Compra 01 Tee 4" / Azotea Instalaciones Sanitarias
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Tee 4" / Azotea Instalaciones Sanitarias', 1.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 01 Tee 4" / Azotea Instalaciones Sanitarias'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Tee 4" / Azotea Instalaciones Sanitarias' AND date = '2025-08-20'
);

-- 1732. Habilitacion de Infraestructura - Movilidad para Acarreo de Materiales / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Movilidad para Acarreo de Materiales / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 14.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Movilidad para Acarreo de Materiales / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Movilidad para Acarreo de Materiales / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-20'
);

-- 1733. Habilitacion de Infraestructura - Compra Ceramicos Tiny 30 cm x 60 cm 40 m2 Fachada / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Ceramicos Tiny 30 cm x 60 cm 40 m2 Fachada / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 1030.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra Ceramicos Tiny 30 cm x 60 cm 40 m2 Fachada / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Ceramicos Tiny 30 cm x 60 cm 40 m2 Fachada / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-20'
);

-- 1734. Habilitacion de Infraestructura - Compra Porcelanato Gris 06 m2 / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Porcelanato Gris 06 m2 / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 330.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra Porcelanato Gris 06 m2 / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Porcelanato Gris 06 m2 / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-20'
);

-- 1735. Habilitacion de Infraestructura - Compra Ceramicos 30 cm x 60 cm 16 m2 Paredes Baño / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Ceramicos 30 cm x 60 cm 16 m2 Paredes Baño / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 416.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra Ceramicos 30 cm x 60 cm 16 m2 Paredes Baño / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Ceramicos 30 cm x 60 cm 16 m2 Paredes Baño / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-20'
);

-- 1736. Habilitacion de Infraestructura - Compra Ceramicos 45 cm x 45 xm 06 m2 Piso Baño / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Ceramicos 45 cm x 45 xm 06 m2 Piso Baño / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 156.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra Ceramicos 45 cm x 45 xm 06 m2 Piso Baño / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Ceramicos 45 cm x 45 xm 06 m2 Piso Baño / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-20'
);

-- 1737. Habilitacion de Infraestructura - Compra 13 Perfiles de Aluminio / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 13 Perfiles de Aluminio / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 169.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 13 Perfiles de Aluminio / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 13 Perfiles de Aluminio / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-20'
);

-- 1738. Habilitacion de Infraestructura - Compra 10 Listelos para Baño / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 10 Listelos para Baño / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 150.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 10 Listelos para Baño / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 10 Listelos para Baño / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-20'
);

-- 1739. Habilitacion de Infraestructura - Compra 03 Kg Fragua Gris / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 Kg Fragua Gris / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 21.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 03 Kg Fragua Gris / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 Kg Fragua Gris / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-20'
);

-- 1740. Habilitacion de Infraestructura - Compra 12 Kg Fragua Blanca / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 12 Kg Fragua Blanca / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 84.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 12 Kg Fragua Blanca / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 12 Kg Fragua Blanca / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-20'
);

-- 1741. Habilitacion de Infraestructura - Compra 02 Bolsas Pegamento Extrafuerte 20 Kg / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Bolsas Pegamento Extrafuerte 20 Kg / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 44.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 02 Bolsas Pegamento Extrafuerte 20 Kg / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Bolsas Pegamento Extrafuerte 20 Kg / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-20'
);

-- 1742. Habilitacion de Infraestructura - Compra 30 Bolsas Pegamento Gris 20 Kg / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 30 Bolsas Pegamento Gris 20 Kg / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 300.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-20', 'Compra 30 Bolsas Pegamento Gris 20 Kg / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 30 Bolsas Pegamento Gris 20 Kg / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-20'
);

-- 1743. Equipos, Perifericos y Accesorios - Manenimiento Sillas / Pago Mano de Obra Pintura de 12 Sillas con Asientos Plasticos + 08 Sillas con Asientos Tapizados
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Manenimiento Sillas / Pago Mano de Obra Pintura de 12 Sillas con Asientos Plasticos + 08 Sillas con Asientos Tapizados', 400.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-20', 'Manenimiento Sillas / Pago Mano de Obra Pintura de 12 Sillas con Asientos Plasticos + 08 Sillas con Asientos Tapizados'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Manenimiento Sillas / Pago Mano de Obra Pintura de 12 Sillas con Asientos Plasticos + 08 Sillas con Asientos Tapizados' AND date = '2025-08-20'
);

-- 1744. Viaticos - Compra Pan 05 Unds + Compras en Supermercados Mass + Compra Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds + Compras en Supermercados Mass + Compra Pan 05 Unds', 25.6, 'expense', 'Viaticos', '2025-08-21', 'Compra Pan 05 Unds + Compras en Supermercados Mass + Compra Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 05 Unds + Compras en Supermercados Mass + Compra Pan 05 Unds' AND date = '2025-08-21'
);

-- 1745. Habilitacion de Infraestructura - Compra 02 Lts Chema Primer / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Lts Chema Primer / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 74.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-21', 'Compra 02 Lts Chema Primer / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Lts Chema Primer / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-21'
);

-- 1746. Habilitacion de Infraestructura - Compra 01 Brochas 3" / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Brochas 3" / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-21', 'Compra 01 Brochas 3" / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Brochas 3" / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-21'
);

-- 1747. Habilitacion de Infraestructura - Compra 01 Raspin / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Raspin / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-21', 'Compra 01 Raspin / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Raspin / Ceramicos para Baño +  Cocina de Azotea y Fachada Principal' AND date = '2025-08-21'
);

-- 1748. Habilitacion de Infraestructura - Compra 01 Adaptador 1/2" / Azotea Instalaciones Sanitarias
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Adaptador 1/2" / Azotea Instalaciones Sanitarias', 1.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-21', 'Compra 01 Adaptador 1/2" / Azotea Instalaciones Sanitarias'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Adaptador 1/2" / Azotea Instalaciones Sanitarias' AND date = '2025-08-21'
);

-- 1749. Habilitacion de Infraestructura - Compra 01 Codo 90° Bronce Pesado / Azotea Instalaciones Sanitarias
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Codo 90° Bronce Pesado / Azotea Instalaciones Sanitarias', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-21', 'Compra 01 Codo 90° Bronce Pesado / Azotea Instalaciones Sanitarias'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Codo 90° Bronce Pesado / Azotea Instalaciones Sanitarias' AND date = '2025-08-21'
);

-- 1750. Habilitacion de Infraestructura - Compra 100 mts Alambre 12 THW-90 / Materiales Electricos Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 100 mts Alambre 12 THW-90 / Materiales Electricos Azotea', 245.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-21', 'Compra 100 mts Alambre 12 THW-90 / Materiales Electricos Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 100 mts Alambre 12 THW-90 / Materiales Electricos Azotea' AND date = '2025-08-21'
);

-- 1751. Habilitacion de Infraestructura - Compra 08 Curvas de Luz / Materiales Electricos Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 08 Curvas de Luz / Materiales Electricos Azotea', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-21', 'Compra 08 Curvas de Luz / Materiales Electricos Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 08 Curvas de Luz / Materiales Electricos Azotea' AND date = '2025-08-21'
);

-- 1752. Habilitacion de Infraestructura - Compra 04 Tubos de 1/2" / Materiales Electricos Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Tubos de 1/2" / Materiales Electricos Azotea', 12.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-21', 'Compra 04 Tubos de 1/2" / Materiales Electricos Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Tubos de 1/2" / Materiales Electricos Azotea' AND date = '2025-08-21'
);

-- 1753. Habilitacion de Infraestructura - Compra 03 Paños Amarillos / Materiales Limpieza Ceramicos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 Paños Amarillos / Materiales Limpieza Ceramicos', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-21', 'Compra 03 Paños Amarillos / Materiales Limpieza Ceramicos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 Paños Amarillos / Materiales Limpieza Ceramicos' AND date = '2025-08-21'
);

-- 1754. Habilitacion de Infraestructura - Compra 02 Cuchillas Electromagneticas Stronge 25 Ampresios / Materiales Electricos Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Cuchillas Electromagneticas Stronge 25 Ampresios / Materiales Electricos Baño Azotea', 80.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-21', 'Compra 02 Cuchillas Electromagneticas Stronge 25 Ampresios / Materiales Electricos Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Cuchillas Electromagneticas Stronge 25 Ampresios / Materiales Electricos Baño Azotea' AND date = '2025-08-21'
);

-- 1755. Habilitacion de Infraestructura - Compra 02 Llaves Minichecks / Materailes Sanitarios Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Llaves Minichecks / Materailes Sanitarios Baño Azotea', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-21', 'Compra 02 Llaves Minichecks / Materailes Sanitarios Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Llaves Minichecks / Materailes Sanitarios Baño Azotea' AND date = '2025-08-21'
);

-- 1756. Viaticos - Pan 05 Unds + Compras en Supermercados Mass - 01 Agua San Carlos 03 Lts + 01 Snack Tortees 90 gr + 01 Menu + Pan 08 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + Compras en Supermercados Mass - 01 Agua San Carlos 03 Lts + 01 Snack Tortees 90 gr + 01 Menu + Pan 08 Unds', 17.9, 'expense', 'Viaticos', '2025-08-22', 'Pan 05 Unds + Compras en Supermercados Mass - 01 Agua San Carlos 03 Lts + 01 Snack Tortees 90 gr + 01 Menu + Pan 08 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + Compras en Supermercados Mass - 01 Agua San Carlos 03 Lts + 01 Snack Tortees 90 gr + 01 Menu + Pan 08 Unds' AND date = '2025-08-22'
);

-- 1757. Llamadas Telefonicas - Recarga Celular 9 43378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 3.0, 'expense', 'Llamadas Telefonicas', '2025-08-22', 'Recarga Celular 9 43378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 43378708' AND date = '2025-08-22'
);

-- 1758. Habilitacion de Infraestructura - Compra 01 Espatula 1 1/2" / Acabados Columnetas Sistema Desague Baño Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Espatula 1 1/2" / Acabados Columnetas Sistema Desague Baño Departamento Azotea', 3.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-22', 'Compra 01 Espatula 1 1/2" / Acabados Columnetas Sistema Desague Baño Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Espatula 1 1/2" / Acabados Columnetas Sistema Desague Baño Departamento Azotea' AND date = '2025-08-22'
);

-- 1759. Habilitacion de Infraestructura - Compra 01 Plancha Empasta 11" x 05" Truper / Acabados Columnetas Sistema Desague Baño Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Plancha Empasta 11" x 05" Truper / Acabados Columnetas Sistema Desague Baño Departamento Azotea', 17.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-22', 'Compra 01 Plancha Empasta 11" x 05" Truper / Acabados Columnetas Sistema Desague Baño Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Plancha Empasta 11" x 05" Truper / Acabados Columnetas Sistema Desague Baño Departamento Azotea' AND date = '2025-08-22'
);

-- 1760. Habilitacion de Infraestructura - Acarreo de Materiales / Aparatos Sanitarios Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales / Aparatos Sanitarios Baño Azotea', 40.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-22', 'Acarreo de Materiales / Aparatos Sanitarios Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarreo de Materiales / Aparatos Sanitarios Baño Azotea' AND date = '2025-08-22'
);

-- 1761. Habilitacion de Infraestructura - Acarreo de Materiales / Aparatos Sanitarios Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales / Aparatos Sanitarios Baño Azotea', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-22', 'Acarreo de Materiales / Aparatos Sanitarios Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarreo de Materiales / Aparatos Sanitarios Baño Azotea' AND date = '2025-08-22'
);

-- 1762. Habilitacion de Infraestructura - Compra 01 Anillo de Cera / Aparatos Sanitarios Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Anillo de Cera / Aparatos Sanitarios Baño Azotea', 7.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-22', 'Compra 01 Anillo de Cera / Aparatos Sanitarios Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Anillo de Cera / Aparatos Sanitarios Baño Azotea' AND date = '2025-08-22'
);

-- 1763. Habilitacion de Infraestructura - Compra 01 Drywall RH / Acabados Columnetas Sistema Desague Baño Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Drywall RH / Acabados Columnetas Sistema Desague Baño Departamento Azotea', 44.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-22', 'Compra 01 Drywall RH / Acabados Columnetas Sistema Desague Baño Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Drywall RH / Acabados Columnetas Sistema Desague Baño Departamento Azotea' AND date = '2025-08-22'
);

-- 1764. Habilitacion de Infraestructura - Compra 10 Kg Masilla Drywall / Acabados Columnetas Sistema Desague Baño Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 10 Kg Masilla Drywall / Acabados Columnetas Sistema Desague Baño Departamento Azotea', 22.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-22', 'Compra 10 Kg Masilla Drywall / Acabados Columnetas Sistema Desague Baño Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 10 Kg Masilla Drywall / Acabados Columnetas Sistema Desague Baño Departamento Azotea' AND date = '2025-08-22'
);

-- 1765. Habilitacion de Infraestructura - Compra 01 Kit para Water Clean / Aparatos Sanitarios Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Kit para Water Clean / Aparatos Sanitarios Baño Azotea', 24.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-22', 'Compra 01 Kit para Water Clean / Aparatos Sanitarios Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Kit para Water Clean / Aparatos Sanitarios Baño Azotea' AND date = '2025-08-22'
);

-- 1766. Habilitacion de Infraestructura - Compra 01 Par de Uñas para Lavamanos / Aparatos Sanitarios Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Par de Uñas para Lavamanos / Aparatos Sanitarios Baño Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-22', 'Compra 01 Par de Uñas para Lavamanos / Aparatos Sanitarios Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Par de Uñas para Lavamanos / Aparatos Sanitarios Baño Azotea' AND date = '2025-08-22'
);

-- 1767. Habilitacion de Infraestructura - Compra 06 Tirafones 3" / Aparatos Sanitarios Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 06 Tirafones 3" / Aparatos Sanitarios Baño Azotea', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-22', 'Compra 06 Tirafones 3" / Aparatos Sanitarios Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 06 Tirafones 3" / Aparatos Sanitarios Baño Azotea' AND date = '2025-08-22'
);

-- 1768. Habilitacion de Infraestructura - Compra 02 Cintas MaskingTape / Pintura Muretes Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Cintas MaskingTape / Pintura Muretes Azotea', 9.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-22', 'Compra 02 Cintas MaskingTape / Pintura Muretes Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Cintas MaskingTape / Pintura Muretes Azotea' AND date = '2025-08-22'
);

-- 1769. Equipos, Perifericos y Accesorios - Pintura de Asientos de 12 Sillas Metalicas Negras
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pintura de Asientos de 12 Sillas Metalicas Negras', 60.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-22', 'Pintura de Asientos de 12 Sillas Metalicas Negras'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pintura de Asientos de 12 Sillas Metalicas Negras' AND date = '2025-08-22'
);

-- 1770. Esparcimiento - Compra 01 Ceviche de Pescado + 01 Ceviche de Conchas Negras
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Ceviche de Pescado + 01 Ceviche de Conchas Negras', 25.0, 'expense', 'Esparcimiento', '2025-08-22', 'Compra 01 Ceviche de Pescado + 01 Ceviche de Conchas Negras'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 01 Ceviche de Pescado + 01 Ceviche de Conchas Negras' AND date = '2025-08-22'
);

-- 1771. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.7800000000000002, 'expense', 'Pasajes', '2025-08-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-08-23'
);

-- 1772. Viaticos - Desayuno / Ginocchio M Karla + Limones 25 Unds + Pan 08 unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Desayuno / Ginocchio M Karla + Limones 25 Unds + Pan 08 unds', 11.0, 'expense', 'Viaticos', '2025-08-23', 'Desayuno / Ginocchio M Karla + Limones 25 Unds + Pan 08 unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Desayuno / Ginocchio M Karla + Limones 25 Unds + Pan 08 unds' AND date = '2025-08-23'
);

-- 1773. Corte de Pelo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 10.0, 'expense', 'Corte de Pelo', '2025-08-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Corte de Pelo' AND date = '2025-08-23'
);

-- 1774. Habilitacion de Infraestructura - Compra 06 Sacos para Retiro Desmonte / Transporte Desmonte
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 06 Sacos para Retiro Desmonte / Transporte Desmonte', 9.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-23', 'Compra 06 Sacos para Retiro Desmonte / Transporte Desmonte'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 06 Sacos para Retiro Desmonte / Transporte Desmonte' AND date = '2025-08-23'
);

-- 1775. Habilitacion de Infraestructura - Compra 01 Registro 2" / Accesorios Sanitarios Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Registro 2" / Accesorios Sanitarios Baño Azotea', 6.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-23', 'Compra 01 Registro 2" / Accesorios Sanitarios Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Registro 2" / Accesorios Sanitarios Baño Azotea' AND date = '2025-08-23'
);

-- 1776. Habilitacion de Infraestructura - Compra 01 Sumidero 2" / Accesorios Sanitarios Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Sumidero 2" / Accesorios Sanitarios Baño Azotea', 6.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-23', 'Compra 01 Sumidero 2" / Accesorios Sanitarios Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Sumidero 2" / Accesorios Sanitarios Baño Azotea' AND date = '2025-08-23'
);

-- 1777. Habilitacion de Infraestructura - Compra Ceramicos Fibra Caramelo 60 cm x 60 cm 54,18 m2 / Ceramicos Piso Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Ceramicos Fibra Caramelo 60 cm x 60 cm 54,18 m2 / Ceramicos Piso Departamento Azotea', 1571.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-23', 'Compra Ceramicos Fibra Caramelo 60 cm x 60 cm 54,18 m2 / Ceramicos Piso Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Ceramicos Fibra Caramelo 60 cm x 60 cm 54,18 m2 / Ceramicos Piso Departamento Azotea' AND date = '2025-08-23'
);

-- 1778. Habilitacion de Infraestructura - Compra Pegamento Celima Blanco 18 Bolsas 25 Kg / Ceramicos Piso Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Pegamento Celima Blanco 18 Bolsas 25 Kg / Ceramicos Piso Departamento Azotea', 594.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-23', 'Compra Pegamento Celima Blanco 18 Bolsas 25 Kg / Ceramicos Piso Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Pegamento Celima Blanco 18 Bolsas 25 Kg / Ceramicos Piso Departamento Azotea' AND date = '2025-08-23'
);

-- 1779. Habilitacion de Infraestructura - Compra Fragua Blanca 10 Kg / Ceramicos Piso Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Fragua Blanca 10 Kg / Ceramicos Piso Departamento Azotea', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-23', 'Compra Fragua Blanca 10 Kg / Ceramicos Piso Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Fragua Blanca 10 Kg / Ceramicos Piso Departamento Azotea' AND date = '2025-08-23'
);

-- 1780. Habilitacion de Infraestructura - Compra Crucetas 2 x 2 300 Unds / Ceramicos Piso Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Crucetas 2 x 2 300 Unds / Ceramicos Piso Departamento Azotea', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-23', 'Compra Crucetas 2 x 2 300 Unds / Ceramicos Piso Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Crucetas 2 x 2 300 Unds / Ceramicos Piso Departamento Azotea' AND date = '2025-08-23'
);

-- 1781. Habilitacion de Infraestructura - Pago Mano de Obra Baño de Azotea / A Cta S/ 2,100.00.= Pendiente S/. 1,400.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Baño de Azotea / A Cta S/ 2,100.00.= Pendiente S/. 1,400.00.=', 1500.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-23', 'Pago Mano de Obra Baño de Azotea / A Cta S/ 2,100.00.= Pendiente S/. 1,400.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Baño de Azotea / A Cta S/ 2,100.00.= Pendiente S/. 1,400.00.=' AND date = '2025-08-23'
);

-- 1782. Habilitacion de Infraestructura - Pasajes Acarreo Ceramicos Piso Departamento Azotes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pasajes Acarreo Ceramicos Piso Departamento Azotes', 3.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-23', 'Pasajes Acarreo Ceramicos Piso Departamento Azotes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pasajes Acarreo Ceramicos Piso Departamento Azotes' AND date = '2025-08-23'
);

-- 1783. Equipos, Perifericos y Accesorios - Compra 50 Tornillos / Materiales Refaccion 12 Sillas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 50 Tornillos / Materiales Refaccion 12 Sillas', 7.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-23', 'Compra 50 Tornillos / Materiales Refaccion 12 Sillas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 50 Tornillos / Materiales Refaccion 12 Sillas' AND date = '2025-08-23'
);

-- 1784. Equipos, Perifericos y Accesorios - Compra Panel para Asientos de 12 Sillas Metalicas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Panel para Asientos de 12 Sillas Metalicas', 89.9, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-23', 'Compra Panel para Asientos de 12 Sillas Metalicas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra Panel para Asientos de 12 Sillas Metalicas' AND date = '2025-08-23'
);

-- 1785. Prestamos a Terceros - Ginocchio M Karla / Oferta Clorofila Gratis por enviar Ubicacion
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karla / Oferta Clorofila Gratis por enviar Ubicacion', 30.0, 'expense', 'Prestamos a Terceros', '2025-08-23', 'Ginocchio M Karla / Oferta Clorofila Gratis por enviar Ubicacion'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karla / Oferta Clorofila Gratis por enviar Ubicacion' AND date = '2025-08-23'
);

-- 1786. Devolucion de Prestamos - Matta V Juan Gasfitero
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Matta V Juan Gasfitero', 17.0, 'expense', 'Devolucion de Prestamos', '2025-08-23', 'Matta V Juan Gasfitero'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Matta V Juan Gasfitero' AND date = '2025-08-23'
);

-- 1787. Viaticos - Compra de Pan 08 Unds + Marganina 200 gr + 03 Cajas de Fosforos + 01 Tortees Picante 120 gr / Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 08 Unds + Marganina 200 gr + 03 Cajas de Fosforos + 01 Tortees Picante 120 gr / Compras en Supermercados Mass', 11.4, 'expense', 'Viaticos', '2025-08-24', 'Compra de Pan 08 Unds + Marganina 200 gr + 03 Cajas de Fosforos + 01 Tortees Picante 120 gr / Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 08 Unds + Marganina 200 gr + 03 Cajas de Fosforos + 01 Tortees Picante 120 gr / Compras en Supermercados Mass' AND date = '2025-08-24'
);

-- 1788. Habilitacion de Infraestructura - Compra 01 Perfil de Aluminio 01 Mt / Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Perfil de Aluminio 01 Mt / Baño Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-24', 'Compra 01 Perfil de Aluminio 01 Mt / Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Perfil de Aluminio 01 Mt / Baño Azotea' AND date = '2025-08-24'
);

-- 1789. Habilitacion de Infraestructura - Compra 01 Aplicador de Silicona ( Aparatos Sanitarios Bañoa Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Aplicador de Silicona ( Aparatos Sanitarios Bañoa Azotea', 13.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-24', 'Compra 01 Aplicador de Silicona ( Aparatos Sanitarios Bañoa Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Aplicador de Silicona ( Aparatos Sanitarios Bañoa Azotea' AND date = '2025-08-24'
);

-- 1790. Habilitacion de Infraestructura - Compra 01 Bomba Presurizadora Agua Potable para Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Bomba Presurizadora Agua Potable para Baño Azotea', 400.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-24', 'Compra 01 Bomba Presurizadora Agua Potable para Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Bomba Presurizadora Agua Potable para Baño Azotea' AND date = '2025-08-24'
);

-- 1791. Habilitacion de Infraestructura - Pago Mano de Obra Baño de Azotea / A Cta S/ 2,300.00.= Pendiente S/. 1,200.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Baño de Azotea / A Cta S/ 2,300.00.= Pendiente S/. 1,200.00.=', 200.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-24', 'Pago Mano de Obra Baño de Azotea / A Cta S/ 2,300.00.= Pendiente S/. 1,200.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Baño de Azotea / A Cta S/ 2,300.00.= Pendiente S/. 1,200.00.=' AND date = '2025-08-24'
);

-- 1792. Viaticos - Compra de Pan 08 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 08 Unds', 2.0, 'expense', 'Viaticos', '2025-08-25', 'Compra de Pan 08 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 08 Unds' AND date = '2025-08-25'
);

-- 1793. Habilitacion de Infraestructura - Compra 01 Tubo Abasto 7/8" para Lavamanos / Aparatos Sanitarios Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Tubo Abasto 7/8" para Lavamanos / Aparatos Sanitarios Baño Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 01 Tubo Abasto 7/8" para Lavamanos / Aparatos Sanitarios Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Tubo Abasto 7/8" para Lavamanos / Aparatos Sanitarios Baño Azotea' AND date = '2025-08-25'
);

-- 1794. Habilitacion de Infraestructura - Compra 03 Paños de Limpieza / Ceramicos Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 Paños de Limpieza / Ceramicos Baño Azotea', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 03 Paños de Limpieza / Ceramicos Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 Paños de Limpieza / Ceramicos Baño Azotea' AND date = '2025-08-25'
);

-- 1795. Habilitacion de Infraestructura - Compra 01 Espatula 2" / Materiales para Acabados de Columnetas Sistema de Desague Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Espatula 2" / Materiales para Acabados de Columnetas Sistema de Desague Azotea', 4.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 01 Espatula 2" / Materiales para Acabados de Columnetas Sistema de Desague Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Espatula 2" / Materiales para Acabados de Columnetas Sistema de Desague Azotea' AND date = '2025-08-25'
);

-- 1796. Habilitacion de Infraestructura - Pago Mano de Obra / Acarreo de Escombros
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra / Acarreo de Escombros', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Pago Mano de Obra / Acarreo de Escombros'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra / Acarreo de Escombros' AND date = '2025-08-25'
);

-- 1797. Habilitacion de Infraestructura - Compra 01 Yee 2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Yee 2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 01 Yee 2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Yee 2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-25'
);

-- 1798. Habilitacion de Infraestructura - Compra 01 Tee 2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Tee 2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 01 Tee 2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Tee 2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-25'
);

-- 1799. Habilitacion de Infraestructura - Compra 01 Codo 2" 45° / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Codo 2" 45° / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 2.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 01 Codo 2" 45° / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Codo 2" 45° / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-25'
);

-- 1800. Habilitacion de Infraestructura - Compra 01 Codo 2" 90° / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Codo 2" 90° / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 2.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 01 Codo 2" 90° / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Codo 2" 90° / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-25'
);

-- 1801. Habilitacion de Infraestructura - Compra 02 Uniones Mixtas / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Uniones Mixtas / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 02 Uniones Mixtas / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Uniones Mixtas / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-25'
);

-- 1802. Habilitacion de Infraestructura - Compra 02 Codos 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Codos 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 02 Codos 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Codos 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-25'
);

-- 1803. Habilitacion de Infraestructura - Compra 02 Niples 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Niples 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 02 Niples 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Niples 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-25'
);

-- 1804. Habilitacion de Infraestructura - Compra 02 Tees 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Tees 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 02 Tees 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Tees 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-25'
);

-- 1805. Habilitacion de Infraestructura - Compra 04 Adaptadores 3/4" /Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Adaptadores 3/4" /Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 04 Adaptadores 3/4" /Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Adaptadores 3/4" /Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-25'
);

-- 1806. Habilitacion de Infraestructura - Compra 02 Uniones de 3/4" / Accesorios Sanitarios Lavamanos Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Uniones de 3/4" / Accesorios Sanitarios Lavamanos Departamento Azotea', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 02 Uniones de 3/4" / Accesorios Sanitarios Lavamanos Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Uniones de 3/4" / Accesorios Sanitarios Lavamanos Departamento Azotea' AND date = '2025-08-25'
);

-- 1807. Habilitacion de Infraestructura - Compra 12 Grapas / Accesorios Sanitarios Lavamanos Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 12 Grapas / Accesorios Sanitarios Lavamanos Departamento Azotea', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 12 Grapas / Accesorios Sanitarios Lavamanos Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 12 Grapas / Accesorios Sanitarios Lavamanos Departamento Azotea' AND date = '2025-08-25'
);

-- 1808. Habilitacion de Infraestructura - Compra 01 Codo Mixto / Accesorios Sanitarios Lavamanos Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Codo Mixto / Accesorios Sanitarios Lavamanos Departamento Azotea', 1.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 01 Codo Mixto / Accesorios Sanitarios Lavamanos Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Codo Mixto / Accesorios Sanitarios Lavamanos Departamento Azotea' AND date = '2025-08-25'
);

-- 1809. Habilitacion de Infraestructura - Compra 02 Cintas de Teflon / Accesorios Sanitarios Lavamanos Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Cintas de Teflon / Accesorios Sanitarios Lavamanos Departamento Azotea', 2.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 02 Cintas de Teflon / Accesorios Sanitarios Lavamanos Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Cintas de Teflon / Accesorios Sanitarios Lavamanos Departamento Azotea' AND date = '2025-08-25'
);

-- 1810. Habilitacion de Infraestructura - Compra 01 Caño Cuello de Ganso Marca Bratia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Caño Cuello de Ganso Marca Bratia', 60.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-25', 'Compra 01 Caño Cuello de Ganso Marca Bratia'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Caño Cuello de Ganso Marca Bratia' AND date = '2025-08-25'
);

-- 1811. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-08-26', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-08-26'
);

-- 1812. Habilitacion de Infraestructura - Compra 06 Curvas de Luz / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 06 Curvas de Luz / Materiales Electricos Bomba Presurizadora Baño Azotea', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 06 Curvas de Luz / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 06 Curvas de Luz / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1813. Habilitacion de Infraestructura - Compra 01 Hoja de Sierra / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Hoja de Sierra / Materiales Electricos Bomba Presurizadora Baño Azotea', 6.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Hoja de Sierra / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Hoja de Sierra / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1814. Habilitacion de Infraestructura - Compra 01 Brocha de 2" / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Brocha de 2" / Materiales Electricos Bomba Presurizadora Baño Azotea', 4.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Brocha de 2" / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Brocha de 2" / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1815. Habilitacion de Infraestructura - Compra 03 Tubos de Luz 1/2" / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 Tubos de Luz 1/2" / Materiales Electricos Bomba Presurizadora Baño Azotea', 9.6, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 03 Tubos de Luz 1/2" / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 Tubos de Luz 1/2" / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1816. Habilitacion de Infraestructura - Compra 01 mt Tubo 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 mt Tubo 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 mt Tubo 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 mt Tubo 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1817. Habilitacion de Infraestructura - Compra 01 mt Tubo 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 mt Tubo 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 2.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 mt Tubo 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 mt Tubo 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1818. Habilitacion de Infraestructura - Compra 04 Adaptadores 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Adaptadores 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 8.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 04 Adaptadores 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Adaptadores 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1819. Habilitacion de Infraestructura - Compra 01 Curva 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Curva 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 2.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Curva 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Curva 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1820. Habilitacion de Infraestructura - Compra 01 Reduccion de 3/4" a 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Reduccion de 3/4" a 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 2.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Reduccion de 3/4" a 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Reduccion de 3/4" a 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1821. Habilitacion de Infraestructura - Compra 01 Union Universal 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Union Universal 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Union Universal 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Union Universal 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1822. Habilitacion de Infraestructura - Compra 02 Uniones Universales 1/2" C/R / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Uniones Universales 1/2" C/R / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 02 Uniones Universales 1/2" C/R / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Uniones Universales 1/2" C/R / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1823. Habilitacion de Infraestructura - Compra 01 Curva de 1/2" para Agua / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Curva de 1/2" para Agua / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 2.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Curva de 1/2" para Agua / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Curva de 1/2" para Agua / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1824. Habilitacion de Infraestructura - Compra 02 Uniones 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Uniones 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 02 Uniones 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Uniones 3/4" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1825. Habilitacion de Infraestructura - Compra 01 Union 3/4" C/R / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Union 3/4" C/R / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 2.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Union 3/4" C/R / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Union 3/4" C/R / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1826. Habilitacion de Infraestructura - Compra 01 Adapatador de 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Adapatador de 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Adapatador de 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Adapatador de 1/2" / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1827. Habilitacion de Infraestructura - Compra 01 Codo 1/2" 90° / Accesorios Sanitarios Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Codo 1/2" 90° / Accesorios Sanitarios Bomba Presurizadora Baño Azotea', 1.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Codo 1/2" 90° / Accesorios Sanitarios Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Codo 1/2" 90° / Accesorios Sanitarios Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1828. Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea', 46.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1829. Habilitacion de Infraestructura - Compra 01 Caja para Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Caja para Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Caja para Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Caja para Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1830. Habilitacion de Infraestructura - Compra 06 Codos para Luz / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 06 Codos para Luz / Materiales Electricos Bomba Presurizadora Baño Azotea', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 06 Codos para Luz / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 06 Codos para Luz / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1831. Habilitacion de Infraestructura - Compra 02 Tubos para Luz / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Tubos para Luz / Materiales Electricos Bomba Presurizadora Baño Azotea', 6.4, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 02 Tubos para Luz / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Tubos para Luz / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1832. Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea', 46.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1833. Habilitacion de Infraestructura - Compra 01 Caja para Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Caja para Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Caja para Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Caja para Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1834. Habilitacion de Infraestructura - Compra 06 Curvas de Luz / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 06 Curvas de Luz / Materiales Electricos Bomba Presurizadora Baño Azotea', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 06 Curvas de Luz / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 06 Curvas de Luz / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1835. Habilitacion de Infraestructura - Compra 02 Tubos para Luz  / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Tubos para Luz  / Materiales Electricos Bomba Presurizadora Baño Azotea', 6.4, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 02 Tubos para Luz  / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Tubos para Luz  / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1836. Habilitacion de Infraestructura - Compra 01 Interruptor para Luz  / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Interruptor para Luz  / Materiales Electricos Bomba Presurizadora Baño Azotea', 8.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Interruptor para Luz  / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Interruptor para Luz  / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1837. Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea', 46.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1838. Habilitacion de Infraestructura - Compra 01 Caja para Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Caja para Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea', 8.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Compra 01 Caja para Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Caja para Cuchilla Electromagnetica 25 a / Materiales Electricos Bomba Presurizadora Baño Azotea' AND date = '2025-08-26'
);

-- 1839. Habilitacion de Infraestructura - Pago de Mano de Obra Instalacion de Bomba Presurizadora con sus accesorios Electricos y Sanitarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Instalacion de Bomba Presurizadora con sus accesorios Electricos y Sanitarios', 150.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Pago de Mano de Obra Instalacion de Bomba Presurizadora con sus accesorios Electricos y Sanitarios'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Instalacion de Bomba Presurizadora con sus accesorios Electricos y Sanitarios' AND date = '2025-08-26'
);

-- 1840. Habilitacion de Infraestructura - Pago Mano de Obra Instalacion Meson de Cocina Departamento Azotea A Cta 250 Pendiente 200
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Instalacion Meson de Cocina Departamento Azotea A Cta 250 Pendiente 200', 250.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-26', 'Pago Mano de Obra Instalacion Meson de Cocina Departamento Azotea A Cta 250 Pendiente 200'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Instalacion Meson de Cocina Departamento Azotea A Cta 250 Pendiente 200' AND date = '2025-08-26'
);

-- 1841. Viaticos - Compra de Pan + Azucar 01 Kg + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + Azucar 01 Kg + Compras en Mcdo Bs As', 61.5, 'expense', 'Viaticos', '2025-08-27', 'Compra de Pan + Azucar 01 Kg + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + Azucar 01 Kg + Compras en Mcdo Bs As' AND date = '2025-08-27'
);

-- 1842. Habilitacion de Infraestructura - Compra 01 Tubo 2" / Accesorios Sanitarios Baño Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Tubo 2" / Accesorios Sanitarios Baño Departamento Azotea', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-27', 'Compra 01 Tubo 2" / Accesorios Sanitarios Baño Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Tubo 2" / Accesorios Sanitarios Baño Departamento Azotea' AND date = '2025-08-27'
);

-- 1843. Habilitacion de Infraestructura - Compra 01 Sombrero Ventilacion 2" / Accesorios Sanitarios Baño Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Sombrero Ventilacion 2" / Accesorios Sanitarios Baño Departamento Azotea', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-27', 'Compra 01 Sombrero Ventilacion 2" / Accesorios Sanitarios Baño Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Sombrero Ventilacion 2" / Accesorios Sanitarios Baño Departamento Azotea' AND date = '2025-08-27'
);

-- 1844. Habilitacion de Infraestructura - Compra 09 Tomacorrientes Cubull / Instalaciones Electricas 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 09 Tomacorrientes Cubull / Instalaciones Electricas 2do Nivel', 72.0228, 'expense', 'Habilitacion de Infraestructura', '2025-08-27', 'Compra 09 Tomacorrientes Cubull / Instalaciones Electricas 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 09 Tomacorrientes Cubull / Instalaciones Electricas 2do Nivel' AND date = '2025-08-27'
);

-- 1845. Habilitacion de Infraestructura - Compra 02 Interruptores Conmutadores / Instalaciones Electricas 4to Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Interruptores Conmutadores / Instalaciones Electricas 4to Nivel', 17.9832, 'expense', 'Habilitacion de Infraestructura', '2025-08-27', 'Compra 02 Interruptores Conmutadores / Instalaciones Electricas 4to Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Interruptores Conmutadores / Instalaciones Electricas 4to Nivel' AND date = '2025-08-27'
);

-- 1846. Habilitacion de Infraestructura - Compra 02 Chema Prin / Accesorios para Colocacion Ceramicos Piso
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Chema Prin / Accesorios para Colocacion Ceramicos Piso', 69.99759999999999, 'expense', 'Habilitacion de Infraestructura', '2025-08-27', 'Compra 02 Chema Prin / Accesorios para Colocacion Ceramicos Piso'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Chema Prin / Accesorios para Colocacion Ceramicos Piso' AND date = '2025-08-27'
);

-- 1847. Habilitacion de Infraestructura - Compra 02 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso', 29.9956, 'expense', 'Habilitacion de Infraestructura', '2025-08-27', 'Compra 02 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso' AND date = '2025-08-27'
);

-- 1848. Habilitacion de Infraestructura - Compra 02 Bolsas Cuñas para Piso / Accesorios para Colocacion Ceramicos Piso
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Bolsas Cuñas para Piso / Accesorios para Colocacion Ceramicos Piso', 29.9956, 'expense', 'Habilitacion de Infraestructura', '2025-08-27', 'Compra 02 Bolsas Cuñas para Piso / Accesorios para Colocacion Ceramicos Piso'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Bolsas Cuñas para Piso / Accesorios para Colocacion Ceramicos Piso' AND date = '2025-08-27'
);

-- 1849. Pasajes - Mototaxi Ginocchio M Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Mototaxi Ginocchio M Karla', 2.5, 'expense', 'Pasajes', '2025-08-28', 'Mototaxi Ginocchio M Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Mototaxi Ginocchio M Karla' AND date = '2025-08-28'
);

-- 1850. Viaticos - Combra 01 Hamburguesa Doble + Pan + 02 Macas + 01 Jugo + 02 Sandwichs + 02 Menus
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Combra 01 Hamburguesa Doble + Pan + 02 Macas + 01 Jugo + 02 Sandwichs + 02 Menus', 45.5, 'expense', 'Viaticos', '2025-08-28', 'Combra 01 Hamburguesa Doble + Pan + 02 Macas + 01 Jugo + 02 Sandwichs + 02 Menus'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Combra 01 Hamburguesa Doble + Pan + 02 Macas + 01 Jugo + 02 Sandwichs + 02 Menus' AND date = '2025-08-28'
);

-- 1851. Habilitacion de Infraestructura - Compra 07 Esquineros Plasticos 03 mts / Acabados Columnetas 2do y 3er Nivel - Sistema Desague Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 07 Esquineros Plasticos 03 mts / Acabados Columnetas 2do y 3er Nivel - Sistema Desague Azotea', 70.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-28', 'Compra 07 Esquineros Plasticos 03 mts / Acabados Columnetas 2do y 3er Nivel - Sistema Desague Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 07 Esquineros Plasticos 03 mts / Acabados Columnetas 2do y 3er Nivel - Sistema Desague Azotea' AND date = '2025-08-28'
);

-- 1852. Habilitacion de Infraestructura - Compra 01 Zoquete Ticino / Instalaciones Electricas Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Zoquete Ticino / Instalaciones Electricas Pasadizo Azotea', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-28', 'Compra 01 Zoquete Ticino / Instalaciones Electricas Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Zoquete Ticino / Instalaciones Electricas Pasadizo Azotea' AND date = '2025-08-28'
);

-- 1853. Habilitacion de Infraestructura - Compra 05 Empaquetaduras para Caño / Instalaciones Sanitarias Meson de Cocina Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 05 Empaquetaduras para Caño / Instalaciones Sanitarias Meson de Cocina Departamento Azotea', 7.5, 'expense', 'Habilitacion de Infraestructura', '2025-08-28', 'Compra 05 Empaquetaduras para Caño / Instalaciones Sanitarias Meson de Cocina Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 05 Empaquetaduras para Caño / Instalaciones Sanitarias Meson de Cocina Departamento Azotea' AND date = '2025-08-28'
);

-- 1854. Habilitacion de Infraestructura - Compra 03 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso', 45.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-28', 'Compra 03 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso' AND date = '2025-08-28'
);

-- 1855. Habilitacion de Infraestructura - Compra 01 Bolsas Cuñas para Piso / Accesorios para Colocacion Ceramicos Piso
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Bolsas Cuñas para Piso / Accesorios para Colocacion Ceramicos Piso', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-28', 'Compra 01 Bolsas Cuñas para Piso / Accesorios para Colocacion Ceramicos Piso'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Bolsas Cuñas para Piso / Accesorios para Colocacion Ceramicos Piso' AND date = '2025-08-28'
);

-- 1856. Equipos, Perifericos y Accesorios -Compra 01 Plancha Goma / Refaccion de 08 Sillas Metalicas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Plancha Goma / Refaccion de 08 Sillas Metalicas', 10.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-28', 'Compra 01 Plancha Goma / Refaccion de 08 Sillas Metalicas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Plancha Goma / Refaccion de 08 Sillas Metalicas' AND date = '2025-08-28'
);

-- 1857. Gastos Medicos - Compra de 02 Pilas Duracell / Tratamiento Hongos Uñas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 02 Pilas Duracell / Tratamiento Hongos Uñas', 8.5, 'expense', 'Gastos Medicos', '2025-08-28', 'Compra de 02 Pilas Duracell / Tratamiento Hongos Uñas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra de 02 Pilas Duracell / Tratamiento Hongos Uñas' AND date = '2025-08-28'
);

-- 1858. Viaticos - Compra de Pan 04 Unds + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 01 Menu', 11.0, 'expense', 'Viaticos', '2025-08-29', 'Compra de Pan 04 Unds + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 01 Menu' AND date = '2025-08-29'
);

-- 1859. Gastos Medicos - Compra Café con Ganoderma DXN
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra Café con Ganoderma DXN', 71.0, 'expense', 'Gastos Medicos', '2025-08-29', 'Compra Café con Ganoderma DXN'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra Café con Ganoderma DXN' AND date = '2025-08-29'
);

-- 1860. Habilitacion de Infraestructura - Compra 04 Sacos / Acarreo de Desmonte
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Sacos / Acarreo de Desmonte', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-29', 'Compra 04 Sacos / Acarreo de Desmonte'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Sacos / Acarreo de Desmonte' AND date = '2025-08-29'
);

-- 1861. Habilitacion de Infraestructura -  Pago Mano de Obra Saldo Pendiente Baño + Cocina + Columnetas 2do y 3er Niveles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Saldo Pendiente Baño + Cocina + Columnetas 2do y 3er Niveles', 1000.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-29', 'Pago Mano de Obra Saldo Pendiente Baño + Cocina + Columnetas 2do y 3er Niveles'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Saldo Pendiente Baño + Cocina + Columnetas 2do y 3er Niveles' AND date = '2025-08-29'
);

-- 1862. Habilitacion de Infraestructura -  Pago Mano de Obra Saldo Pendiente Baño + Cocina + Columnetas 2do y 3er Niveles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Saldo Pendiente Baño + Cocina + Columnetas 2do y 3er Niveles', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-29', 'Pago Mano de Obra Saldo Pendiente Baño + Cocina + Columnetas 2do y 3er Niveles'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Saldo Pendiente Baño + Cocina + Columnetas 2do y 3er Niveles' AND date = '2025-08-29'
);

-- 1863. Habilitacion de Infraestructura -  Pago Mano de Obra Saldo Pendiente Baño + Cocina + Columnetas 2do y 3er Niveles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Saldo Pendiente Baño + Cocina + Columnetas 2do y 3er Niveles', 300.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-29', 'Pago Mano de Obra Saldo Pendiente Baño + Cocina + Columnetas 2do y 3er Niveles'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Saldo Pendiente Baño + Cocina + Columnetas 2do y 3er Niveles' AND date = '2025-08-29'
);

-- 1864. Equipos, Perifericos y Accesorios -Materiales 08 Sillas Metalicas / Lino Pesado 2,50 mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Materiales 08 Sillas Metalicas / Lino Pesado 2,50 mts', 40.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-29', 'Materiales 08 Sillas Metalicas / Lino Pesado 2,50 mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Materiales 08 Sillas Metalicas / Lino Pesado 2,50 mts' AND date = '2025-08-29'
);

-- 1865. Viaticos - Compra de Pan 04 Unds + 01 Menu + 01 Bebida + Pan para Terceros + Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 01 Menu + 01 Bebida + Pan para Terceros + Pan 04 Unds', 21.5, 'expense', 'Viaticos', '2025-08-30', 'Compra de Pan 04 Unds + 01 Menu + 01 Bebida + Pan para Terceros + Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 01 Menu + 01 Bebida + Pan para Terceros + Pan 04 Unds' AND date = '2025-08-30'
);

-- 1866. Habilitacion de Infraestructura - Compra Cable Electrico 14 20 mts / Instalaciones Electricas Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Cable Electrico 14 20 mts / Instalaciones Electricas Pasadizo Azotea', 32.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-30', 'Compra Cable Electrico 14 20 mts / Instalaciones Electricas Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Cable Electrico 14 20 mts / Instalaciones Electricas Pasadizo Azotea' AND date = '2025-08-30'
);

-- 1867. Habilitacion de Infraestructura - Compra 01 Cinta Aislante / Instalaciones Electricas Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cinta Aislante / Instalaciones Electricas Pasadizo Azotea', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-30', 'Compra 01 Cinta Aislante / Instalaciones Electricas Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cinta Aislante / Instalaciones Electricas Pasadizo Azotea' AND date = '2025-08-30'
);

-- 1868. Habilitacion de Infraestructura - Compra 01 Bolsa Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Bolsa Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-30', 'Compra 01 Bolsa Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Bolsa Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso' AND date = '2025-08-30'
);

-- 1869. Habilitacion de Infraestructura - Compra 01 Bolsa Cuñas para Piso / Accesorios para Colocacion Ceramicos Piso
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Bolsa Cuñas para Piso / Accesorios para Colocacion Ceramicos Piso', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-30', 'Compra 01 Bolsa Cuñas para Piso / Accesorios para Colocacion Ceramicos Piso'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Bolsa Cuñas para Piso / Accesorios para Colocacion Ceramicos Piso' AND date = '2025-08-30'
);

-- 1870. Habilitacion de Infraestructura - Compra 01 Lt Chema Primer / Ceramicos para Piso Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Lt Chema Primer / Ceramicos para Piso Departamento Azotea', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-30', 'Compra 01 Lt Chema Primer / Ceramicos para Piso Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Lt Chema Primer / Ceramicos para Piso Departamento Azotea' AND date = '2025-08-30'
);

-- 1871. Habilitacion de Infraestructura - Compra 01 Cinta Teflon / Instalaciones Sanitarias Baño Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cinta Teflon / Instalaciones Sanitarias Baño Departamento Azotea', 1.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-30', 'Compra 01 Cinta Teflon / Instalaciones Sanitarias Baño Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cinta Teflon / Instalaciones Sanitarias Baño Departamento Azotea' AND date = '2025-08-30'
);

-- 1872. Habilitacion de Infraestructura - Compra 18 Bolsas Pegamento Extrafuerte 25 Kg / Ceramicos para Piso Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 18 Bolsas Pegamento Extrafuerte 25 Kg / Ceramicos para Piso Departamento Azotea', 594.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-30', 'Compra 18 Bolsas Pegamento Extrafuerte 25 Kg / Ceramicos para Piso Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 18 Bolsas Pegamento Extrafuerte 25 Kg / Ceramicos para Piso Departamento Azotea' AND date = '2025-08-30'
);

-- 1873. Habilitacion de Infraestructura - Compra 02 Lijas 40 para Fe / Instalaciones Electricas Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Lijas 40 para Fe / Instalaciones Electricas Pasadizo Azotea', 5.4, 'expense', 'Habilitacion de Infraestructura', '2025-08-30', 'Compra 02 Lijas 40 para Fe / Instalaciones Electricas Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Lijas 40 para Fe / Instalaciones Electricas Pasadizo Azotea' AND date = '2025-08-30'
);

-- 1874. Habilitacion de Infraestructura - Pago Mano de Obra / Instalaciones Electricas Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra / Instalaciones Electricas Pasadizo Azotea', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-08-30', 'Pago Mano de Obra / Instalaciones Electricas Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra / Instalaciones Electricas Pasadizo Azotea' AND date = '2025-08-30'
);

-- 1875. Equipos, Perifericos y Accesorios -Compra 02 Cajas de Grapas / Tapizado de 08 Sillas Metalicas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 02 Cajas de Grapas / Tapizado de 08 Sillas Metalicas', 11.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-30', 'Compra 02 Cajas de Grapas / Tapizado de 08 Sillas Metalicas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 02 Cajas de Grapas / Tapizado de 08 Sillas Metalicas' AND date = '2025-08-30'
);

-- 1876. Equipos, Perifericos y Accesorios - Pago Mano de Obra Tapizado 08 Sillas Metalicas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago Mano de Obra Tapizado 08 Sillas Metalicas', 80.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-08-30', 'Pago Mano de Obra Tapizado 08 Sillas Metalicas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago Mano de Obra Tapizado 08 Sillas Metalicas' AND date = '2025-08-30'
);

-- 1877. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-08-31', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-08-31'
);

-- 1878. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-09-01', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-09-01'
);

-- 1879. Habilitacion de Infraestructura - Compra 01 Lt Chema Primer / Ceramicos para Piso Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Lt Chema Primer / Ceramicos para Piso Departamento Azotea', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-01', 'Compra 01 Lt Chema Primer / Ceramicos para Piso Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Lt Chema Primer / Ceramicos para Piso Departamento Azotea' AND date = '2025-09-01'
);

-- 1880. Habilitacion de Infraestructura - Compra Ceramicos Fibra Caramelo 60 cm x 60 cm 18,00 m2 / Ceramicos Piso Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Ceramicos Fibra Caramelo 60 cm x 60 cm 18,00 m2 / Ceramicos Piso Pasadizo Azotea', 522.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-01', 'Compra Ceramicos Fibra Caramelo 60 cm x 60 cm 18,00 m2 / Ceramicos Piso Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Ceramicos Fibra Caramelo 60 cm x 60 cm 18,00 m2 / Ceramicos Piso Pasadizo Azotea' AND date = '2025-09-01'
);

-- 1881. Prestamos a Terceros - Ginocchio M Karla / Gastos Medicos - Tratameinto Integral (S/. 1,000.00.=)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karla / Gastos Medicos - Tratameinto Integral (S/. 1,000.00.=)', 50.0, 'expense', 'Prestamos a Terceros', '2025-09-01', 'Ginocchio M Karla / Gastos Medicos - Tratameinto Integral (S/. 1,000.00.=)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karla / Gastos Medicos - Tratameinto Integral (S/. 1,000.00.=)' AND date = '2025-09-01'
);

-- 1882. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.0, 'expense', 'Pasajes', '2025-09-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-09-02'
);

-- 1883. Viaticos - Compra de Pan 04 Unds + Pan 04 Unds + Compras en Mercado La Perla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + Pan 04 Unds + Compras en Mercado La Perla', 332.5, 'expense', 'Viaticos', '2025-09-02', 'Compra de Pan 04 Unds + Pan 04 Unds + Compras en Mercado La Perla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + Pan 04 Unds + Compras en Mercado La Perla' AND date = '2025-09-02'
);

-- 1884. Habilitacion de Infraestructura - Compra 01 Lt Chema Primer / Ceramicos para Piso Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Lt Chema Primer / Ceramicos para Piso Departamento Azotea', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-02', 'Compra 01 Lt Chema Primer / Ceramicos para Piso Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Lt Chema Primer / Ceramicos para Piso Departamento Azotea' AND date = '2025-09-02'
);

-- 1885. Habilitacion de Infraestructura - Compra 10 Bolsas Pegamento Extrafuerte 25 Kg / Ceramicos para Piso Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 10 Bolsas Pegamento Extrafuerte 25 Kg / Ceramicos para Piso Pasadizo Azotea', 330.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-02', 'Compra 10 Bolsas Pegamento Extrafuerte 25 Kg / Ceramicos para Piso Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 10 Bolsas Pegamento Extrafuerte 25 Kg / Ceramicos para Piso Pasadizo Azotea' AND date = '2025-09-02'
);

-- 1886. Articulos Personales - 02 Bolsas para Mercado
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - 02 Bolsas para Mercado', 2.0, 'expense', 'Articulos Personales', '2025-09-02', '02 Bolsas para Mercado'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - 02 Bolsas para Mercado' AND date = '2025-09-02'
);

-- 1887. Equipos, Perifericos y Accesorios - Compra 01 Cable USB + 01 Memoria USB 32 Gb
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Cable USB + 01 Memoria USB 32 Gb', 10.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-09-02', 'Compra 01 Cable USB + 01 Memoria USB 32 Gb'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Cable USB + 01 Memoria USB 32 Gb' AND date = '2025-09-02'
);

-- 1888. Viaticos - Comra de Pan 02 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Comra de Pan 02 Unds', 0.5, 'expense', 'Viaticos', '2025-09-03', 'Comra de Pan 02 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Comra de Pan 02 Unds' AND date = '2025-09-03'
);

-- 1889. Habilitacion de Infraestructura - Compra Cable Electrico 12 25 mts / Instalaciones Electricas Therma Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Cable Electrico 12 25 mts / Instalaciones Electricas Therma Baño Azotea', 67.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-03', 'Compra Cable Electrico 12 25 mts / Instalaciones Electricas Therma Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Cable Electrico 12 25 mts / Instalaciones Electricas Therma Baño Azotea' AND date = '2025-09-03'
);

-- 1890. Habilitacion de Infraestructura - Compra Cable Electrico 14 12 mts / Instalaciones Electricas Therma Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Cable Electrico 14 12 mts / Instalaciones Electricas Therma Baño Azotea', 19.2, 'expense', 'Habilitacion de Infraestructura', '2025-09-03', 'Compra Cable Electrico 14 12 mts / Instalaciones Electricas Therma Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Cable Electrico 14 12 mts / Instalaciones Electricas Therma Baño Azotea' AND date = '2025-09-03'
);

-- 1891. Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica Ticino 25 Ampresios / Instalaciones Electricas Therma Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica Ticino 25 Ampresios / Instalaciones Electricas Therma Baño Azotea', 49.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-03', 'Compra 01 Cuchilla Electromagnetica Ticino 25 Ampresios / Instalaciones Electricas Therma Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica Ticino 25 Ampresios / Instalaciones Electricas Therma Baño Azotea' AND date = '2025-09-03'
);

-- 1892. Habilitacion de Infraestructura - Compra 07 Curvas para Luz / Instalaciones Electricas Therma Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 07 Curvas para Luz / Instalaciones Electricas Therma Baño Azotea', 3.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-03', 'Compra 07 Curvas para Luz / Instalaciones Electricas Therma Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 07 Curvas para Luz / Instalaciones Electricas Therma Baño Azotea' AND date = '2025-09-03'
);

-- 1893. Habilitacion de Infraestructura - Compra 04 Tubos para Luz / Instalaciones Electricas Therma Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Tubos para Luz / Instalaciones Electricas Therma Baño Azotea', 12.8, 'expense', 'Habilitacion de Infraestructura', '2025-09-03', 'Compra 04 Tubos para Luz / Instalaciones Electricas Therma Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Tubos para Luz / Instalaciones Electricas Therma Baño Azotea' AND date = '2025-09-03'
);

-- 1894. Habilitacion de Infraestructura - Compra 01 Aceite Truper 30 ml / Instalaciones Electricas Therma Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Aceite Truper 30 ml / Instalaciones Electricas Therma Baño Azotea', 4.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-03', 'Compra 01 Aceite Truper 30 ml / Instalaciones Electricas Therma Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Aceite Truper 30 ml / Instalaciones Electricas Therma Baño Azotea' AND date = '2025-09-03'
);

-- 1895. Habilitacion de Infraestructura - Compra 01 Pintura Metalica para Puerta Metalica 1er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Pintura Metalica para Puerta Metalica 1er Nivel', 6.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-03', 'Compra 01 Pintura Metalica para Puerta Metalica 1er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Pintura Metalica para Puerta Metalica 1er Nivel' AND date = '2025-09-03'
);

-- 1896. Habilitacion de Infraestructura - Mano de Obra Colocacion de Ceramicos en Azotea / A Cta S/. 050.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra Colocacion de Ceramicos en Azotea / A Cta S/. 050.00.=', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-03', 'Mano de Obra Colocacion de Ceramicos en Azotea / A Cta S/. 050.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra Colocacion de Ceramicos en Azotea / A Cta S/. 050.00.=' AND date = '2025-09-03'
);

-- 1897. Habilitacion de Infraestructura - Mano de Obra Retiro, Desbaste y Colocacion de Puerta Metalica de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra Retiro, Desbaste y Colocacion de Puerta Metalica de Azotea', 80.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-03', 'Mano de Obra Retiro, Desbaste y Colocacion de Puerta Metalica de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra Retiro, Desbaste y Colocacion de Puerta Metalica de Azotea' AND date = '2025-09-03'
);

-- 1898. Viaticos - 01 Fuente de Pescado Sudado + Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Fuente de Pescado Sudado + Pan 05 Unds', 19.0, 'expense', 'Viaticos', '2025-09-04', '01 Fuente de Pescado Sudado + Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Fuente de Pescado Sudado + Pan 05 Unds' AND date = '2025-09-04'
);

-- 1899. Habilitacion de Infraestructura - Compra Cable Electrico 14 15 mts / Instalaciones Electricas Therma Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Cable Electrico 14 15 mts / Instalaciones Electricas Therma Baño Azotea', 33.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra Cable Electrico 14 15 mts / Instalaciones Electricas Therma Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Cable Electrico 14 15 mts / Instalaciones Electricas Therma Baño Azotea' AND date = '2025-09-04'
);

-- 1900. Habilitacion de Infraestructura - Compra 07 Tubos Rect Gal 2 x 1 x 1.5 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts + Refaccion Escalera Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 07 Tubos Rect Gal 2 x 1 x 1.5 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts + Refaccion Escalera Azotea', 348.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 07 Tubos Rect Gal 2 x 1 x 1.5 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts + Refaccion Escalera Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 07 Tubos Rect Gal 2 x 1 x 1.5 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts + Refaccion Escalera Azotea' AND date = '2025-09-04'
);

-- 1901. Habilitacion de Infraestructura - Compra 06 Bisagras 5/8"/ Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 06 Bisagras 5/8"/ Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea', 54.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 06 Bisagras 5/8"/ Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 06 Bisagras 5/8"/ Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea' AND date = '2025-09-04'
);

-- 1902. Habilitacion de Infraestructura - Compra 02 Tubos Gal 1 1/4" x 1.5 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Tubos Gal 1 1/4" x 1.5 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea', 98.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 02 Tubos Gal 1 1/4" x 1.5 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Tubos Gal 1 1/4" x 1.5 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea' AND date = '2025-09-04'
);

-- 1903. Habilitacion de Infraestructura - Compra 04 Codos 1 1/4" x 90° / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Codos 1 1/4" x 90° / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 04 Codos 1 1/4" x 90° / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Codos 1 1/4" x 90° / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea' AND date = '2025-09-04'
);

-- 1904. Habilitacion de Infraestructura - Compra 04 Tubos R Gal 3/4 x 1.5 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Tubos R Gal 3/4 x 1.5 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea', 136.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 04 Tubos R Gal 3/4 x 1.5 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Tubos R Gal 3/4 x 1.5 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea' AND date = '2025-09-04'
);

-- 1905. Habilitacion de Infraestructura - Compra 05 Kg Soldadura Facilito / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 05 Kg Soldadura Facilito / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea', 70.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 05 Kg Soldadura Facilito / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 05 Kg Soldadura Facilito / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea' AND date = '2025-09-04'
);

-- 1906. Habilitacion de Infraestructura - Compra 05 Discos Flap 80 Wurth / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 05 Discos Flap 80 Wurth / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea', 40.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 05 Discos Flap 80 Wurth / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 05 Discos Flap 80 Wurth / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea' AND date = '2025-09-04'
);

-- 1907. Habilitacion de Infraestructura - Compra 10 Discos de Corte Wurth / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 10 Discos de Corte Wurth / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea', 35.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 10 Discos de Corte Wurth / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 10 Discos de Corte Wurth / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea' AND date = '2025-09-04'
);

-- 1908. Habilitacion de Infraestructura - Compra 1/3¿2 Platina 1/8 x 2" / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 1/3¿2 Platina 1/8 x 2" / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea', 21.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 1/3¿2 Platina 1/8 x 2" / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 1/3¿2 Platina 1/8 x 2" / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea' AND date = '2025-09-04'
);

-- 1909. Habilitacion de Infraestructura - Compra 01 Angulo 1 1/4 x 1/8 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Angulo 1 1/4 x 1/8 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea', 43.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 01 Angulo 1 1/4 x 1/8 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Angulo 1 1/4 x 1/8 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea' AND date = '2025-09-04'
);

-- 1910. Habilitacion de Infraestructura - Compra 01 Angulo 3/4 x 1(8 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Angulo 3/4 x 1(8 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 01 Angulo 3/4 x 1(8 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Angulo 3/4 x 1(8 mm / Materiales Puerta Metalica + 02 Barandas 4,80 mts c/u + Refaccion Escalera Azotea' AND date = '2025-09-04'
);

-- 1911. Habilitacion de Infraestructura - Compra 01 Chapa de 03 Golpes Forte / Materiales Puerta Metalica
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Chapa de 03 Golpes Forte / Materiales Puerta Metalica', 73.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 01 Chapa de 03 Golpes Forte / Materiales Puerta Metalica'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Chapa de 03 Golpes Forte / Materiales Puerta Metalica' AND date = '2025-09-04'
);

-- 1912. Habilitacion de Infraestructura - Compra 20 BALDOSAS VINYL GYPSUM GUZBOARD 0.603 X 0.603 X 7MM FABI / Cielo Raso Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 20 BALDOSAS VINYL GYPSUM GUZBOARD 0.603 X 0.603 X 7MM FABI / Cielo Raso Pasadizo Azotea', 121.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 20 BALDOSAS VINYL GYPSUM GUZBOARD 0.603 X 0.603 X 7MM FABI / Cielo Raso Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 20 BALDOSAS VINYL GYPSUM GUZBOARD 0.603 X 0.603 X 7MM FABI / Cielo Raso Pasadizo Azotea' AND date = '2025-09-04'
);

-- 1913. Habilitacion de Infraestructura - Compra 03 SUSPENSIONES TEE PRINCIPAL STRONGRID 15/16 3.66MT / Cielo Raso Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 SUSPENSIONES TEE PRINCIPAL STRONGRID 15/16 3.66MT / Cielo Raso Pasadizo Azotea', 39.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 03 SUSPENSIONES TEE PRINCIPAL STRONGRID 15/16 3.66MT / Cielo Raso Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 SUSPENSIONES TEE PRINCIPAL STRONGRID 15/16 3.66MT / Cielo Raso Pasadizo Azotea' AND date = '2025-09-04'
);

-- 1914. Habilitacion de Infraestructura - Compra 20 SUSPENSIONES TEE TERCIARIO STRONGRID 15/16X0.61M / Cielo Raso Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 20 SUSPENSIONES TEE TERCIARIO STRONGRID 15/16X0.61M / Cielo Raso Pasadizo Azotea', 70.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 20 SUSPENSIONES TEE TERCIARIO STRONGRID 15/16X0.61M / Cielo Raso Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 20 SUSPENSIONES TEE TERCIARIO STRONGRID 15/16X0.61M / Cielo Raso Pasadizo Azotea' AND date = '2025-09-04'
);

-- 1915. Habilitacion de Infraestructura - Compra 05 SUSPENSIONES ANGULO PERIMETRAL STRONGRID 15/16X 3.05M / Cielo Raso Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 05 SUSPENSIONES ANGULO PERIMETRAL STRONGRID 15/16X 3.05M / Cielo Raso Pasadizo Azotea', 40.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 05 SUSPENSIONES ANGULO PERIMETRAL STRONGRID 15/16X 3.05M / Cielo Raso Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 05 SUSPENSIONES ANGULO PERIMETRAL STRONGRID 15/16X 3.05M / Cielo Raso Pasadizo Azotea' AND date = '2025-09-04'
);

-- 1916. Habilitacion de Infraestructura - Compra 01 Pantalla LED 60 cm x 60 cm empotrada / Instalaciones Electricas Cielo Raso Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Pantalla LED 60 cm x 60 cm empotrada / Instalaciones Electricas Cielo Raso Pasadizo Azotea', 60.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Compra 01 Pantalla LED 60 cm x 60 cm empotrada / Instalaciones Electricas Cielo Raso Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Pantalla LED 60 cm x 60 cm empotrada / Instalaciones Electricas Cielo Raso Pasadizo Azotea' AND date = '2025-09-04'
);

-- 1917. Habilitacion de Infraestructura - Mano de Obra Puerta Metalica 1er Nivel + 02 Barandas 4.60 mts c/u / A Cta S/. 1,350.00.= Pendiente S/. 1,350.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra Puerta Metalica 1er Nivel + 02 Barandas 4.60 mts c/u / A Cta S/. 1,350.00.= Pendiente S/. 1,350.00.=', 470.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Mano de Obra Puerta Metalica 1er Nivel + 02 Barandas 4.60 mts c/u / A Cta S/. 1,350.00.= Pendiente S/. 1,350.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra Puerta Metalica 1er Nivel + 02 Barandas 4.60 mts c/u / A Cta S/. 1,350.00.= Pendiente S/. 1,350.00.=' AND date = '2025-09-04'
);

-- 1918. Habilitacion de Infraestructura - Mano de Obra Colocacion de Ceramicos en Azotea / A Cta S/. 100.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra Colocacion de Ceramicos en Azotea / A Cta S/. 100.00.=', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Mano de Obra Colocacion de Ceramicos en Azotea / A Cta S/. 100.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra Colocacion de Ceramicos en Azotea / A Cta S/. 100.00.=' AND date = '2025-09-04'
);

-- 1919. Habilitacion de Infraestructura - Pago Mano de Obra / Acarreo de Escombros
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra / Acarreo de Escombros', 40.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-04', 'Pago Mano de Obra / Acarreo de Escombros'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra / Acarreo de Escombros' AND date = '2025-09-04'
);

-- 1920. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-09-05', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-09-05'
);

-- 1921. Habilitacion de Infraestructura - Compra 01 Gl Pintura Gloss Aluminio Fino / Materailes Puerta Metalica 1er Nivel + 02 Barandas 4.80 mts c/u
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Gl Pintura Gloss Aluminio Fino / Materailes Puerta Metalica 1er Nivel + 02 Barandas 4.80 mts c/u', 65.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-05', 'Compra 01 Gl Pintura Gloss Aluminio Fino / Materailes Puerta Metalica 1er Nivel + 02 Barandas 4.80 mts c/u'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Gl Pintura Gloss Aluminio Fino / Materailes Puerta Metalica 1er Nivel + 02 Barandas 4.80 mts c/u' AND date = '2025-09-05'
);

-- 1922. Habilitacion de Infraestructura - Compra 02 Gls Thinner 405 Bicolor / Materailes Puerta Metalica 1er Nivel + 02 Barandas 4.80 mts c/u
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Gls Thinner 405 Bicolor / Materailes Puerta Metalica 1er Nivel + 02 Barandas 4.80 mts c/u', 44.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-05', 'Compra 02 Gls Thinner 405 Bicolor / Materailes Puerta Metalica 1er Nivel + 02 Barandas 4.80 mts c/u'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Gls Thinner 405 Bicolor / Materailes Puerta Metalica 1er Nivel + 02 Barandas 4.80 mts c/u' AND date = '2025-09-05'
);

-- 1923. Habilitacion de Infraestructura - Compra 01 Fraguador / Ceramicos + Accesorios Piso Departamento + Pasadizo de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Fraguador / Ceramicos + Accesorios Piso Departamento + Pasadizo de Azotea', 8.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-05', 'Compra 01 Fraguador / Ceramicos + Accesorios Piso Departamento + Pasadizo de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Fraguador / Ceramicos + Accesorios Piso Departamento + Pasadizo de Azotea' AND date = '2025-09-05'
);

-- 1924. Habilitacion de Infraestructura - Compra 02 Esponjas / Ceramicos + Accesorios Piso Departamento + Pasadizo de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Esponjas / Ceramicos + Accesorios Piso Departamento + Pasadizo de Azotea', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-05', 'Compra 02 Esponjas / Ceramicos + Accesorios Piso Departamento + Pasadizo de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Esponjas / Ceramicos + Accesorios Piso Departamento + Pasadizo de Azotea' AND date = '2025-09-05'
);

-- 1925. Habilitacion de Infraestructura - Compra 01 Silicona Transparente / Accesorios Sanitarios Baño Departamento Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Silicona Transparente / Accesorios Sanitarios Baño Departamento Azotea', 12.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-05', 'Compra 01 Silicona Transparente / Accesorios Sanitarios Baño Departamento Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Silicona Transparente / Accesorios Sanitarios Baño Departamento Azotea' AND date = '2025-09-05'
);

-- 1926. Habilitacion de Infraestructura - Mano de Obra Puerta Metalica 1er Nivel + 02 Barandas 4.60 mts c/u / A Cta S/. 1,550.00.= Pendiente S/. 1,150.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Mano de Obra Puerta Metalica 1er Nivel + 02 Barandas 4.60 mts c/u / A Cta S/. 1,550.00.= Pendiente S/. 1,150.00.=', 200.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-05', 'Mano de Obra Puerta Metalica 1er Nivel + 02 Barandas 4.60 mts c/u / A Cta S/. 1,550.00.= Pendiente S/. 1,150.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Mano de Obra Puerta Metalica 1er Nivel + 02 Barandas 4.60 mts c/u / A Cta S/. 1,550.00.= Pendiente S/. 1,150.00.=' AND date = '2025-09-05'
);

-- 1927. Prestamos a Terceros - Ginocchio M Karla / Compra de Balon de Gas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karla / Compra de Balon de Gas', 60.0, 'expense', 'Prestamos a Terceros', '2025-09-05', 'Ginocchio M Karla / Compra de Balon de Gas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karla / Compra de Balon de Gas' AND date = '2025-09-05'
);

-- 1928. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.5, 'expense', 'Pasajes', '2025-09-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-09-06'
);

-- 1929. Viaticos - Compra de Pan 04 Unds + 1,50 Kg Mani + Cancha 500 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 1,50 Kg Mani + Cancha 500 gr', 24.5, 'expense', 'Viaticos', '2025-09-06', 'Compra de Pan 04 Unds + 1,50 Kg Mani + Cancha 500 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 1,50 Kg Mani + Cancha 500 gr' AND date = '2025-09-06'
);

-- 1930. Transportes Interprovinciales - Pasajes de Chimbote a Yuracmarca
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Yuracmarca', 25.0, 'expense', 'Transportes Interprovinciales', '2025-09-06', 'Pasajes de Chimbote a Yuracmarca'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Chimbote a Yuracmarca' AND date = '2025-09-06'
);

-- 1931. Habilitacion de Infraestructura - Compra 01 Disco de Corte para Fe / Materiales Cielo Raso Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Disco de Corte para Fe / Materiales Cielo Raso Pasadizo Azotea', 3.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-06', 'Compra 01 Disco de Corte para Fe / Materiales Cielo Raso Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Disco de Corte para Fe / Materiales Cielo Raso Pasadizo Azotea' AND date = '2025-09-06'
);

-- 1932. Habilitacion de Infraestructura - Compra 02 Paños de Limpieza / Materiales Cielo Raso Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Paños de Limpieza / Materiales Cielo Raso Pasadizo Azotea', 2.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-06', 'Compra 02 Paños de Limpieza / Materiales Cielo Raso Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Paños de Limpieza / Materiales Cielo Raso Pasadizo Azotea' AND date = '2025-09-06'
);

-- 1933. Habilitacion de Infraestructura - Compra 03 SUSPENSIONES TEE PRINCIPAL STRONGRID 15/16 3.66MT / Materiales Cielo Raso Pasadizo Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 SUSPENSIONES TEE PRINCIPAL STRONGRID 15/16 3.66MT / Materiales Cielo Raso Pasadizo Azotea', 31.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-06', 'Compra 03 SUSPENSIONES TEE PRINCIPAL STRONGRID 15/16 3.66MT / Materiales Cielo Raso Pasadizo Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 SUSPENSIONES TEE PRINCIPAL STRONGRID 15/16 3.66MT / Materiales Cielo Raso Pasadizo Azotea' AND date = '2025-09-06'
);

-- 1934. Habilitacion de Infraestructura - Compra 02 Platinas para Cerrojos / Accesorios para Puerta Metalica 1er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Platinas para Cerrojos / Accesorios para Puerta Metalica 1er Nivel', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-06', 'Compra 02 Platinas para Cerrojos / Accesorios para Puerta Metalica 1er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Platinas para Cerrojos / Accesorios para Puerta Metalica 1er Nivel' AND date = '2025-09-06'
);

-- 1935. Habilitacion de Infraestructura - Compra 1/2 Tubo de 1/2" x 1 1/2" / Accesorios para Puerta Metalica 1er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 1/2 Tubo de 1/2" x 1 1/2" / Accesorios para Puerta Metalica 1er Nivel', 21.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-06', 'Compra 1/2 Tubo de 1/2" x 1 1/2" / Accesorios para Puerta Metalica 1er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 1/2 Tubo de 1/2" x 1 1/2" / Accesorios para Puerta Metalica 1er Nivel' AND date = '2025-09-06'
);

-- 1936. Habilitacion de Infraestructura - Compra 02 Cintas MaskingTape / Pintura Muretes Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Cintas MaskingTape / Pintura Muretes Azotea', 16.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-06', 'Compra 02 Cintas MaskingTape / Pintura Muretes Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Cintas MaskingTape / Pintura Muretes Azotea' AND date = '2025-09-06'
);

-- 1937. Habilitacion de Infraestructura - Pago Mano de Obra Colocacion de Ceramicos en Azotea + Cielo Raso de Pasadizo / Pago a Cta
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Colocacion de Ceramicos en Azotea + Cielo Raso de Pasadizo / Pago a Cta', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-06', 'Pago Mano de Obra Colocacion de Ceramicos en Azotea + Cielo Raso de Pasadizo / Pago a Cta'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Colocacion de Ceramicos en Azotea + Cielo Raso de Pasadizo / Pago a Cta' AND date = '2025-09-06'
);

-- 1938. Habilitacion de Infraestructura - Pago Mano de Obra Colocacion de Ceramicos en Azotea + Cielo Raso de Pasadizo / Pago Saldo Pendiente
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Colocacion de Ceramicos en Azotea + Cielo Raso de Pasadizo / Pago Saldo Pendiente', 1850.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-06', 'Pago Mano de Obra Colocacion de Ceramicos en Azotea + Cielo Raso de Pasadizo / Pago Saldo Pendiente'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Colocacion de Ceramicos en Azotea + Cielo Raso de Pasadizo / Pago Saldo Pendiente' AND date = '2025-09-06'
);

-- 1939. Habilitacion de Infraestructura - Pago Mano de Obra - Puerta Metalica + 02 Barandas 4,80 mts c/u / A Cta S/. 1,900.00.= Pendiente S/. 0,800.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra - Puerta Metalica + 02 Barandas 4,80 mts c/u / A Cta S/. 1,900.00.= Pendiente S/. 0,800.00.=', 350.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-06', 'Pago Mano de Obra - Puerta Metalica + 02 Barandas 4,80 mts c/u / A Cta S/. 1,900.00.= Pendiente S/. 0,800.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra - Puerta Metalica + 02 Barandas 4,80 mts c/u / A Cta S/. 1,900.00.= Pendiente S/. 0,800.00.=' AND date = '2025-09-06'
);

-- 1940. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 8.0, 'expense', 'Pasajes', '2025-09-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-09-07'
);

-- 1941. Viaticos - Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Supermercados Mass', 26.3, 'expense', 'Viaticos', '2025-09-07', 'Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Supermercados Mass' AND date = '2025-09-07'
);

-- 1942. Llamadas Telefonicas - Recarga de Celular Claro 943378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 943378708', 5.0, 'expense', 'Llamadas Telefonicas', '2025-09-07', 'Recarga de Celular Claro 943378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Celular Claro 943378708' AND date = '2025-09-07'
);

-- 1943. Transportes Interprovinciales - Pasajes de Yuracmarca a Chimbote
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Yuracmarca a Chimbote', 20.0, 'expense', 'Transportes Interprovinciales', '2025-09-07', 'Pasajes de Yuracmarca a Chimbote'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Yuracmarca a Chimbote' AND date = '2025-09-07'
);

-- 1944. Transportes Interprovinciales - Uso de SSHH
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Uso de SSHH', 1.0, 'expense', 'Transportes Interprovinciales', '2025-09-07', 'Uso de SSHH'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Uso de SSHH' AND date = '2025-09-07'
);

-- 1945. Habilitacion de Infraestructura - Compra 01 Brocha 2" / Materiales Pintura Muretes Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Brocha 2" / Materiales Pintura Muretes Azotea', 4.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-08', 'Compra 01 Brocha 2" / Materiales Pintura Muretes Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Brocha 2" / Materiales Pintura Muretes Azotea' AND date = '2025-09-08'
);

-- 1946. Habilitacion de Infraestructura - Compra 07 mts Plastico / Materiales Pintura Muretes Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 07 mts Plastico / Materiales Pintura Muretes Azotea', 17.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-08', 'Compra 07 mts Plastico / Materiales Pintura Muretes Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 07 mts Plastico / Materiales Pintura Muretes Azotea' AND date = '2025-09-08'
);

-- 1947. Habilitacion de Infraestructura - Pago Mano de Obra Pintura Muretes + Pintura Escaleras Metalicas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Pintura Muretes + Pintura Escaleras Metalicas', 100.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-08', 'Pago Mano de Obra Pintura Muretes + Pintura Escaleras Metalicas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Pintura Muretes + Pintura Escaleras Metalicas' AND date = '2025-09-08'
);

-- 1948. Habilitacion de Infraestructura - Pago Mano de Obra - Puerta Metalica + 02 Barandas 4.80 m c/u + Refaccion Escalera para Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra - Puerta Metalica + 02 Barandas 4.80 m c/u + Refaccion Escalera para Azotea', 200.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-08', 'Pago Mano de Obra - Puerta Metalica + 02 Barandas 4.80 m c/u + Refaccion Escalera para Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra - Puerta Metalica + 02 Barandas 4.80 m c/u + Refaccion Escalera para Azotea' AND date = '2025-09-08'
);

-- 1949. Habilitacion de Infraestructura - Movilidad para Acarreo de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Movilidad para Acarreo de Materiales', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-08', 'Movilidad para Acarreo de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Movilidad para Acarreo de Materiales' AND date = '2025-09-08'
);

-- 1950. Habilitacion de Infraestructura - Movilidad para Transporte 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Movilidad para Transporte 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-08', 'Movilidad para Transporte 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Movilidad para Transporte 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal' AND date = '2025-09-08'
);

-- 1951. Habilitacion de Infraestructura - Alquiler 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Alquiler 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-08', 'Alquiler 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Alquiler 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal' AND date = '2025-09-08'
);

-- 1952. Pasajes - Estacionamiento en Mega Plaza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Estacionamiento en Mega Plaza', 3.0, 'expense', 'Pasajes', '2025-09-09', 'Estacionamiento en Mega Plaza'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Estacionamiento en Mega Plaza' AND date = '2025-09-09'
);

-- 1953. Viaticos - Compra de Pan + 02 Cuartos Pollos a la Brasa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 02 Cuartos Pollos a la Brasa', 34.5, 'expense', 'Viaticos', '2025-09-09', 'Compra de Pan + 02 Cuartos Pollos a la Brasa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 02 Cuartos Pollos a la Brasa' AND date = '2025-09-09'
);

-- 1954. Materiales de Oficina - Compra 01 Plumon Indeleble S
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - Compra 01 Plumon Indeleble S', 2.7, 'expense', 'Materiales de Oficina', '2025-09-09', 'Compra 01 Plumon Indeleble S'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Oficina - Compra 01 Plumon Indeleble S' AND date = '2025-09-09'
);

-- 1955. Habilitacion de Infraestructura - Compra 01 Cinta Aislante / Materiales Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cinta Aislante / Materiales Ceramicos Fachada Principal', 2.3, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra 01 Cinta Aislante / Materiales Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cinta Aislante / Materiales Ceramicos Fachada Principal' AND date = '2025-09-09'
);

-- 1956. Habilitacion de Infraestructura - Compra 01 Cinta Aislante / Materiales Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cinta Aislante / Materiales Ceramicos Fachada Principal', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra 01 Cinta Aislante / Materiales Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cinta Aislante / Materiales Ceramicos Fachada Principal' AND date = '2025-09-09'
);

-- 1957. Habilitacion de Infraestructura - Compra 01 Masilla para Soldadura Anypsa / Materiales 02 Barandas de 4.80 mts c/u
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Masilla para Soldadura Anypsa / Materiales 02 Barandas de 4.80 mts c/u', 14.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra 01 Masilla para Soldadura Anypsa / Materiales 02 Barandas de 4.80 mts c/u'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Masilla para Soldadura Anypsa / Materiales 02 Barandas de 4.80 mts c/u' AND date = '2025-09-09'
);

-- 1958. Habilitacion de Infraestructura - Compra 01 Disco Plato con Juego de Lijas / Materiales para Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Disco Plato con Juego de Lijas / Materiales para Colocacion Ceramicos Fachada Principal', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra 01 Disco Plato con Juego de Lijas / Materiales para Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Disco Plato con Juego de Lijas / Materiales para Colocacion Ceramicos Fachada Principal' AND date = '2025-09-09'
);

-- 1959. Habilitacion de Infraestructura - Compra 02 Pares de Guantes Anticorte / Materiales para Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Pares de Guantes Anticorte / Materiales para Colocacion Ceramicos Fachada Principal', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra 02 Pares de Guantes Anticorte / Materiales para Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Pares de Guantes Anticorte / Materiales para Colocacion Ceramicos Fachada Principal' AND date = '2025-09-09'
);

-- 1960. Habilitacion de Infraestructura - Compra 01 Escobilla de Copa / Materiales para Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Escobilla de Copa / Materiales para Colocacion Ceramicos Fachada Principal', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra 01 Escobilla de Copa / Materiales para Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Escobilla de Copa / Materiales para Colocacion Ceramicos Fachada Principal' AND date = '2025-09-09'
);

-- 1961. Habilitacion de Infraestructura - Compra 07 mts de Plastico / Materiales para Pintura Escaleras Metalicas de 2do y 3er Niveles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 07 mts de Plastico / Materiales para Pintura Escaleras Metalicas de 2do y 3er Niveles', 17.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra 07 mts de Plastico / Materiales para Pintura Escaleras Metalicas de 2do y 3er Niveles'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 07 mts de Plastico / Materiales para Pintura Escaleras Metalicas de 2do y 3er Niveles' AND date = '2025-09-09'
);

-- 1962. Habilitacion de Infraestructura - Compra 01 Thinner 405 Bicolor / Materiales 02 Barandas de 4.80 mts c/u
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Thinner 405 Bicolor / Materiales 02 Barandas de 4.80 mts c/u', 22.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra 01 Thinner 405 Bicolor / Materiales 02 Barandas de 4.80 mts c/u'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Thinner 405 Bicolor / Materiales 02 Barandas de 4.80 mts c/u' AND date = '2025-09-09'
);

-- 1963. Habilitacion de Infraestructura - Compra 01 Plumon Azul / Materiales 02 Barandas de 4.80 mts c/u
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Plumon Azul / Materiales 02 Barandas de 4.80 mts c/u', 1.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra 01 Plumon Azul / Materiales 02 Barandas de 4.80 mts c/u'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Plumon Azul / Materiales 02 Barandas de 4.80 mts c/u' AND date = '2025-09-09'
);

-- 1964. Habilitacion de Infraestructura - Compra 01 Disco de Corte para Porcelanato / Materiales para Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Disco de Corte para Porcelanato / Materiales para Colocacion Ceramicos Fachada Principal', 18.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra 01 Disco de Corte para Porcelanato / Materiales para Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Disco de Corte para Porcelanato / Materiales para Colocacion Ceramicos Fachada Principal' AND date = '2025-09-09'
);

-- 1965. Habilitacion de Infraestructura - Compra 02 Bolsas Niveladores de Piso / Materiales para Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Bolsas Niveladores de Piso / Materiales para Colocacion Ceramicos Fachada Principal', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra 02 Bolsas Niveladores de Piso / Materiales para Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Bolsas Niveladores de Piso / Materiales para Colocacion Ceramicos Fachada Principal' AND date = '2025-09-09'
);

-- 1966. Habilitacion de Infraestructura - Compra 01 Enchufe Semi industrial Amarillo / Materiales para Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Enchufe Semi industrial Amarillo / Materiales para Colocacion Ceramicos Fachada Principal', 7.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra 01 Enchufe Semi industrial Amarillo / Materiales para Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Enchufe Semi industrial Amarillo / Materiales para Colocacion Ceramicos Fachada Principal' AND date = '2025-09-09'
);

-- 1967. Habilitacion de Infraestructura - Compra  02 Sacos para Desmonte / Acarreo de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra  02 Sacos para Desmonte / Acarreo de Materiales', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Compra  02 Sacos para Desmonte / Acarreo de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra  02 Sacos para Desmonte / Acarreo de Materiales' AND date = '2025-09-09'
);

-- 1968. Habilitacion de Infraestructura - Movilidad para Transporte 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Movilidad para Transporte 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Movilidad para Transporte 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Movilidad para Transporte 02 Cuerpos de Andamios / Colocacion de Ceramicos Fachada Principal' AND date = '2025-09-09'
);

-- 1969. Habilitacion de Infraestructura - Pago Mano de Obra - Puerta Metalica + 02 Barandas 4.80 m c/u + Refaccion Escalera para Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra - Puerta Metalica + 02 Barandas 4.80 m c/u + Refaccion Escalera para Azotea', 400.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Pago Mano de Obra - Puerta Metalica + 02 Barandas 4.80 m c/u + Refaccion Escalera para Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra - Puerta Metalica + 02 Barandas 4.80 m c/u + Refaccion Escalera para Azotea' AND date = '2025-09-09'
);

-- 1970. Habilitacion de Infraestructura - Pago Mano de Obra - Puerta Metalica + 02 Barandas 4.80 m c/u + Refaccion Escalera para Azotea / Pago Saldo Pendiente
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra - Puerta Metalica + 02 Barandas 4.80 m c/u + Refaccion Escalera para Azotea / Pago Saldo Pendiente', 13.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-09', 'Pago Mano de Obra - Puerta Metalica + 02 Barandas 4.80 m c/u + Refaccion Escalera para Azotea / Pago Saldo Pendiente'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra - Puerta Metalica + 02 Barandas 4.80 m c/u + Refaccion Escalera para Azotea / Pago Saldo Pendiente' AND date = '2025-09-09'
);

-- 1971. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-09-10', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2025-09-10'
);

-- 1972. Habilitacion de Infraestructura - Compra 24 Tornillos Spack / Materiales Therma Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 24 Tornillos Spack / Materiales Therma Baño Azotea', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Compra 24 Tornillos Spack / Materiales Therma Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 24 Tornillos Spack / Materiales Therma Baño Azotea' AND date = '2025-09-10'
);

-- 1973. Habilitacion de Infraestructura - Compra 01 Lija 80 para Fe / Materiales Escaleras Metalicas 2do y 3er Niveles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Lija 80 para Fe / Materiales Escaleras Metalicas 2do y 3er Niveles', 2.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Compra 01 Lija 80 para Fe / Materiales Escaleras Metalicas 2do y 3er Niveles'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Lija 80 para Fe / Materiales Escaleras Metalicas 2do y 3er Niveles' AND date = '2025-09-10'
);

-- 1974. Habilitacion de Infraestructura - Compra 01 Lija 220 para Agua / Materiales Escaleras Metalicas 2do y 3er Niveles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Lija 220 para Agua / Materiales Escaleras Metalicas 2do y 3er Niveles', 2.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Compra 01 Lija 220 para Agua / Materiales Escaleras Metalicas 2do y 3er Niveles'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Lija 220 para Agua / Materiales Escaleras Metalicas 2do y 3er Niveles' AND date = '2025-09-10'
);

-- 1975. Habilitacion de Infraestructura - Compra 01 Lija 40 para Fe / Materiales Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Lija 40 para Fe / Materiales Colocacion Ceramicos Fachada Principal', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Compra 01 Lija 40 para Fe / Materiales Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Lija 40 para Fe / Materiales Colocacion Ceramicos Fachada Principal' AND date = '2025-09-10'
);

-- 1976. Habilitacion de Infraestructura - Compra 01 Cinta Masking Tape 2" / Materiales Escaleras Metalicas 2do y 3er Niveles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cinta Masking Tape 2" / Materiales Escaleras Metalicas 2do y 3er Niveles', 8.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Compra 01 Cinta Masking Tape 2" / Materiales Escaleras Metalicas 2do y 3er Niveles'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cinta Masking Tape 2" / Materiales Escaleras Metalicas 2do y 3er Niveles' AND date = '2025-09-10'
);

-- 1977. Habilitacion de Infraestructura - Compra 03 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 03 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso Azotea', 45.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Compra 03 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 03 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso Azotea' AND date = '2025-09-10'
);

-- 1978. Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica Ticino 25 Ampresios / Materiales Electricos Baño Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica Ticino 25 Ampresios / Materiales Electricos Baño Azotea', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Compra 01 Cuchilla Electromagnetica Ticino 25 Ampresios / Materiales Electricos Baño Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cuchilla Electromagnetica Ticino 25 Ampresios / Materiales Electricos Baño Azotea' AND date = '2025-09-10'
);

-- 1979. Habilitacion de Infraestructura - Compra 01 Disco de Corte Norton / Materiales Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Disco de Corte Norton / Materiales Colocacion Ceramicos Fachada Principal', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Compra 01 Disco de Corte Norton / Materiales Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Disco de Corte Norton / Materiales Colocacion Ceramicos Fachada Principal' AND date = '2025-09-10'
);

-- 1980. Habilitacion de Infraestructura - Compra 11 Perfiles de Aluminio 2.40 mts / Materiales Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 11 Perfiles de Aluminio 2.40 mts / Materiales Colocacion Ceramicos Fachada Principal', 126.5, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Compra 11 Perfiles de Aluminio 2.40 mts / Materiales Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 11 Perfiles de Aluminio 2.40 mts / Materiales Colocacion Ceramicos Fachada Principal' AND date = '2025-09-10'
);

-- 1981. Habilitacion de Infraestructura - Compra 01 Gl Pintura Gloss Chemacolors Negra / Materiales Pintura Escaleras Metalicas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Gl Pintura Gloss Chemacolors Negra / Materiales Pintura Escaleras Metalicas', 61.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Compra 01 Gl Pintura Gloss Chemacolors Negra / Materiales Pintura Escaleras Metalicas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Gl Pintura Gloss Chemacolors Negra / Materiales Pintura Escaleras Metalicas' AND date = '2025-09-10'
);

-- 1982. Habilitacion de Infraestructura - Compra 01 Galon Thinner 405 Bicolor / Materiales Pintura Escaleras Metalicas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Galon Thinner 405 Bicolor / Materiales Pintura Escaleras Metalicas', 22.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Compra 01 Galon Thinner 405 Bicolor / Materiales Pintura Escaleras Metalicas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Galon Thinner 405 Bicolor / Materiales Pintura Escaleras Metalicas' AND date = '2025-09-10'
);

-- 1983. Habilitacion de Infraestructura - Compra 02 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Compra 02 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Bolsas Niveladores de Piso / Accesorios para Colocacion Ceramicos Piso' AND date = '2025-09-10'
);

-- 1984. Habilitacion de Infraestructura - Pago Mano de Obra Pintura Muretes + Pintura Escaleras Metalicas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra Pintura Muretes + Pintura Escaleras Metalicas', 120.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Pago Mano de Obra Pintura Muretes + Pintura Escaleras Metalicas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra Pintura Muretes + Pintura Escaleras Metalicas' AND date = '2025-09-10'
);

-- 1985. Habilitacion de Infraestructura - Pago Mano de Obra - Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Mano de Obra - Viaticos', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-10', 'Pago Mano de Obra - Viaticos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Mano de Obra - Viaticos' AND date = '2025-09-10'
);

-- 1986. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 14.0, 'expense', 'Pasajes', '2025-09-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-09-11'
);

-- 1987. Viaticos - Compra de Pan 05 + 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 + 04 Unds', 2.0, 'expense', 'Viaticos', '2025-09-11', 'Compra de Pan 05 + 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 + 04 Unds' AND date = '2025-09-11'
);

-- 1988. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 550.0, 'expense', 'Depositos Bancarios', '2025-09-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-09-11'
);

-- 1989. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 550.0, 'expense', 'Depositos Bancarios', '2025-09-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-09-11'
);

-- 1990. Gastos Medicos - Suplemento Multi Vitaminico para Hombres
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Suplemento Multi Vitaminico para Hombres', 78.0, 'expense', 'Gastos Medicos', '2025-09-11', 'Suplemento Multi Vitaminico para Hombres'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Suplemento Multi Vitaminico para Hombres' AND date = '2025-09-11'
);

-- 1991. Mascotas - 01 Tarro de Leche
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - 01 Tarro de Leche', 2.5, 'expense', 'Mascotas', '2025-09-11', '01 Tarro de Leche'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - 01 Tarro de Leche' AND date = '2025-09-11'
);

-- 1992. Habilitacion de Infraestructura - Compra 04 Tubos 2" para Luz / Instalaciones Electricas Therma Baño Azotea - Coneccion a Tierra
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Tubos 2" para Luz / Instalaciones Electricas Therma Baño Azotea - Coneccion a Tierra', 12.8, 'expense', 'Habilitacion de Infraestructura', '2025-09-11', 'Compra 04 Tubos 2" para Luz / Instalaciones Electricas Therma Baño Azotea - Coneccion a Tierra'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Tubos 2" para Luz / Instalaciones Electricas Therma Baño Azotea - Coneccion a Tierra' AND date = '2025-09-11'
);

-- 1993. Equipos, Perifericos y Accesorios - Reparacion de Bisagras de Laptop HP G 240
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Reparacion de Bisagras de Laptop HP G 240', 80.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-09-11', 'Reparacion de Bisagras de Laptop HP G 240'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Reparacion de Bisagras de Laptop HP G 240' AND date = '2025-09-11'
);

-- 1994. Equipos, Perifericos y Accesorios - Reparacion de Conector de Smartphone LG
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Reparacion de Conector de Smartphone LG', 30.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-09-11', 'Reparacion de Conector de Smartphone LG'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Reparacion de Conector de Smartphone LG' AND date = '2025-09-11'
);

-- 1995. Prestamos a Terceros - Ginocchio M Karla / Colaboracion Torta Cumpleaños
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karla / Colaboracion Torta Cumpleaños', 20.0, 'expense', 'Prestamos a Terceros', '2025-09-11', 'Ginocchio M Karla / Colaboracion Torta Cumpleaños'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karla / Colaboracion Torta Cumpleaños' AND date = '2025-09-11'
);

-- 1996. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.7, 'expense', 'Pasajes', '2025-09-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-09-12'
);

-- 1997. Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As + Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As + Pan 05 Unds', 37.0, 'expense', 'Viaticos', '2025-09-12', 'Compra de Pan 05 Unds + Compras en Mcdo Bs As + Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Compras en Mcdo Bs As + Pan 05 Unds' AND date = '2025-09-12'
);

-- 1998. Habilitacion de Infraestructura - Compra 02 Lts Chema Primer / Materiales Colocacion Ceramicos Fachada Principal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Lts Chema Primer / Materiales Colocacion Ceramicos Fachada Principal', 60.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-12', 'Compra 02 Lts Chema Primer / Materiales Colocacion Ceramicos Fachada Principal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Lts Chema Primer / Materiales Colocacion Ceramicos Fachada Principal' AND date = '2025-09-12'
);

-- 1999. Habilitacion de Infraestructura - Compra 01 Cutter / Instalaciones Electricas 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 01 Cutter / Instalaciones Electricas 2do Nivel', 1.0, 'expense', 'Habilitacion de Infraestructura', '2025-09-12', 'Compra 01 Cutter / Instalaciones Electricas 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 01 Cutter / Instalaciones Electricas 2do Nivel' AND date = '2025-09-12'
);

-- 2000. Habilitacion de Infraestructura - Compra 24 Tornillos de 1" / Instalaciones Electricas 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 24 Tornillos de 1" / Instalaciones Electricas 2do Nivel', 2.2, 'expense', 'Habilitacion de Infraestructura', '2025-09-12', 'Compra 24 Tornillos de 1" / Instalaciones Electricas 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 24 Tornillos de 1" / Instalaciones Electricas 2do Nivel' AND date = '2025-09-12'
);
