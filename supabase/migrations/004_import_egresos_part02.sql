-- SQL Script para agregar transacciones de egresos (Lote 2/6)
-- Generado: 2026-03-31
--
-- IMPORTANTE: Reemplaza 'ad25f1b8-2247-45b4-9b12-e6991fb71899' con tu UUID real
--
-- Transacciones: 501 - 1000
-- Total en este lote: 500

-- Transacciones de tipo 'expense' (gastos)
--------------------------------------------------

-- 501. Equipos, Perifericos y Accesorios - Pago de 5ta Cuota de Celular de Tercero / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago de 5ta Cuota de Celular de Tercero / Cuellar G Gustavo Adolfo', 216.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-05-20', 'Pago de 5ta Cuota de Celular de Tercero / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago de 5ta Cuota de Celular de Tercero / Cuellar G Gustavo Adolfo' AND date = '2024-05-20'
);

-- 502. Tributos por Pagar - Pago de IGV Abr 2024 / Nuevo RUS
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Abr 2024 / Nuevo RUS', 20.0, 'expense', 'Tributos por Pagar', '2024-05-22', 'Pago de IGV Abr 2024 / Nuevo RUS'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Tributos por Pagar - Pago de IGV Abr 2024 / Nuevo RUS' AND date = '2024-05-22'
);

-- 503. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 7.0, 'expense', 'Viaticos', '2024-05-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-23'
);

-- 504. Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo', 400.0, 'expense', 'Depositos Bancarios', '2024-05-25', 'Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo' AND date = '2024-05-25'
);

-- 505. Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo', 500.0, 'expense', 'Depositos Bancarios', '2024-05-25', 'Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo' AND date = '2024-05-25'
);

-- 506. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.0, 'expense', 'Pasajes', '2024-05-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-05-27'
);

-- 507. Viaticos - Compra 01 Jugo Naranja + Pan 06 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Jugo Naranja + Pan 06 Unds', 9.0, 'expense', 'Viaticos', '2024-05-27', 'Compra 01 Jugo Naranja + Pan 06 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Jugo Naranja + Pan 06 Unds' AND date = '2024-05-27'
);

-- 508. Transportes Interprovinciales - Pasajes de Chimbote a Huaraz
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Huaraz', 30.0, 'expense', 'Transportes Interprovinciales', '2024-05-27', 'Pasajes de Chimbote a Huaraz'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Chimbote a Huaraz' AND date = '2024-05-27'
);

-- 509. Materiales de Limpieza - PH
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - PH', 1.3, 'expense', 'Materiales de Limpieza', '2024-05-27', 'PH'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - PH' AND date = '2024-05-27'
);

-- 510. Alquileres de Inmuebles - Alquiler Habitacion Hostal Tany
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Alquileres de Inmuebles - Alquiler Habitacion Hostal Tany', 30.0, 'expense', 'Alquileres de Inmuebles', '2024-05-27', 'Alquiler Habitacion Hostal Tany'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Alquileres de Inmuebles - Alquiler Habitacion Hostal Tany' AND date = '2024-05-27'
);

-- 511. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-05-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-28'
);

-- 512. Trámites - Cambio de Promotro de CETPRO TEC DATA
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Cambio de Promotro de CETPRO TEC DATA', 211.2, 'expense', 'Trámites', '2024-05-28', 'Cambio de Promotro de CETPRO TEC DATA'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Cambio de Promotro de CETPRO TEC DATA' AND date = '2024-05-28'
);

-- 513. Transportes Interprovinciales - Pasajes de Huaraz a Chimbote
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Huaraz a Chimbote', 30.0, 'expense', 'Transportes Interprovinciales', '2024-05-28', 'Pasajes de Huaraz a Chimbote'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Huaraz a Chimbote' AND date = '2024-05-28'
);

-- 514. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2024-05-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-29'
);

-- 515. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-05-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-30'
);

-- 516. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-05-31', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-31'
);

-- 517. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2024-06-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-01'
);

-- 518. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-06-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-02'
);

-- 519. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-06-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-03'
);

-- 520. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-06-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-04'
);

-- 521. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2024-06-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-06-05'
);

-- 522. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-06-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-05'
);

-- 523. Trámites - Pago a Cuenta Constitucion Notarial de Asociacion Civil + Legalizacion Libro Actas y Padron Asociados (Pendiente S/. 450.00.=)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago a Cuenta Constitucion Notarial de Asociacion Civil + Legalizacion Libro Actas y Padron Asociados (Pendiente S/. 450.00.=)', 100.0, 'expense', 'Trámites', '2024-06-05', 'Pago a Cuenta Constitucion Notarial de Asociacion Civil + Legalizacion Libro Actas y Padron Asociados (Pendiente S/. 450.00.=)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Pago a Cuenta Constitucion Notarial de Asociacion Civil + Legalizacion Libro Actas y Padron Asociados (Pendiente S/. 450.00.=)' AND date = '2024-06-05'
);

-- 524. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2024-06-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-06-06'
);

-- 525. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 330.0, 'expense', 'Depositos Bancarios', '2024-06-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2024-06-06'
);

-- 526. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-06-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-08'
);

-- 527. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 15.5, 'expense', 'Viaticos', '2024-06-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-09'
);

-- 528. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-06-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-12'
);

-- 529. Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo', 15.0, 'expense', 'Depositos Bancarios', '2024-06-13', 'Deposto Yape a Cuellar G Gsutavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo' AND date = '2024-06-13'
);

-- 530. Viaticos - 04 Panes + 01 Palta
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 04 Panes + 01 Palta', 2.5, 'expense', 'Viaticos', '2024-06-15', '04 Panes + 01 Palta'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 04 Panes + 01 Palta' AND date = '2024-06-15'
);

-- 531. Corte de Pelo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 8.0, 'expense', 'Corte de Pelo', '2024-06-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Corte de Pelo' AND date = '2024-06-15'
);

-- 532. Viaticos - Compra de Pan + 02 Tanales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 02 Tanales', 5.0, 'expense', 'Viaticos', '2024-06-16', 'Compra de Pan + 02 Tanales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 02 Tanales' AND date = '2024-06-16'
);

-- 533. Viaticos - Compra de Pan + 01 Bebida Inka Kola 500 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Bebida Inka Kola 500 ml', 6.0, 'expense', 'Viaticos', '2024-06-17', 'Compra de Pan + 01 Bebida Inka Kola 500 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Bebida Inka Kola 500 ml' AND date = '2024-06-17'
);

-- 534. Viaticos - Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Ajuste por Diferencia', 9.5, 'expense', 'Viaticos', '2024-06-17', 'Ajuste por Diferencia'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Ajuste por Diferencia' AND date = '2024-06-17'
);

-- 535. Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP', 150.0, 'expense', 'Depositos Bancarios', '2024-06-17', 'Deposito en Cuenta Ahorros MN BCP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP' AND date = '2024-06-17'
);

-- 536. Equipos, Perifericos y Accesorios - Compra de 01 Cable USB para Printer Epson L120
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Cable USB para Printer Epson L120', 7.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-06-17', 'Compra de 01 Cable USB para Printer Epson L120'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Cable USB para Printer Epson L120' AND date = '2024-06-17'
);

-- 537. Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2024', 5.1, 'expense', 'Pago de Servicios Publicos', '2024-06-17', 'Pago Consumo de Agua Potable Jun 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2024' AND date = '2024-06-17'
);

-- 538. Pago de Servicios Publicos - Pago Consumo de Energia Electrica May y jun 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica May y jun 2024', 93.7, 'expense', 'Pago de Servicios Publicos', '2024-06-17', 'Pago Consumo de Energia Electrica May y jun 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica May y jun 2024' AND date = '2024-06-17'
);

-- 539. Viaticos - Compra de 03 Panes +  01 Sandwich Hamburguesa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Panes +  01 Sandwich Hamburguesa', 11.0, 'expense', 'Viaticos', '2024-06-18', 'Compra de 03 Panes +  01 Sandwich Hamburguesa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 03 Panes +  01 Sandwich Hamburguesa' AND date = '2024-06-18'
);

-- 540. Internet - Pago de Plan Win Jun 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Win Jun 2024', 89.03, 'expense', 'Internet', '2024-06-18', 'Pago de Plan Win Jun 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Plan Win Jun 2024' AND date = '2024-06-18'
);

-- 541. Trámites - Pago de Saldo Pendiente / Constitucion Notarial de Asociacion Civil + Legalizacion Libro Actas y Padron Asociados
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de Saldo Pendiente / Constitucion Notarial de Asociacion Civil + Legalizacion Libro Actas y Padron Asociados', 450.0, 'expense', 'Trámites', '2024-06-18', 'Pago de Saldo Pendiente / Constitucion Notarial de Asociacion Civil + Legalizacion Libro Actas y Padron Asociados'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Pago de Saldo Pendiente / Constitucion Notarial de Asociacion Civil + Legalizacion Libro Actas y Padron Asociados' AND date = '2024-06-18'
);

-- 542. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.9, 'expense', 'Viaticos', '2024-06-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-19'
);

-- 543. Gastos Medicos - Compra de Pastillas / Gutierrez Rodriguez Emily
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de Pastillas / Gutierrez Rodriguez Emily', 21.0, 'expense', 'Gastos Medicos', '2024-06-19', 'Compra de Pastillas / Gutierrez Rodriguez Emily'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra de Pastillas / Gutierrez Rodriguez Emily' AND date = '2024-06-19'
);

-- 544. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-06-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-20'
);

-- 545. Prestamos a Terceros - Calderon L Jhon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 50.0, 'expense', 'Prestamos a Terceros', '2024-06-20', 'Calderon L Jhon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Calderon L Jhon' AND date = '2024-06-20'
);

-- 546. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.0, 'expense', 'Viaticos', '2024-06-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-21'
);

-- 547. Depositos Bancarios - Deposito 9a Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos + Devolucion de Prestamos / Calderon L Jhon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito 9a Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos + Devolucion de Prestamos / Calderon L Jhon', 570.0, 'expense', 'Depositos Bancarios', '2024-06-21', 'Deposito 9a Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos + Devolucion de Prestamos / Calderon L Jhon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito 9a Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos + Devolucion de Prestamos / Calderon L Jhon' AND date = '2024-06-21'
);

-- 548. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 229.8, 'expense', 'Viaticos', '2024-06-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-22'
);

-- 549. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.0, 'expense', 'Viaticos', '2024-06-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-23'
);

-- 550. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.5, 'expense', 'Viaticos', '2024-06-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-24'
);

-- 551. Tributos por Pagar - Pago de IGV May 2024 / Nuevo RUS
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV May 2024 / Nuevo RUS', 20.0, 'expense', 'Tributos por Pagar', '2024-06-24', 'Pago de IGV May 2024 / Nuevo RUS'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Tributos por Pagar - Pago de IGV May 2024 / Nuevo RUS' AND date = '2024-06-24'
);

-- 552. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2024-06-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-25'
);

-- 553. Equipos, Perifericos y Accesorios - Soldadura de 02 puntos en cable de Parlante de Equipo Stereo Sony 1000 W HT-S500RF
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Soldadura de 02 puntos en cable de Parlante de Equipo Stereo Sony 1000 W HT-S500RF', 4.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-06-25', 'Soldadura de 02 puntos en cable de Parlante de Equipo Stereo Sony 1000 W HT-S500RF'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Soldadura de 02 puntos en cable de Parlante de Equipo Stereo Sony 1000 W HT-S500RF' AND date = '2024-06-25'
);

-- 554. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-06-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-26'
);

-- 555. Viaticos - Compra de 01 Paquete Fosforos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Paquete Fosforos', 2.5, 'expense', 'Viaticos', '2024-06-26', 'Compra de 01 Paquete Fosforos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Paquete Fosforos' AND date = '2024-06-26'
);

-- 556. Trámites - Pago de Pasaporte Electronico / Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de Pasaporte Electronico / Cuellar V Jorge Eduardo', 120.9, 'expense', 'Trámites', '2024-06-26', 'Pago de Pasaporte Electronico / Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Pago de Pasaporte Electronico / Cuellar V Jorge Eduardo' AND date = '2024-06-26'
);

-- 557. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-06-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-27'
);

-- 558. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.5, 'expense', 'Viaticos', '2024-06-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-28'
);

-- 559. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-06-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-29'
);

-- 560. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.2, 'expense', 'Viaticos', '2024-06-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-06-30'
);

-- 561. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.0, 'expense', 'Viaticos', '2024-07-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-01'
);

-- 562. Articulos Personales - Colocacio de Vidrios de 8 mm color Gris a 02 Mesas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Colocacio de Vidrios de 8 mm color Gris a 02 Mesas', 148.2, 'expense', 'Articulos Personales', '2024-07-01', 'Colocacio de Vidrios de 8 mm color Gris a 02 Mesas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Colocacio de Vidrios de 8 mm color Gris a 02 Mesas' AND date = '2024-07-01'
);

-- 563. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-02'
);

-- 564. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-03'
);

-- 565. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2024-07-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-07-04'
);

-- 566. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-07-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-04'
);

-- 567. Equipos, Perifericos y Accesorios - Cambio de Conector de Smartphone Sony Xperia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Cambio de Conector de Smartphone Sony Xperia', 30.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-07-04', 'Cambio de Conector de Smartphone Sony Xperia'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Cambio de Conector de Smartphone Sony Xperia' AND date = '2024-07-04'
);

-- 568. Equipos, Perifericos y Accesorios - Compra de 01 Cable USB para Smartphone Sony Xperia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Cable USB para Smartphone Sony Xperia', 10.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-07-04', 'Compra de 01 Cable USB para Smartphone Sony Xperia'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Cable USB para Smartphone Sony Xperia' AND date = '2024-07-04'
);

-- 569. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2024-07-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-07-05'
);

-- 570. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-05'
);

-- 571. Llamadas Telefonicas -Recarga de Celular Claro 943378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 943378708', 5.0, 'expense', 'Llamadas Telefonicas', '2024-07-05', 'Recarga de Celular Claro 943378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Celular Claro 943378708' AND date = '2024-07-05'
);

-- 572. Trámites - Copia Literal de Partida Registral de Asociacion Educa Digital
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Copia Literal de Partida Registral de Asociacion Educa Digital', 42.7, 'expense', 'Trámites', '2024-07-05', 'Copia Literal de Partida Registral de Asociacion Educa Digital'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Copia Literal de Partida Registral de Asociacion Educa Digital' AND date = '2024-07-05'
);

-- 573. Equipos, Perifericos y Accesorios - Compra de bandeja para Chip de Smartphone Sony Xperia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de bandeja para Chip de Smartphone Sony Xperia', 25.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-07-05', 'Compra de bandeja para Chip de Smartphone Sony Xperia'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de bandeja para Chip de Smartphone Sony Xperia' AND date = '2024-07-05'
);

-- 574. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.0, 'expense', 'Viaticos', '2024-07-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-06'
);

-- 575. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-07'
);

-- 576. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-08'
);

-- 577. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-09'
);

-- 578. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-10'
);

-- 579. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-11'
);

-- 580. Compra de US$ - 170.00.= (TC S/. 3,79.=) / Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de US$ - 170.00.= (TC S/. 3,79.=) / Cuellar V Jorge Eduardo', 644.3, 'expense', 'Compra de US$', '2024-07-11', '170.00.= (TC S/. 3,79.=) / Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de US$ - 170.00.= (TC S/. 3,79.=) / Cuellar V Jorge Eduardo' AND date = '2024-07-11'
);

-- 581. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-12'
);

-- 582. Viaticos - Compra de 1/2 Pollo a la Brasa + 01 Bebida Inca Kola
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 1/2 Pollo a la Brasa + 01 Bebida Inca Kola', 43.0, 'expense', 'Viaticos', '2024-07-12', 'Compra de 1/2 Pollo a la Brasa + 01 Bebida Inca Kola'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 1/2 Pollo a la Brasa + 01 Bebida Inca Kola' AND date = '2024-07-12'
);

-- 583. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-13'
);

-- 584. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-07-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-14'
);

-- 585. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-15'
);

-- 586. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-16'
);

-- 587. Transportes Interprovinciales - Pasajes de Chimbote a Lima
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Lima', 40.0, 'expense', 'Transportes Interprovinciales', '2024-07-16', 'Pasajes de Chimbote a Lima'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Chimbote a Lima' AND date = '2024-07-16'
);

-- 588. Materiales Educativos - Suscripcion Anual a Stocdocu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Suscripcion Anual a Stocdocu', 141.78, 'expense', 'Materiales Educativos', '2024-07-26', 'Suscripcion Anual a Stocdocu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales Educativos - Suscripcion Anual a Stocdocu' AND date = '2024-07-26'
);

-- 589. Materiales Educativos - Suscripcion Anual a Stocdocu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Suscripcion Anual a Stocdocu', 0.24, 'expense', 'Materiales Educativos', '2024-07-16', 'Suscripcion Anual a Stocdocu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales Educativos - Suscripcion Anual a Stocdocu' AND date = '2024-07-16'
);

-- 590. Materiales Educativos - Suscripcion Mensual a Scribd (Vence el 16 Ago 2024))
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Suscripcion Mensual a Scribd (Vence el 16 Ago 2024))', 27.69, 'expense', 'Materiales Educativos', '2024-07-16', 'Suscripcion Mensual a Scribd (Vence el 16 Ago 2024))'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales Educativos - Suscripcion Mensual a Scribd (Vence el 16 Ago 2024))' AND date = '2024-07-16'
);

-- 591. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2024-07-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-07-17'
);

-- 592. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.5, 'expense', 'Viaticos', '2024-07-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-17'
);

-- 593. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.6999999999999997, 'expense', 'Pasajes', '2024-07-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-07-18'
);

-- 594. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-18'
);

-- 595. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-19'
);

-- 596. Articulos Personales - Refaccion de Cierre de Mochila
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Refaccion de Cierre de Mochila', 18.0, 'expense', 'Articulos Personales', '2024-07-19', 'Refaccion de Cierre de Mochila'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Refaccion de Cierre de Mochila' AND date = '2024-07-19'
);

-- 597. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Jun y Jul 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Jun y Jul 2024', 58.2, 'expense', 'Pago de Servicios Publicos', '2024-07-19', 'Pago Consumo de Energia Electrica Jun y Jul 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Jun y Jul 2024' AND date = '2024-07-19'
);

-- 598. Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2024', 3.5, 'expense', 'Pago de Servicios Publicos', '2024-07-19', 'Pago Consumo de Agua Potable Jun 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2024' AND date = '2024-07-19'
);

-- 599. Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo', 400.0, 'expense', 'Depositos Bancarios', '2024-07-19', 'Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo' AND date = '2024-07-19'
);

-- 600. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 13.5, 'expense', 'Viaticos', '2024-07-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-20'
);

-- 601. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-07-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-21'
);

-- 602. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2024-07-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-07-22'
);

-- 603. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.5, 'expense', 'Viaticos', '2024-07-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-07-22'
);

-- 604. Tributos por Pagar - Pago de IGV Jun 2024 / Nuevo RUS
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Jun 2024 / Nuevo RUS', 20.0, 'expense', 'Tributos por Pagar', '2024-07-22', 'Pago de IGV Jun 2024 / Nuevo RUS'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Tributos por Pagar - Pago de IGV Jun 2024 / Nuevo RUS' AND date = '2024-07-22'
);

-- 605. Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo', 500.0, 'expense', 'Depositos Bancarios', '2024-07-22', 'Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo' AND date = '2024-07-22'
);

-- 606. Pasajes - Desde Plaza Norte hacia Aeropuerto Jorge Chavez
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Desde Plaza Norte hacia Aeropuerto Jorge Chavez', 2.0, 'expense', 'Pasajes', '2024-07-23', 'Desde Plaza Norte hacia Aeropuerto Jorge Chavez'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Desde Plaza Norte hacia Aeropuerto Jorge Chavez' AND date = '2024-07-23'
);

-- 607. Viaticos - Compra de Pan + 01 Jugo 03 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Jugo 03 Lts', 8.0, 'expense', 'Viaticos', '2024-07-23', 'Compra de Pan + 01 Jugo 03 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Jugo 03 Lts' AND date = '2024-07-23'
);

-- 608. Llamadas Telefonicas - Recarga Celular 9 43378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 3.0, 'expense', 'Llamadas Telefonicas', '2024-07-23', 'Recarga Celular 9 43378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 43378708' AND date = '2024-07-23'
);

-- 609. Compra de US$ - Compra de US$ 4.00.= (TC S/. 3.75.=)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de US$ - Compra de US$ 4.00.= (TC S/. 3.75.=)', 150.0, 'expense', 'Compra de US$', '2024-07-23', 'Compra de US$ 4.00.= (TC S/. 3.75.=)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de US$ - Compra de US$ 4.00.= (TC S/. 3.75.=)' AND date = '2024-07-23'
);

-- 610. Pasajes - Reintegro para Viaje Santiago de Chile a Lima del 11-08-24 a las 05:30 AM
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Reintegro para Viaje Santiago de Chile a Lima del 11-08-24 a las 05:30 AM', 161.24, 'expense', 'Pasajes', '2024-08-02', 'Reintegro para Viaje Santiago de Chile a Lima del 11-08-24 a las 05:30 AM'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Reintegro para Viaje Santiago de Chile a Lima del 11-08-24 a las 05:30 AM' AND date = '2024-08-02'
);

-- 611. Materiales Educativos - Libro Piñera Offshore
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Libro Piñera Offshore', 34.47, 'expense', 'Materiales Educativos', '2024-08-02', 'Libro Piñera Offshore'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales Educativos - Libro Piñera Offshore' AND date = '2024-08-02'
);

-- 612. Materiales Educativos - Libro Piñera Historia de un Ascenso
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Libro Piñera Historia de un Ascenso', 37.13, 'expense', 'Materiales Educativos', '2024-08-02', 'Libro Piñera Historia de un Ascenso'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales Educativos - Libro Piñera Historia de un Ascenso' AND date = '2024-08-02'
);

-- 613. Pasajes - Pasajes desde Aeropuero Jorge Chavez a Terminal Plaza Norte
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Pasajes desde Aeropuero Jorge Chavez a Terminal Plaza Norte', 4.0, 'expense', 'Pasajes', '2024-08-11', 'Pasajes desde Aeropuero Jorge Chavez a Terminal Plaza Norte'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Pasajes desde Aeropuero Jorge Chavez a Terminal Plaza Norte' AND date = '2024-08-11'
);

-- 614. Pasajes - Desde Ovalo La Fanilia a Garatea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Desde Ovalo La Fanilia a Garatea', 5.0, 'expense', 'Pasajes', '2024-08-11', 'Desde Ovalo La Fanilia a Garatea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Desde Ovalo La Fanilia a Garatea' AND date = '2024-08-11'
);

-- 615. Viaticos - Compra de 01 Bebida + 01 Paquete Chifles + 01 Snack 50 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Bebida + 01 Paquete Chifles + 01 Snack 50 gr', 12.0, 'expense', 'Viaticos', '2024-08-11', 'Compra de 01 Bebida + 01 Paquete Chifles + 01 Snack 50 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Bebida + 01 Paquete Chifles + 01 Snack 50 gr' AND date = '2024-08-11'
);

-- 616. Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte', 5.0, 'expense', 'Transportes Interprovinciales', '2024-08-11', 'Pago de Sisa por Terminal Plaza Norte'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte' AND date = '2024-08-11'
);

-- 617. Transportes Interprovinciales - Pasajes de Lima a Chimbote (02 Persona)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Lima a Chimbote (02 Persona)', 40.0, 'expense', 'Transportes Interprovinciales', '2024-08-11', 'Pasajes de Lima a Chimbote (02 Persona)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Lima a Chimbote (02 Persona)' AND date = '2024-08-11'
);

-- 618. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.5, 'expense', 'Ajuste por Diferencia', '2024-08-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2024-08-11'
);

-- 619. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2024-08-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-08-12'
);

-- 620. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 15.0, 'expense', 'Viaticos', '2024-08-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-08-12'
);

-- 621. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 105.0, 'expense', 'Viaticos', '2024-08-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-08-13'
);

-- 622. Viaticos - Compra de 01 Paquete Fosforos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Paquete Fosforos', 2.5, 'expense', 'Viaticos', '2024-08-13', 'Compra de 01 Paquete Fosforos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Paquete Fosforos' AND date = '2024-08-13'
);

-- 623. Materiales Educativos - Compra de Libro "Vladimiro - Vida y Tiempo de un Corruptor" de Luis Jochamowitz
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Compra de Libro "Vladimiro - Vida y Tiempo de un Corruptor" de Luis Jochamowitz', 59.0, 'expense', 'Materiales Educativos', '2024-08-13', 'Compra de Libro "Vladimiro - Vida y Tiempo de un Corruptor" de Luis Jochamowitz'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales Educativos - Compra de Libro "Vladimiro - Vida y Tiempo de un Corruptor" de Luis Jochamowitz' AND date = '2024-08-13'
);

-- 624. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-08-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-08-14'
);

-- 625. Pago de Servicios Publicos - Pago Consumo de Agua Potable Jul 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jul 2024', 3.4, 'expense', 'Pago de Servicios Publicos', '2024-08-14', 'Pago Consumo de Agua Potable Jul 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jul 2024' AND date = '2024-08-14'
);

-- 626. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Jul y Jul 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Jul y Jul 2024', 106.3, 'expense', 'Pago de Servicios Publicos', '2024-08-14', 'Pago Consumo de Energia Electrica Jul y Jul 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Jul y Jul 2024' AND date = '2024-08-14'
);

-- 627. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.0, 'expense', 'Pasajes', '2024-08-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-08-15'
);

-- 628. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.0, 'expense', 'Viaticos', '2024-08-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-08-15'
);

-- 629. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.0, 'expense', 'Pasajes', '2024-08-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-08-16'
);

-- 630. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-08-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-08-16'
);

-- 631. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.0, 'expense', 'Viaticos', '2024-08-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-08-17'
);

-- 632. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.5, 'expense', 'Viaticos', '2024-08-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-08-18'
);

-- 633. Gastos Medicos - Compra de 03 Alka Seltzers
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 03 Alka Seltzers', 1.8, 'expense', 'Gastos Medicos', '2024-08-18', 'Compra de 03 Alka Seltzers'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra de 03 Alka Seltzers' AND date = '2024-08-18'
);

-- 634. Equipos, Perifericos y Accesorios - Compra de Colchon 02 Plazas + 01 Hervidor + 01 Olla Multifuncional + 01 Freidora de Aire
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Colchon 02 Plazas + 01 Hervidor + 01 Olla Multifuncional + 01 Freidora de Aire', 50.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-08-18', 'Compra de Colchon 02 Plazas + 01 Hervidor + 01 Olla Multifuncional + 01 Freidora de Aire'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de Colchon 02 Plazas + 01 Hervidor + 01 Olla Multifuncional + 01 Freidora de Aire' AND date = '2024-08-18'
);

-- 635. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 33.0, 'expense', 'Viaticos', '2024-08-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-08-19'
);

-- 636. Materiales Educativos - Compra de Libro "El Espia Imperfecto" de Sally Bowin
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales Educativos - Compra de Libro "El Espia Imperfecto" de Sally Bowin', 69.0, 'expense', 'Materiales Educativos', '2024-08-19', 'Compra de Libro "El Espia Imperfecto" de Sally Bowin'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales Educativos - Compra de Libro "El Espia Imperfecto" de Sally Bowin' AND date = '2024-08-19'
);

-- 637. Depositos Bancarios - Deposito en Cta Ahorros MN BCP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros MN BCP', 600.0, 'expense', 'Depositos Bancarios', '2024-08-19', 'Deposito en Cta Ahorros MN BCP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros MN BCP' AND date = '2024-08-19'
);

-- 638. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.2, 'expense', 'Ajuste por Diferencia', '2024-08-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2024-08-19'
);

-- 639. Viaticos - Compra de 01 Queque + 01 Jugo Naranaj 03 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque + 01 Jugo Naranaj 03 Lts', 17.0, 'expense', 'Viaticos', '2024-08-20', 'Compra de 01 Queque + 01 Jugo Naranaj 03 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Queque + 01 Jugo Naranaj 03 Lts' AND date = '2024-08-20'
);

-- 640. Viaticos - Compra de Pan + 01 Paquete Cancha + 01 Pizza Familiar
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Paquete Cancha + 01 Pizza Familiar', 35.0, 'expense', 'Viaticos', '2024-08-22', 'Compra de Pan + 01 Paquete Cancha + 01 Pizza Familiar'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Paquete Cancha + 01 Pizza Familiar' AND date = '2024-08-22'
);

-- 641. Tributos por Pagar - Pago de IGV Nov 2023 / Nuevo RUS
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Nov 2023 / Nuevo RUS', 20.0, 'expense', 'Tributos por Pagar', '2024-08-22', 'Pago de IGV Nov 2023 / Nuevo RUS'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Tributos por Pagar - Pago de IGV Nov 2023 / Nuevo RUS' AND date = '2024-08-22'
);

-- 642. Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo', 300.0, 'expense', 'Depositos Bancarios', '2024-08-22', 'Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo' AND date = '2024-08-22'
);

-- 643. Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo', 200.0, 'expense', 'Depositos Bancarios', '2024-08-22', 'Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo' AND date = '2024-08-22'
);

-- 644. Viaticos - Compra de Pan + 01 Paquete Cancha + 01 Kg Vienesas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Paquete Cancha + 01 Kg Vienesas', 11.0, 'expense', 'Viaticos', '2024-08-23', 'Compra de Pan + 01 Paquete Cancha + 01 Kg Vienesas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Paquete Cancha + 01 Kg Vienesas' AND date = '2024-08-23'
);

-- 645. Compra de 01 Balon de Gas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 57.0, 'expense', 'Compra de 01 Balon de Gas', '2024-08-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de 01 Balon de Gas' AND date = '2024-08-23'
);

-- 646. Equipos, Perifericos y Accesorios - Compra de Colchon 02 Plazas + 01 Hervidor + 01 Olla Multifuncional + 01 Freidora de Aire
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Colchon 02 Plazas + 01 Hervidor + 01 Olla Multifuncional + 01 Freidora de Aire', 450.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-08-23', 'Compra de Colchon 02 Plazas + 01 Hervidor + 01 Olla Multifuncional + 01 Freidora de Aire'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de Colchon 02 Plazas + 01 Hervidor + 01 Olla Multifuncional + 01 Freidora de Aire' AND date = '2024-08-23'
);

-- 647. Viaticos - Compra de 01 Queque + 01 Jugo Naranaj 03 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque + 01 Jugo Naranaj 03 Lts', 18.5, 'expense', 'Viaticos', '2024-08-24', 'Compra de 01 Queque + 01 Jugo Naranaj 03 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Queque + 01 Jugo Naranaj 03 Lts' AND date = '2024-08-24'
);

-- 648. Pago de Remuneraciones - Servicios de Limpieza 2do y 3er Niveles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Servicios de Limpieza 2do y 3er Niveles', 30.0, 'expense', 'Pago de Remuneraciones', '2024-08-24', 'Servicios de Limpieza 2do y 3er Niveles'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Remuneraciones - Servicios de Limpieza 2do y 3er Niveles' AND date = '2024-08-24'
);

-- 649. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2024-08-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-08-25'
);

-- 650. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2024-08-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-08-26'
);

-- 651. Viaticos - Compra de 01 Paquete de Cancha
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Paquete de Cancha', 2.0, 'expense', 'Viaticos', '2024-08-26', 'Compra de 01 Paquete de Cancha'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Paquete de Cancha' AND date = '2024-08-26'
);

-- 652. Articulos Personales - Compra de 12 Tapers 400 ml 
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 12 Tapers 400 ml', 96.0, 'expense', 'Articulos Personales', '2024-08-26', 'Compra de 12 Tapers 400 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 12 Tapers 400 ml' AND date = '2024-08-26'
);

-- 653. Articulos Personales - Copia de 02 llaves Departsmento de Lima
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Copia de 02 llaves Departsmento de Lima', 6.0, 'expense', 'Articulos Personales', '2024-08-26', 'Copia de 02 llaves Departsmento de Lima'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Copia de 02 llaves Departsmento de Lima' AND date = '2024-08-26'
);

-- 654. Viaticos - Compra de Pan + 03 Cebollas de Cabeza + 02 Paquetes Cancha + Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 03 Cebollas de Cabeza + 02 Paquetes Cancha + Pan', 8.5, 'expense', 'Viaticos', '2024-08-27', 'Compra de Pan + 03 Cebollas de Cabeza + 02 Paquetes Cancha + Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 03 Cebollas de Cabeza + 02 Paquetes Cancha + Pan' AND date = '2024-08-27'
);

-- 655. Mascotas - Compra de 01 Saco Tierra para Gatos 15 Kg + 01 Bandeja + 01 Pala
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 01 Saco Tierra para Gatos 15 Kg + 01 Bandeja + 01 Pala', 100.0, 'expense', 'Mascotas', '2024-08-27', 'Compra de 01 Saco Tierra para Gatos 15 Kg + 01 Bandeja + 01 Pala'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de 01 Saco Tierra para Gatos 15 Kg + 01 Bandeja + 01 Pala' AND date = '2024-08-27'
);

-- 656. Mascotas - Compra de 01 Comedero + 01 Peine para Gatos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 01 Comedero + 01 Peine para Gatos', 25.0, 'expense', 'Mascotas', '2024-08-27', 'Compra de 01 Comedero + 01 Peine para Gatos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de 01 Comedero + 01 Peine para Gatos' AND date = '2024-08-27'
);

-- 657. Mascotas - Compra 01 Saco de Comida Gatos x 09 Kg 
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra 01 Saco de Comida Gatos x 09 Kg', 75.0, 'expense', 'Mascotas', '2024-08-27', 'Compra 01 Saco de Comida Gatos x 09 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra 01 Saco de Comida Gatos x 09 Kg' AND date = '2024-08-27'
);

-- 658. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-08-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-08-28'
);

-- 659. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-08-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-08-29'
);

-- 660. Viaticos - Compra de 01 Queque + 02 Paquetes Cancha + 01 Jugo Naranaj 03 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque + 02 Paquetes Cancha + 01 Jugo Naranaj 03 Lts', 24.0, 'expense', 'Viaticos', '2024-08-30', 'Compra de 01 Queque + 02 Paquetes Cancha + 01 Jugo Naranaj 03 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Queque + 02 Paquetes Cancha + 01 Jugo Naranaj 03 Lts' AND date = '2024-08-30'
);

-- 661. Prestamos a Terceros - Calderon L John / Pago de Servicio Celular Movistar
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L John / Pago de Servicio Celular Movistar', 39.9, 'expense', 'Prestamos a Terceros', '2024-09-02', 'Calderon L John / Pago de Servicio Celular Movistar'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Calderon L John / Pago de Servicio Celular Movistar' AND date = '2024-09-02'
);

-- 662. Prestamos a Terceros - Calderon L John / Pago de Servicio Celular Movistar
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L John / Pago de Servicio Celular Movistar', 20.0, 'expense', 'Prestamos a Terceros', '2024-09-02', 'Calderon L John / Pago de Servicio Celular Movistar'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Calderon L John / Pago de Servicio Celular Movistar' AND date = '2024-09-02'
);

-- 663. Prestamos a Terceros - Calderon L John / Pago de SOAT
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L John / Pago de SOAT', 66.9, 'expense', 'Prestamos a Terceros', '2024-09-02', 'Calderon L John / Pago de SOAT'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Calderon L John / Pago de SOAT' AND date = '2024-09-02'
);

-- 664. Viaticos - Compra de 01 Jugo Naranja 03 Lts + 01 Paquete Chifles + 02 Paquetes de Cancha
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Jugo Naranja 03 Lts + 01 Paquete Chifles + 02 Paquetes de Cancha', 18.0, 'expense', 'Viaticos', '2024-09-03', 'Compra de 01 Jugo Naranja 03 Lts + 01 Paquete Chifles + 02 Paquetes de Cancha'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Jugo Naranja 03 Lts + 01 Paquete Chifles + 02 Paquetes de Cancha' AND date = '2024-09-03'
);

-- 665. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 12.5, 'expense', 'Pasajes', '2024-09-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-09-05'
);

-- 666. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 108.58000000000001, 'expense', 'Viaticos', '2024-09-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-05'
);

-- 667. Corte de Pelo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 8.0, 'expense', 'Corte de Pelo', '2024-09-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Corte de Pelo' AND date = '2024-09-05'
);

-- 668. Llamadas Telefonicas - Recarga Celular 9 43378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 3.0, 'expense', 'Llamadas Telefonicas', '2024-09-05', 'Recarga Celular 9 43378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 43378708' AND date = '2024-09-05'
);

-- 669. Equipos, Perifericos y Accesorios Compra de Smartphone XIA Redmi A3 64 Gb
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios', 389.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-09-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios' AND date = '2024-09-05'
);

-- 670. Devolucion de Prestamos - Prestamo Banco Interbank / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Banco Interbank / Cuellar G Gustavo Adolfo', 2245.0, 'expense', 'Devolucion de Prestamos', '2024-09-05', 'Prestamo Banco Interbank / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Prestamo Banco Interbank / Cuellar G Gustavo Adolfo' AND date = '2024-09-05'
);

-- 671. Devolucion de Prestamos - Tarjeta CENCOSUD Scotiabank / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Tarjeta CENCOSUD Scotiabank / Cuellar G Gustavo Adolfo', 1375.0, 'expense', 'Devolucion de Prestamos', '2024-09-05', 'Tarjeta CENCOSUD Scotiabank / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Tarjeta CENCOSUD Scotiabank / Cuellar G Gustavo Adolfo' AND date = '2024-09-05'
);

-- 672. Devolucion de Prestamos - Pago de Interese x Prestamo Prendario / Equipo SONY Home Teather + 01 Bocina Stereo SonY (S/ . 400.00.=)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de Interese x Prestamo Prendario / Equipo SONY Home Teather + 01 Bocina Stereo SonY (S/ . 400.00.=)', 24.0, 'expense', 'Devolucion de Prestamos', '2024-09-05', 'Pago de Interese x Prestamo Prendario / Equipo SONY Home Teather + 01 Bocina Stereo SonY (S/ . 400.00.=)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago de Interese x Prestamo Prendario / Equipo SONY Home Teather + 01 Bocina Stereo SonY (S/ . 400.00.=)' AND date = '2024-09-05'
);

-- 673. Costos por Envios de Dinero
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Envios de Dinero', 5.0, 'expense', 'Envios de Dinero', '2024-09-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Envios de Dinero' AND date = '2024-09-05'
);

-- 674. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2024-09-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-06'
);

-- 675. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2024-09-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-07'
);

-- 676. Pago de Servicios Publicos - Pago Consumo de Agua Potable Ago 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Ago 2024', 3.4, 'expense', 'Pago de Servicios Publicos', '2024-09-07', 'Pago Consumo de Agua Potable Ago 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Ago 2024' AND date = '2024-09-07'
);

-- 677. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ago y Set 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ago y Set 2024', 81.9, 'expense', 'Pago de Servicios Publicos', '2024-09-07', 'Pago Consumo de Energia Electrica Ago y Set 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ago y Set 2024' AND date = '2024-09-07'
);

-- 678. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 181.9, 'expense', 'Viaticos', '2024-09-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-08'
);

-- 679. Viaticos - Pan + 10 Kg de Pollo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + 10 Kg de Pollo', 80.1, 'expense', 'Viaticos', '2024-09-09', 'Pan + 10 Kg de Pollo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan + 10 Kg de Pollo' AND date = '2024-09-09'
);

-- 680. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.0, 'expense', 'Pasajes', '2024-09-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-09-10'
);

-- 681. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-09-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-10'
);

-- 682. Equipos, Perifericos y Accesorios - Compra de Funda + Mica para Pantalla de Smartphone Redmi A3
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Funda + Mica para Pantalla de Smartphone Redmi A3', 25.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-09-10', 'Compra de Funda + Mica para Pantalla de Smartphone Redmi A3'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de Funda + Mica para Pantalla de Smartphone Redmi A3' AND date = '2024-09-10'
);

-- 683. Articulos Personales - Compra de 12 Tapers 400 ml + Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 12 Tapers 400 ml + Pasajes', 102.0, 'expense', 'Articulos Personales', '2024-09-10', 'Compra de 12 Tapers 400 ml + Pasajes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 12 Tapers 400 ml + Pasajes' AND date = '2024-09-10'
);

-- 684. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-09-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-11'
);

-- 685. Devolucion de Prestamos - Prestamo Yape
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Yape', 304.73, 'expense', 'Devolucion de Prestamos', '2024-09-11', 'Prestamo Yape'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Prestamo Yape' AND date = '2024-09-11'
);

-- 686. Viaticos - Pan + 01 Paquete Cancha
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + 01 Paquete Cancha', 3.0, 'expense', 'Viaticos', '2024-09-12', 'Pan + 01 Paquete Cancha'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan + 01 Paquete Cancha' AND date = '2024-09-12'
);

-- 687. Articulos Personales para Terceros - Compra 01 Manguera de Plastico / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra 01 Manguera de Plastico / Cuellar G Gustavo Adolfo', 2.0, 'expense', 'Articulos Personales', '2024-09-12', 'Compra 01 Manguera de Plastico / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra 01 Manguera de Plastico / Cuellar G Gustavo Adolfo' AND date = '2024-09-12'
);

-- 688. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-09-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-13'
);

-- 689. Viaticos - Compra de Pan + 07 Kg de Pescado Mono
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 07 Kg de Pescado Mono', 29.0, 'expense', 'Viaticos', '2024-09-15', 'Compra de Pan + 07 Kg de Pescado Mono'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 07 Kg de Pescado Mono' AND date = '2024-09-15'
);

-- 690. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2024-09-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-09-16'
);

-- 691. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-09-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-16'
);

-- 692. Devolucion de Prestamos - Doctor Sol
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Doctor Sol', 259.0, 'expense', 'Devolucion de Prestamos', '2024-09-16', 'Doctor Sol'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Doctor Sol' AND date = '2024-09-16'
);

-- 693. Viaticos - Pago de Pollada Milagros / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pago de Pollada Milagros / Cuellar G Gustavo A', 25.0, 'expense', 'Viaticos', '2024-09-16', 'Pago de Pollada Milagros / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pago de Pollada Milagros / Cuellar G Gustavo A' AND date = '2024-09-16'
);

-- 694. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-09-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-17'
);

-- 695. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-09-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-18'
);

-- 696. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 10.0, 'expense', 'Depositos Bancarios', '2024-09-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2024-09-18'
);

-- 697. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-09-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-19'
);

-- 698. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-09-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-20'
);

-- 699. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.5, 'expense', 'Pasajes', '2024-09-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-09-21'
);

-- 700. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-09-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-21'
);

-- 701. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.5, 'expense', 'Pasajes', '2024-09-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-09-22'
);

-- 702. Viaticos - Pago de Pollada Milagros / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pago de Pollada Milagros / Cuellar G Gustavo A', 32.0, 'expense', 'Viaticos', '2024-09-22', 'Pago de Pollada Milagros / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pago de Pollada Milagros / Cuellar G Gustavo A' AND date = '2024-09-22'
);

-- 703. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-09-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-23'
);

-- 704. Transportes Interprovinciales - Pasajes de Chimbote a Lima
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Lima', 35.0, 'expense', 'Transportes Interprovinciales', '2024-09-23', 'Pasajes de Chimbote a Lima'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Chimbote a Lima' AND date = '2024-09-23'
);

-- 705. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-09-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-24'
);

-- 706. Articulos Personales - Refaccion de Mochila
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Refaccion de Mochila', 2.0, 'expense', 'Articulos Personales', '2024-09-24', 'Refaccion de Mochila'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Refaccion de Mochila' AND date = '2024-09-24'
);

-- 707. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2024-09-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-09-25'
);

-- 708. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-09-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-25'
);

-- 709. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 23.700000000000003, 'expense', 'Viaticos', '2024-09-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-26'
);

-- 710. Materiales de Limpieza - 01 Jabonera
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Jabonera', 1.9, 'expense', 'Materiales de Limpieza', '2024-09-26', '01 Jabonera'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Jabonera' AND date = '2024-09-26'
);

-- 711. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.0, 'expense', 'Pasajes', '2024-09-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-09-27'
);

-- 712. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.0, 'expense', 'Viaticos', '2024-09-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-09-29'
);

-- 713. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 10.100000000000001, 'expense', 'Viaticos', '2024-10-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-10-01'
);

-- 714. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-10-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-10-03'
);

-- 715. Transportes Interprovinciales - Pasajes de Lima a Chimbote
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Lima a Chimbote', 40.0, 'expense', 'Transportes Interprovinciales', '2024-10-03', 'Pasajes de Lima a Chimbote'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Lima a Chimbote' AND date = '2024-10-03'
);

-- 716. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-10-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-10-04'
);

-- 717. Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo', 10.0, 'expense', 'Depositos Bancarios', '2024-10-05', 'Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo' AND date = '2024-10-05'
);

-- 718. Viaticos - Compra de Pan + 01 Palta
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Palta', 4.0, 'expense', 'Viaticos', '2024-10-06', 'Compra de Pan + 01 Palta'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Palta' AND date = '2024-10-06'
);

-- 719. Pago de Servicios Publicos - Pago Consumo de Agua Potable Oct 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Oct 2024', 3.4, 'expense', 'Pago de Servicios Publicos', '2024-10-07', 'Pago Consumo de Agua Potable Oct 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Oct 2024' AND date = '2024-10-07'
);

-- 720. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set y Oct 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set y Oct 2024', 72.4, 'expense', 'Pago de Servicios Publicos', '2024-10-07', 'Pago Consumo de Energia Electrica Set y Oct 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set y Oct 2024' AND date = '2024-10-07'
);

-- 721. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 122.5, 'expense', 'Viaticos', '2024-10-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-10-08'
);

-- 722. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 70.60000000000001, 'expense', 'Materiales de Limpieza', '2024-10-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2024-10-08'
);

-- 723. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-10-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-10-09'
);

-- 724. Prestamos a Terceros - Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Cuellar G Gustavo Adolfo', 5.0, 'expense', 'Prestamos a Terceros', '2024-10-09', 'Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Cuellar G Gustavo Adolfo' AND date = '2024-10-09'
);

-- 725. Viaticos - Compra de 1/8 de Limones
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 1/8 de Limones', 1.5, 'expense', 'Viaticos', '2024-10-10', 'Compra de 1/8 de Limones'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 1/8 de Limones' AND date = '2024-10-10'
);

-- 726. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 25.0, 'expense', 'Depositos Bancarios', '2024-10-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2024-10-10'
);

-- 727. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 10.0, 'expense', 'Depositos Bancarios', '2024-10-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2024-10-10'
);

-- 728. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-10-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-10-11'
);

-- 729. Viaticos - Compra de 01 Queque
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque', 10.0, 'expense', 'Viaticos', '2024-10-12', 'Compra de 01 Queque'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Queque' AND date = '2024-10-12'
);

-- 730. Prestamos a Terceros - Combustbles de Motocicleta / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Combustbles de Motocicleta / Cuellar G Gustavo Adolfo', 30.0, 'expense', 'Prestamos a Terceros', '2024-10-18', 'Combustbles de Motocicleta / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Combustbles de Motocicleta / Cuellar G Gustavo Adolfo' AND date = '2024-10-18'
);

-- 731. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 20.0, 'expense', 'Viaticos', '2024-10-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-10-19'
);

-- 732. Depositos Bancarios - Depositos en Cta Ahorros Wow Financiera Compartamos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros Wow Financiera Compartamos', 80.0, 'expense', 'Depositos Bancarios', '2024-10-19', 'Depositos en Cta Ahorros Wow Financiera Compartamos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Depositos en Cta Ahorros Wow Financiera Compartamos' AND date = '2024-10-19'
);

-- 733. Depositos Bancarios - Deposito en Cta M/N BCP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta M/N BCP', 380.0, 'expense', 'Depositos Bancarios', '2024-10-21', 'Deposito en Cta M/N BCP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta M/N BCP' AND date = '2024-10-21'
);

-- 734. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.0, 'expense', 'Pasajes', '2024-10-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-10-22'
);

-- 735. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-10-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-10-22'
);

-- 736. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-10-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-10-23'
);

-- 737. Devolucion de Prestamos - Cuellar G Gustavo Adolfo / Combustible de Motocicleta
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Cuellar G Gustavo Adolfo / Combustible de Motocicleta', 40.0, 'expense', 'Devolucion de Prestamos', '2024-10-23', 'Cuellar G Gustavo Adolfo / Combustible de Motocicleta'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Cuellar G Gustavo Adolfo / Combustible de Motocicleta' AND date = '2024-10-23'
);

-- 738. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-10-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-10-25'
);

-- 739. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.0, 'expense', 'Pasajes', '2024-10-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-10-27'
);

-- 740. Viaticos - Compra de 01 Bebida
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Bebida', 4.0, 'expense', 'Viaticos', '2024-10-27', 'Compra de 01 Bebida'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Bebida' AND date = '2024-10-27'
);

-- 741. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 62.4, 'expense', 'Viaticos', '2024-10-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-10-28'
);

-- 742. Prestamos a Terceros - Combustbles de Motocicleta / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Combustbles de Motocicleta / Cuellar G Gustavo Adolfo', 60.0, 'expense', 'Prestamos a Terceros', '2024-10-29', 'Combustbles de Motocicleta / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Combustbles de Motocicleta / Cuellar G Gustavo Adolfo' AND date = '2024-10-29'
);

-- 743. Devolucion de Prestamos - Prestamos Yape
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamos Yape', 51.56, 'expense', 'Devolucion de Prestamos', '2024-11-02', 'Prestamos Yape'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Prestamos Yape' AND date = '2024-11-02'
);

-- 744. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.0, 'expense', 'Pasajes', '2024-11-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-11-04'
);

-- 745. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.5, 'expense', 'Viaticos', '2024-11-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-11-04'
);

-- 746. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 450.0, 'expense', 'Depositos Bancarios', '2024-11-04', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2024-11-04'
);

-- 747. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 14.0, 'expense', 'Combustibles', '2024-11-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2024-11-04'
);

-- 748. Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Efectivo x venta Moto Italica 125
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Efectivo x venta Moto Italica 125', 500.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-11-04', 'Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Efectivo x venta Moto Italica 125'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Efectivo x venta Moto Italica 125' AND date = '2024-11-04'
);

-- 749. Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Transferencia Yape desde Cta Ahorros BCP M/N
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Transferencia Yape desde Cta Ahorros BCP M/N', 500.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-11-04', 'Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Transferencia Yape desde Cta Ahorros BCP M/N'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Transferencia Yape desde Cta Ahorros BCP M/N' AND date = '2024-11-04'
);

-- 750. Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Transferencia Yape desde Cta Ahorros BCP M/N
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Transferencia Yape desde Cta Ahorros BCP M/N', 195.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-11-04', 'Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Transferencia Yape desde Cta Ahorros BCP M/N'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Transferencia Yape desde Cta Ahorros BCP M/N' AND date = '2024-11-04'
);

-- 751. Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Efectivo de Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Efectivo de Cuellar V Jorge Eduardo', 5.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-11-04', 'Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Efectivo de Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Efectivo de Cuellar V Jorge Eduardo' AND date = '2024-11-04'
);

-- 752. Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Transferencia Yape desde Cta Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Transferencia Yape desde Cta Cuellar G Gustavo Adolfo', 500.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-11-06', 'Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Transferencia Yape desde Cta Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago a Cuenta de Motocicleta Boxer 150 / Cuellar G Gustavo A - Transferencia Yape desde Cta Cuellar G Gustavo Adolfo' AND date = '2024-11-06'
);

-- 753. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.0, 'expense', 'Viaticos', '2024-11-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-11-11'
);

-- 754. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-11-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-11-17'
);

-- 755. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.5, 'expense', 'Viaticos', '2024-11-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-11-19'
);

-- 756. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 46.9, 'expense', 'Viaticos', '2024-11-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-11-21'
);

-- 757. Articulos Personales - Refaccion Cierre Casaca + 01 Hebilla para Correa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Refaccion Cierre Casaca + 01 Hebilla para Correa', 20.0, 'expense', 'Articulos Personales', '2024-11-21', 'Refaccion Cierre Casaca + 01 Hebilla para Correa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Refaccion Cierre Casaca + 01 Hebilla para Correa' AND date = '2024-11-21'
);

-- 758. Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo', 3.0, 'expense', 'Prestamos a Terceros', '2024-11-22', 'Pasajes / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo' AND date = '2024-11-22'
);

-- 759. Prestamos a Terceros - Viaticos / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Viaticos / Cuellar G Gustavo Adolfo', 20.0, 'expense', 'Prestamos a Terceros', '2024-11-22', 'Viaticos / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Viaticos / Cuellar G Gustavo Adolfo' AND date = '2024-11-22'
);

-- 760. Prestamos a Terceros - Remuneraciones Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Remuneraciones Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo', 20.0, 'expense', 'Prestamos a Terceros', '2024-11-22', 'Remuneraciones Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Remuneraciones Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo' AND date = '2024-11-22'
);

-- 761. Prestamos a Terceros - Ajuste por Diferencia / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ajuste por Diferencia / Cuellar G Gustavo Adolfo', 0.4, 'expense', 'Prestamos a Terceros', '2024-11-22', 'Ajuste por Diferencia / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ajuste por Diferencia / Cuellar G Gustavo Adolfo' AND date = '2024-11-22'
);

-- 762. Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo', 18.5, 'expense', 'Prestamos a Terceros', '2024-11-23', 'Pasajes / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo' AND date = '2024-11-23'
);

-- 763. Prestamos a Terceros - Viaticos / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Viaticos / Cuellar G Gustavo Adolfo', 20.0, 'expense', 'Prestamos a Terceros', '2024-11-23', 'Viaticos / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Viaticos / Cuellar G Gustavo Adolfo' AND date = '2024-11-23'
);

-- 764. Prestamos a Terceros - Remuneraciones Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Remuneraciones Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo', 150.0, 'expense', 'Prestamos a Terceros', '2024-11-23', 'Remuneraciones Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Remuneraciones Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo' AND date = '2024-11-23'
);

-- 765. Prestamos a Terceros - Materailes de Oficina / Cuellar G Gustavo Adolfo (02 Millares de Papel Bond A4)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materailes de Oficina / Cuellar G Gustavo Adolfo (02 Millares de Papel Bond A4)', 25.0, 'expense', 'Prestamos a Terceros', '2024-11-23', 'Materailes de Oficina / Cuellar G Gustavo Adolfo (02 Millares de Papel Bond A4)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Materailes de Oficina / Cuellar G Gustavo Adolfo (02 Millares de Papel Bond A4)' AND date = '2024-11-23'
);

-- 766. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 9.0, 'expense', 'Pasajes', '2024-11-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-11-24'
);

-- 767. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-11-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-11-24'
);

-- 768. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 250.0, 'expense', 'Depositos Bancarios', '2024-11-24', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2024-11-24'
);

-- 769. Pago de Remuneraciones - Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Pago de Remuneraciones', '2024-11-24', 'Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Remuneraciones - Abogado Henriquez Abelardo / Cuellar G Gustavo Adolfo' AND date = '2024-11-24'
);

-- 770. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 230.0, 'expense', 'Depositos Bancarios', '2024-11-25', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2024-11-25'
);

-- 771. Internet - Pagp de Game Pass / Nov 2024 Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Game Pass / Nov 2024 Cuellar G Gustavo Adolfo', 32.99, 'expense', 'Internet', '2024-11-25', 'Pagp de Game Pass / Nov 2024 Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pagp de Game Pass / Nov 2024 Cuellar G Gustavo Adolfo' AND date = '2024-11-25'
);

-- 772. Internet - Localizador de Celular
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Localizador de Celular', 8.28, 'expense', 'Internet', '2024-11-25', 'Localizador de Celular'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Localizador de Celular' AND date = '2024-11-25'
);

-- 773. Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo', 10.0, 'expense', 'Internet', '2024-11-25', 'Pago de Youtube Premium Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo' AND date = '2024-11-25'
);

-- 774. Esparcimiento - Pago de Gimnasio / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Pago de Gimnasio / Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Esparcimiento', '2024-11-25', 'Pago de Gimnasio / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Pago de Gimnasio / Cuellar G Gustavo Adolfo' AND date = '2024-11-25'
);

-- 775. Devolucion de Prestamos - Pago a un Tercero por Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago a un Tercero por Cuellar G Gustavo Adolfo', 20.0, 'expense', 'Devolucion de Prestamos', '2024-11-25', 'Pago a un Tercero por Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago a un Tercero por Cuellar G Gustavo Adolfo' AND date = '2024-11-25'
);

-- 776. Internet - Pago de Win Nov 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Win Nov 2024', 69.0, 'expense', 'Internet', '2024-11-25', 'Pago de Win Nov 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Win Nov 2024' AND date = '2024-11-25'
);

-- 777. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov 2024', 84.6, 'expense', 'Pago de Servicios Publicos', '2024-11-25', 'Pago Consumo de Energia Electrica Nov 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov 2024' AND date = '2024-11-25'
);

-- 778. Pago de Servicios Publicos - Pago Consumo de Agua Potable Oct - Nov 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Oct - Nov 2024', 5.3, 'expense', 'Pago de Servicios Publicos', '2024-11-25', 'Pago Consumo de Agua Potable Oct - Nov 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Oct - Nov 2024' AND date = '2024-11-25'
);

-- 779. Depositos Bancarios - Yape a Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Yape a Cuellar G Gustavo Adolfo', 10.0, 'expense', 'Depositos Bancarios', '2024-11-25', 'Yape a Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Yape a Cuellar G Gustavo Adolfo' AND date = '2024-11-25'
);

-- 780. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.5, 'expense', 'Viaticos', '2024-11-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-11-26'
);

-- 781. Devolucion de Prestamos - Yape de Cuellar G Gustavo Adolfo a un tercero
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Yape de Cuellar G Gustavo Adolfo a un tercero', 1.0, 'expense', 'Devolucion de Prestamos', '2024-11-26', 'Yape de Cuellar G Gustavo Adolfo a un tercero'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Yape de Cuellar G Gustavo Adolfo a un tercero' AND date = '2024-11-26'
);

-- 782. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.0, 'expense', 'Pasajes', '2024-11-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-11-28'
);

-- 783. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-11-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-11-28'
);

-- 784. Propaganda y Publicidad - Compra de 01 Tarro Pegamento Terokal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 01 Tarro Pegamento Terokal', 20.0, 'expense', 'Propaganda y Publicidad', '2024-11-28', 'Compra de 01 Tarro Pegamento Terokal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Compra de 01 Tarro Pegamento Terokal' AND date = '2024-11-28'
);

-- 785. Propaganda y Publicidad - Pago por Instalacion Letrero Verano 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago por Instalacion Letrero Verano 2024', 20.0, 'expense', 'Propaganda y Publicidad', '2024-11-28', 'Pago por Instalacion Letrero Verano 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Pago por Instalacion Letrero Verano 2024' AND date = '2024-11-28'
);

-- 786. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2024-11-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-11-29'
);

-- 787. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 58.0, 'expense', 'Viaticos', '2024-11-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-11-29'
);

-- 788. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 11.0, 'expense', 'Viaticos', '2024-11-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-11-29'
);

-- 789. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.0, 'expense', 'Pasajes', '2024-11-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-11-30'
);

-- 790. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.5, 'expense', 'Viaticos', '2024-11-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-11-30'
);

-- 791. Costos por Envios de Dinero
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Envios de Dinero', 1.0, 'expense', 'Envios de Dinero', '2024-11-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Envios de Dinero' AND date = '2024-11-30'
);

-- 792. Prestamos a Terceros - Calderon L Jhon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 34.4, 'expense', 'Prestamos a Terceros', '2024-12-01', 'Calderon L Jhon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Calderon L Jhon' AND date = '2024-12-01'
);

-- 793. Prestamos a Terceros - Refaccion de Motocicleta  Cambio de Palanca + Mano de Obra / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Refaccion de Motocicleta  Cambio de Palanca + Mano de Obra / Cuellar G Gustavo Adolfo', 60.0, 'expense', 'Prestamos a Terceros', '2024-12-06', 'Refaccion de Motocicleta  Cambio de Palanca + Mano de Obra / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Refaccion de Motocicleta  Cambio de Palanca + Mano de Obra / Cuellar G Gustavo Adolfo' AND date = '2024-12-06'
);

-- 794. Prestamos a Terceros - Combustbles de Motocicleta / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Combustbles de Motocicleta / Cuellar G Gustavo Adolfo', 40.0, 'expense', 'Prestamos a Terceros', '2024-12-06', 'Combustbles de Motocicleta / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Combustbles de Motocicleta / Cuellar G Gustavo Adolfo' AND date = '2024-12-06'
);

-- 795. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 400.0, 'expense', 'Depositos Bancarios', '2024-12-07', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2024-12-07'
);

-- 796. Devolucion de Prestamos - Doctor Sol / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Doctor Sol / Cuellar G Gustavo Adolfo', 123.88, 'expense', 'Devolucion de Prestamos', '2024-12-07', 'Doctor Sol / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Doctor Sol / Cuellar G Gustavo Adolfo' AND date = '2024-12-07'
);

-- 797. Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo', 35.0, 'expense', 'Llamadas Telefonicas', '2024-12-08', 'Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo' AND date = '2024-12-08'
);

-- 798. Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo', 10.0, 'expense', 'Internet', '2024-12-08', 'Pago de Youtube Premium Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo' AND date = '2024-12-08'
);

-- 799. Devolucion de Prestamos - Pago a un Tercero por Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago a un Tercero por Cuellar G Gustavo Adolfo', 20.0, 'expense', 'Devolucion de Prestamos', '2024-12-08', 'Pago a un Tercero por Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago a un Tercero por Cuellar G Gustavo Adolfo' AND date = '2024-12-08'
);

-- 800. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.6, 'expense', 'Pasajes', '2024-12-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-12-09'
);

-- 801. Propaganda y Publicidad - Compra de 02 Plumones Tinta Indeleble
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 02 Plumones Tinta Indeleble', 5.4, 'expense', 'Propaganda y Publicidad', '2024-12-09', 'Compra de 02 Plumones Tinta Indeleble'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Compra de 02 Plumones Tinta Indeleble' AND date = '2024-12-09'
);

-- 802. Propaganda y Publicidad - Pago a Cuenta de 20 mil Stickers para Volantes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago a Cuenta de 20 mil Stickers para Volantes', 40.0, 'expense', 'Propaganda y Publicidad', '2024-12-09', 'Pago a Cuenta de 20 mil Stickers para Volantes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Pago a Cuenta de 20 mil Stickers para Volantes' AND date = '2024-12-09'
);

-- 803. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-12-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-10'
);

-- 804. Equipos, Perifericos y Accesorios - Compra de 01 Cable de Seguridad para Bicicleta
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Cable de Seguridad para Bicicleta', 14.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-12-10', 'Compra de 01 Cable de Seguridad para Bicicleta'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Cable de Seguridad para Bicicleta' AND date = '2024-12-10'
);

-- 805. Mascotas - Compra de 02 Sacos Tierra para Gatos 25 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 02 Sacos Tierra para Gatos 25 Kg', 74.0, 'expense', 'Mascotas', '2024-12-10', 'Compra de 02 Sacos Tierra para Gatos 25 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de 02 Sacos Tierra para Gatos 25 Kg' AND date = '2024-12-10'
);

-- 806. Propaganda y Publicidad - Pago a Cuenta de 20 mil Stickers para Volantes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago a Cuenta de 20 mil Stickers para Volantes', 30.0, 'expense', 'Propaganda y Publicidad', '2024-12-10', 'Pago a Cuenta de 20 mil Stickers para Volantes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Pago a Cuenta de 20 mil Stickers para Volantes' AND date = '2024-12-10'
);

-- 807. Propaganda y Publicidad - Pago a Cuenta de 20 mil Stickers para Volantes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago a Cuenta de 20 mil Stickers para Volantes', 30.0, 'expense', 'Propaganda y Publicidad', '2024-12-10', 'Pago a Cuenta de 20 mil Stickers para Volantes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Pago a Cuenta de 20 mil Stickers para Volantes' AND date = '2024-12-10'
);

-- 808. Viaticos - Compra de 01 Café + Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Café + Pan', 3.5, 'expense', 'Viaticos', '2024-12-11', 'Compra de 01 Café + Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Café + Pan' AND date = '2024-12-11'
);

-- 809. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.7, 'expense', 'Viaticos', '2024-12-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-12'
);

-- 810. Mascotas - Transporte de 02 Sacos Tierra para Gatos 25 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Transporte de 02 Sacos Tierra para Gatos 25 Kg', 30.0, 'expense', 'Mascotas', '2024-12-12', 'Transporte de 02 Sacos Tierra para Gatos 25 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Transporte de 02 Sacos Tierra para Gatos 25 Kg' AND date = '2024-12-12'
);

-- 811. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-12-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-13'
);

-- 812. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-12-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-14'
);

-- 813. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-12-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-15'
);

-- 814. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 104.5, 'expense', 'Viaticos', '2024-12-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-16'
);

-- 815. Materiales de Limpieza - Compra de Lavavajillas Ayudin x 700 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de Lavavajillas Ayudin x 700 gr', 6.5, 'expense', 'Materiales de Limpieza', '2024-12-16', 'Compra de Lavavajillas Ayudin x 700 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de Lavavajillas Ayudin x 700 gr' AND date = '2024-12-16'
);

-- 816. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 6.0, 'expense', 'Viaticos', '2024-12-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-18'
);

-- 817. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-12-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-20'
);

-- 818. Prestamos a Terceros - Calderon L Jhon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 5.0, 'expense', 'Prestamos a Terceros', '2024-12-20', 'Calderon L Jhon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Calderon L Jhon' AND date = '2024-12-20'
);

-- 819. Depositos Bancarios - Deposito 02 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito 02 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2025', 200.0, 'expense', 'Depositos Bancarios', '2024-12-21', 'Deposito 02 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito 02 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2025' AND date = '2024-12-21'
);

-- 820. Pago de Servicios Publicos - Pago Consumo de Agua Potable Nov 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Nov 2024', 3.4, 'expense', 'Pago de Servicios Publicos', '2024-12-21', 'Pago Consumo de Agua Potable Nov 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Nov 2024' AND date = '2024-12-21'
);

-- 821. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2024', 85.9, 'expense', 'Pago de Servicios Publicos', '2024-12-21', 'Pago Consumo de Energia Electrica Nov y Dic 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2024' AND date = '2024-12-21'
);

-- 822. Devolucion de Prestamos - Prestamo Yape
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Yape', 51.07, 'expense', 'Devolucion de Prestamos', '2024-12-21', 'Prestamo Yape'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Prestamo Yape' AND date = '2024-12-21'
);

-- 823. Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo', 4.0, 'expense', 'Prestamos a Terceros', '2024-12-21', 'Pasajes / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo' AND date = '2024-12-21'
);

-- 824. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-12-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-22'
);

-- 825. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 170.0, 'expense', 'Viaticos', '2024-12-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-23'
);

-- 826. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 580.0, 'expense', 'Depositos Bancarios', '2024-12-23', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2024-12-23'
);

-- 827. Esparcimiento - Pago de 02 Sesiones en Feriados / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Pago de 02 Sesiones en Feriados / Cuellar G Gustavo Adolfo', 14.0, 'expense', 'Esparcimiento', '2024-12-23', 'Pago de 02 Sesiones en Feriados / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Pago de 02 Sesiones en Feriados / Cuellar G Gustavo Adolfo' AND date = '2024-12-23'
);

-- 828. Esparcimiento - Pago de Plan Anual de Gimnasio / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Pago de Plan Anual de Gimnasio / Cuellar G Gustavo Adolfo', 365.0, 'expense', 'Esparcimiento', '2024-12-23', 'Pago de Plan Anual de Gimnasio / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Pago de Plan Anual de Gimnasio / Cuellar G Gustavo Adolfo' AND date = '2024-12-23'
);

-- 829. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.5, 'expense', 'Viaticos', '2024-12-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-24'
);

-- 830. Internet - Pago de Win Dic 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Win Dic 2024', 69.0, 'expense', 'Internet', '2024-12-24', 'Pago de Win Dic 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Win Dic 2024' AND date = '2024-12-24'
);

-- 831. Internet - Pagp de Game Pass / Dic 2024 Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Game Pass / Dic 2024 Cuellar G Gustavo Adolfo', 32.99, 'expense', 'Internet', '2024-12-24', 'Pagp de Game Pass / Dic 2024 Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pagp de Game Pass / Dic 2024 Cuellar G Gustavo Adolfo' AND date = '2024-12-24'
);

-- 832. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.5, 'expense', 'Viaticos', '2024-12-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-25'
);

-- 833. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-12-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-26'
);

-- 834. Equipos, Perifericos y Accesorios - Refaccion de Timon + Ajustes de Motocicleta Boxer / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Refaccion de Timon + Ajustes de Motocicleta Boxer / Cuellar G Gustavo Adolfo', 150.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-12-26', 'Refaccion de Timon + Ajustes de Motocicleta Boxer / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Refaccion de Timon + Ajustes de Motocicleta Boxer / Cuellar G Gustavo Adolfo' AND date = '2024-12-26'
);

-- 835. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 60.0, 'expense', 'Depositos Bancarios', '2024-12-27', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2024-12-27'
);

-- 836. Articulos Personales para Terceros - Compra de un Canguro porta objetos / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de un Canguro porta objetos / Cuellar G Gustavo Adolfo', 30.0, 'expense', 'Articulos Personales', '2024-12-27', 'Compra de un Canguro porta objetos / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de un Canguro porta objetos / Cuellar G Gustavo Adolfo' AND date = '2024-12-27'
);

-- 837. Equipos, Perifericos y Accesorios - Compra Espejos Retrovisores + Bases + Ajuste Altura de Motocicleta Boxer / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Espejos Retrovisores + Bases + Ajuste Altura de Motocicleta Boxer / Cuellar G Gustavo Adolfo', 60.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-12-27', 'Compra Espejos Retrovisores + Bases + Ajuste Altura de Motocicleta Boxer / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra Espejos Retrovisores + Bases + Ajuste Altura de Motocicleta Boxer / Cuellar G Gustavo Adolfo' AND date = '2024-12-27'
);

-- 838. Equipos, Perifericos y Accesorios - Compra Foco delantero para Motocicleta Boxer / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Foco delantero para Motocicleta Boxer / Cuellar G Gustavo Adolfo', 18.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-12-27', 'Compra Foco delantero para Motocicleta Boxer / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra Foco delantero para Motocicleta Boxer / Cuellar G Gustavo Adolfo' AND date = '2024-12-27'
);

-- 839. Equipos, Perifericos y Accesorios - Compra Foco delantero + Cable Velocimetro + Mano de Obra Motocicleta Boxer / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Foco delantero + Cable Velocimetro + Mano de Obra Motocicleta Boxer / Cuellar G Gustavo Adolfo', 40.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-12-27', 'Compra Foco delantero + Cable Velocimetro + Mano de Obra Motocicleta Boxer / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra Foco delantero + Cable Velocimetro + Mano de Obra Motocicleta Boxer / Cuellar G Gustavo Adolfo' AND date = '2024-12-27'
);

-- 840. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-12-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-28'
);

-- 841. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2024-12-28', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2024-12-28'
);

-- 842. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.2, 'expense', 'Viaticos', '2024-12-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-30'
);

-- 843. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 170.0, 'expense', 'Depositos Bancarios', '2024-12-30', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2024-12-30'
);

-- 844. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-12-31', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-12-31'
);

-- 845. Viaticos - Compra de Helados 05 Lts 03 Sabores + Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Helados 05 Lts 03 Sabores + Pan', 31.8, 'expense', 'Viaticos', '2025-01-02', 'Compra de Helados 05 Lts 03 Sabores + Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Helados 05 Lts 03 Sabores + Pan' AND date = '2025-01-02'
);

-- 846. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 220.0, 'expense', 'Depositos Bancarios', '2025-01-02', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-01-02'
);

-- 847. Equipos, Perifericos y Accesorios - Compra Filtro de Aceite Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Filtro de Aceite Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo', 8.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-02', 'Compra Filtro de Aceite Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra Filtro de Aceite Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo' AND date = '2025-01-02'
);

-- 848. Equipos, Perifericos y Accesorios - Compra Kit de Pistas Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Kit de Pistas Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo', 13.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-02', 'Compra Kit de Pistas Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra Kit de Pistas Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo' AND date = '2025-01-02'
);

-- 849. Equipos, Perifericos y Accesorios - Compra Canastilla de Billas Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Canastilla de Billas Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo', 8.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-02', 'Compra Canastilla de Billas Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra Canastilla de Billas Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo' AND date = '2025-01-02'
);

-- 850. Equipos, Perifericos y Accesorios - Compra Cable de Velocimetro Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Cable de Velocimetro Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo', 15.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-02', 'Compra Cable de Velocimetro Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra Cable de Velocimetro Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo' AND date = '2025-01-02'
);

-- 851. Equipos, Perifericos y Accesorios - Compra Mango derecho Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra Mango derecho Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo', 23.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-02', 'Compra Mango derecho Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra Mango derecho Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo' AND date = '2025-01-02'
);

-- 852. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 74.80000000000001, 'expense', 'Viaticos', '2025-01-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-01-04'
);

-- 853. Combustibles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 10.0, 'expense', 'Combustibles', '2025-01-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-01-04'
);

-- 854. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.7, 'expense', 'Ajuste por Diferencia', '2025-01-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2025-01-04'
);

-- 855. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.0, 'expense', 'Viaticos', '2025-01-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-01-06'
);

-- 856. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 100.0, 'expense', 'Depositos Bancarios', '2025-01-06', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-01-06'
);

-- 857. Combustibles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-01-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-01-06'
);

-- 858. Prestamos a Terceros - Propaganda y Publicidad / Mano de Obra Colocacion Letrero de Oratoria
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Propaganda y Publicidad / Mano de Obra Colocacion Letrero de Oratoria', 10.0, 'expense', 'Prestamos a Terceros', '2025-01-06', 'Propaganda y Publicidad / Mano de Obra Colocacion Letrero de Oratoria'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Propaganda y Publicidad / Mano de Obra Colocacion Letrero de Oratoria' AND date = '2025-01-06'
);

-- 859. Prestamos a Terceros - Propaganda y Publicidad / Compra 01 Caja de Grapas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Propaganda y Publicidad / Compra 01 Caja de Grapas', 5.0, 'expense', 'Prestamos a Terceros', '2025-01-06', 'Propaganda y Publicidad / Compra 01 Caja de Grapas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Propaganda y Publicidad / Compra 01 Caja de Grapas' AND date = '2025-01-06'
);

-- 860. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-01-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-01-07'
);

-- 861. Pasajes - Desde Caceres Aramayo hacia Terminal Terrestre
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Desde Caceres Aramayo hacia Terminal Terrestre', 4.0, 'expense', 'Pasajes', '2025-01-08', 'Desde Caceres Aramayo hacia Terminal Terrestre'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Desde Caceres Aramayo hacia Terminal Terrestre' AND date = '2025-01-08'
);

-- 862. Transportes Interprovinciales - Psajes de Chimbote a Lima
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Psajes de Chimbote a Lima', 60.0, 'expense', 'Transportes Interprovinciales', '2025-01-08', 'Psajes de Chimbote a Lima'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Psajes de Chimbote a Lima' AND date = '2025-01-08'
);

-- 863. Prestamos a Terceros - Viaticos Pan + 01 Galleta de Soda / Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Viaticos Pan + 01 Galleta de Soda / Cuellar V Jorge Eduardo', 2.0, 'expense', 'Prestamos a Terceros', '2025-01-08', 'Viaticos Pan + 01 Galleta de Soda / Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Viaticos Pan + 01 Galleta de Soda / Cuellar V Jorge Eduardo' AND date = '2025-01-08'
);

-- 864. Equipos, Perifericos y Accesorios - Compra de 01 Cable USB Printer Epson L120
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Cable USB Printer Epson L120', 7.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-08', 'Compra de 01 Cable USB Printer Epson L120'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Cable USB Printer Epson L120' AND date = '2025-01-08'
);

-- 865. Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo', 34.9, 'expense', 'Llamadas Telefonicas', '2025-01-08', 'Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo' AND date = '2025-01-08'
);

-- 866. Llamadas Telefonicas - Recarga de Telefono
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Telefono', 5.0, 'expense', 'Llamadas Telefonicas', '2025-01-08', 'Recarga de Telefono'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Telefono' AND date = '2025-01-08'
);

-- 867. Pasajes - Dpto La Victoria hacia CAL Sede Miraflores y despues hacia Av Wilson Cdra 14
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Dpto La Victoria hacia CAL Sede Miraflores y despues hacia Av Wilson Cdra 14', 4.8, 'expense', 'Pasajes', '2025-01-09', 'Dpto La Victoria hacia CAL Sede Miraflores y despues hacia Av Wilson Cdra 14'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Dpto La Victoria hacia CAL Sede Miraflores y despues hacia Av Wilson Cdra 14' AND date = '2025-01-09'
);

-- 868. Viaticos - 01 Bebida Cifrut 1,50 Lt + Mortadela 250 gr + Queso Laminado Edam 440 gr + Pan 06 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Bebida Cifrut 1,50 Lt + Mortadela 250 gr + Queso Laminado Edam 440 gr + Pan 06 Unds', 37.6, 'expense', 'Viaticos', '2025-01-09', '01 Bebida Cifrut 1,50 Lt + Mortadela 250 gr + Queso Laminado Edam 440 gr + Pan 06 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Bebida Cifrut 1,50 Lt + Mortadela 250 gr + Queso Laminado Edam 440 gr + Pan 06 Unds' AND date = '2025-01-09'
);

-- 869. Prestamos a Terceros - Viaticos  01 Galleta de Soda + 01 Bebida / Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Viaticos  01 Galleta de Soda + 01 Bebida / Cuellar V Jorge Eduardo', 2.7, 'expense', 'Prestamos a Terceros', '2025-01-09', 'Viaticos  01 Galleta de Soda + 01 Bebida / Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Viaticos  01 Galleta de Soda + 01 Bebida / Cuellar V Jorge Eduardo' AND date = '2025-01-09'
);

-- 870. Prestamos a Terceros - Viaticos  01 Arroz Chaufa / Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Viaticos  01 Arroz Chaufa / Cuellar V Jorge Eduardo', 13.0, 'expense', 'Prestamos a Terceros', '2025-01-09', 'Viaticos  01 Arroz Chaufa / Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Viaticos  01 Arroz Chaufa / Cuellar V Jorge Eduardo' AND date = '2025-01-09'
);

-- 871. Depositos Bancarios - Prestamos de Terceros Yape / Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Prestamos de Terceros Yape / Cuellar V Jorge Eduardo', 400.0, 'expense', 'Depositos Bancarios', '2025-01-09', 'Prestamos de Terceros Yape / Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Prestamos de Terceros Yape / Cuellar V Jorge Eduardo' AND date = '2025-01-09'
);

-- 872. Trámites - Pago de 04 Cuotas Set -Oct - Nov - Dic 2024 Colegio Abogados de Lima / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de 04 Cuotas Set -Oct - Nov - Dic 2024 Colegio Abogados de Lima / Cuellar G Gustavo Adolfo', 68.0, 'expense', 'Trámites', '2025-01-09', 'Pago de 04 Cuotas Set -Oct - Nov - Dic 2024 Colegio Abogados de Lima / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Pago de 04 Cuotas Set -Oct - Nov - Dic 2024 Colegio Abogados de Lima / Cuellar G Gustavo Adolfo' AND date = '2025-01-09'
);

-- 873. Trámites - Pago de 12 Cuotas Ene a Dic 2025 Colegio Abogados de Lima / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de 12 Cuotas Ene a Dic 2025 Colegio Abogados de Lima / Cuellar G Gustavo Adolfo', 187.8, 'expense', 'Trámites', '2025-01-09', 'Pago de 12 Cuotas Ene a Dic 2025 Colegio Abogados de Lima / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Pago de 12 Cuotas Ene a Dic 2025 Colegio Abogados de Lima / Cuellar G Gustavo Adolfo' AND date = '2025-01-09'
);

-- 874. Trámites - Constancia de Habilitacion CAL / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Constancia de Habilitacion CAL / Cuellar G Gustavo Adolfo', 38.0, 'expense', 'Trámites', '2025-01-09', 'Constancia de Habilitacion CAL / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Constancia de Habilitacion CAL / Cuellar G Gustavo Adolfo' AND date = '2025-01-09'
);

-- 875. Equipos, Perifericos y Accesorios - Reparacion de Brazo de Auriculares Sony M5
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Reparacion de Brazo de Auriculares Sony M5', 30.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-09', 'Reparacion de Brazo de Auriculares Sony M5'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Reparacion de Brazo de Auriculares Sony M5' AND date = '2025-01-09'
);

-- 876. Transportes Interprovinciales - Psajes de Lima a Chimbote
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Psajes de Lima a Chimbote', 40.0, 'expense', 'Transportes Interprovinciales', '2025-01-10', 'Psajes de Lima a Chimbote'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Psajes de Lima a Chimbote' AND date = '2025-01-10'
);

-- 877. Prestamos a Terceros - Viaticos  Pan 04 Unds / Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Viaticos  Pan 04 Unds / Cuellar V Jorge Eduardo', 1.0, 'expense', 'Prestamos a Terceros', '2025-01-10', 'Viaticos  Pan 04 Unds / Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Viaticos  Pan 04 Unds / Cuellar V Jorge Eduardo' AND date = '2025-01-10'
);

-- 878. Esparcimiento - Compra 01 Frasco 500 gr Creatine / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Frasco 500 gr Creatine / Cuellar G Gustavo Adolfo', 110.0, 'expense', 'Esparcimiento', '2025-01-10', 'Compra 01 Frasco 500 gr Creatine / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 01 Frasco 500 gr Creatine / Cuellar G Gustavo Adolfo' AND date = '2025-01-10'
);

-- 879. Equipos, Perifericos y Accesorios - Compra de 01 Kit de Pistas para Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Kit de Pistas para Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo', 35.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-10', 'Compra de 01 Kit de Pistas para Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Kit de Pistas para Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo' AND date = '2025-01-10'
);

-- 880. Viaticos - Pan 02 Unds + 01 Cancha + Manzanas Verdes 01 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 02 Unds + 01 Cancha + Manzanas Verdes 01 Kg', 5.0, 'expense', 'Viaticos', '2025-01-11', 'Pan 02 Unds + 01 Cancha + Manzanas Verdes 01 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 02 Unds + 01 Cancha + Manzanas Verdes 01 Kg' AND date = '2025-01-11'
);

-- 881. Mascotas - Compra 01 Saco Alimentos MiMascot 09 Kg para Gatos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra 01 Saco Alimentos MiMascot 09 Kg para Gatos', 58.0, 'expense', 'Mascotas', '2025-01-11', 'Compra 01 Saco Alimentos MiMascot 09 Kg para Gatos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra 01 Saco Alimentos MiMascot 09 Kg para Gatos' AND date = '2025-01-11'
);

-- 882. Mascotas - Compra 01 Spray desinfectante + 01 Pastilla anti-bichos para Gatos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra 01 Spray desinfectante + 01 Pastilla anti-bichos para Gatos', 25.0, 'expense', 'Mascotas', '2025-01-11', 'Compra 01 Spray desinfectante + 01 Pastilla anti-bichos para Gatos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra 01 Spray desinfectante + 01 Pastilla anti-bichos para Gatos' AND date = '2025-01-11'
);

-- 883. Materiales de Limpieza - 01 Spray para eliminar Cucarachas y Hormigas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Spray para eliminar Cucarachas y Hormigas', 18.0, 'expense', 'Materiales de Limpieza', '2025-01-11', '01 Spray para eliminar Cucarachas y Hormigas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Spray para eliminar Cucarachas y Hormigas' AND date = '2025-01-11'
);

-- 884. Viaticos - Compra de 01 Cancha + Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Cancha + Pan 04 Unds', 3.0, 'expense', 'Viaticos', '2025-01-12', 'Compra de 01 Cancha + Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Cancha + Pan 04 Unds' AND date = '2025-01-12'
);

-- 885. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 80.0, 'expense', 'Depositos Bancarios', '2025-01-12', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-01-12'
);

-- 886. Devolucion de Prestamos - Prestamo Yape
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Yape', 402.35, 'expense', 'Devolucion de Prestamos', '2025-01-12', 'Prestamo Yape'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Prestamo Yape' AND date = '2025-01-12'
);

-- 887. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-01-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-01-13'
);

-- 888. Viaticos - Compra Pollo Entero 03 Unds + Pan 02 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pollo Entero 03 Unds + Pan 02 Unds', 66.5, 'expense', 'Viaticos', '2025-01-14', 'Compra Pollo Entero 03 Unds + Pan 02 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pollo Entero 03 Unds + Pan 02 Unds' AND date = '2025-01-14'
);

-- 889. Viaticos - Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-01-15', 'Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 04 Unds' AND date = '2025-01-15'
);

-- 890. Viaticos - Huevos 60 Unds + 01 Lechucga + Ceboola de Cabeza 1,25 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Huevos 60 Unds + 01 Lechucga + Ceboola de Cabeza 1,25 Kg', 30.0, 'expense', 'Viaticos', '2025-01-15', 'Huevos 60 Unds + 01 Lechucga + Ceboola de Cabeza 1,25 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Huevos 60 Unds + 01 Lechucga + Ceboola de Cabeza 1,25 Kg' AND date = '2025-01-15'
);

-- 891. Viaticos - 01 Arroz Chaufa + 01 Bebida
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Arroz Chaufa + 01 Bebida', 17.0, 'expense', 'Viaticos', '2025-01-15', '01 Arroz Chaufa + 01 Bebida'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Arroz Chaufa + 01 Bebida' AND date = '2025-01-15'
);

-- 892. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 100.0, 'expense', 'Depositos Bancarios', '2025-01-15', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-01-15'
);

-- 893. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-01-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-01-16'
);

-- 894. Equipos, Perifericos y Accesorios - Compra de Combustible para Mantenimiento Preventivo Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Combustible para Mantenimiento Preventivo Moto Boxer 150', 5.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-16', 'Compra de Combustible para Mantenimiento Preventivo Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de Combustible para Mantenimiento Preventivo Moto Boxer 150' AND date = '2025-01-16'
);

-- 895. Equipos, Perifericos y Accesorios - Compra de Accesorios y Partes para Motocicleta Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Accesorios y Partes para Motocicleta Boxer 150', 42.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-16', 'Compra de Accesorios y Partes para Motocicleta Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de Accesorios y Partes para Motocicleta Boxer 150' AND date = '2025-01-16'
);

-- 896. Equipos, Perifericos y Accesorios - Mantenimiento Preventivo + Cambio de Aceite + Repracion de Viga Principad de Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Mantenimiento Preventivo + Cambio de Aceite + Repracion de Viga Principad de Moto Boxer 150', 155.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-16', 'Mantenimiento Preventivo + Cambio de Aceite + Repracion de Viga Principad de Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Mantenimiento Preventivo + Cambio de Aceite + Repracion de Viga Principad de Moto Boxer 150' AND date = '2025-01-16'
);

-- 897. Combustibles - Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles - Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo', 40.0, 'expense', 'Combustibles', '2025-01-16', 'Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles - Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo' AND date = '2025-01-16'
);

-- 898. Equipos, Perifericos y Accesorios - Compra 01 Par Auriculares Inalambricos +  01 Cable USB
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Par Auriculares Inalambricos +  01 Cable USB', 45.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-16', 'Compra 01 Par Auriculares Inalambricos +  01 Cable USB'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Par Auriculares Inalambricos +  01 Cable USB' AND date = '2025-01-16'
);

-- 899. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 6.0, 'expense', 'Pasajes', '2025-01-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-01-17'
);

-- 900. Viaticos - Compra de 01 Queque + 01 Bebida
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque + 01 Bebida', 15.0, 'expense', 'Viaticos', '2025-01-17', 'Compra de 01 Queque + 01 Bebida'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Queque + 01 Bebida' AND date = '2025-01-17'
);

-- 901. Equipos, Perifericos y Accesorios - Cambio de Pantalla de Smartphone Redmi A3
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Cambio de Pantalla de Smartphone Redmi A3', 90.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-17', 'Cambio de Pantalla de Smartphone Redmi A3'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Cambio de Pantalla de Smartphone Redmi A3' AND date = '2025-01-17'
);

-- 902. Equipos, Perifericos y Accesorios - Compra de Portaceluar para Motocicleta Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Portaceluar para Motocicleta Boxer 150', 12.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-17', 'Compra de Portaceluar para Motocicleta Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de Portaceluar para Motocicleta Boxer 150' AND date = '2025-01-17'
);

-- 903. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 190.82, 'expense', 'Viaticos', '2025-01-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-01-18'
);

-- 904. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 359.23, 'expense', 'Materiales de Limpieza', '2025-01-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2025-01-18'
);

-- 905. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 6.0, 'expense', 'Pasajes', '2025-01-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-01-19'
);

-- 906. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-01-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-01-19'
);

-- 907. Viaticos - Compra de 01 Queque + 16 Limones + 01 Lechuga
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque + 16 Limones + 01 Lechuga', 13.5, 'expense', 'Viaticos', '2025-01-20', 'Compra de 01 Queque + 16 Limones + 01 Lechuga'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Queque + 16 Limones + 01 Lechuga' AND date = '2025-01-20'
);

-- 908. Viaticos - Compra de 01 Cancha
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Cancha', 2.0, 'expense', 'Viaticos', '2025-01-20', 'Compra de 01 Cancha'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Cancha' AND date = '2025-01-20'
);

-- 909. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 160.0, 'expense', 'Depositos Bancarios', '2025-01-20', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-01-20'
);

-- 910. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Dic 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Dic 2025', 91.9, 'expense', 'Pago de Servicios Publicos', '2025-01-21', 'Pago Consumo de Energia Electrica Dic 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Dic 2025' AND date = '2025-01-21'
);

-- 911. Pago de Servicios Publicos - Pago Consumo de Agua Potable Dic 2024 - Ene 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Dic 2024 - Ene 2025', 3.5, 'expense', 'Pago de Servicios Publicos', '2025-01-21', 'Pago Consumo de Agua Potable Dic 2024 - Ene 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Dic 2024 - Ene 2025' AND date = '2025-01-21'
);

-- 912. Depositos Bancarios - Deposito 02 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito 02 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2025', 326.0, 'expense', 'Depositos Bancarios', '2025-01-21', 'Deposito 02 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito 02 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2025' AND date = '2025-01-21'
);

-- 913. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 24.0, 'expense', 'Depositos Bancarios', '2025-01-21', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-01-21'
);

-- 914. Viaticos - Compra de Huevos 30 Unds + Vienesas 01 Kg + Cebolla de Rabo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Huevos 30 Unds + Vienesas 01 Kg + Cebolla de Rabo', 47.5, 'expense', 'Viaticos', '2025-01-22', 'Compra de Huevos 30 Unds + Vienesas 01 Kg + Cebolla de Rabo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Huevos 30 Unds + Vienesas 01 Kg + Cebolla de Rabo' AND date = '2025-01-22'
);

-- 915. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-01-22', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-01-22'
);

-- 916. Materiales de Limpieza - Compra de 02 Desodorantes Rexona 150 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 02 Desodorantes Rexona 150 ml', 28.4, 'expense', 'Materiales de Limpieza', '2025-01-22', 'Compra de 02 Desodorantes Rexona 150 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 02 Desodorantes Rexona 150 ml' AND date = '2025-01-22'
);

-- 917. Internet - Pagp de Cuota Mensual Win
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Cuota Mensual Win', 69.0, 'expense', 'Internet', '2025-01-22', 'Pagp de Cuota Mensual Win'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pagp de Cuota Mensual Win' AND date = '2025-01-22'
);

-- 918. Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo', 10.0, 'expense', 'Internet', '2025-01-22', 'Pago de Youtube Premium Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo' AND date = '2025-01-22'
);

-- 919. Materiales de Limpieza - Compra 01 Par Guantes + 02 Betunes para Zapatos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra 01 Par Guantes + 02 Betunes para Zapatos', 6.8, 'expense', 'Materiales de Limpieza', '2025-01-23', 'Compra 01 Par Guantes + 02 Betunes para Zapatos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra 01 Par Guantes + 02 Betunes para Zapatos' AND date = '2025-01-23'
);

-- 920. Materiales de Limpieza - Compra 01 Acido Muriatico 01 Gl
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra 01 Acido Muriatico 01 Gl', 16.0, 'expense', 'Materiales de Limpieza', '2025-01-23', 'Compra 01 Acido Muriatico 01 Gl'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra 01 Acido Muriatico 01 Gl' AND date = '2025-01-23'
);

-- 921. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.3, 'expense', 'Ajuste por Diferencia', '2025-01-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2025-01-23'
);

-- 922. Viaticos - Compra Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-01-24', 'Compra Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 05 Unds' AND date = '2025-01-24'
);

-- 923. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 194.7, 'expense', 'Viaticos', '2025-01-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-01-24'
);

-- 924. Viaticos - Compra Pollo Entero 03 Unds 10.70 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pollo Entero 03 Unds 10.70 Kg', 64.2, 'expense', 'Viaticos', '2025-01-24', 'Compra Pollo Entero 03 Unds 10.70 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pollo Entero 03 Unds 10.70 Kg' AND date = '2025-01-24'
);

-- 925. Viaticos - Compra de Pan 10 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 10 Unds', 2.0, 'expense', 'Viaticos', '2025-01-26', 'Compra de Pan 10 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 10 Unds' AND date = '2025-01-26'
);

-- 926. Materiales de Limpieza - Compra de 01 Jabon Liquido + 01 Aspersor
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 01 Jabon Liquido + 01 Aspersor', 5.0, 'expense', 'Materiales de Limpieza', '2025-01-26', 'Compra de 01 Jabon Liquido + 01 Aspersor'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 01 Jabon Liquido + 01 Aspersor' AND date = '2025-01-26'
);

-- 927. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 160.0, 'expense', 'Depositos Bancarios', '2025-01-27', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-01-27'
);

-- 928. Propaganda y Publicidad - Letrero Exterior de 3.20 mts X 7.20 mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de 3.20 mts X 7.20 mts', 100.0, 'expense', 'Propaganda y Publicidad', '2025-01-27', 'Letrero Exterior de 3.20 mts X 7.20 mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero Exterior de 3.20 mts X 7.20 mts' AND date = '2025-01-27'
);

-- 929. Articulos Personales - Compra de 01 Jarra Vidrio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Jarra Vidrio', 9.5, 'expense', 'Articulos Personales', '2025-01-27', 'Compra de 01 Jarra Vidrio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Jarra Vidrio' AND date = '2025-01-27'
);

-- 930. Articulos Personales - Compra de 01 Bol Metalico
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Bol Metalico', 9.5, 'expense', 'Articulos Personales', '2025-01-27', 'Compra de 01 Bol Metalico'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Bol Metalico' AND date = '2025-01-27'
);

-- 931. Articulos Personales - Compra de 01 Tabla de Picar
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Tabla de Picar', 5.8, 'expense', 'Articulos Personales', '2025-01-27', 'Compra de 01 Tabla de Picar'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Tabla de Picar' AND date = '2025-01-27'
);

-- 932. Propaganda y Publicidad - Letrero Exterior de 3.20 mts X 7.20 mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de 3.20 mts X 7.20 mts', 125.0, 'expense', 'Propaganda y Publicidad', '2025-01-28', 'Letrero Exterior de 3.20 mts X 7.20 mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero Exterior de 3.20 mts X 7.20 mts' AND date = '2025-01-28'
);

-- 933. Propaganda y Publicidad - Compra de 01 Pistola para Grapas + 01 Caja Grapas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 01 Pistola para Grapas + 01 Caja Grapas', 31.0, 'expense', 'Propaganda y Publicidad', '2025-01-28', 'Compra de 01 Pistola para Grapas + 01 Caja Grapas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Compra de 01 Pistola para Grapas + 01 Caja Grapas' AND date = '2025-01-28'
);

-- 934. Propaganda y Publicidad - Colocacion de 10 Ojales Metalicos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Colocacion de 10 Ojales Metalicos', 10.0, 'expense', 'Propaganda y Publicidad', '2025-01-28', 'Colocacion de 10 Ojales Metalicos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Colocacion de 10 Ojales Metalicos' AND date = '2025-01-28'
);

-- 935. Viaticos - Compra 01 Lechugs + 01 Vainilla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Lechugs + 01 Vainilla', 4.8, 'expense', 'Viaticos', '2025-01-29', 'Compra 01 Lechugs + 01 Vainilla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Lechugs + 01 Vainilla' AND date = '2025-01-29'
);

-- 936. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 130.0, 'expense', 'Depositos Bancarios', '2025-01-29', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-01-29'
);

-- 937. Articulos Personales - Compra 01 Fuente con Tapa + 01 Dispensador Aceite + 01 Embudo Pequeño
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra 01 Fuente con Tapa + 01 Dispensador Aceite + 01 Embudo Pequeño', 50.0, 'expense', 'Articulos Personales', '2025-01-29', 'Compra 01 Fuente con Tapa + 01 Dispensador Aceite + 01 Embudo Pequeño'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra 01 Fuente con Tapa + 01 Dispensador Aceite + 01 Embudo Pequeño' AND date = '2025-01-29'
);

-- 938. Articulos Personales - Compra de 02 Pinzas para Cejas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 02 Pinzas para Cejas', 6.0, 'expense', 'Articulos Personales', '2025-01-29', 'Compra de 02 Pinzas para Cejas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 02 Pinzas para Cejas' AND date = '2025-01-29'
);

-- 939. Articulos Personales - Compra de 01 Set para Condimentos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Set para Condimentos', 28.0, 'expense', 'Articulos Personales', '2025-01-29', 'Compra de 01 Set para Condimentos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Set para Condimentos' AND date = '2025-01-29'
);

-- 940. Equipos, Perifericos y Accesorios - Compra 01 Portaplaca para Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Portaplaca para Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo', 25.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-01-29', 'Compra 01 Portaplaca para Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Portaplaca para Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo' AND date = '2025-01-29'
);

-- 941. Propaganda y Publicidad - Compra de 02 Kg Alambre 16
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 02 Kg Alambre 16', 12.0, 'expense', 'Propaganda y Publicidad', '2025-01-30', 'Compra de 02 Kg Alambre 16'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Compra de 02 Kg Alambre 16' AND date = '2025-01-30'
);

-- 942. Propaganda y Publicidad - Pago Mano de Obra Instalacion Panel Exterior de Oratoria / Estetica Personal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago Mano de Obra Instalacion Panel Exterior de Oratoria / Estetica Personal', 30.0, 'expense', 'Propaganda y Publicidad', '2025-01-30', 'Pago Mano de Obra Instalacion Panel Exterior de Oratoria / Estetica Personal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Pago Mano de Obra Instalacion Panel Exterior de Oratoria / Estetica Personal' AND date = '2025-01-30'
);

-- 943. Viaticos - Compra Carne de Res 500 gr + 01 Gelatina Washu + 01 Cancha
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Carne de Res 500 gr + 01 Gelatina Washu + 01 Cancha', 19.0, 'expense', 'Viaticos', '2025-01-31', 'Compra Carne de Res 500 gr + 01 Gelatina Washu + 01 Cancha'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Carne de Res 500 gr + 01 Gelatina Washu + 01 Cancha' AND date = '2025-01-31'
);

-- 944. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 70.0, 'expense', 'Depositos Bancarios', '2025-01-31', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-01-31'
);

-- 945. Viaticos - Compra Pan 10 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 10 Unds', 2.0, 'expense', 'Viaticos', '2025-02-01', 'Compra Pan 10 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 10 Unds' AND date = '2025-02-01'
);

-- 946. Viaticos - Compra de 03 Pollos Enteros / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Pollos Enteros / Cuellar G Gustavo Adolfo', 43.5, 'expense', 'Viaticos', '2025-02-01', 'Compra de 03 Pollos Enteros / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 03 Pollos Enteros / Cuellar G Gustavo Adolfo' AND date = '2025-02-01'
);

-- 947. Viaticos - Compra de Huevos 60 Unidades / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Huevos 60 Unidades / Cuellar G Gustavo Adolfo', 26.0, 'expense', 'Viaticos', '2025-02-01', 'Compra de Huevos 60 Unidades / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Huevos 60 Unidades / Cuellar G Gustavo Adolfo' AND date = '2025-02-01'
);

-- 948. Combustibles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-02-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-02-01'
);

-- 949. Materiales de Limpieza - Compra de 01 Clorox para Ropa + 01 Suavizente
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 01 Clorox para Ropa + 01 Suavizente', 12.6, 'expense', 'Materiales de Limpieza', '2025-02-02', 'Compra de 01 Clorox para Ropa + 01 Suavizente'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 01 Clorox para Ropa + 01 Suavizente' AND date = '2025-02-02'
);

-- 950. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.7, 'expense', 'Viaticos', '2025-02-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-02-03'
);

-- 951. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 80.0, 'expense', 'Depositos Bancarios', '2025-02-03', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-02-03'
);

-- 952. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-02-04', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-02-04'
);

-- 953. Depositos Bancarios - Alquileres por Locales 2do Nivel CEO Santa Ana
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Alquileres por Locales 2do Nivel CEO Santa Ana', 300.0, 'expense', 'Depositos Bancarios', '2025-02-04', 'Alquileres por Locales 2do Nivel CEO Santa Ana'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Alquileres por Locales 2do Nivel CEO Santa Ana' AND date = '2025-02-04'
);

-- 954. Viaticos - Compra 02 Lechugas + Limones 50 Unds + Platanos 15 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 02 Lechugas + Limones 50 Unds + Platanos 15 Unds', 16.0, 'expense', 'Viaticos', '2025-02-05', 'Compra 02 Lechugas + Limones 50 Unds + Platanos 15 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 02 Lechugas + Limones 50 Unds + Platanos 15 Unds' AND date = '2025-02-05'
);

-- 955. Propaganda y Publicidad - Pago Mano de Obra Instalacion Panel Exterior de Oratoria / Estetica Personal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago Mano de Obra Instalacion Panel Exterior de Oratoria / Estetica Personal', 30.0, 'expense', 'Propaganda y Publicidad', '2025-02-05', 'Pago Mano de Obra Instalacion Panel Exterior de Oratoria / Estetica Personal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Pago Mano de Obra Instalacion Panel Exterior de Oratoria / Estetica Personal' AND date = '2025-02-05'
);

-- 956. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-02-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-02-06'
);

-- 957. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 100.0, 'expense', 'Depositos Bancarios', '2025-02-06', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-02-06'
);

-- 958. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-02-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-02-07'
);

-- 959. Habilitacion de Infraestructura - Pago a Cuenta de 02 Espejos de 2,44 m x 1.80 m
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago a Cuenta de 02 Espejos de 2,44 m x 1.80 m', 60.0, 'expense', 'Habilitacion de Infraestructura', '2025-02-07', 'Pago a Cuenta de 02 Espejos de 2,44 m x 1.80 m'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago a Cuenta de 02 Espejos de 2,44 m x 1.80 m' AND date = '2025-02-07'
);

-- 960. Viaticos - Compra de 03 Pollos Enteros
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Pollos Enteros', 37.5, 'expense', 'Viaticos', '2025-02-08', 'Compra de 03 Pollos Enteros'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 03 Pollos Enteros' AND date = '2025-02-08'
);

-- 961. Viaticos - Compra de Viveres en Mercado La Perla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Viveres en Mercado La Perla', 82.0, 'expense', 'Viaticos', '2025-02-08', 'Compra de Viveres en Mercado La Perla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Viveres en Mercado La Perla' AND date = '2025-02-08'
);

-- 962. Equipos, Perifericos y Accesorios - Compra 01 Foco Delantero Moto Boxer 150 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Foco Delantero Moto Boxer 150 / Cuellar G Gustavo Adolfo', 20.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-08', 'Compra 01 Foco Delantero Moto Boxer 150 / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Foco Delantero Moto Boxer 150 / Cuellar G Gustavo Adolfo' AND date = '2025-02-08'
);

-- 963. Viaticos - Compra de Huevos 60 Unidades
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Huevos 60 Unidades', 26.0, 'expense', 'Viaticos', '2025-02-08', 'Compra de Huevos 60 Unidades'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Huevos 60 Unidades' AND date = '2025-02-08'
);

-- 964. Habilitacion de Infraestructura - Compra de 5,00 Kg de Cemento para Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 5,00 Kg de Cemento para Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-02-08', 'Compra de 5,00 Kg de Cemento para Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 5,00 Kg de Cemento para Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel' AND date = '2025-02-08'
);

-- 965. Habilitacion de Infraestructura - Compra 08 Cajas Rectangulares para Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 08 Cajas Rectangulares para Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel', 8.0, 'expense', 'Habilitacion de Infraestructura', '2025-02-08', 'Compra 08 Cajas Rectangulares para Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 08 Cajas Rectangulares para Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel' AND date = '2025-02-08'
);

-- 966. Viaticos - Compra 01 Agua Gasificada 1,50 Lts San Mateo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Agua Gasificada 1,50 Lts San Mateo', 2.2, 'expense', 'Viaticos', '2025-02-08', 'Compra 01 Agua Gasificada 1,50 Lts San Mateo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Agua Gasificada 1,50 Lts San Mateo' AND date = '2025-02-08'
);

-- 967. Depositos Bancarios - Transferencia Yape a Cuellar G Gustavo Adolfo, para Cambio y Dar Vuelto
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Transferencia Yape a Cuellar G Gustavo Adolfo, para Cambio y Dar Vuelto', 100.0, 'expense', 'Depositos Bancarios', '2025-02-08', 'Transferencia Yape a Cuellar G Gustavo Adolfo, para Cambio y Dar Vuelto'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Transferencia Yape a Cuellar G Gustavo Adolfo, para Cambio y Dar Vuelto' AND date = '2025-02-08'
);

-- 968. Habilitacion de Infraestructura - Compra 08 Tapas Ciegas + 01 Interuptor Simple para Colocacion de 08 Puntos Electricos 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 08 Tapas Ciegas + 01 Interuptor Simple para Colocacion de 08 Puntos Electricos 3er Nivel', 17.0, 'expense', 'Habilitacion de Infraestructura', '2025-02-08', 'Compra 08 Tapas Ciegas + 01 Interuptor Simple para Colocacion de 08 Puntos Electricos 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 08 Tapas Ciegas + 01 Interuptor Simple para Colocacion de 08 Puntos Electricos 3er Nivel' AND date = '2025-02-08'
);

-- 969. Habilitacion de Infraestructura - Compra 16 Tornillos para Tapas Ciegas para Colocacion de 08 Puntos Electricos 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 16 Tornillos para Tapas Ciegas para Colocacion de 08 Puntos Electricos 3er Nivel', 2.4, 'expense', 'Habilitacion de Infraestructura', '2025-02-08', 'Compra 16 Tornillos para Tapas Ciegas para Colocacion de 08 Puntos Electricos 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 16 Tornillos para Tapas Ciegas para Colocacion de 08 Puntos Electricos 3er Nivel' AND date = '2025-02-08'
);

-- 970. Habilitacion de Infraestructura - Pago de Mano de Obra por Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel', 150.0, 'expense', 'Habilitacion de Infraestructura', '2025-02-08', 'Pago de Mano de Obra por Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel' AND date = '2025-02-08'
);

-- 971. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-02-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-02-09'
);

-- 972. Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo', 35.0, 'expense', 'Llamadas Telefonicas', '2025-02-09', 'Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo' AND date = '2025-02-09'
);

-- 973. Habilitacion de Infraestructura - Pago de Mano de Obra por Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-02-09', 'Pago de Mano de Obra por Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Colocacion de 04 Puntos de Interruptores + 04 Puntos Tomacorrientes 3er Nivel' AND date = '2025-02-09'
);

-- 974. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-02-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-02-10'
);

-- 975. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 140.0, 'expense', 'Depositos Bancarios', '2025-02-10', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-02-10'
);

-- 976. Mascotas - Compra de 02 Pastillas para Desparasitaje
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 02 Pastillas para Desparasitaje', 10.0, 'expense', 'Mascotas', '2025-02-10', 'Compra de 02 Pastillas para Desparasitaje'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de 02 Pastillas para Desparasitaje' AND date = '2025-02-10'
);

-- 977. Equipos, Perifericos y Accesorios - Compra de 01 Portacelular para Moto Boxer 150 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Portacelular para Moto Boxer 150 / Cuellar G Gustavo Adolfo', 19.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-10', 'Compra de 01 Portacelular para Moto Boxer 150 / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Portacelular para Moto Boxer 150 / Cuellar G Gustavo Adolfo' AND date = '2025-02-10'
);

-- 978. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-02-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-02-11'
);

-- 979. Habilitacion de Infraestructura - Pago de Saldo Pendiente de 02 Espejos de 2,44 m x 1.80 m
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Saldo Pendiente de 02 Espejos de 2,44 m x 1.80 m', 540.0, 'expense', 'Habilitacion de Infraestructura', '2025-02-11', 'Pago de Saldo Pendiente de 02 Espejos de 2,44 m x 1.80 m'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Saldo Pendiente de 02 Espejos de 2,44 m x 1.80 m' AND date = '2025-02-11'
);

-- 980. Ajuste por Diferencia - Perdida de Efectivo de Caja Chica / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia - Perdida de Efectivo de Caja Chica / Cuellar G Gustavo Adolfo', 26.0, 'expense', 'Ajuste por Diferencia', '2025-02-11', 'Perdida de Efectivo de Caja Chica / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia - Perdida de Efectivo de Caja Chica / Cuellar G Gustavo Adolfo' AND date = '2025-02-11'
);

-- 981. Viaticos - Compra de 01 Queque
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque', 10.0, 'expense', 'Viaticos', '2025-02-12', 'Compra de 01 Queque'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Queque' AND date = '2025-02-12'
);

-- 982. Viaticos - Compra Papas 05 Kg + 01 Cancha + Aji Escabeche 500 gr + Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Papas 05 Kg + 01 Cancha + Aji Escabeche 500 gr + Pan 04 Unds', 10.0, 'expense', 'Viaticos', '2025-02-13', 'Compra Papas 05 Kg + 01 Cancha + Aji Escabeche 500 gr + Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Papas 05 Kg + 01 Cancha + Aji Escabeche 500 gr + Pan 04 Unds' AND date = '2025-02-13'
);

-- 983. Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / A Cuenta S/. 480.00.= Saldo Pendiente S/. 190.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / A Cuenta S/. 480.00.= Saldo Pendiente S/. 190.00.=', 480.0, 'expense', 'Pago de Remuneraciones', '2025-02-13', 'Profesor Oratoria Jorge Alvarez Bocanegra / A Cuenta S/. 480.00.= Saldo Pendiente S/. 190.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / A Cuenta S/. 480.00.= Saldo Pendiente S/. 190.00.=' AND date = '2025-02-13'
);

-- 984. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 13.0, 'expense', 'Depositos Bancarios', '2025-02-13', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-02-13'
);

-- 985. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2025-02-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-02-14'
);

-- 986. Esparcimiento - Gastos de Representacion / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Gastos de Representacion / Cuellar G Gustavo Adolfo', 15.0, 'expense', 'Esparcimiento', '2025-02-14', 'Gastos de Representacion / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Gastos de Representacion / Cuellar G Gustavo Adolfo' AND date = '2025-02-14'
);

-- 987. Equipos, Perifericos y Accesorios -Compra 01 Portacelular para Moto Boxer 150 / Cuellar G Gsutavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Portacelular para Moto Boxer 150 / Cuellar G Gsutavo Adolfo', 90.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-14', 'Compra 01 Portacelular para Moto Boxer 150 / Cuellar G Gsutavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Portacelular para Moto Boxer 150 / Cuellar G Gsutavo Adolfo' AND date = '2025-02-14'
);

-- 988. Articulos Personales - Compra de 01 Billetera
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Billetera', 14.0, 'expense', 'Articulos Personales', '2025-02-14', 'Compra de 01 Billetera'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Billetera' AND date = '2025-02-14'
);

-- 989. Esparcimiento - Compra 01 Arreglo Floral / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Arreglo Floral / Cuellar G Gustavo Adolfo', 10.0, 'expense', 'Esparcimiento', '2025-02-14', 'Compra 01 Arreglo Floral / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 01 Arreglo Floral / Cuellar G Gustavo Adolfo' AND date = '2025-02-14'
);

-- 990. Viaticos - Retiro en Efectivo / Compra Pan 08 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Retiro en Efectivo / Compra Pan 08 Unds', 2.0, 'expense', 'Viaticos', '2025-02-14', 'Retiro en Efectivo / Compra Pan 08 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Retiro en Efectivo / Compra Pan 08 Unds' AND date = '2025-02-14'
);

-- 991. Viaticos - Retiro en Efectivo / Compra 01 Jugo Naranja 1,50 Lt
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Retiro en Efectivo / Compra 01 Jugo Naranja 1,50 Lt', 3.5, 'expense', 'Viaticos', '2025-02-14', 'Retiro en Efectivo / Compra 01 Jugo Naranja 1,50 Lt'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Retiro en Efectivo / Compra 01 Jugo Naranja 1,50 Lt' AND date = '2025-02-14'
);

-- 992. Equipos, Perifericos y Accesorios - Compra de 01 Oring para Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Oring para Moto Boxer 150', 5.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-14', 'Compra de 01 Oring para Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Oring para Moto Boxer 150' AND date = '2025-02-14'
);

-- 993. Equipos, Perifericos y Accesorios - Compra 01 Sistema Arrastre + 01 Tapacorona de Catalina + 01 Aceite LiquiMoly + 01 Limpiacarburante + Mantenimiento
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Sistema Arrastre + 01 Tapacorona de Catalina + 01 Aceite LiquiMoly + 01 Limpiacarburante + Mantenimiento', 377.99999999999994, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-14', 'Compra 01 Sistema Arrastre + 01 Tapacorona de Catalina + 01 Aceite LiquiMoly + 01 Limpiacarburante + Mantenimiento'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Sistema Arrastre + 01 Tapacorona de Catalina + 01 Aceite LiquiMoly + 01 Limpiacarburante + Mantenimiento' AND date = '2025-02-14'
);

-- 994. Combustibles Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-02-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-02-14'
);

-- 995. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 6.0, 'expense', 'Pasajes', '2025-02-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-02-15'
);

-- 996. Viaticos - Compra Pan 10 Inds + 01 Bebida Coca Cola 500 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 10 Inds + 01 Bebida Coca Cola 500 ml', 5.0, 'expense', 'Viaticos', '2025-02-15', 'Compra Pan 10 Inds + 01 Bebida Coca Cola 500 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 10 Inds + 01 Bebida Coca Cola 500 ml' AND date = '2025-02-15'
);

-- 997. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 92.1, 'expense', 'Viaticos', '2025-02-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-02-17'
);

-- 998. Viaticos - Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-02-18', 'Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds' AND date = '2025-02-18'
);

-- 999. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 200.0, 'expense', 'Depositos Bancarios', '2025-02-18', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-02-18'
);

-- 1000. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-02-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-02-19'
);
