-- SQL Script para agregar transacciones de egresos (Lote 1/6)
-- Generado: 2026-03-31
--
-- IMPORTANTE: Reemplaza 'ad25f1b8-2247-45b4-9b12-e6991fb71899' con tu UUID real
--
-- Transacciones: 1 - 500
-- Total en este lote: 500

-- Transacciones de tipo 'expense' (gastos)
--------------------------------------------------

-- 1. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 18.5, 'expense', 'Pasajes', '2023-08-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-08-30'
);

-- 2. Transportes Interprovinciales -Trasnporte de 03 Cajas + 02 Maletas de Lima a Chimbote
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Trasnporte de 03 Cajas + 02 Maletas de Lima a Chimbote', 165.0, 'expense', 'Transportes Interprovinciales', '2023-08-30', 'Trasnporte de 03 Cajas + 02 Maletas de Lima a Chimbote'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Trasnporte de 03 Cajas + 02 Maletas de Lima a Chimbote' AND date = '2023-08-30'
);

-- 3. Ropa y Accesorios  - Compra de 01 Buzo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ropa y Accesorios - Compra de 01 Buzo', 30.0, 'expense', 'Ropa y Accesorios', '2023-08-30', 'Compra de 01 Buzo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ropa y Accesorios - Compra de 01 Buzo' AND date = '2023-08-30'
);

-- 4. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 24.5, 'expense', 'Viaticos', '2023-08-31', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-08-31'
);

-- 5. Equipos, Perifericos y Accesorios - Refaccion de Conector de Celular + Compra 01 Cable USB
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Refaccion de Conector de Celular + Compra 01 Cable USB', 30.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-08-31', 'Refaccion de Conector de Celular + Compra 01 Cable USB'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Refaccion de Conector de Celular + Compra 01 Cable USB' AND date = '2023-08-31'
);

-- 6. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 18.0, 'expense', 'Viaticos', '2023-09-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-01'
);

-- 7. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 16.0, 'expense', 'Pasajes', '2023-09-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-09-02'
);

-- 8. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 16.0, 'expense', 'Viaticos', '2023-09-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-02'
);

-- 9. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 50.0, 'expense', 'Viaticos', '2023-09-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-03'
);

-- 10. Trámites - Partide Defuncion Zegarra M Irene Juliana
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Partide Defuncion Zegarra M Irene Juliana', 12.0, 'expense', 'Trámites', '2023-09-04', 'Partide Defuncion Zegarra M Irene Juliana'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Partide Defuncion Zegarra M Irene Juliana' AND date = '2023-09-04'
);

-- 11. Trámites - 01 Mica +  Scanneo de 02 Folios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - 01 Mica +  Scanneo de 02 Folios', 3.0, 'expense', 'Trámites', '2023-09-04', '01 Mica +  Scanneo de 02 Folios'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - 01 Mica +  Scanneo de 02 Folios' AND date = '2023-09-04'
);

-- 12. Llamadas Telefonicas - Compra de 01 Chip Claro
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Compra de 01 Chip Claro', 7.0, 'expense', 'Llamadas Telefonicas', '2023-09-04', 'Compra de 01 Chip Claro'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Compra de 01 Chip Claro' AND date = '2023-09-04'
);

-- 13. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 20.0, 'expense', 'Combustibles', '2023-09-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2023-09-05'
);

-- 14. Trámites - Partida de Matrimonio / Municipalidad Distrital del Santa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Partida de Matrimonio / Municipalidad Distrital del Santa', 18.6, 'expense', 'Trámites', '2023-09-05', 'Partida de Matrimonio / Municipalidad Distrital del Santa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Partida de Matrimonio / Municipalidad Distrital del Santa' AND date = '2023-09-05'
);

-- 15. Trámites - Certificado Negativo de Testamento / SUNARP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Certificado Negativo de Testamento / SUNARP', 12.0, 'expense', 'Trámites', '2023-09-05', 'Certificado Negativo de Testamento / SUNARP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Certificado Negativo de Testamento / SUNARP' AND date = '2023-09-05'
);

-- 16. Trámites - Certificado Negativo de Sucesion Intestada / SUNARP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Certificado Negativo de Sucesion Intestada / SUNARP', 12.0, 'expense', 'Trámites', '2023-09-05', 'Certificado Negativo de Sucesion Intestada / SUNARP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Certificado Negativo de Sucesion Intestada / SUNARP' AND date = '2023-09-05'
);

-- 17. Trámites - Ficha RENIEC
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Ficha RENIEC', 4.5, 'expense', 'Trámites', '2023-09-05', 'Ficha RENIEC'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Ficha RENIEC' AND date = '2023-09-05'
);

-- 18. Trámites - Contitucion de Sucesion Intestada / Notaria Magan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Contitucion de Sucesion Intestada / Notaria Magan', 450.0, 'expense', 'Trámites', '2023-09-05', 'Contitucion de Sucesion Intestada / Notaria Magan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Contitucion de Sucesion Intestada / Notaria Magan' AND date = '2023-09-05'
);

-- 19. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 11.4, 'expense', 'Viaticos', '2023-09-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-06'
);

-- 20. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 7.7, 'expense', 'Pasajes', '2023-09-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-09-07'
);

-- 21. Costos por Envios de Dinero -  Envio de US$ 417 a Cta Cte Bco Santander M/N pago de Tarjeta en Pesos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Envios de Dinero - Envio de US$ 417 a Cta Cte Bco Santander M/N pago de Tarjeta en Pesos', 2.2, 'expense', 'Envios de Dinero', '2023-09-07', 'Envio de US$ 417 a Cta Cte Bco Santander M/N pago de Tarjeta en Pesos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Envios de Dinero - Envio de US$ 417 a Cta Cte Bco Santander M/N pago de Tarjeta en Pesos' AND date = '2023-09-07'
);

-- 22. Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2023
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2023', 4.4, 'expense', 'Pago de Servicios Publicos', '2023-09-07', 'Pago Consumo de Agua Potable Set 2023'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2023' AND date = '2023-09-07'
);

-- 23. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ago y Set 2023
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ago y Set 2023', 40.0, 'expense', 'Pago de Servicios Publicos', '2023-09-07', 'Pago Consumo de Energia Electrica Ago y Set 2023'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ago y Set 2023' AND date = '2023-09-07'
);

-- 24. Habilitacion de Infraestructura - Pago de Mano de Obra Instalaciones Sanitarias SSHH 2do Nivel - Maestro Murga
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Instalaciones Sanitarias SSHH 2do Nivel - Maestro Murga', 50.0, 'expense', 'Habilitacion de Infraestructura', '2023-09-07', 'Pago de Mano de Obra Instalaciones Sanitarias SSHH 2do Nivel - Maestro Murga'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Instalaciones Sanitarias SSHH 2do Nivel - Maestro Murga' AND date = '2023-09-07'
);

-- 25. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.0, 'expense', 'Pasajes', '2023-09-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-09-08'
);

-- 26. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 13.5, 'expense', 'Viaticos', '2023-09-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-08'
);

-- 27. Compra de 01 Balon de Gas - Compra 01 Balon Vacio + Surido de GLP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas - Compra 01 Balon Vacio + Surido de GLP', 126.0, 'expense', 'Compra de 01 Balon de Gas', '2023-09-08', 'Compra 01 Balon Vacio + Surido de GLP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de 01 Balon de Gas - Compra 01 Balon Vacio + Surido de GLP' AND date = '2023-09-08'
);

-- 28. Compra de 01 Balon de Gas - Compra 01 Valvula + Manguera + 02 Abrazaderas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas - Compra 01 Valvula + Manguera + 02 Abrazaderas', 18.0, 'expense', 'Compra de 01 Balon de Gas', '2023-09-08', 'Compra 01 Valvula + Manguera + 02 Abrazaderas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de 01 Balon de Gas - Compra 01 Valvula + Manguera + 02 Abrazaderas' AND date = '2023-09-08'
);

-- 29. Equipos, Perifericos y Accesorios - Compra de 01 Refrigerador LG
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Refrigerador LG', 1499.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-09-08', 'Compra de 01 Refrigerador LG'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Refrigerador LG' AND date = '2023-09-08'
);

-- 30. Pasajes - Taxi para Acarreo de Refrigerador LG desde Tiendas EFE hacia Casa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Taxi para Acarreo de Refrigerador LG desde Tiendas EFE hacia Casa', 15.0, 'expense', 'Pasajes', '2023-09-08', 'Taxi para Acarreo de Refrigerador LG desde Tiendas EFE hacia Casa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Taxi para Acarreo de Refrigerador LG desde Tiendas EFE hacia Casa' AND date = '2023-09-08'
);

-- 31. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 7.7, 'expense', 'Pasajes', '2023-09-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-09-10'
);

-- 32. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 172.2, 'expense', 'Viaticos', '2023-09-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-10'
);

-- 33. Viaticos -  01 Bebida de 03 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Bebida de 03 Lts', 7.5, 'expense', 'Viaticos', '2023-09-11', '01 Bebida de 03 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Bebida de 03 Lts' AND date = '2023-09-11'
);

-- 34. Transportes Interprovinciales - Pasajes de Chimbote a Lima
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Lima', 40.0, 'expense', 'Transportes Interprovinciales', '2023-09-13', 'Pasajes de Chimbote a Lima'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Chimbote a Lima' AND date = '2023-09-13'
);

-- 35. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.5, 'expense', 'Pasajes', '2023-09-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-09-14'
);

-- 36. Llamadas Telefonicas - Recarga de Celular Claro 943378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 943378708', 3.0, 'expense', 'Llamadas Telefonicas', '2023-09-14', 'Recarga de Celular Claro 943378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Celular Claro 943378708' AND date = '2023-09-14'
);

-- 37. Pasajes -Taxi Estacionamiento
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Taxi Estacionamiento', 5.0, 'expense', 'Pasajes', '2023-09-21', 'Taxi Estacionamiento'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Taxi Estacionamiento' AND date = '2023-09-21'
);

-- 38. Pasajes - Taxi desde Aeropuerto hacia Plaza Norte
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Taxi desde Aeropuerto hacia Plaza Norte', 50.0, 'expense', 'Pasajes', '2023-09-21', 'Taxi desde Aeropuerto hacia Plaza Norte'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Taxi desde Aeropuerto hacia Plaza Norte' AND date = '2023-09-21'
);

-- 39. Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte (02 Personas)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte (02 Personas)', 10.0, 'expense', 'Transportes Interprovinciales', '2023-09-21', 'Pago de Sisa por Terminal Plaza Norte (02 Personas)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte (02 Personas)' AND date = '2023-09-21'
);

-- 40. Transportes Interprovinciales - Pago de Colocacion Equipajes en Bus Lima a Chimbote
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago de Colocacion Equipajes en Bus Lima a Chimbote', 1.5, 'expense', 'Transportes Interprovinciales', '2023-09-21', 'Pago de Colocacion Equipajes en Bus Lima a Chimbote'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pago de Colocacion Equipajes en Bus Lima a Chimbote' AND date = '2023-09-21'
);

-- 41. Transportes Interprovinciales - Pasajes de Lima a Chimbote (02 Persona)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Lima a Chimbote (02 Persona)', 60.0, 'expense', 'Transportes Interprovinciales', '2023-09-21', 'Pasajes de Lima a Chimbote (02 Persona)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Lima a Chimbote (02 Persona)' AND date = '2023-09-21'
);

-- 42. Transportes Interprovinciales - Pago por Traslado de Equipos en Bus Interprovincial desde Lima a Chimbote
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago por Traslado de Equipos en Bus Interprovincial desde Lima a Chimbote', 40.0, 'expense', 'Transportes Interprovinciales', '2023-09-21', 'Pago por Traslado de Equipos en Bus Interprovincial desde Lima a Chimbote'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pago por Traslado de Equipos en Bus Interprovincial desde Lima a Chimbote' AND date = '2023-09-21'
);

-- 43. Pasajes - Taxi desde Cruce Nuevo Chimbote hacia Casa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Taxi desde Cruce Nuevo Chimbote hacia Casa', 5.0, 'expense', 'Pasajes', '2023-09-21', 'Taxi desde Cruce Nuevo Chimbote hacia Casa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Taxi desde Cruce Nuevo Chimbote hacia Casa' AND date = '2023-09-21'
);

-- 44. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.0, 'expense', 'Viaticos', '2023-09-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-21'
);

-- 45. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 7.0, 'expense', 'Pasajes', '2023-09-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-09-23'
);

-- 46. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 55.0, 'expense', 'Viaticos', '2023-09-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-23'
);

-- 47. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 10.0, 'expense', 'Combustibles', '2023-09-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2023-09-24'
);

-- 48. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 7.0, 'expense', 'Viaticos', '2023-09-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-24'
);

-- 49. Materiales de Limpieza - Pack 02 Desodorantes para Axilas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Pack 02 Desodorantes para Axilas', 24.0, 'expense', 'Materiales de Limpieza', '2023-09-24', 'Pack 02 Desodorantes para Axilas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Pack 02 Desodorantes para Axilas' AND date = '2023-09-24'
);

-- 50. Prestamos a Terceros - Equipos, Perifericos y Accesorios - 01 Estante para Ropa / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios - 01 Estante para Ropa / Cuellar G Gustavo A', 460.0, 'expense', 'Prestamos a Terceros', '2023-09-24', 'Equipos, Perifericos y Accesorios - 01 Estante para Ropa / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Equipos, Perifericos y Accesorios - 01 Estante para Ropa / Cuellar G Gustavo A' AND date = '2023-09-24'
);

-- 51. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.9, 'expense', 'Viaticos', '2023-09-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-26'
);

-- 52. Equipos, Perifericos y Accesorios - 01 Sarten
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - 01 Sarten', 25.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-09-26', '01 Sarten'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - 01 Sarten' AND date = '2023-09-26'
);

-- 53. Habilitacion de Infraestructura - Compra de Materiales para Empastado 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales para Empastado 3er Nivel', 24.0, 'expense', 'Habilitacion de Infraestructura', '2023-09-26', 'Compra de Materiales para Empastado 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Materiales para Empastado 3er Nivel' AND date = '2023-09-26'
);

-- 54. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 8.0, 'expense', 'Viaticos', '2023-09-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-27'
);

-- 55. Habilitacion de Infraestructura - Compra de Materiales para Empastado 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales para Empastado 3er Nivel', 13.799999999999999, 'expense', 'Habilitacion de Infraestructura', '2023-09-27', 'Compra de Materiales para Empastado 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Materiales para Empastado 3er Nivel' AND date = '2023-09-27'
);

-- 56. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.0, 'expense', 'Pasajes', '2023-09-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-09-28'
);

-- 57. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2023-09-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-28'
);

-- 58. Habilitacion de Infraestructura - Compra de Materiales para Pintura Paredes 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales para Pintura Paredes 3er Nivel', 55.0, 'expense', 'Habilitacion de Infraestructura', '2023-09-28', 'Compra de Materiales para Pintura Paredes 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Materiales para Pintura Paredes 3er Nivel' AND date = '2023-09-28'
);

-- 59. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 6.0, 'expense', 'Viaticos', '2023-09-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-29'
);

-- 60. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 15.0, 'expense', 'Viaticos', '2023-09-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-09-30'
);

-- 61. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 20.0, 'expense', 'Combustibles', '2023-10-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2023-10-01'
);

-- 62. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 168.9, 'expense', 'Viaticos', '2023-10-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-01'
);

-- 63. Viaticos - 01 Jugo Naranja 03 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Jugo Naranja 03 Lts', 6.5, 'expense', 'Viaticos', '2023-10-02', '01 Jugo Naranja 03 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Jugo Naranja 03 Lts' AND date = '2023-10-02'
);

-- 64. Habilitacion de Infraestructura - Compra de 08 Cajas Sinolit CPP + 03 Cintas Metricas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 08 Cajas Sinolit CPP + 03 Cintas Metricas', 444.5, 'expense', 'Habilitacion de Infraestructura', '2023-10-02', 'Compra de 08 Cajas Sinolit CPP + 03 Cintas Metricas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 08 Cajas Sinolit CPP + 03 Cintas Metricas' AND date = '2023-10-02'
);

-- 65. Habilitacion de Infraestructura - Acarreo de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 7.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-02', 'Acarreo de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarreo de Materiales' AND date = '2023-10-02'
);

-- 66. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 1.3, 'expense', 'Ajuste por Diferencia', '2023-10-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2023-10-02'
);

-- 67. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 10.0, 'expense', 'Viaticos', '2023-10-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-04'
);

-- 68. Equipos, Perifericos y Accesorios - Refaccion de Conector de Celular
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Refaccion de Conector de Celular', 20.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-10-04', 'Refaccion de Conector de Celular'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Refaccion de Conector de Celular' AND date = '2023-10-04'
);

-- 69. Equipos, Perifericos y Accesorios - Compra de 01 Bateria para Celular Samsung J2
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Bateria para Celular Samsung J2', 30.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-10-04', 'Compra de 01 Bateria para Celular Samsung J2'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Bateria para Celular Samsung J2' AND date = '2023-10-04'
);

-- 70. Equipos, Perifericos y Accesorios - Ensamblaje de Bicicleta
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Ensamblaje de Bicicleta', 15.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-10-05', 'Ensamblaje de Bicicleta'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Ensamblaje de Bicicleta' AND date = '2023-10-05'
);

-- 71. Habilitacion de Infraestructura - Compra de 04 Cajas Sinolit CPP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 04 Cajas Sinolit CPP', 214.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-05', 'Compra de 04 Cajas Sinolit CPP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 04 Cajas Sinolit CPP' AND date = '2023-10-05'
);

-- 72. Habilitacion de Infraestructura - Acarreo de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 5.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-05', 'Acarreo de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarreo de Materiales' AND date = '2023-10-05'
);

-- 73. Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nivel - Maestro Gregorio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nivel - Maestro Gregorio', 80.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-05', 'Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nivel - Maestro Gregorio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nivel - Maestro Gregorio' AND date = '2023-10-05'
);

-- 74. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 124.80000000000001, 'expense', 'Viaticos', '2023-10-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-06'
);

-- 75. Equipos, Perifericos y Accesorios - Mantenimiento Correctivo de Printer EPSON L120
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Mantenimiento Correctivo de Printer EPSON L120', 45.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-10-06', 'Mantenimiento Correctivo de Printer EPSON L120'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Mantenimiento Correctivo de Printer EPSON L120' AND date = '2023-10-06'
);

-- 76. Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nivel - Maestro Gregorio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nivel - Maestro Gregorio', 320.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-06', 'Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nivel - Maestro Gregorio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nivel - Maestro Gregorio' AND date = '2023-10-06'
);

-- 77. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set y Oct 2023
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set y Oct 2023', 36.1, 'expense', 'Pago de Servicios Publicos', '2023-10-07', 'Pago Consumo de Energia Electrica Set y Oct 2023'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set y Oct 2023' AND date = '2023-10-07'
);

-- 78. Viaticos - Compra de 01 Caja Fosforos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Caja Fosforos', 0.3, 'expense', 'Viaticos', '2023-10-08', 'Compra de 01 Caja Fosforos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Caja Fosforos' AND date = '2023-10-08'
);

-- 79. Materiales de Limpieza - Compra de 03 Esponjas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 03 Esponjas', 3.0, 'expense', 'Materiales de Limpieza', '2023-10-08', 'Compra de 03 Esponjas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 03 Esponjas' AND date = '2023-10-08'
);

-- 80. Devolucion de Prestamos - Gonzales Milagros
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Gonzales Milagros', 3.0, 'expense', 'Devolucion de Prestamos', '2023-10-08', 'Gonzales Milagros'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Gonzales Milagros' AND date = '2023-10-08'
);

-- 81. Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2023
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2023', 14.5, 'expense', 'Pago de Servicios Publicos', '2023-10-10', 'Pago Consumo de Agua Potable Set 2023'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2023' AND date = '2023-10-10'
);

-- 82. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set  2023 / Velasquez A Juana
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set  2023 / Velasquez A Juana', 23.2, 'expense', 'Pago de Servicios Publicos', '2023-10-10', 'Pago Consumo de Energia Electrica Set  2023 / Velasquez A Juana'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set  2023 / Velasquez A Juana' AND date = '2023-10-10'
);

-- 83. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set  2023 / Velasquez A Juana
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set  2023 / Velasquez A Juana', 33.5, 'expense', 'Pago de Servicios Publicos', '2023-10-10', 'Pago Consumo de Energia Electrica Set  2023 / Velasquez A Juana'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Set  2023 / Velasquez A Juana' AND date = '2023-10-10'
);

-- 84. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 45.81, 'expense', 'Viaticos', '2023-10-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-11'
);

-- 85. Prestamos a Terceros - Llamadas Telefonicas -Recarga de Celular Claro / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Llamadas Telefonicas -Recarga de Celular Claro / Cuellar G Gustavo A', 5.0, 'expense', 'Prestamos a Terceros', '2023-10-11', 'Llamadas Telefonicas -Recarga de Celular Claro / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Llamadas Telefonicas -Recarga de Celular Claro / Cuellar G Gustavo A' AND date = '2023-10-11'
);

-- 86. Prestamos a Terceros - Equipos, Perifericos y Accesorios - Compra 02 Espejos Retrovisores Motocicleta Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios - Compra 02 Espejos Retrovisores Motocicleta Cuellar G Gustavo A', 28.0, 'expense', 'Prestamos a Terceros', '2023-10-11', 'Equipos, Perifericos y Accesorios - Compra 02 Espejos Retrovisores Motocicleta Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Equipos, Perifericos y Accesorios - Compra 02 Espejos Retrovisores Motocicleta Cuellar G Gustavo A' AND date = '2023-10-11'
);

-- 87. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.89, 'expense', 'Pasajes', '2023-10-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-10-12'
);

-- 88. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 10.0, 'expense', 'Combustibles', '2023-10-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2023-10-15'
);

-- 89. Prestamos a Terceros - Materiales Educativos - Pago de Curso Conciliacion Familia / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materiales Educativos - Pago de Curso Conciliacion Familia / Cuellar G Gustavo A', 250.0, 'expense', 'Prestamos a Terceros', '2023-10-15', 'Materiales Educativos - Pago de Curso Conciliacion Familia / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Materiales Educativos - Pago de Curso Conciliacion Familia / Cuellar G Gustavo A' AND date = '2023-10-15'
);

-- 90. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 10.0, 'expense', 'Combustibles', '2023-10-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2023-10-16'
);

-- 91. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.01, 'expense', 'Viaticos', '2023-10-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-16'
);

-- 92. Prestamos a Terceros - Materiales Educativos - Pago de Certificacion de Curso Conciliacion Familia / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materiales Educativos - Pago de Certificacion de Curso Conciliacion Familia / Cuellar G Gustavo A', 181.0, 'expense', 'Prestamos a Terceros', '2023-10-16', 'Materiales Educativos - Pago de Certificacion de Curso Conciliacion Familia / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Materiales Educativos - Pago de Certificacion de Curso Conciliacion Familia / Cuellar G Gustavo A' AND date = '2023-10-16'
);

-- 93. Prestamos a Terceros - Trámites -  Duplicado de Tarjeta Debito Banco de la Nacion
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Trámites -  Duplicado de Tarjeta Debito Banco de la Nacion', 12.1, 'expense', 'Prestamos a Terceros', '2023-10-16', 'Trámites -  Duplicado de Tarjeta Debito Banco de la Nacion'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Trámites -  Duplicado de Tarjeta Debito Banco de la Nacion' AND date = '2023-10-16'
);

-- 94. Habilitacion de Infraestructura - Conpra de 10 Lijas para Empastado de 3er Nivel - Parte Delantera
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Conpra de 10 Lijas para Empastado de 3er Nivel - Parte Delantera', 23.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-16', 'Conpra de 10 Lijas para Empastado de 3er Nivel - Parte Delantera'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Conpra de 10 Lijas para Empastado de 3er Nivel - Parte Delantera' AND date = '2023-10-16'
);

-- 95. Habilitacion de Infraestructura - Conpra de 25 Lijas Circulares para Empastado de 3er Nivel - Parte Delantera
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Conpra de 25 Lijas Circulares para Empastado de 3er Nivel - Parte Delantera', 25.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-16', 'Conpra de 25 Lijas Circulares para Empastado de 3er Nivel - Parte Delantera'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Conpra de 25 Lijas Circulares para Empastado de 3er Nivel - Parte Delantera' AND date = '2023-10-16'
);

-- 96. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.9, 'expense', 'Pasajes', '2023-10-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-10-17'
);

-- 97. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-10-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-17'
);

-- 98. Llamadas Telefonicas - Recarga Celular 9 43378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 5.0, 'expense', 'Llamadas Telefonicas', '2023-10-17', 'Recarga Celular 9 43378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 43378708' AND date = '2023-10-17'
);

-- 99. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 50.45, 'expense', 'Pasajes', '2023-10-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-10-18'
);

-- 100. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-10-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-18'
);

-- 101. Habilitacion de Infraestructura - Conpra de 08 Lijas para Empastado de 3er Nivel - Parte Delantera
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Conpra de 08 Lijas para Empastado de 3er Nivel - Parte Delantera', 15.2, 'expense', 'Habilitacion de Infraestructura', '2023-10-18', 'Conpra de 08 Lijas para Empastado de 3er Nivel - Parte Delantera'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Conpra de 08 Lijas para Empastado de 3er Nivel - Parte Delantera' AND date = '2023-10-18'
);

-- 102. Habilitacion de Infraestructura - Compra de 01 Caja Sinolit CPP / Empastado de Pasadizo + Accesos 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Caja Sinolit CPP / Empastado de Pasadizo + Accesos 3er Nivel', 53.9, 'expense', 'Habilitacion de Infraestructura', '2023-10-18', 'Compra de 01 Caja Sinolit CPP / Empastado de Pasadizo + Accesos 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Caja Sinolit CPP / Empastado de Pasadizo + Accesos 3er Nivel' AND date = '2023-10-18'
);

-- 103. Habilitacion de Infraestructura - Acarreo de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 3.45, 'expense', 'Habilitacion de Infraestructura', '2023-10-18', 'Acarreo de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarreo de Materiales' AND date = '2023-10-18'
);

-- 104. Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nivel - Maestro Gregorio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nivel - Maestro Gregorio', 100.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-18', 'Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nivel - Maestro Gregorio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado Parte Delantera 3er Nivel - Maestro Gregorio' AND date = '2023-10-18'
);

-- 105. Prestamos a Terceros - Pago de Capital + S/. 200.00.= Intereses Mensuales Deuda por Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pago de Capital + S/. 200.00.= Intereses Mensuales Deuda por Motocicleta / Cuellar G Gustavo A', 400.0, 'expense', 'Prestamos a Terceros', '2023-10-18', 'Pago de Capital + S/. 200.00.= Intereses Mensuales Deuda por Motocicleta / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pago de Capital + S/. 200.00.= Intereses Mensuales Deuda por Motocicleta / Cuellar G Gustavo A' AND date = '2023-10-18'
);

-- 106. Prestamos a Terceros - Equipos, Perifericos y Accesorios - Pago de Saldo Pendiente Deuda por Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios - Pago de Saldo Pendiente Deuda por Motocicleta / Cuellar G Gustavo A', 1850.0, 'expense', 'Prestamos a Terceros', '2023-10-18', 'Equipos, Perifericos y Accesorios - Pago de Saldo Pendiente Deuda por Motocicleta / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Equipos, Perifericos y Accesorios - Pago de Saldo Pendiente Deuda por Motocicleta / Cuellar G Gustavo A' AND date = '2023-10-18'
);

-- 107. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.5, 'expense', 'Pasajes', '2023-10-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-10-19'
);

-- 108. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-10-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-20'
);

-- 109. Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado de Pasadizo y Accesos 3er Nivel - Maestro Gregorio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado de Pasadizo y Accesos 3er Nivel - Maestro Gregorio', 200.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-20', 'Pago de Mano de Obra / Empastado + Lijado de Pasadizo y Accesos 3er Nivel - Maestro Gregorio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra / Empastado + Lijado de Pasadizo y Accesos 3er Nivel - Maestro Gregorio' AND date = '2023-10-20'
);

-- 110. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 13.0, 'expense', 'Viaticos', '2023-10-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-21'
);

-- 111. Prestamos a Terceros -Adelanto para Tramite Licencia de Conducir B2C / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Adelanto para Tramite Licencia de Conducir B2C / Cuellar G Gustavo Adolfo', 100.0, 'expense', 'Prestamos a Terceros', '2023-10-21', 'Adelanto para Tramite Licencia de Conducir B2C / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Adelanto para Tramite Licencia de Conducir B2C / Cuellar G Gustavo Adolfo' AND date = '2023-10-21'
);

-- 112. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-10-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-22'
);

-- 113. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-10-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-23'
);

-- 114. Prestamos a Terceros - Tramites Examen Psicologico Certificacion Curso Conciliacion / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Tramites Examen Psicologico Certificacion Curso Conciliacion / Cuellar G Gustavo A', 50.0, 'expense', 'Prestamos a Terceros', '2023-10-23', 'Tramites Examen Psicologico Certificacion Curso Conciliacion / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Tramites Examen Psicologico Certificacion Curso Conciliacion / Cuellar G Gustavo A' AND date = '2023-10-23'
);

-- 115. Prestamos a Terceros - Gastos Medicos Medicinas Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Gastos Medicos Medicinas Cuellar G Gustavo A', 50.0, 'expense', 'Prestamos a Terceros', '2023-10-23', 'Gastos Medicos Medicinas Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Gastos Medicos Medicinas Cuellar G Gustavo A' AND date = '2023-10-23'
);

-- 116. Habilitacion de Infraestructura - Compra de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales', 304.5, 'expense', 'Habilitacion de Infraestructura', '2023-10-23', 'Compra de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Materiales' AND date = '2023-10-23'
);

-- 117. Habilitacion de Infraestructura - Acarreo de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 3.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-23', 'Acarreo de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarreo de Materiales' AND date = '2023-10-23'
);

-- 118. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2023-10-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-24'
);

-- 119. Prestamos a Terceros - Tramite Pago Saldo Pendiente Licencia de Conducir B2 / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Tramite Pago Saldo Pendiente Licencia de Conducir B2 / Cuellar G Gustavo A', 160.0, 'expense', 'Prestamos a Terceros', '2023-10-24', 'Tramite Pago Saldo Pendiente Licencia de Conducir B2 / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Tramite Pago Saldo Pendiente Licencia de Conducir B2 / Cuellar G Gustavo A' AND date = '2023-10-24'
);

-- 120. Prestamos a Terceros - Envio desde Yungay hasta Chimbote de Licencia de Conduir B2 / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Envio desde Yungay hasta Chimbote de Licencia de Conduir B2 / Cuellar G Gustavo A', 10.0, 'expense', 'Prestamos a Terceros', '2023-10-24', 'Envio desde Yungay hasta Chimbote de Licencia de Conduir B2 / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Envio desde Yungay hasta Chimbote de Licencia de Conduir B2 / Cuellar G Gustavo A' AND date = '2023-10-24'
);

-- 121. Transportes Interprovinciales - Pasaje Chimbote a Lima
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasaje Chimbote a Lima', 85.0, 'expense', 'Transportes Interprovinciales', '2023-10-25', 'Pasaje Chimbote a Lima'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasaje Chimbote a Lima' AND date = '2023-10-25'
);

-- 122. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.9, 'expense', 'Viaticos', '2023-10-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-25'
);

-- 123. Llamadas Telefonicas -Recarga de Celular Claro / Cuellar V Jorge E
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro / Cuellar V Jorge E', 5.0, 'expense', 'Llamadas Telefonicas', '2023-10-25', 'Recarga de Celular Claro / Cuellar V Jorge E'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Celular Claro / Cuellar V Jorge E' AND date = '2023-10-25'
);

-- 124. Habilitacion de Infraestructura - Compra de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales', 217.5, 'expense', 'Habilitacion de Infraestructura', '2023-10-25', 'Compra de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Materiales' AND date = '2023-10-25'
);

-- 125. Prestamos a Terceros - Equipos, Perifericos y Accesorios Auto Siniestrado / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios Auto Siniestrado / Cuellar G Gustavo A', 345.0, 'expense', 'Prestamos a Terceros', '2023-10-25', 'Equipos, Perifericos y Accesorios Auto Siniestrado / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Equipos, Perifericos y Accesorios Auto Siniestrado / Cuellar G Gustavo A' AND date = '2023-10-25'
);

-- 126. Prestamos a Terceros - Equipos, Perifericos y Accesorios Mantenimiento Motocicleta Siniestrada / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios Mantenimiento Motocicleta Siniestrada / Cuellar G Gustavo A', 52.0, 'expense', 'Prestamos a Terceros', '2023-10-25', 'Equipos, Perifericos y Accesorios Mantenimiento Motocicleta Siniestrada / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Equipos, Perifericos y Accesorios Mantenimiento Motocicleta Siniestrada / Cuellar G Gustavo A' AND date = '2023-10-25'
);

-- 127. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 13.0, 'expense', 'Pasajes', '2023-10-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-10-26'
);

-- 128. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-10-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-26'
);

-- 129. Materiales de Limpieza - Pack 05 Maquinas de Afeitar Shick Exacta 03 Hojas + 01 Paquete Fosfors
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Pack 05 Maquinas de Afeitar Shick Exacta 03 Hojas + 01 Paquete Fosfors', 21.49, 'expense', 'Materiales de Limpieza', '2023-10-26', 'Pack 05 Maquinas de Afeitar Shick Exacta 03 Hojas + 01 Paquete Fosfors'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Pack 05 Maquinas de Afeitar Shick Exacta 03 Hojas + 01 Paquete Fosfors' AND date = '2023-10-26'
);

-- 130. Gastos Medicos - Compra de 05 Curitas / Cuellar V Jorge
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 05 Curitas / Cuellar V Jorge', 0.5, 'expense', 'Gastos Medicos', '2023-10-26', 'Compra de 05 Curitas / Cuellar V Jorge'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra de 05 Curitas / Cuellar V Jorge' AND date = '2023-10-26'
);

-- 131. Retiros Bancarios - Costo de Transaccion Interbancaria
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios - Costo de Transaccion Interbancaria', 4.0, 'expense', 'Retiros Bancarios', '2023-10-26', 'Costo de Transaccion Interbancaria'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Retiros Bancarios - Costo de Transaccion Interbancaria' AND date = '2023-10-26'
);

-- 132. Habilitacion de Infraestructura - Pago Saldo Pendiente Pinturas Parte Delantera + Pasadizos + Accesos 3er Nivel - Maestro Gregorio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Saldo Pendiente Pinturas Parte Delantera + Pasadizos + Accesos 3er Nivel - Maestro Gregorio', 200.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-26', 'Pago Saldo Pendiente Pinturas Parte Delantera + Pasadizos + Accesos 3er Nivel - Maestro Gregorio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Saldo Pendiente Pinturas Parte Delantera + Pasadizos + Accesos 3er Nivel - Maestro Gregorio' AND date = '2023-10-26'
);

-- 133. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 21.5, 'expense', 'Pasajes', '2023-10-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-10-27'
);

-- 134. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 23.0, 'expense', 'Viaticos', '2023-10-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-27'
);

-- 135. Gastos Medicos - Compra de 05 Curitas / Cuellar V Jorge
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 05 Curitas / Cuellar V Jorge', 1.0, 'expense', 'Gastos Medicos', '2023-10-27', 'Compra de 05 Curitas / Cuellar V Jorge'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra de 05 Curitas / Cuellar V Jorge' AND date = '2023-10-27'
);

-- 136. Habilitacion de Infraestructura - Pago Empastado + Lijado + Pintado de Accesos Escalera + Muretes de Drywall - Maestro Gregorio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Empastado + Lijado + Pintado de Accesos Escalera + Muretes de Drywall - Maestro Gregorio', 100.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-27', 'Pago Empastado + Lijado + Pintado de Accesos Escalera + Muretes de Drywall - Maestro Gregorio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Empastado + Lijado + Pintado de Accesos Escalera + Muretes de Drywall - Maestro Gregorio' AND date = '2023-10-27'
);

-- 137. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.9, 'expense', 'Viaticos', '2023-10-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-28'
);

-- 138. Viaticos -  Compra de 01 Paquete rabanitos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Paquete rabanitos', 2.3, 'expense', 'Viaticos', '2023-10-29', 'Compra de 01 Paquete rabanitos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Paquete rabanitos' AND date = '2023-10-29'
);

-- 139. Gastos Medicos - Compra de 10 Curitas / Cuellar V Jorge
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 10 Curitas / Cuellar V Jorge', 1.0, 'expense', 'Gastos Medicos', '2023-10-29', 'Compra de 10 Curitas / Cuellar V Jorge'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra de 10 Curitas / Cuellar V Jorge' AND date = '2023-10-29'
);

-- 140. Prestamos a Terceros - Materiales Educativos - Pago x 12 Meses Cuota CAL / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materiales Educativos - Pago x 12 Meses Cuota CAL / Cuellar G Gustavo A', 210.0, 'expense', 'Prestamos a Terceros', '2023-10-29', 'Materiales Educativos - Pago x 12 Meses Cuota CAL / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Materiales Educativos - Pago x 12 Meses Cuota CAL / Cuellar G Gustavo A' AND date = '2023-10-29'
);

-- 141. Prestamos a Terceros - Materiales Educativos - Pago x Seminario Curso Conciliacion
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Materiales Educativos - Pago x Seminario Curso Conciliacion', 20.0, 'expense', 'Prestamos a Terceros', '2023-10-29', 'Materiales Educativos - Pago x Seminario Curso Conciliacion'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Materiales Educativos - Pago x Seminario Curso Conciliacion' AND date = '2023-10-29'
);

-- 142. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 6.2, 'expense', 'Pasajes', '2023-10-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-10-30'
);

-- 143. Transportes Interprovinciales - Pasaje Interprovincial Lima a Chimbote
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasaje Interprovincial Lima a Chimbote', 40.0, 'expense', 'Transportes Interprovinciales', '2023-10-30', 'Pasaje Interprovincial Lima a Chimbote'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasaje Interprovincial Lima a Chimbote' AND date = '2023-10-30'
);

-- 144. Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte (01 Persona)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte (01 Persona)', 5.0, 'expense', 'Transportes Interprovinciales', '2023-10-30', 'Pago de Sisa por Terminal Plaza Norte (01 Persona)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte (01 Persona)' AND date = '2023-10-30'
);

-- 145. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.1, 'expense', 'Viaticos', '2023-10-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-30'
);

-- 146. Prestamos a Terceros - Fotocopia de DNI
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Fotocopia de DNI', 0.4, 'expense', 'Prestamos a Terceros', '2023-10-30', 'Fotocopia de DNI'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Fotocopia de DNI' AND date = '2023-10-30'
);

-- 147. Prestamos a Terceros - Tramites Certificado de Habilitacion
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Tramites Certificado de Habilitacion', 38.0, 'expense', 'Prestamos a Terceros', '2023-10-30', 'Tramites Certificado de Habilitacion'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Tramites Certificado de Habilitacion' AND date = '2023-10-30'
);

-- 148. Prestamos a Terceros - Constancia de Habilitacion
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Constancia de Habilitacion', 5.0, 'expense', 'Prestamos a Terceros', '2023-10-30', 'Constancia de Habilitacion'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Constancia de Habilitacion' AND date = '2023-10-30'
);

-- 149. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.4, 'expense', 'Viaticos', '2023-10-31', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-10-31'
);

-- 150. Habilitacion de Infraestructura - Compra de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales', 255.6, 'expense', 'Habilitacion de Infraestructura', '2023-10-31', 'Compra de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Materiales' AND date = '2023-10-31'
);

-- 151. Habilitacion de Infraestructura - Acarreo de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 4.0, 'expense', 'Habilitacion de Infraestructura', '2023-10-31', 'Acarreo de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarreo de Materiales' AND date = '2023-10-31'
);

-- 152. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.0, 'expense', 'Pasajes', '2023-11-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-11-01'
);

-- 153. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 48.0, 'expense', 'Viaticos', '2023-11-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-01'
);

-- 154. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.4, 'expense', 'Ajuste por Diferencia', '2023-11-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2023-11-01'
);

-- 155. Prestamos a Terceros - Equipos, Perifericos y Accesorios - Mantenimiento de Motocicleta Refaccion de Catalina / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios - Mantenimiento de Motocicleta Refaccion de Catalina / Cuellar G Gustavo A', 50.0, 'expense', 'Prestamos a Terceros', '2023-11-01', 'Equipos, Perifericos y Accesorios - Mantenimiento de Motocicleta Refaccion de Catalina / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Equipos, Perifericos y Accesorios - Mantenimiento de Motocicleta Refaccion de Catalina / Cuellar G Gustavo A' AND date = '2023-11-01'
);

-- 156. Viaticos - Compra de 01 Bolsa Plastica
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Bolsa Plastica', 0.2, 'expense', 'Viaticos', '2023-11-02', 'Compra de 01 Bolsa Plastica'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Bolsa Plastica' AND date = '2023-11-02'
);

-- 157. Retiros Bancarios - Costo de Transaccion Interbancaria
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios - Costo de Transaccion Interbancaria', 0.5, 'expense', 'Retiros Bancarios', '2023-11-02', 'Costo de Transaccion Interbancaria'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Retiros Bancarios - Costo de Transaccion Interbancaria' AND date = '2023-11-02'
);

-- 158. Prestamos a Terceros - Corte de Pelo / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Corte de Pelo / Cuellar G Gustavo A', 20.0, 'expense', 'Prestamos a Terceros', '2023-11-02', 'Corte de Pelo / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Corte de Pelo / Cuellar G Gustavo A' AND date = '2023-11-02'
);

-- 159. Habilitacion de Infraestructura - Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio', 100.0, 'expense', 'Habilitacion de Infraestructura', '2023-11-02', 'Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio' AND date = '2023-11-02'
);

-- 160. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 0.8, 'expense', 'Pasajes', '2023-11-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-11-03'
);

-- 161. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.5, 'expense', 'Viaticos', '2023-11-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-03'
);

-- 162. Compra de US$
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de US$', 3.8, 'expense', 'Compra de US$', '2023-11-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de US$' AND date = '2023-11-03'
);

-- 163. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 6570.0, 'expense', 'Depositos Bancarios', '2023-11-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2023-11-03'
);

-- 164. Habilitacion de Infraestructura - Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio', 200.0, 'expense', 'Habilitacion de Infraestructura', '2023-11-03', 'Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio' AND date = '2023-11-03'
);

-- 165. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 6.0, 'expense', 'Pasajes', '2023-11-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-11-04'
);

-- 166. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 251.1, 'expense', 'Viaticos', '2023-11-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-04'
);

-- 167. Materiales de Limpieza - 01 Deterjente Lavavajillas 900 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Deterjente Lavavajillas 900 gr', 10.0, 'expense', 'Materiales de Limpieza', '2023-11-04', '01 Deterjente Lavavajillas 900 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Deterjente Lavavajillas 900 gr' AND date = '2023-11-04'
);

-- 168. Equipos, Perifericos y Accesorios - 01 Pelador de Papas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - 01 Pelador de Papas', 2.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-11-04', '01 Pelador de Papas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - 01 Pelador de Papas' AND date = '2023-11-04'
);

-- 169. Prestamos a Terceros - Equipos, Perifericos y Accesorios / Compra 1/4 Gl Barniz ´01 Lija al Agua 1500 Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Compra 1/4 Gl Barniz ´01 Lija al Agua 1500 Cuellar G Gustavo A', 29.8, 'expense', 'Prestamos a Terceros', '2023-11-05', 'Equipos, Perifericos y Accesorios / Compra 1/4 Gl Barniz ´01 Lija al Agua 1500 Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Compra 1/4 Gl Barniz ´01 Lija al Agua 1500 Cuellar G Gustavo A' AND date = '2023-11-05'
);

-- 170. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 78.1, 'expense', 'Viaticos', '2023-11-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-06'
);

-- 171. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 144.18, 'expense', 'Materiales de Limpieza', '2023-11-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2023-11-06'
);

-- 172. Trámites - Pago de Certificado Antecedentes Penales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de Certificado Antecedentes Penales', 52.8, 'expense', 'Trámites', '2023-11-07', 'Pago de Certificado Antecedentes Penales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Pago de Certificado Antecedentes Penales' AND date = '2023-11-07'
);

-- 173. Habilitacion de Infraestructura - Compra de 04 Lijas 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 04 Lijas 150', 8.0, 'expense', 'Habilitacion de Infraestructura', '2023-11-07', 'Compra de 04 Lijas 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 04 Lijas 150' AND date = '2023-11-07'
);

-- 174. Habilitacion de Infraestructura - Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio', 150.0, 'expense', 'Habilitacion de Infraestructura', '2023-11-07', 'Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Empastado de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio' AND date = '2023-11-07'
);

-- 175. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2023-11-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-08'
);

-- 176. Trámites - Pago de Acta de Defuncion / Zegarra M Irene J
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de Acta de Defuncion / Zegarra M Irene J', 12.0, 'expense', 'Trámites', '2023-11-08', 'Pago de Acta de Defuncion / Zegarra M Irene J'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Pago de Acta de Defuncion / Zegarra M Irene J' AND date = '2023-11-08'
);

-- 177. Materiales de Limpieza - Compra de 02 Escobillones + 01 Trapeador
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 02 Escobillones + 01 Trapeador', 40.6, 'expense', 'Materiales de Limpieza', '2023-11-08', 'Compra de 02 Escobillones + 01 Trapeador'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 02 Escobillones + 01 Trapeador' AND date = '2023-11-08'
);

-- 178. Materiales de Limpieza - 01 Pala + 01 Esponja + Varios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Pala + 01 Esponja + Varios', 213.7, 'expense', 'Materiales de Limpieza', '2023-11-09', '01 Pala + 01 Esponja + Varios'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Pala + 01 Esponja + Varios' AND date = '2023-11-09'
);

-- 179. Articulos Personales - 12 Colgadores para tender Ropa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - 12 Colgadores para tender Ropa', 9.9, 'expense', 'Articulos Personales', '2023-11-09', '12 Colgadores para tender Ropa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - 12 Colgadores para tender Ropa' AND date = '2023-11-09'
);

-- 180. Habilitacion de Infraestructura - Compra de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales', 97.0, 'expense', 'Habilitacion de Infraestructura', '2023-11-09', 'Compra de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Materiales' AND date = '2023-11-09'
);

-- 181. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-11-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-10'
);

-- 182. Materiales de Limpieza - 01 Bolsa Plastica + Varios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Bolsa Plastica + Varios', 59.900000000000006, 'expense', 'Materiales de Limpieza', '2023-11-10', '01 Bolsa Plastica + Varios'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Bolsa Plastica + Varios' AND date = '2023-11-10'
);

-- 183. Habilitacion de Infraestructura - Pago de Saldo Pdte 2a Semana Pintura de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Saldo Pdte 2a Semana Pintura de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio', 150.0, 'expense', 'Habilitacion de Infraestructura', '2023-11-10', 'Pago de Saldo Pdte 2a Semana Pintura de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Saldo Pdte 2a Semana Pintura de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio' AND date = '2023-11-10'
);

-- 184. Habilitacion de Infraestructura - Conpra de 25 Lijas Circulares para Empastado de 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Conpra de 25 Lijas Circulares para Empastado de 2do Nivel', 15.0, 'expense', 'Habilitacion de Infraestructura', '2023-11-10', 'Conpra de 25 Lijas Circulares para Empastado de 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Conpra de 25 Lijas Circulares para Empastado de 2do Nivel' AND date = '2023-11-10'
);

-- 185. Habilitacion de Infraestructura - Acarreo de Materiales
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Acarreo de Materiales', 5.0, 'expense', 'Habilitacion de Infraestructura', '2023-11-10', 'Acarreo de Materiales'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Acarreo de Materiales' AND date = '2023-11-10'
);

-- 186. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-11-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-11'
);

-- 187. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 8.9, 'expense', 'Viaticos', '2023-11-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-12'
);

-- 188. Articulos Personales - 01 Colador + 01 Exprimidor de Limones
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - 01 Colador + 01 Exprimidor de Limones', 30.0, 'expense', 'Articulos Personales', '2023-11-12', '01 Colador + 01 Exprimidor de Limones'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - 01 Colador + 01 Exprimidor de Limones' AND date = '2023-11-12'
);

-- 189. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 45.0, 'expense', 'Materiales de Limpieza', '2023-11-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2023-11-12'
);

-- 190. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2023
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2023', 60.5, 'expense', 'Pago de Servicios Publicos', '2023-11-13', 'Pago Consumo de Energia Electrica Oct y Nov 2023'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2023' AND date = '2023-11-13'
);

-- 191. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2023 / Velasquez A Juana
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2023 / Velasquez A Juana', 14.9, 'expense', 'Pago de Servicios Publicos', '2023-11-13', 'Pago Consumo de Energia Electrica Oct y Nov 2023 / Velasquez A Juana'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2023 / Velasquez A Juana' AND date = '2023-11-13'
);

-- 192. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2023 / Velasquez A Juana
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2023 / Velasquez A Juana', 23.4, 'expense', 'Pago de Servicios Publicos', '2023-11-13', 'Pago Consumo de Energia Electrica Oct y Nov 2023 / Velasquez A Juana'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Oct y Nov 2023 / Velasquez A Juana' AND date = '2023-11-13'
);

-- 193. Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2023 / Cuellar V Jorge E
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2023 / Cuellar V Jorge E', 30.9, 'expense', 'Pago de Servicios Publicos', '2023-11-13', 'Pago Consumo de Agua Potable Set 2023 / Cuellar V Jorge E'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Set 2023 / Cuellar V Jorge E' AND date = '2023-11-13'
);

-- 194. Habilitacion de Infraestructura - Pago Final Pintura de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Final Pintura de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio', 300.0, 'expense', 'Habilitacion de Infraestructura', '2023-11-14', 'Pago Final Pintura de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Final Pintura de Paredes, Vigasy Muretes 2do Nivel / Maestro Gregorio' AND date = '2023-11-14'
);

-- 195. Prestamos a Terceros - Pasajes / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo A', 10.0, 'expense', 'Prestamos a Terceros', '2023-11-14', 'Pasajes / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo A' AND date = '2023-11-14'
);

-- 196. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-11-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-15'
);

-- 197. Trámites - Cambio de Promotro de CETPRO TEC DATA
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Cambio de Promotro de CETPRO TEC DATA', 150.0, 'expense', 'Trámites', '2023-11-15', 'Cambio de Promotro de CETPRO TEC DATA'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Cambio de Promotro de CETPRO TEC DATA' AND date = '2023-11-15'
);

-- 198. Trámites - 02 Fotocopias de FUTs
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - 02 Fotocopias de FUTs', 0.4, 'expense', 'Trámites', '2023-11-15', '02 Fotocopias de FUTs'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - 02 Fotocopias de FUTs' AND date = '2023-11-15'
);

-- 199. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-11-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-16'
);

-- 200. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.5, 'expense', 'Viaticos', '2023-11-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-17'
);

-- 201. Prestamos a Terceros - Pago Bitel / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pago Bitel / Cuellar G Gustavo A', 31.9, 'expense', 'Prestamos a Terceros', '2023-11-17', 'Pago Bitel / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pago Bitel / Cuellar G Gustavo A' AND date = '2023-11-17'
);

-- 202. Articulos Personales - Compra de 01 Fuente de Vidrio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Fuente de Vidrio', 22.0, 'expense', 'Articulos Personales', '2023-11-17', 'Compra de 01 Fuente de Vidrio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Fuente de Vidrio' AND date = '2023-11-17'
);

-- 203. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-11-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-18'
);

-- 204. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 7.0, 'expense', 'Pasajes', '2023-11-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-11-19'
);

-- 205. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.5, 'expense', 'Viaticos', '2023-11-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-19'
);

-- 206. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-11-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-20'
);

-- 207. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.5, 'expense', 'Pasajes', '2023-11-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-11-21'
);

-- 208. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2023-11-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-21'
);

-- 209. Equipos, Perifericos y Accesorios - Compra de 01 Bareria para Laptop HP 240 G7
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Bareria para Laptop HP 240 G7', 110.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-11-21', 'Compra de 01 Bareria para Laptop HP 240 G7'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Bareria para Laptop HP 240 G7' AND date = '2023-11-21'
);

-- 210. Propaganda y Publicidad - Letrero Exterior de 3.60 mts X 7.20 mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de 3.60 mts X 7.20 mts', 100.0, 'expense', 'Propaganda y Publicidad', '2023-11-21', 'Letrero Exterior de 3.60 mts X 7.20 mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero Exterior de 3.60 mts X 7.20 mts' AND date = '2023-11-21'
);

-- 211. Llamadas Telefonicas - Recarga Celular 9 43378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 5.0, 'expense', 'Llamadas Telefonicas', '2023-11-21', 'Recarga Celular 9 43378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 43378708' AND date = '2023-11-21'
);

-- 212. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-11-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-22'
);

-- 213. Materiales de Limpieza - Compra de 02 Periodicos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 02 Periodicos', 2.0, 'expense', 'Materiales de Limpieza', '2023-11-22', 'Compra de 02 Periodicos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 02 Periodicos' AND date = '2023-11-22'
);

-- 214. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 10.0, 'expense', 'Combustibles', '2023-11-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2023-11-23'
);

-- 215. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.0, 'expense', 'Viaticos', '2023-11-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-23'
);

-- 216. Materiales de Limpieza - Compra de 01 Kg Periodicos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 01 Kg Periodicos', 5.0, 'expense', 'Materiales de Limpieza', '2023-11-23', 'Compra de 01 Kg Periodicos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 01 Kg Periodicos' AND date = '2023-11-23'
);

-- 217. Depositos Bancarios - Deposito en Cta Ahorros MN BCP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros MN BCP', 530.0, 'expense', 'Depositos Bancarios', '2023-11-23', 'Deposito en Cta Ahorros MN BCP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros MN BCP' AND date = '2023-11-23'
);

-- 218. Propaganda y Publicidad - Letrero Exterior de 3.60 mts X 7.20 mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de 3.60 mts X 7.20 mts', 188.0, 'expense', 'Propaganda y Publicidad', '2023-11-23', 'Letrero Exterior de 3.60 mts X 7.20 mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero Exterior de 3.60 mts X 7.20 mts' AND date = '2023-11-23'
);

-- 219. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.0, 'expense', 'Pasajes', '2023-11-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-11-24'
);

-- 220. Transportes Interprovinciales - Pasajes de Chimbote a Trujillo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Trujillo', 33.0, 'expense', 'Transportes Interprovinciales', '2023-11-24', 'Pasajes de Chimbote a Trujillo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Chimbote a Trujillo' AND date = '2023-11-24'
);

-- 221. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 6.0, 'expense', 'Viaticos', '2023-11-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-24'
);

-- 222. Viaticos - Compra de 01 Alfajor + 01 Bebida 03 Lts Kola Real
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Alfajor + 01 Bebida 03 Lts Kola Real', 25.0, 'expense', 'Viaticos', '2023-11-24', 'Compra de 01 Alfajor + 01 Bebida 03 Lts Kola Real'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Alfajor + 01 Bebida 03 Lts Kola Real' AND date = '2023-11-24'
);

-- 223. Propaganda y Publicidad - Impresión de 06 Millares A4 todo color offset tira y retira papel cpuche 115
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Impresión de 06 Millares A4 todo color offset tira y retira papel cpuche 115', 350.0, 'expense', 'Propaganda y Publicidad', '2023-11-24', 'Impresión de 06 Millares A4 todo color offset tira y retira papel cpuche 115'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Impresión de 06 Millares A4 todo color offset tira y retira papel cpuche 115' AND date = '2023-11-24'
);

-- 224. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-11-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-25'
);

-- 225. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2023-11-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-26'
);

-- 226. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 14.0, 'expense', 'Pasajes', '2023-11-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-11-27'
);

-- 227. Transportes Interprovinciales - Pasajes de Chimbote a Trujillo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Trujillo', 33.0, 'expense', 'Transportes Interprovinciales', '2023-11-27', 'Pasajes de Chimbote a Trujillo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Chimbote a Trujillo' AND date = '2023-11-27'
);

-- 228. Transportes Interprovinciales - Pasajes de Chimbote a Lima
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Lima', 35.0, 'expense', 'Transportes Interprovinciales', '2023-11-27', 'Pasajes de Chimbote a Lima'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Chimbote a Lima' AND date = '2023-11-27'
);

-- 229. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.5, 'expense', 'Viaticos', '2023-11-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-27'
);

-- 230. Llamadas Telefonicas -Recarga de Celular Claro 943378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 943378708', 6.0, 'expense', 'Llamadas Telefonicas', '2023-11-27', 'Recarga de Celular Claro 943378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Celular Claro 943378708' AND date = '2023-11-27'
);

-- 231. Costos por Envios de Dinero - Retiro en Efectivo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Envios de Dinero - Retiro en Efectivo', 1.0, 'expense', 'Envios de Dinero', '2023-11-27', 'Retiro en Efectivo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Envios de Dinero - Retiro en Efectivo' AND date = '2023-11-27'
);

-- 232. Trámites - Pago de US$ 5.00.= para Fedatacion d Carta Poder em Consulado de Chile
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de US$ 5.00.= para Fedatacion d Carta Poder em Consulado de Chile', 19.0, 'expense', 'Trámites', '2023-11-27', 'Pago de US$ 5.00.= para Fedatacion d Carta Poder em Consulado de Chile'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Pago de US$ 5.00.= para Fedatacion d Carta Poder em Consulado de Chile' AND date = '2023-11-27'
);

-- 233. Propaganda y Publicidad - Impresión de 06 Millares A4 todo color offset tira y retira papel cpuche 115
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Impresión de 06 Millares A4 todo color offset tira y retira papel cpuche 115', 350.0, 'expense', 'Propaganda y Publicidad', '2023-11-27', 'Impresión de 06 Millares A4 todo color offset tira y retira papel cpuche 115'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Impresión de 06 Millares A4 todo color offset tira y retira papel cpuche 115' AND date = '2023-11-27'
);

-- 234. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 3.5, 'expense', 'Pasajes', '2023-11-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-11-28'
);

-- 235. Transportes Interprovinciales - Pasajes de Chimbote a Lima
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Lima', 40.0, 'expense', 'Transportes Interprovinciales', '2023-11-28', 'Pasajes de Chimbote a Lima'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Chimbote a Lima' AND date = '2023-11-28'
);

-- 236. Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte', 5.0, 'expense', 'Transportes Interprovinciales', '2023-11-28', 'Pago de Sisa por Terminal Plaza Norte'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pago de Sisa por Terminal Plaza Norte' AND date = '2023-11-28'
);

-- 237. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.2, 'expense', 'Viaticos', '2023-11-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-28'
);

-- 238. Trámites - Correo Certificado envio Carta Poder a Chile, para cobro de Finiquito
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Correo Certificado envio Carta Poder a Chile, para cobro de Finiquito', 26.0, 'expense', 'Trámites', '2023-11-28', 'Correo Certificado envio Carta Poder a Chile, para cobro de Finiquito'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Correo Certificado envio Carta Poder a Chile, para cobro de Finiquito' AND date = '2023-11-28'
);

-- 239. Materiales de Oficina  Compra de 01 Sobre Manila + 01 Lapicero
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina', 1.6, 'expense', 'Materiales de Oficina', '2023-11-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Oficina' AND date = '2023-11-28'
);

-- 240. Fotocopias - Copia de Carta Poder
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Fotocopias - Copia de Carta Poder', 2.0, 'expense', 'Fotocopias', '2023-11-28', 'Copia de Carta Poder'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Fotocopias - Copia de Carta Poder' AND date = '2023-11-28'
);

-- 241. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.5, 'expense', 'Viaticos', '2023-11-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-29'
);

-- 242. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-11-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-11-30'
);

-- 243. Propaganda y Publicidad - Pago en Municipalidad por Letrero Exterior
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago en Municipalidad por Letrero Exterior', 104.9, 'expense', 'Propaganda y Publicidad', '2023-11-30', 'Pago en Municipalidad por Letrero Exterior'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Pago en Municipalidad por Letrero Exterior' AND date = '2023-11-30'
);

-- 244. Trámites - Busqueda de Ficha RENIEC / Monica Habriela Delfin Yzaguirre
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Busqueda de Ficha RENIEC / Monica Habriela Delfin Yzaguirre', 4.5, 'expense', 'Trámites', '2023-11-30', 'Busqueda de Ficha RENIEC / Monica Habriela Delfin Yzaguirre'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Busqueda de Ficha RENIEC / Monica Habriela Delfin Yzaguirre' AND date = '2023-11-30'
);

-- 245. Llamadas Telefonicas -Recarga de Celular Claro 943378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 943378708', 5.0, 'expense', 'Llamadas Telefonicas', '2023-11-30', 'Recarga de Celular Claro 943378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Celular Claro 943378708' AND date = '2023-11-30'
);

-- 246. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2023-12-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-12-01'
);

-- 247. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.1, 'expense', 'Viaticos', '2023-12-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-01'
);

-- 248. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 11.5, 'expense', 'Viaticos', '2023-12-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-02'
);

-- 249. Equipos, Perifericos y Accesorios - Compra de 01 Cinta Asilante Electricos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Cinta Asilante Electricos', 3.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-12-02', 'Compra de 01 Cinta Asilante Electricos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Cinta Asilante Electricos' AND date = '2023-12-02'
);

-- 250. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2023-12-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-03'
);

-- 251. Compra de 01 Balon de Gas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 42.0, 'expense', 'Compra de 01 Balon de Gas', '2023-12-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de 01 Balon de Gas' AND date = '2023-12-03'
);

-- 252. Propaganda y Publicidad - Compra de 12 Packs de Tornillos + Capuchones + Arandelas Grandes, Medianas y Chicas + 01 Desarmador
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 12 Packs de Tornillos + Capuchones + Arandelas Grandes, Medianas y Chicas + 01 Desarmador', 40.0, 'expense', 'Propaganda y Publicidad', '2023-12-03', 'Compra de 12 Packs de Tornillos + Capuchones + Arandelas Grandes, Medianas y Chicas + 01 Desarmador'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Compra de 12 Packs de Tornillos + Capuchones + Arandelas Grandes, Medianas y Chicas + 01 Desarmador' AND date = '2023-12-03'
);

-- 253. Propaganda y Publicidad - Pago de Mano de Obra Instalacion de Lextrero Exterior de Verano 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago de Mano de Obra Instalacion de Lextrero Exterior de Verano 2024', 50.0, 'expense', 'Propaganda y Publicidad', '2023-12-03', 'Pago de Mano de Obra Instalacion de Lextrero Exterior de Verano 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Pago de Mano de Obra Instalacion de Lextrero Exterior de Verano 2024' AND date = '2023-12-03'
);

-- 254. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2023-12-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-12-04'
);

-- 255. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.5, 'expense', 'Viaticos', '2023-12-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-04'
);

-- 256. Prestamos a Terceros - Pasajes Recarga de Combustible / Cuellat G Gsutavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes Recarga de Combustible / Cuellat G Gsutavo A', 10.0, 'expense', 'Prestamos a Terceros', '2023-12-04', 'Pasajes Recarga de Combustible / Cuellat G Gsutavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes Recarga de Combustible / Cuellat G Gsutavo A' AND date = '2023-12-04'
);

-- 257. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2023-12-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-12-05'
);

-- 258. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 110.19999999999999, 'expense', 'Viaticos', '2023-12-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-05'
);

-- 259. Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP', 220.0, 'expense', 'Depositos Bancarios', '2023-12-05', 'Deposito en Cuenta Ahorros MN BCP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP' AND date = '2023-12-05'
);

-- 260. Propaganda y Publicidad - Refaccion de Letrero Exterior Verano 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Refaccion de Letrero Exterior Verano 2024', 35.0, 'expense', 'Propaganda y Publicidad', '2023-12-05', 'Refaccion de Letrero Exterior Verano 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Refaccion de Letrero Exterior Verano 2024' AND date = '2023-12-05'
);

-- 261. Equipos, Perifericos y Accesorios - Compra de 03 Fusibles para Estabilizadores
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 03 Fusibles para Estabilizadores', 3.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-12-05', 'Compra de 03 Fusibles para Estabilizadores'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 03 Fusibles para Estabilizadores' AND date = '2023-12-05'
);

-- 262. Prestamos a Terceros - Equipos, Perifericos y Accesorios / Mica para Casco de Motocicleta - Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Mica para Casco de Motocicleta - Cuellar G Gustavo A', 5.0, 'expense', 'Prestamos a Terceros', '2023-12-05', 'Equipos, Perifericos y Accesorios / Mica para Casco de Motocicleta - Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Mica para Casco de Motocicleta - Cuellar G Gustavo A' AND date = '2023-12-05'
);

-- 263. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-12-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-06'
);

-- 264. Propaganda y Publicidad - Compra de 12 Tarugos + 10 Arandelas Medianas + 10 Tornillos de 3"
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 12 Tarugos + 10 Arandelas Medianas + 10 Tornillos de 3"', 12.0, 'expense', 'Propaganda y Publicidad', '2023-12-06', 'Compra de 12 Tarugos + 10 Arandelas Medianas + 10 Tornillos de 3"'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Compra de 12 Tarugos + 10 Arandelas Medianas + 10 Tornillos de 3"' AND date = '2023-12-06'
);

-- 265. Propaganda y Publicidad - Compra de 04 Tarugos + 04 Arandelas Medianas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 04 Tarugos + 04 Arandelas Medianas', 5.5, 'expense', 'Propaganda y Publicidad', '2023-12-06', 'Compra de 04 Tarugos + 04 Arandelas Medianas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Compra de 04 Tarugos + 04 Arandelas Medianas' AND date = '2023-12-06'
);

-- 266. Propaganda y Publicidad - Pago de Mano de Obra Instalacion de Lextrero Exterior de Verano 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago de Mano de Obra Instalacion de Lextrero Exterior de Verano 2024', 33.5, 'expense', 'Propaganda y Publicidad', '2023-12-06', 'Pago de Mano de Obra Instalacion de Lextrero Exterior de Verano 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Pago de Mano de Obra Instalacion de Lextrero Exterior de Verano 2024' AND date = '2023-12-06'
);

-- 267. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 30.5, 'expense', 'Viaticos', '2023-12-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-07'
);

-- 268. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 8.5, 'expense', 'Viaticos', '2023-12-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-08'
);

-- 269. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.0, 'expense', 'Pasajes', '2023-12-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-12-09'
);

-- 270. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 12.0, 'expense', 'Viaticos', '2023-12-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-09'
);

-- 271. Llamadas Telefonicas -Recarga de Celular Claro 943378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 943378708', 5.0, 'expense', 'Llamadas Telefonicas', '2023-12-09', 'Recarga de Celular Claro 943378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Celular Claro 943378708' AND date = '2023-12-09'
);

-- 272. Equipos, Perifericos y Accesorios - Compra de 01 Bicicleta Usada
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Bicicleta Usada', 150.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-12-09', 'Compra de 01 Bicicleta Usada'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Bicicleta Usada' AND date = '2023-12-09'
);

-- 273. Equipos, Perifericos y Accesorios - Compra de 01 Aro 26" + 01 Camara para Rueda
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Aro 26" + 01 Camara para Rueda', 50.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-12-09', 'Compra de 01 Aro 26" + 01 Camara para Rueda'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Aro 26" + 01 Camara para Rueda' AND date = '2023-12-09'
);

-- 274. Equipos, Perifericos y Accesorios - Compra de 01 Aro 26" + 01 Descarrilador + Ampliacion Cadena + 01 Palanca Cambios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Aro 26" + 01 Descarrilador + Ampliacion Cadena + 01 Palanca Cambios', 35.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-12-09', 'Compra de 01 Aro 26" + 01 Descarrilador + Ampliacion Cadena + 01 Palanca Cambios'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Aro 26" + 01 Descarrilador + Ampliacion Cadena + 01 Palanca Cambios' AND date = '2023-12-09'
);

-- 275. Prestamos a Terceros - Equipos, Perifericos y Accesorios / Refaccion Rueda  + Mantenimiento Motocicleta - Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Refaccion Rueda  + Mantenimiento Motocicleta - Cuellar G Gustavo A', 105.0, 'expense', 'Prestamos a Terceros', '2023-12-09', 'Equipos, Perifericos y Accesorios / Refaccion Rueda  + Mantenimiento Motocicleta - Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Refaccion Rueda  + Mantenimiento Motocicleta - Cuellar G Gustavo A' AND date = '2023-12-09'
);

-- 276. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.0, 'expense', 'Viaticos', '2023-12-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-10'
);

-- 277. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-12-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-11'
);

-- 278. Propaganda y Publicidad - Colocacion de Mapa Nuevo Chimbote en Muro Vidrio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Colocacion de Mapa Nuevo Chimbote en Muro Vidrio', 21.8, 'expense', 'Propaganda y Publicidad', '2023-12-11', 'Colocacion de Mapa Nuevo Chimbote en Muro Vidrio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Colocacion de Mapa Nuevo Chimbote en Muro Vidrio' AND date = '2023-12-11'
);

-- 279. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.3, 'expense', 'Pasajes', '2023-12-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-12-12'
);

-- 280. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 126.69999999999999, 'expense', 'Viaticos', '2023-12-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-12'
);

-- 281. Prestamos a Terceros - Llamadas Telefonicas Recarga Celular / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Llamadas Telefonicas Recarga Celular / Cuellar G Gustavo A', 5.0, 'expense', 'Prestamos a Terceros', '2023-12-12', 'Llamadas Telefonicas Recarga Celular / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Llamadas Telefonicas Recarga Celular / Cuellar G Gustavo A' AND date = '2023-12-12'
);

-- 282. Prestamos a Terceros - Equipos, Perifericos y Accesorios / Refaccion Rueda  + Mantenimiento Motocicleta - Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Refaccion Rueda  + Mantenimiento Motocicleta - Cuellar G Gustavo A', 10.0, 'expense', 'Prestamos a Terceros', '2023-12-12', 'Equipos, Perifericos y Accesorios / Refaccion Rueda  + Mantenimiento Motocicleta - Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Refaccion Rueda  + Mantenimiento Motocicleta - Cuellar G Gustavo A' AND date = '2023-12-12'
);

-- 283. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-12-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-13'
);

-- 284. Equipos, Perifericos y Accesorios - Compra de 01 Cuchara para Helados + 01 Exprimidor de Limones
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Cuchara para Helados + 01 Exprimidor de Limones', 20.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-12-13', 'Compra de 01 Cuchara para Helados + 01 Exprimidor de Limones'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Cuchara para Helados + 01 Exprimidor de Limones' AND date = '2023-12-13'
);

-- 285. Gastos Medicos - Consulta Psiquiatria / Cuellar V Jorge
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Consulta Psiquiatria / Cuellar V Jorge', 15.0, 'expense', 'Gastos Medicos', '2023-12-13', 'Consulta Psiquiatria / Cuellar V Jorge'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Consulta Psiquiatria / Cuellar V Jorge' AND date = '2023-12-13'
);

-- 286. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-12-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-14'
);

-- 287. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-12-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-15'
);

-- 288. Prestamos a Terceros - Equipos, Perifericos y Accesorios / Compra + instalacion Rueda Motocicleta - Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Compra + instalacion Rueda Motocicleta - Cuellar G Gustavo A', 17.0, 'expense', 'Prestamos a Terceros', '2023-12-15', 'Equipos, Perifericos y Accesorios / Compra + instalacion Rueda Motocicleta - Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Equipos, Perifericos y Accesorios / Compra + instalacion Rueda Motocicleta - Cuellar G Gustavo A' AND date = '2023-12-15'
);

-- 289. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2023-12-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-16'
);

-- 290. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2023-12-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-17'
);

-- 291. Equipos, Perifericos y Accesorios - Compra de 04 Conectores RJ45 + 01 Caja Chiches 07 para Concreto
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 04 Conectores RJ45 + 01 Caja Chiches 07 para Concreto', 12.5, 'expense', 'Equipos, Perifericos y Accesorios', '2023-12-17', 'Compra de 04 Conectores RJ45 + 01 Caja Chiches 07 para Concreto'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 04 Conectores RJ45 + 01 Caja Chiches 07 para Concreto' AND date = '2023-12-17'
);

-- 292. Equipos, Perifericos y Accesorios - Reparacion de PCs
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Reparacion de PCs', 25.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-12-17', 'Reparacion de PCs'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Reparacion de PCs' AND date = '2023-12-17'
);

-- 293. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-12-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-18'
);

-- 294. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-12-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-19'
);

-- 295. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-12-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-20'
);

-- 296. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-12-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-21'
);

-- 297. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 66.64, 'expense', 'Viaticos', '2023-12-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-22'
);

-- 298. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.0, 'expense', 'Pasajes', '2023-12-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-12-23'
);

-- 299. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-12-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-23'
);

-- 300. Tributos por Pagar - Pago de IGV Nov 2023 / Nuevo RUS
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Nov 2023 / Nuevo RUS', 20.0, 'expense', 'Tributos por Pagar', '2023-12-23', 'Pago de IGV Nov 2023 / Nuevo RUS'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Tributos por Pagar - Pago de IGV Nov 2023 / Nuevo RUS' AND date = '2023-12-23'
);

-- 301. Prestamos a Terceros - Pasajes + Tramites + Esparcimiento / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes + Tramites + Esparcimiento / Cuellar G Gustavo A', 50.0, 'expense', 'Prestamos a Terceros', '2023-12-23', 'Pasajes + Tramites + Esparcimiento / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes + Tramites + Esparcimiento / Cuellar G Gustavo A' AND date = '2023-12-23'
);

-- 302. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 87.0, 'expense', 'Viaticos', '2023-12-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-24'
);

-- 303. Corte de Pelo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 7.0, 'expense', 'Corte de Pelo', '2023-12-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Corte de Pelo' AND date = '2023-12-24'
);

-- 304. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2023
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2023', 64.8, 'expense', 'Pago de Servicios Publicos', '2023-12-24', 'Pago Consumo de Energia Electrica Nov y Dic 2023'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2023' AND date = '2023-12-24'
);

-- 305. Pago de Servicios Publicos - Pago Consumo de Agua Potable Nov 2023 / Cuellar V Jorge E
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Nov 2023 / Cuellar V Jorge E', 25.2, 'expense', 'Pago de Servicios Publicos', '2023-12-24', 'Pago Consumo de Agua Potable Nov 2023 / Cuellar V Jorge E'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Nov 2023 / Cuellar V Jorge E' AND date = '2023-12-24'
);

-- 306. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.0, 'expense', 'Pasajes', '2023-12-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2023-12-25'
);

-- 307. Prestamos a Terceros - Gastos Medicos / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Gastos Medicos / Cuellar G Gustavo A', 50.0, 'expense', 'Prestamos a Terceros', '2023-12-25', 'Gastos Medicos / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Gastos Medicos / Cuellar G Gustavo A' AND date = '2023-12-25'
);

-- 308. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2023-12-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-29'
);

-- 309. Equipos, Perifericos y Accesorios - Compra de 01 Adaptador para Cable Power de Monitor Samsung Oddysey G9 50"
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Adaptador para Cable Power de Monitor Samsung Oddysey G9 50"', 3.0, 'expense', 'Equipos, Perifericos y Accesorios', '2023-12-30', 'Compra de 01 Adaptador para Cable Power de Monitor Samsung Oddysey G9 50"'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Adaptador para Cable Power de Monitor Samsung Oddysey G9 50"' AND date = '2023-12-30'
);

-- 310. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2023-12-31', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2023-12-31'
);

-- 311. Llamadas Telefonicas - Recarga Celular 9 43378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 5.0, 'expense', 'Llamadas Telefonicas', '2024-01-01', 'Recarga Celular 9 43378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 43378708' AND date = '2024-01-01'
);

-- 312. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 13.0, 'expense', 'Viaticos', '2024-01-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-03'
);

-- 313. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-01-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-04'
);

-- 314. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 7.0, 'expense', 'Pasajes', '2024-01-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-01-05'
);

-- 315. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 273.00000000000006, 'expense', 'Viaticos', '2024-01-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-05'
);

-- 316. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 7.3, 'expense', 'Viaticos', '2024-01-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-06'
);

-- 317. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-01-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-07'
);

-- 318. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-01-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-08'
);

-- 319. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-01-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-09'
);

-- 320. Equipos, Perifericos y Accesorios - Reparacion de MatherBoard + Cambio 02 Bisagras Laptop HP GT 240
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Reparacion de MatherBoard + Cambio 02 Bisagras Laptop HP GT 240', 250.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-01-09', 'Reparacion de MatherBoard + Cambio 02 Bisagras Laptop HP GT 240'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Reparacion de MatherBoard + Cambio 02 Bisagras Laptop HP GT 240' AND date = '2024-01-09'
);

-- 321. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.5, 'expense', 'Viaticos', '2024-01-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-10'
);

-- 322. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-01-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-11'
);

-- 323. Pago de Servicios Publicos - Pago Consumo de Agua Potable Dic 2023
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Dic 2023', 5.2, 'expense', 'Pago de Servicios Publicos', '2024-01-11', 'Pago Consumo de Agua Potable Dic 2023'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Dic 2023' AND date = '2024-01-11'
);

-- 324. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2023
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2023', 70.3, 'expense', 'Pago de Servicios Publicos', '2024-01-11', 'Pago Consumo de Energia Electrica Nov y Dic 2023'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Nov y Dic 2023' AND date = '2024-01-11'
);

-- 325. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.2, 'expense', 'Ajuste por Diferencia', '2024-01-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2024-01-12'
);

-- 326. Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP / Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP / Cuellar V Jorge Eduardo', 1350.0, 'expense', 'Depositos Bancarios', '2024-01-19', 'Deposito en Cuenta Ahorros MN BCP / Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP / Cuellar V Jorge Eduardo' AND date = '2024-01-19'
);

-- 327. Gastos Medicos - 01 Mascarilla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - 01 Mascarilla', 0.5, 'expense', 'Gastos Medicos', '2024-01-19', '01 Mascarilla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - 01 Mascarilla' AND date = '2024-01-19'
);

-- 328. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-01-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-20'
);

-- 329. Viaticos - Compra de 01 Paquete Fosforos + Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Paquete Fosforos + Pan', 3.5, 'expense', 'Viaticos', '2024-01-20', 'Compra de 01 Paquete Fosforos + Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Paquete Fosforos + Pan' AND date = '2024-01-20'
);

-- 330. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 9.5, 'expense', 'Viaticos', '2024-01-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-21'
);

-- 331. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.5, 'expense', 'Viaticos', '2024-01-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-22'
);

-- 332. Tributos por Pagar - Pago de IGV Dic 2023 / Nuevo RUS
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Dic 2023 / Nuevo RUS', 20.0, 'expense', 'Tributos por Pagar', '2024-01-22', 'Pago de IGV Dic 2023 / Nuevo RUS'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Tributos por Pagar - Pago de IGV Dic 2023 / Nuevo RUS' AND date = '2024-01-22'
);

-- 333. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 1.0, 'expense', 'Pasajes', '2024-01-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-01-23'
);

-- 334. Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo', 530.0, 'expense', 'Depositos Bancarios', '2024-01-23', 'Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Depositos en Cta Ahorros M/N Cuellar V Jorge Eduardo' AND date = '2024-01-23'
);

-- 335. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 165.0, 'expense', 'Viaticos', '2024-01-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-25'
);

-- 336. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-01-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-26'
);

-- 337. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.8, 'expense', 'Viaticos', '2024-01-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-27'
);

-- 338. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.0, 'expense', 'Viaticos', '2024-01-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-28'
);

-- 339. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-01-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-29'
);

-- 340. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-01-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-30'
);

-- 341. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.0, 'expense', 'Viaticos', '2024-01-31', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-01-31'
);

-- 342. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-02-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-01'
);

-- 343. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.5, 'expense', 'Viaticos', '2024-02-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-02'
);

-- 344. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-02-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-03'
);

-- 345. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2024-02-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-04'
);

-- 346. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-02-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-05'
);

-- 347. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.0, 'expense', 'Viaticos', '2024-02-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-06'
);

-- 348. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-02-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-07'
);

-- 349. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2024-02-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-08'
);

-- 350. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.2, 'expense', 'Ajuste por Diferencia', '2024-02-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2024-02-08'
);

-- 351. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 21.3, 'expense', 'Viaticos', '2024-02-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-09'
);

-- 352. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-02-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-10'
);

-- 353. Equipos, Perifericos y Accesorios - Compra de 20 mts Cable UTP Cat 5 + 02 Conectores BNC
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 20 mts Cable UTP Cat 5 + 02 Conectores BNC', 22.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-02-13', 'Compra de 20 mts Cable UTP Cat 5 + 02 Conectores BNC'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 20 mts Cable UTP Cat 5 + 02 Conectores BNC' AND date = '2024-02-13'
);

-- 354. Viaticos - Compra de 02 Gelatinas 120 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Gelatinas 120 gr', 7.6, 'expense', 'Viaticos', '2024-02-14', 'Compra de 02 Gelatinas 120 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 02 Gelatinas 120 gr' AND date = '2024-02-14'
);

-- 355. Pago de Servicios Publicos - Pago Consumo de Agua Potable Ene 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Ene 2024', 4.4, 'expense', 'Pago de Servicios Publicos', '2024-02-14', 'Pago Consumo de Agua Potable Ene 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Ene 2024' AND date = '2024-02-14'
);

-- 356. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Dic 2023 y Ene 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Dic 2023 y Ene 2024', 78.9, 'expense', 'Pago de Servicios Publicos', '2024-02-14', 'Pago Consumo de Energia Electrica Dic 2023 y Ene 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Dic 2023 y Ene 2024' AND date = '2024-02-14'
);

-- 357. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 8.0, 'expense', 'Viaticos', '2024-02-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-15'
);

-- 358. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.0, 'expense', 'Viaticos', '2024-02-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-16'
);

-- 359. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.0, 'expense', 'Pasajes', '2024-02-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-02-17'
);

-- 360. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 192.4, 'expense', 'Viaticos', '2024-02-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-17'
);

-- 361. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 121.80000000000001, 'expense', 'Materiales de Limpieza', '2024-02-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2024-02-17'
);

-- 362. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-02-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-18'
);

-- 363. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.0, 'expense', 'Viaticos', '2024-02-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-20'
);

-- 364. Articulos Personales - Copia de 03 llaves Puertas de Azotea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Copia de 03 llaves Puertas de Azotea', 9.0, 'expense', 'Articulos Personales', '2024-02-20', 'Copia de 03 llaves Puertas de Azotea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Copia de 03 llaves Puertas de Azotea' AND date = '2024-02-20'
);

-- 365. Habilitacion de Infraestructura - Compra de Materiales Electrcios para 2do y 3er Nivel + Pozo a Tierra
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales Electrcios para 2do y 3er Nivel + Pozo a Tierra', 360.0, 'expense', 'Habilitacion de Infraestructura', '2024-02-20', 'Compra de Materiales Electrcios para 2do y 3er Nivel + Pozo a Tierra'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Materiales Electrcios para 2do y 3er Nivel + Pozo a Tierra' AND date = '2024-02-20'
);

-- 366. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.0, 'expense', 'Pasajes', '2024-02-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-02-21'
);

-- 367. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-02-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-21'
);

-- 368. Tributos por Pagar - Pago de IGV Ene 2024 / Nuevo RUS
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Ene 2024 / Nuevo RUS', 20.0, 'expense', 'Tributos por Pagar', '2024-02-21', 'Pago de IGV Ene 2024 / Nuevo RUS'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Tributos por Pagar - Pago de IGV Ene 2024 / Nuevo RUS' AND date = '2024-02-21'
);

-- 369. Equipos, Perifericos y Accesorios - 01 Cable USB para Smartphone
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - 01 Cable USB para Smartphone', 10.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-02-21', '01 Cable USB para Smartphone'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - 01 Cable USB para Smartphone' AND date = '2024-02-21'
);

-- 370. Habilitacion de Infraestructura - Compra de Materiales Electrcios para 2do y 3er Nivel + Pozo a Tierra
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Materiales Electrcios para 2do y 3er Nivel + Pozo a Tierra', 407.5, 'expense', 'Habilitacion de Infraestructura', '2024-02-21', 'Compra de Materiales Electrcios para 2do y 3er Nivel + Pozo a Tierra'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Materiales Electrcios para 2do y 3er Nivel + Pozo a Tierra' AND date = '2024-02-21'
);

-- 371. Habilitacion de Infraestructura - Pago de Mano de Obra 02 Electricistas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra 02 Electricistas', 250.0, 'expense', 'Habilitacion de Infraestructura', '2024-02-21', 'Pago de Mano de Obra 02 Electricistas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra 02 Electricistas' AND date = '2024-02-21'
);

-- 372. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.8, 'expense', 'Viaticos', '2024-02-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-22'
);

-- 373. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 44.400000000000006, 'expense', 'Viaticos', '2024-02-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-23'
);

-- 374. Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo', 7.0, 'expense', 'Prestamos a Terceros', '2024-02-23', 'Pasajes / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes / Cuellar G Gustavo Adolfo' AND date = '2024-02-23'
);

-- 375. Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP', 500.0, 'expense', 'Depositos Bancarios', '2024-02-23', 'Deposito en Cuenta Ahorros MN BCP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cuenta Ahorros MN BCP' AND date = '2024-02-23'
);

-- 376. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-02-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-26'
);

-- 377. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-02-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-27'
);

-- 378. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.5, 'expense', 'Viaticos', '2024-02-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-28'
);

-- 379. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-02-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-02-29'
);

-- 380. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-01'
);

-- 381. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 40.4, 'expense', 'Viaticos', '2024-03-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-02'
);

-- 382. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 6.3, 'expense', 'Viaticos', '2024-03-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-03'
);

-- 383. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 28.4, 'expense', 'Viaticos', '2024-03-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-04'
);

-- 384. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-05'
);

-- 385. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.8, 'expense', 'Viaticos', '2024-03-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-06'
);

-- 386. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 57.8, 'expense', 'Viaticos', '2024-03-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-07'
);

-- 387. Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2024', 9.6, 'expense', 'Pago de Servicios Publicos', '2024-03-07', 'Pago Consumo de Agua Potable Feb 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2024' AND date = '2024-03-07'
);

-- 388. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb y Mar 2023
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb y Mar 2023', 84.2, 'expense', 'Pago de Servicios Publicos', '2024-03-07', 'Pago Consumo de Energia Electrica Feb y Mar 2023'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb y Mar 2023' AND date = '2024-03-07'
);

-- 389. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 14.5, 'expense', 'Viaticos', '2024-03-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-09'
);

-- 390. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.2, 'expense', 'Ajuste por Diferencia', '2024-03-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2024-03-09'
);

-- 391. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-10'
);

-- 392. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.5, 'expense', 'Viaticos', '2024-03-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-11'
);

-- 393. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-12'
);

-- 394. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-13'
);

-- 395. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 208.8, 'expense', 'Viaticos', '2024-03-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-14'
);

-- 396. Materiales de Limpieza - 01 Rollo Papel Toalla + 01 Paquete 100 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Rollo Papel Toalla + 01 Paquete 100 Unds', 3.8, 'expense', 'Materiales de Limpieza', '2024-03-14', '01 Rollo Papel Toalla + 01 Paquete 100 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Rollo Papel Toalla + 01 Paquete 100 Unds' AND date = '2024-03-14'
);

-- 397. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-15'
);

-- 398. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-16'
);

-- 399. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-17'
);

-- 400. Compra de 01 Balon de Gas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 52.0, 'expense', 'Compra de 01 Balon de Gas', '2024-03-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de 01 Balon de Gas' AND date = '2024-03-17'
);

-- 401. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-18'
);

-- 402. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-19'
);

-- 403. Tributos por Pagar - Pago de IGV Feb 2024 / Nuevo RUS
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Feb 2024 / Nuevo RUS', 20.0, 'expense', 'Tributos por Pagar', '2024-03-19', 'Pago de IGV Feb 2024 / Nuevo RUS'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Tributos por Pagar - Pago de IGV Feb 2024 / Nuevo RUS' AND date = '2024-03-19'
);

-- 404. Articulos Personales - Compra de 01 Licuadora Oster base Metalica
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Licuadora Oster base Metalica', 300.0, 'expense', 'Articulos Personales', '2024-03-19', 'Compra de 01 Licuadora Oster base Metalica'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Licuadora Oster base Metalica' AND date = '2024-03-19'
);

-- 405. Prestamos a Terceros / Internet - Pago de Plan Claro 400 Mb Internet Home + Internet Smartphone / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Claro 400 Mb Internet Home + Internet Smartphone / Cuellar G Gustavo Adolfo', 30.0, 'expense', 'Internet', '2024-03-19', 'Pago de Plan Claro 400 Mb Internet Home + Internet Smartphone / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Plan Claro 400 Mb Internet Home + Internet Smartphone / Cuellar G Gustavo Adolfo' AND date = '2024-03-19'
);

-- 406. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-20'
);

-- 407. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.0, 'expense', 'Viaticos', '2024-03-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-21'
);

-- 408. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 250.0, 'expense', 'Depositos Bancarios', '2024-03-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2024-03-21'
);

-- 409. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 25.0, 'expense', 'Viaticos', '2024-03-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-22'
);

-- 410. Materiales de Limpieza - 01 Rollo Papel Toalla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Rollo Papel Toalla', 2.5, 'expense', 'Materiales de Limpieza', '2024-03-22', '01 Rollo Papel Toalla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Rollo Papel Toalla' AND date = '2024-03-22'
);

-- 411. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2024-03-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-03-23'
);

-- 412. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-23'
);

-- 413. Depositos Bancarios - Deposito en Cta Ahorros MN BCP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros MN BCP', 500.0, 'expense', 'Depositos Bancarios', '2024-03-23', 'Deposito en Cta Ahorros MN BCP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros MN BCP' AND date = '2024-03-23'
);

-- 414. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-24'
);

-- 415. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-03-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-25'
);

-- 416. Articulos Personales - Compra de 01Hervidor Electrico 1,80 Lt
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01Hervidor Electrico 1,80 Lt', 28.0, 'expense', 'Articulos Personales', '2024-03-25', 'Compra de 01Hervidor Electrico 1,80 Lt'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01Hervidor Electrico 1,80 Lt' AND date = '2024-03-25'
);

-- 417. Equipos, Perifericos y Accesorios - Pago a Cuenta Disco Duro Kingston 4 Tb Nvme2
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago a Cuenta Disco Duro Kingston 4 Tb Nvme2', 300.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-03-25', 'Pago a Cuenta Disco Duro Kingston 4 Tb Nvme2'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago a Cuenta Disco Duro Kingston 4 Tb Nvme2' AND date = '2024-03-25'
);

-- 418. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 11.5, 'expense', 'Viaticos', '2024-03-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-26'
);

-- 419. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-03-27', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-27'
);

-- 420. Articulos Personales - Compea 12 Ganchos para Cortinas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compea 12 Ganchos para Cortinas', 2.0, 'expense', 'Articulos Personales', '2024-03-27', 'Compea 12 Ganchos para Cortinas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compea 12 Ganchos para Cortinas' AND date = '2024-03-27'
);

-- 421. Articulos Personales - Pago de Mano de Obra / Colocacion de 02 Rieles para Cortinas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Pago de Mano de Obra / Colocacion de 02 Rieles para Cortinas', 20.0, 'expense', 'Articulos Personales', '2024-03-27', 'Pago de Mano de Obra / Colocacion de 02 Rieles para Cortinas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Pago de Mano de Obra / Colocacion de 02 Rieles para Cortinas' AND date = '2024-03-27'
);

-- 422. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.5, 'expense', 'Viaticos', '2024-03-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-03-28'
);

-- 423. Equipos, Perifericos y Accesorios - Pago Saldo Pendiente Duro Kingston 4 Tb Nvme2
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago Saldo Pendiente Duro Kingston 4 Tb Nvme2', 500.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-03-28', 'Pago Saldo Pendiente Duro Kingston 4 Tb Nvme2'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago Saldo Pendiente Duro Kingston 4 Tb Nvme2' AND date = '2024-03-28'
);

-- 424. Equipos, Perifericos y Accesorios - Pago Saldo Pendiente Duro Kingston 4 Tb Nvme2
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago Saldo Pendiente Duro Kingston 4 Tb Nvme2', 300.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-03-28', 'Pago Saldo Pendiente Duro Kingston 4 Tb Nvme2'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago Saldo Pendiente Duro Kingston 4 Tb Nvme2' AND date = '2024-03-28'
);

-- 425. Materiales de Limpieza . Compra de 01 Kit de Limpieza para PCs
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 10.0, 'expense', 'Materiales de Limpieza', '2024-03-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2024-03-28'
);

-- 426. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.1, 'expense', 'Ajuste por Diferencia', '2024-03-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2024-03-28'
);

-- 427. Viaticos - Pan + 01 Pizza Mediana
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + 01 Pizza Mediana', 13.5, 'expense', 'Viaticos', '2024-03-29', 'Pan + 01 Pizza Mediana'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan + 01 Pizza Mediana' AND date = '2024-03-29'
);

-- 428. Viaticos - Compra de 03 Packs Galletas + 01 Bolsa Plastica
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Packs Galletas + 01 Bolsa Plastica', 10.399999999999999, 'expense', 'Viaticos', '2024-04-01', 'Compra de 03 Packs Galletas + 01 Bolsa Plastica'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 03 Packs Galletas + 01 Bolsa Plastica' AND date = '2024-04-01'
);

-- 429. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 58.8, 'expense', 'Materiales de Limpieza', '2024-04-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2024-04-01'
);

-- 430. Materiales de Oficina - Compra 500 Hojas A4 75 gr.
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - Compra 500 Hojas A4 75 gr.', 11.5, 'expense', 'Materiales de Oficina', '2024-04-01', 'Compra 500 Hojas A4 75 gr.'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Oficina - Compra 500 Hojas A4 75 gr.' AND date = '2024-04-01'
);

-- 431. Equipos, Perifericos y Accesorios - Compra de 01 Aro de Seguridad para Bicicleta
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Aro de Seguridad para Bicicleta', 15.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-04-01', 'Compra de 01 Aro de Seguridad para Bicicleta'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Aro de Seguridad para Bicicleta' AND date = '2024-04-01'
);

-- 432. Trámites - Reserva de Nombre ante SUNARP / EducaMedia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Reserva de Nombre ante SUNARP / EducaMedia', 24.6, 'expense', 'Trámites', '2024-04-01', 'Reserva de Nombre ante SUNARP / EducaMedia'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Reserva de Nombre ante SUNARP / EducaMedia' AND date = '2024-04-01'
);

-- 433. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-04-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-02'
);

-- 434. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 7.0, 'expense', 'Viaticos', '2024-04-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-05'
);

-- 435. Viaticos - 01 Bebida 03 Lts + 01 Sandwich
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Bebida 03 Lts + 01 Sandwich', 21.5, 'expense', 'Viaticos', '2024-04-06', '01 Bebida 03 Lts + 01 Sandwich'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Bebida 03 Lts + 01 Sandwich' AND date = '2024-04-06'
);

-- 436. Llamadas Telefonicas - Recarga Celular 9 43378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 3.0, 'expense', 'Llamadas Telefonicas', '2024-04-06', 'Recarga Celular 9 43378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 43378708' AND date = '2024-04-06'
);

-- 437. Articulos Personales - Compra de 01 Tubo Galvanizado 02 x 02 x 1,50
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Tubo Galvanizado 02 x 02 x 1,50', 80.0, 'expense', 'Articulos Personales', '2024-04-06', 'Compra de 01 Tubo Galvanizado 02 x 02 x 1,50'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Tubo Galvanizado 02 x 02 x 1,50' AND date = '2024-04-06'
);

-- 438. Articulos Personales - Compra de 04 Bisagras Metalicas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 04 Bisagras Metalicas', 8.0, 'expense', 'Articulos Personales', '2024-04-06', 'Compra de 04 Bisagras Metalicas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 04 Bisagras Metalicas' AND date = '2024-04-06'
);

-- 439. Articulos Personales - Compra de Soldadura Facilito 500 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de Soldadura Facilito 500 gr', 7.5, 'expense', 'Articulos Personales', '2024-04-06', 'Compra de Soldadura Facilito 500 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de Soldadura Facilito 500 gr' AND date = '2024-04-06'
);

-- 440. Articulos Personales - Pago de Mano de Obra / Instalacion de 04 Cordeles de Acero Galvanizado con Soportes Batientes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Pago de Mano de Obra / Instalacion de 04 Cordeles de Acero Galvanizado con Soportes Batientes', 260.0, 'expense', 'Articulos Personales', '2024-04-06', 'Pago de Mano de Obra / Instalacion de 04 Cordeles de Acero Galvanizado con Soportes Batientes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Pago de Mano de Obra / Instalacion de 04 Cordeles de Acero Galvanizado con Soportes Batientes' AND date = '2024-04-06'
);

-- 441. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.5, 'expense', 'Viaticos', '2024-04-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-07'
);

-- 442. Viaticos - Pan + 01 Bebida 03 Lts + 01 Arroz Chaufa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + 01 Bebida 03 Lts + 01 Arroz Chaufa', 19.0, 'expense', 'Viaticos', '2024-04-08', 'Pan + 01 Bebida 03 Lts + 01 Arroz Chaufa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan + 01 Bebida 03 Lts + 01 Arroz Chaufa' AND date = '2024-04-08'
);

-- 443. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2024-04-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-09'
);

-- 444. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 18.0, 'expense', 'Viaticos', '2024-04-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-10'
);

-- 445. Materiales de Limpieza - 01 Lejia Color
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Lejia Color', 4.2, 'expense', 'Materiales de Limpieza', '2024-04-10', '01 Lejia Color'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Lejia Color' AND date = '2024-04-10'
);

-- 446. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.5, 'expense', 'Viaticos', '2024-04-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-11'
);

-- 447. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 9.3, 'expense', 'Viaticos', '2024-04-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-12'
);

-- 448. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.1, 'expense', 'Ajuste por Diferencia', '2024-04-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2024-04-12'
);

-- 449. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 0.5, 'expense', 'Viaticos', '2024-04-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-13'
);

-- 450. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-04-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-14'
);

-- 451. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-04-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-15'
);

-- 452. Trámites - Compra de Libor de Actas 200 Kjs + Registro de Asociados 100 Hjs
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Compra de Libor de Actas 200 Kjs + Registro de Asociados 100 Hjs', 27.3, 'expense', 'Trámites', '2024-04-15', 'Compra de Libor de Actas 200 Kjs + Registro de Asociados 100 Hjs'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Compra de Libor de Actas 200 Kjs + Registro de Asociados 100 Hjs' AND date = '2024-04-15'
);

-- 453. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-04-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-16'
);

-- 454. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 5.0, 'expense', 'Viaticos', '2024-04-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-17'
);

-- 455. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 6.0, 'expense', 'Viaticos', '2024-04-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-18'
);

-- 456. Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2024', 11.5, 'expense', 'Pago de Servicios Publicos', '2024-04-18', 'Pago Consumo de Agua Potable Feb 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2024' AND date = '2024-04-18'
);

-- 457. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb y Mar 2023
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb y Mar 2023', 82.2, 'expense', 'Pago de Servicios Publicos', '2024-04-18', 'Pago Consumo de Energia Electrica Feb y Mar 2023'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb y Mar 2023' AND date = '2024-04-18'
);

-- 458. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 0.5, 'expense', 'Pasajes', '2024-04-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2024-04-19'
);

-- 459. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 152.5, 'expense', 'Viaticos', '2024-04-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-19'
);

-- 460. Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo', 400.0, 'expense', 'Depositos Bancarios', '2024-04-19', 'Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo' AND date = '2024-04-19'
);

-- 461. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-04-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-22'
);

-- 462. Devolucion de Prestamos - Gutierrez Emily
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Gutierrez Emily', 2.0, 'expense', 'Devolucion de Prestamos', '2024-04-22', 'Gutierrez Emily'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Gutierrez Emily' AND date = '2024-04-22'
);

-- 463. Viaticos - Pan + Ajo Molido
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + Ajo Molido', 5.0, 'expense', 'Viaticos', '2024-04-23', 'Pan + Ajo Molido'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan + Ajo Molido' AND date = '2024-04-23'
);

-- 464. Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo', 740.0, 'expense', 'Depositos Bancarios', '2024-04-23', 'Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo' AND date = '2024-04-23'
);

-- 465. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-04-24', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-24'
);

-- 466. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-04-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-25'
);

-- 467. Prestamos a Terceros - Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Cuellar G Gustavo Adolfo', 20.0, 'expense', 'Prestamos a Terceros', '2024-04-25', 'Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Cuellar G Gustavo Adolfo' AND date = '2024-04-25'
);

-- 468. Articulos Personales - Compra de 01Hervidor Electrico 1,80 Lt Pueso Mcod Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01Hervidor Electrico 1,80 Lt Pueso Mcod Bs As', 25.0, 'expense', 'Articulos Personales', '2024-04-27', 'Compra de 01Hervidor Electrico 1,80 Lt Pueso Mcod Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01Hervidor Electrico 1,80 Lt Pueso Mcod Bs As' AND date = '2024-04-27'
);

-- 469. Viaticos - Pan + 01 Café en Sobre 50 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan + 01 Café en Sobre 50 gr', 9.0, 'expense', 'Viaticos', '2024-04-28', 'Pan + 01 Café en Sobre 50 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan + 01 Café en Sobre 50 gr' AND date = '2024-04-28'
);

-- 470. Tributos por Pagar - Pago de IGV Mar 2024 / Nuevo RUS
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Tributos por Pagar - Pago de IGV Mar 2024 / Nuevo RUS', 20.0, 'expense', 'Tributos por Pagar', '2024-04-29', 'Pago de IGV Mar 2024 / Nuevo RUS'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Tributos por Pagar - Pago de IGV Mar 2024 / Nuevo RUS' AND date = '2024-04-29'
);

-- 471. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-04-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-04-30'
);

-- 472. Materiales de Oficina - Compra de Tinta Negra 110 ml para Printer Epson L120
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Oficina - Compra de Tinta Negra 110 ml para Printer Epson L120', 13.0, 'expense', 'Materiales de Oficina', '2024-04-30', 'Compra de Tinta Negra 110 ml para Printer Epson L120'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Oficina - Compra de Tinta Negra 110 ml para Printer Epson L120' AND date = '2024-04-30'
);

-- 473. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-05-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-01'
);

-- 474. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.5, 'expense', 'Viaticos', '2024-05-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-02'
);

-- 475. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-05-03', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-03'
);

-- 476. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-05-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-04'
);

-- 477. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.0, 'expense', 'Viaticos', '2024-05-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-05'
);

-- 478. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-05-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-06'
);

-- 479. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-05-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-07'
);

-- 480. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-05-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-08'
);

-- 481. Viaticos - Compra de Pan + 01 Sandwich Hamburguesa c/. Tocino + Rodaja Piña
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 01 Sandwich Hamburguesa c/. Tocino + Rodaja Piña', 19.0, 'expense', 'Viaticos', '2024-05-09', 'Compra de Pan + 01 Sandwich Hamburguesa c/. Tocino + Rodaja Piña'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 01 Sandwich Hamburguesa c/. Tocino + Rodaja Piña' AND date = '2024-05-09'
);

-- 482. Pago de Servicios Publicos - Pago Consumo de Agua Potable Abr 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Abr 2024', 7.9, 'expense', 'Pago de Servicios Publicos', '2024-05-09', 'Pago Consumo de Agua Potable Abr 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Abr 2024' AND date = '2024-05-09'
);

-- 483. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Mar y Abr 2024
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Mar y Abr 2024', 84.0, 'expense', 'Pago de Servicios Publicos', '2024-05-09', 'Pago Consumo de Energia Electrica Mar y Abr 2024'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Mar y Abr 2024' AND date = '2024-05-09'
);

-- 484. Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo', 300.0, 'expense', 'Depositos Bancarios', '2024-05-09', 'Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N Cuellar V Jorge Eduardo' AND date = '2024-05-09'
);

-- 485. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 3.0, 'expense', 'Viaticos', '2024-05-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-10'
);

-- 486. Trámites - Reserva de Nombre ante SUNARP / EducaMedia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Reserva de Nombre ante SUNARP / EducaMedia', 24.6, 'expense', 'Trámites', '2024-05-10', 'Reserva de Nombre ante SUNARP / EducaMedia'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Reserva de Nombre ante SUNARP / EducaMedia' AND date = '2024-05-10'
);

-- 487. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 549.4, 'expense', 'Viaticos', '2024-05-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-11'
);

-- 488. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.0, 'expense', 'Viaticos', '2024-05-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-12'
);

-- 489. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-05-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-13'
);

-- 490. Llamadas Telefonicas -Recarga de Celular Claro 943378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 943378708', 5.0, 'expense', 'Llamadas Telefonicas', '2024-05-13', 'Recarga de Celular Claro 943378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Celular Claro 943378708' AND date = '2024-05-13'
);

-- 491. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-05-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-14'
);

-- 492. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2024-05-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-15'
);

-- 493. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2024-05-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-16'
);

-- 494. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 390.3999999999999, 'expense', 'Viaticos', '2024-05-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-17'
);

-- 495. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 39.5, 'expense', 'Materiales de Limpieza', '2024-05-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2024-05-17'
);

-- 496. Compra de 01 Balon de Gas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 57.0, 'expense', 'Compra de 01 Balon de Gas', '2024-05-17', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de 01 Balon de Gas' AND date = '2024-05-17'
);

-- 497. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.5, 'expense', 'Viaticos', '2024-05-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2024-05-18'
);

-- 498. Gastos Medicos - Compra de 02 Sal de Andrews
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 02 Sal de Andrews', 1.2, 'expense', 'Gastos Medicos', '2024-05-20', 'Compra de 02 Sal de Andrews'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra de 02 Sal de Andrews' AND date = '2024-05-20'
);

-- 499. Equipos, Perifericos y Accesorios - Pago de 04 Cuotas de Celular de Tercero / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago de 04 Cuotas de Celular de Tercero / Cuellar G Gustavo Adolfo', 500.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-05-20', 'Pago de 04 Cuotas de Celular de Tercero / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago de 04 Cuotas de Celular de Tercero / Cuellar G Gustavo Adolfo' AND date = '2024-05-20'
);

-- 500. Equipos, Perifericos y Accesorios - Pago de 04 Cuotas de Celular de Tercero / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago de 04 Cuotas de Celular de Tercero / Cuellar G Gustavo Adolfo', 300.0, 'expense', 'Equipos, Perifericos y Accesorios', '2024-05-20', 'Pago de 04 Cuotas de Celular de Tercero / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago de 04 Cuotas de Celular de Tercero / Cuellar G Gustavo Adolfo' AND date = '2024-05-20'
);
