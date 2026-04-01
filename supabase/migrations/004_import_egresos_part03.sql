-- SQL Script para agregar transacciones de egresos (Lote 3/6)
-- Generado: 2026-03-31
--
-- IMPORTANTE: Reemplaza 'ad25f1b8-2247-45b4-9b12-e6991fb71899' con tu UUID real
--
-- Transacciones: 1001 - 1500
-- Total en este lote: 500

-- Transacciones de tipo 'expense' (gastos)
--------------------------------------------------

-- 1001. Internet - Pagp de Cuota Mensual Win
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Cuota Mensual Win', 69.0, 'expense', 'Internet', '2025-02-19', 'Pagp de Cuota Mensual Win'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pagp de Cuota Mensual Win' AND date = '2025-02-19'
);

-- 1002. Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo', 10.0, 'expense', 'Internet', '2025-02-19', 'Pago de Youtube Premium Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo' AND date = '2025-02-19'
);

-- 1003. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-02-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-02-20'
);

-- 1004. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 140.0, 'expense', 'Depositos Bancarios', '2025-02-20', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-02-20'
);

-- 1005. Combustibles Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-02-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-02-20'
);

-- 1006. Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 195.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 195.00.=', 195.0, 'expense', 'Pago de Remuneraciones', '2025-02-20', 'Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 195.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 195.00.=' AND date = '2025-02-20'
);

-- 1007. Viaticos - Compra de Pan + Café
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + Café', 5.0, 'expense', 'Viaticos', '2025-02-21', 'Compra de Pan + Café'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + Café' AND date = '2025-02-21'
);

-- 1008. Equipos, Perifericos y Accesorios -Reparaciones de Manubrio + Fijacion Patente + Fijacion Tubo de Escape Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Reparaciones de Manubrio + Fijacion Patente + Fijacion Tubo de Escape Moto Boxer 150', 10.3, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-21', 'Reparaciones de Manubrio + Fijacion Patente + Fijacion Tubo de Escape Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Reparaciones de Manubrio + Fijacion Patente + Fijacion Tubo de Escape Moto Boxer 150' AND date = '2025-02-21'
);

-- 1009. Depositos Bancarios - Deposito 03 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito 03 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2025', 320.0, 'expense', 'Depositos Bancarios', '2025-02-21', 'Deposito 03 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito 03 Cuota Mensual de Deposito Plazo Fijo Financiera Compartamos_2024_2025' AND date = '2025-02-21'
);

-- 1010. Equipos, Perifericos y Accesorios -Soporte de Espejo Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Soporte de Espejo Moto Boxer 150', 10.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-21', 'Soporte de Espejo Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Soporte de Espejo Moto Boxer 150' AND date = '2025-02-21'
);

-- 1011. Articulos Personales - Compra de 02 cortauñas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 02 cortauñas', 4.5, 'expense', 'Articulos Personales', '2025-02-21', 'Compra de 02 cortauñas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 02 cortauñas' AND date = '2025-02-21'
);

-- 1012. Viaticos - Compra de 02 Canchas + Zanahorias 01 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Canchas + Zanahorias 01 Kg', 5.0, 'expense', 'Viaticos', '2025-02-22', 'Compra de 02 Canchas + Zanahorias 01 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 02 Canchas + Zanahorias 01 Kg' AND date = '2025-02-22'
);

-- 1013. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ene y Feb 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ene y Feb 2025', 95.3, 'expense', 'Pago de Servicios Publicos', '2025-02-22', 'Pago Consumo de Energia Electrica Ene y Feb 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Ene y Feb 2025' AND date = '2025-02-22'
);

-- 1014. Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2025', 3.4, 'expense', 'Pago de Servicios Publicos', '2025-02-22', 'Pago Consumo de Agua Potable Feb 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Feb 2025' AND date = '2025-02-22'
);

-- 1015. Depositos Bancarios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios', 0.5, 'expense', 'Depositos Bancarios', '2025-02-22', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios' AND date = '2025-02-22'
);

-- 1016. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 80.0, 'expense', 'Depositos Bancarios', '2025-02-22', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-02-22'
);

-- 1017. Habilitacion de Infraestructura - Compra de Bolsa de Empaste para Paredes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Bolsa de Empaste para Paredes', 6.0, 'expense', 'Habilitacion de Infraestructura', '2025-02-23', 'Compra de Bolsa de Empaste para Paredes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Bolsa de Empaste para Paredes' AND date = '2025-02-23'
);

-- 1018. Habilitacion de Infraestructura - Compra de 01 Lija para paredes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Lija para paredes', 2.0, 'expense', 'Habilitacion de Infraestructura', '2025-02-23', 'Compra de 01 Lija para paredes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Lija para paredes' AND date = '2025-02-23'
);

-- 1019. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.4, 'expense', 'Ajuste por Diferencia', '2025-02-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2025-02-23'
);

-- 1020. Viaticos - Compra Cebolla de Rabo + 01 Pimenton
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Cebolla de Rabo + 01 Pimenton', 3.0, 'expense', 'Viaticos', '2025-02-24', 'Compra Cebolla de Rabo + 01 Pimenton'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Cebolla de Rabo + 01 Pimenton' AND date = '2025-02-24'
);

-- 1021. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 110.0, 'expense', 'Depositos Bancarios', '2025-02-24', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-02-24'
);

-- 1022. Viaticos - Viveres + Compra 01 Paquete Galletas Soda + Pan 08 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Viveres + Compra 01 Paquete Galletas Soda + Pan 08 Unds', 119.8, 'expense', 'Viaticos', '2025-02-25', 'Viveres + Compra 01 Paquete Galletas Soda + Pan 08 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Viveres + Compra 01 Paquete Galletas Soda + Pan 08 Unds' AND date = '2025-02-25'
);

-- 1023. Equipos, Perifericos y Accesorios - Compra de 01 Llanta sin camara, para Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Llanta sin camara, para Moto Boxer 150', 197.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-25', 'Compra de 01 Llanta sin camara, para Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Llanta sin camara, para Moto Boxer 150' AND date = '2025-02-25'
);

-- 1024. Equipos, Perifericos y Accesorios - Parchado de rueda trasera de Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Parchado de rueda trasera de Moto Boxer 150', 15.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-25', 'Parchado de rueda trasera de Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Parchado de rueda trasera de Moto Boxer 150' AND date = '2025-02-25'
);

-- 1025. Viaticos - Compra de 01 Agua Mineral 01 Lt + 01 Arroz Chaufa + 01 Bebida
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Agua Mineral 01 Lt + 01 Arroz Chaufa + 01 Bebida', 20.0, 'expense', 'Viaticos', '2025-02-26', 'Compra de 01 Agua Mineral 01 Lt + 01 Arroz Chaufa + 01 Bebida'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Agua Mineral 01 Lt + 01 Arroz Chaufa + 01 Bebida' AND date = '2025-02-26'
);

-- 1026. Propaganda y Publicidad - Letrero Exterior de Modelaje y Etiqueta Social 3.00 mts X 7.00 mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de Modelaje y Etiqueta Social 3.00 mts X 7.00 mts', 112.0, 'expense', 'Propaganda y Publicidad', '2025-02-26', 'Letrero Exterior de Modelaje y Etiqueta Social 3.00 mts X 7.00 mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero Exterior de Modelaje y Etiqueta Social 3.00 mts X 7.00 mts' AND date = '2025-02-26'
);

-- 1027. Equipos, Perifericos y Accesorios - Compra de 01 Piton para Aro Metalico de Llanta trasera Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Piton para Aro Metalico de Llanta trasera Moto Boxer 150', 5.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-26', 'Compra de 01 Piton para Aro Metalico de Llanta trasera Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Piton para Aro Metalico de Llanta trasera Moto Boxer 150' AND date = '2025-02-26'
);

-- 1028. Equipos, Perifericos y Accesorios - Pago de Mano de Obra Instalacion de Llanta sin camara, trasera de Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago de Mano de Obra Instalacion de Llanta sin camara, trasera de Moto Boxer 150', 10.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-26', 'Pago de Mano de Obra Instalacion de Llanta sin camara, trasera de Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago de Mano de Obra Instalacion de Llanta sin camara, trasera de Moto Boxer 150' AND date = '2025-02-26'
);

-- 1029. Propaganda y Publicidad - Letrero Exterior de Modelaje y Etiqueta Social 3.00 mts X 7.00 mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Letrero Exterior de Modelaje y Etiqueta Social 3.00 mts X 7.00 mts', 112.0, 'expense', 'Propaganda y Publicidad', '2025-02-26', 'Letrero Exterior de Modelaje y Etiqueta Social 3.00 mts X 7.00 mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Letrero Exterior de Modelaje y Etiqueta Social 3.00 mts X 7.00 mts' AND date = '2025-02-26'
);

-- 1030. Propaganda y Publicidad - Colocacion de 10 Ojales Metalicos a Letrero Exterior de Modelaje y Etiqueta Social
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Colocacion de 10 Ojales Metalicos a Letrero Exterior de Modelaje y Etiqueta Social', 10.0, 'expense', 'Propaganda y Publicidad', '2025-02-26', 'Colocacion de 10 Ojales Metalicos a Letrero Exterior de Modelaje y Etiqueta Social'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Colocacion de 10 Ojales Metalicos a Letrero Exterior de Modelaje y Etiqueta Social' AND date = '2025-02-26'
);

-- 1031. Propaganda y Publicidad - Compra de 02 Tablones de Madera para fijar Letrero Exterior de Modelaje y Etiqueta Social
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 02 Tablones de Madera para fijar Letrero Exterior de Modelaje y Etiqueta Social', 40.0, 'expense', 'Propaganda y Publicidad', '2025-02-26', 'Compra de 02 Tablones de Madera para fijar Letrero Exterior de Modelaje y Etiqueta Social'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Compra de 02 Tablones de Madera para fijar Letrero Exterior de Modelaje y Etiqueta Social' AND date = '2025-02-26'
);

-- 1032. Viaticos - Compra de 02 Menus + Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Menus + Pan 04 Unds', 27.0, 'expense', 'Viaticos', '2025-02-27', 'Compra de 02 Menus + Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 02 Menus + Pan 04 Unds' AND date = '2025-02-27'
);

-- 1033. Propaganda y Publicidad - Compra de 20 Arandelas + 05 Tornillos de 5/8" + 05 Tornillos de 6/8" + 01 Rodillo de 3" para Pintar
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 20 Arandelas + 05 Tornillos de 5/8" + 05 Tornillos de 6/8" + 01 Rodillo de 3" para Pintar', 16.8, 'expense', 'Propaganda y Publicidad', '2025-02-27', 'Compra de 20 Arandelas + 05 Tornillos de 5/8" + 05 Tornillos de 6/8" + 01 Rodillo de 3" para Pintar'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Compra de 20 Arandelas + 05 Tornillos de 5/8" + 05 Tornillos de 6/8" + 01 Rodillo de 3" para Pintar' AND date = '2025-02-27'
);

-- 1034. Propaganda y Publicidad - Compra de 10 Tarugos Naranjas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Compra de 10 Tarugos Naranjas', 2.0, 'expense', 'Propaganda y Publicidad', '2025-02-27', 'Compra de 10 Tarugos Naranjas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Compra de 10 Tarugos Naranjas' AND date = '2025-02-27'
);

-- 1035. Equipos, Perifericos y Accesorios - Compra de 01 Grapadora Trupper+ 01 Caja de Grapas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Grapadora Trupper+ 01 Caja de Grapas', 45.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-27', 'Compra de 01 Grapadora Trupper+ 01 Caja de Grapas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Grapadora Trupper+ 01 Caja de Grapas' AND date = '2025-02-27'
);

-- 1036. Equipos, Perifericos y Accesorios - Compra de 01 Martillo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Martillo', 18.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-02-27', 'Compra de 01 Martillo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Martillo' AND date = '2025-02-27'
);

-- 1037. Habilitacion de Infraestructura - Compra de 01 Lija 150 al Agua + 01 Bolsa Empaste 05 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Lija 150 al Agua + 01 Bolsa Empaste 05 Kg', 8.0, 'expense', 'Habilitacion de Infraestructura', '2025-02-27', 'Compra de 01 Lija 150 al Agua + 01 Bolsa Empaste 05 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Lija 150 al Agua + 01 Bolsa Empaste 05 Kg' AND date = '2025-02-27'
);

-- 1038. Habilitacion de Infraestructura - Compra de 01 Selladora para Pared 01 Gl / Pago de la Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Selladora para Pared 01 Gl / Pago de la Diferencia', 14.0, 'expense', 'Habilitacion de Infraestructura', '2025-02-27', 'Compra de 01 Selladora para Pared 01 Gl / Pago de la Diferencia'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Selladora para Pared 01 Gl / Pago de la Diferencia' AND date = '2025-02-27'
);

-- 1039. Viaticos - Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-02-28', 'Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds' AND date = '2025-02-28'
);

-- 1040. Propaganda y Publicidad - Pago Mano de Obra Instalacion Panel Exterior de Modelaje y Etiqueta Personal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Propaganda y Publicidad - Pago Mano de Obra Instalacion Panel Exterior de Modelaje y Etiqueta Personal', 50.0, 'expense', 'Propaganda y Publicidad', '2025-02-28', 'Pago Mano de Obra Instalacion Panel Exterior de Modelaje y Etiqueta Personal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Propaganda y Publicidad - Pago Mano de Obra Instalacion Panel Exterior de Modelaje y Etiqueta Personal' AND date = '2025-02-28'
);

-- 1041. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-02-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-02-28'
);

-- 1042. Viaticos - Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-03-02', 'Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 04 Unds' AND date = '2025-03-02'
);

-- 1043. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 129.0, 'expense', 'Depositos Bancarios', '2025-03-02', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-02'
);

-- 1044. Mascotas - Compra de Pastillas para Desparasitaje de Gatos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de Pastillas para Desparasitaje de Gatos', 12.0, 'expense', 'Mascotas', '2025-03-02', 'Compra de Pastillas para Desparasitaje de Gatos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de Pastillas para Desparasitaje de Gatos' AND date = '2025-03-02'
);

-- 1045. Viaticos - Compra de 02 Queques + 01 Bebida + Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Queques + 01 Bebida + Pan 05 Unds', 8.0, 'expense', 'Viaticos', '2025-03-04', 'Compra de 02 Queques + 01 Bebida + Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 02 Queques + 01 Bebida + Pan 05 Unds' AND date = '2025-03-04'
);

-- 1046. Viaticos - Compra de 02 Menus / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Menus / Cuellar G Gustavo Adolfo', 16.0, 'expense', 'Viaticos', '2025-03-04', 'Compra de 02 Menus / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 02 Menus / Cuellar G Gustavo Adolfo' AND date = '2025-03-04'
);

-- 1047. Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo', 34.9, 'expense', 'Llamadas Telefonicas', '2025-03-05', 'Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo' AND date = '2025-03-05'
);

-- 1048. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 79.0, 'expense', 'Depositos Bancarios', '2025-03-05', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-05'
);

-- 1049. Prestamos a Terceros - Pasajes / Ginocchio M Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes / Ginocchio M Karla', 5.0, 'expense', 'Prestamos a Terceros', '2025-03-05', 'Pasajes / Ginocchio M Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes / Ginocchio M Karla' AND date = '2025-03-05'
);

-- 1050. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 171.3, 'expense', 'Viaticos', '2025-03-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-03-06'
);

-- 1051. Articulos Personales para Terceros - Compra de 01 Tonador de Liquidos / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Tonador de Liquidos / Cuellar G Gustavo Adolfo', 12.5, 'expense', 'Articulos Personales', '2025-03-06', 'Compra de 01 Tonador de Liquidos / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Tonador de Liquidos / Cuellar G Gustavo Adolfo' AND date = '2025-03-06'
);

-- 1052. Pasajes - Traslado a Lomas de La Paz por Aniversario de Amigo Fallecido
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Traslado a Lomas de La Paz por Aniversario de Amigo Fallecido', 10.0, 'expense', 'Pasajes', '2025-03-06', 'Traslado a Lomas de La Paz por Aniversario de Amigo Fallecido'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Traslado a Lomas de La Paz por Aniversario de Amigo Fallecido' AND date = '2025-03-06'
);

-- 1053. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 15.0, 'expense', 'Combustibles', '2025-03-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-03-06'
);

-- 1054. Equipos, Perifericos y Accesorios - Mano de Obra Colocacion de 02 Parches a rueda trasera Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Mano de Obra Colocacion de 02 Parches a rueda trasera Moto Boxer 150', 20.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-03-06', 'Mano de Obra Colocacion de 02 Parches a rueda trasera Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Mano de Obra Colocacion de 02 Parches a rueda trasera Moto Boxer 150' AND date = '2025-03-06'
);

-- 1055. Pasajes - Mototaxi para Llevar Llanta + Camara de Repuesta para Motocicleta Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Mototaxi para Llevar Llanta + Camara de Repuesta para Motocicleta Boxer 150', 8.0, 'expense', 'Pasajes', '2025-03-06', 'Mototaxi para Llevar Llanta + Camara de Repuesta para Motocicleta Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Mototaxi para Llevar Llanta + Camara de Repuesta para Motocicleta Boxer 150' AND date = '2025-03-06'
);

-- 1056. Pasajes -Pasajes para recoger a Aeillen
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Pasajes para recoger a Aeillen', 5.0, 'expense', 'Pasajes', '2025-03-07', 'Pasajes para recoger a Aeillen'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Pasajes para recoger a Aeillen' AND date = '2025-03-07'
);

-- 1057. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-03-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-03-07'
);

-- 1058. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.30000000000000004, 'expense', 'Ajuste por Diferencia', '2025-03-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2025-03-07'
);

-- 1059. Compra de 01 Balon de Gas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de 01 Balon de Gas', 59.0, 'expense', 'Compra de 01 Balon de Gas', '2025-03-08', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de 01 Balon de Gas' AND date = '2025-03-08'
);

-- 1060. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 120.0, 'expense', 'Depositos Bancarios', '2025-03-10', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-10'
);

-- 1061. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 13.0, 'expense', 'Viaticos', '2025-03-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-03-11'
);

-- 1062. Llamadas Telefonicas - Recarga de Celular Claro 943378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 943378708', 3.0, 'expense', 'Llamadas Telefonicas', '2025-03-11', 'Recarga de Celular Claro 943378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Celular Claro 943378708' AND date = '2025-03-11'
);

-- 1063. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 40.0, 'expense', 'Depositos Bancarios', '2025-03-12', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-12'
);

-- 1064. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 4.3, 'expense', 'Viaticos', '2025-03-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-03-13'
);

-- 1065. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 5.0, 'expense', 'Depositos Bancarios', '2025-03-13', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-13'
);

-- 1066. Viaticos - Pan 05 unds + 01 Cancha + 01 Paquetes Galletas de Soda
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 unds + 01 Cancha + 01 Paquetes Galletas de Soda', 9.0, 'expense', 'Viaticos', '2025-03-14', 'Pan 05 unds + 01 Cancha + 01 Paquetes Galletas de Soda'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 unds + 01 Cancha + 01 Paquetes Galletas de Soda' AND date = '2025-03-14'
);

-- 1067. Articulos Personales - Refaccion Zapatos Colocar Tacon a Zapato + Pegar Base de Zapato + Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo S/. 30.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Refaccion Zapatos Colocar Tacon a Zapato + Pegar Base de Zapato + Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo S/. 30.=', 50.0, 'expense', 'Articulos Personales', '2025-03-14', 'Refaccion Zapatos Colocar Tacon a Zapato + Pegar Base de Zapato + Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo S/. 30.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Refaccion Zapatos Colocar Tacon a Zapato + Pegar Base de Zapato + Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo S/. 30.=' AND date = '2025-03-14'
);

-- 1068. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-03-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-03-14'
);

-- 1069. Viaticos - Compra Limones 50 Unds  + Ajos 01 Paquete
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Limones 50 Unds  + Ajos 01 Paquete', 7.5, 'expense', 'Viaticos', '2025-03-17', 'Compra Limones 50 Unds  + Ajos 01 Paquete'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Limones 50 Unds  + Ajos 01 Paquete' AND date = '2025-03-17'
);

-- 1070. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 150.0, 'expense', 'Depositos Bancarios', '2025-03-17', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-17'
);

-- 1071. Viaticos - Compra Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-03-18', 'Compra Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 05 Unds' AND date = '2025-03-18'
);

-- 1072. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-03-18', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-18'
);

-- 1073. Viaticos - Compra 01 Mantequilla 100 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Mantequilla 100 gr', 4.5, 'expense', 'Viaticos', '2025-03-19', 'Compra 01 Mantequilla 100 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Mantequilla 100 gr' AND date = '2025-03-19'
);

-- 1074. Gastos Medicos - Pastillas Ibuprofeno 20 Unds / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Pastillas Ibuprofeno 20 Unds / Cuellar G Gustavo Adolfo', 1.8, 'expense', 'Gastos Medicos', '2025-03-19', 'Pastillas Ibuprofeno 20 Unds / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Pastillas Ibuprofeno 20 Unds / Cuellar G Gustavo Adolfo' AND date = '2025-03-19'
);

-- 1075. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 70.0, 'expense', 'Depositos Bancarios', '2025-03-19', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-19'
);

-- 1076. Viaticos - Compra Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-03-20', 'Compra Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 05 Unds' AND date = '2025-03-20'
);

-- 1077. Articulos Personales - Refaccion Zapatos Colocar Tacon a Zapato + Pegar Base de Zapato + Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo S/. 0.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Refaccion Zapatos Colocar Tacon a Zapato + Pegar Base de Zapato + Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo S/. 0.00.=', 30.0, 'expense', 'Articulos Personales', '2025-03-20', 'Refaccion Zapatos Colocar Tacon a Zapato + Pegar Base de Zapato + Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo S/. 0.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Refaccion Zapatos Colocar Tacon a Zapato + Pegar Base de Zapato + Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo S/. 0.00.=' AND date = '2025-03-20'
);

-- 1078. Viaticos - Compra 01 Vino + 01 Bebida Sprote 03 Lt + 02 Paquetes Galletas Soda
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Vino + 01 Bebida Sprote 03 Lt + 02 Paquetes Galletas Soda', 22.1, 'expense', 'Viaticos', '2025-03-21', 'Compra 01 Vino + 01 Bebida Sprote 03 Lt + 02 Paquetes Galletas Soda'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Vino + 01 Bebida Sprote 03 Lt + 02 Paquetes Galletas Soda' AND date = '2025-03-21'
);

-- 1079. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 70.0, 'expense', 'Depositos Bancarios', '2025-03-21', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-21'
);

-- 1080. Devolucion de Prestamos - Pago de 1a Cuota de Prestamto S/. 5,000 de Banco Compartamos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Pago de 1a Cuota de Prestamto S/. 5,000 de Banco Compartamos', 538.0, 'expense', 'Devolucion de Prestamos', '2025-03-21', 'Pago de 1a Cuota de Prestamto S/. 5,000 de Banco Compartamos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Pago de 1a Cuota de Prestamto S/. 5,000 de Banco Compartamos' AND date = '2025-03-21'
);

-- 1081. Corte de Pelo / Cuellar g Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 20.0, 'expense', 'Corte de Pelo', '2025-03-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Corte de Pelo' AND date = '2025-03-21'
);

-- 1082. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 50.0, 'expense', 'Combustibles', '2025-03-21', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-03-21'
);

-- 1083. Depositos Bancarios - Transferencia Yape de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Transferencia Yape de Cuellar G Gustavo Adolfo', 110.0, 'expense', 'Depositos Bancarios', '2025-03-21', 'Transferencia Yape de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Transferencia Yape de Cuellar G Gustavo Adolfo' AND date = '2025-03-21'
);

-- 1084. Viaticos - Compra 02 Tarros de Leche + 01 Mantequilla 100 gr + 01 Tortis 90 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 02 Tarros de Leche + 01 Mantequilla 100 gr + 01 Tortis 90 gr', 12.6, 'expense', 'Viaticos', '2025-03-22', 'Compra 02 Tarros de Leche + 01 Mantequilla 100 gr + 01 Tortis 90 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 02 Tarros de Leche + 01 Mantequilla 100 gr + 01 Tortis 90 gr' AND date = '2025-03-22'
);

-- 1085. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb y Mar 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb y Mar 2025', 96.6, 'expense', 'Pago de Servicios Publicos', '2025-03-23', 'Pago Consumo de Energia Electrica Feb y Mar 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Feb y Mar 2025' AND date = '2025-03-23'
);

-- 1086. Pago de Servicios Publicos - Pago Consumo de Agua Potable Mar 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Mar 2025', 3.4, 'expense', 'Pago de Servicios Publicos', '2025-03-23', 'Pago Consumo de Agua Potable Mar 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Mar 2025' AND date = '2025-03-23'
);

-- 1087. Internet - Pagp de Cuota Mensual Win
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Cuota Mensual Win', 69.0, 'expense', 'Internet', '2025-03-23', 'Pagp de Cuota Mensual Win'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pagp de Cuota Mensual Win' AND date = '2025-03-23'
);

-- 1088. Viaticos - Compra 01 Saco de Arroz 48 Kg + 01 Queque
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Saco de Arroz 48 Kg + 01 Queque', 150.0, 'expense', 'Viaticos', '2025-03-24', 'Compra 01 Saco de Arroz 48 Kg + 01 Queque'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Saco de Arroz 48 Kg + 01 Queque' AND date = '2025-03-24'
);

-- 1089. Mascotas - Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos', 115.0, 'expense', 'Mascotas', '2025-03-24', 'Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos' AND date = '2025-03-24'
);

-- 1090. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 100.0, 'expense', 'Depositos Bancarios', '2025-03-24', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-24'
);

-- 1091. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 72.7, 'expense', 'Viaticos', '2025-03-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-03-25'
);

-- 1092. Viaticos - Compra de 03 Pollos + Huevos 90 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 03 Pollos + Huevos 90 Unds', 58.0, 'expense', 'Viaticos', '2025-03-25', 'Compra de 03 Pollos + Huevos 90 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 03 Pollos + Huevos 90 Unds' AND date = '2025-03-25'
);

-- 1093. Internet - Pagp de Game Pass / Mar 2025 Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Game Pass / Mar 2025 Cuellar G Gustavo Adolfo', 32.99, 'expense', 'Internet', '2025-03-25', 'Pagp de Game Pass / Mar 2025 Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pagp de Game Pass / Mar 2025 Cuellar G Gustavo Adolfo' AND date = '2025-03-25'
);

-- 1094. Viaticos - Compra Pan 05 Unds 
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-03-26', 'Compra Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 05 Unds' AND date = '2025-03-26'
);

-- 1095. Viaticos - Compra de 01 Caldo de Pollo + 01 Arroz Chaufa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Caldo de Pollo + 01 Arroz Chaufa', 30.0, 'expense', 'Viaticos', '2025-03-26', 'Compra de 01 Caldo de Pollo + 01 Arroz Chaufa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Caldo de Pollo + 01 Arroz Chaufa' AND date = '2025-03-26'
);

-- 1096. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-03-26', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-26'
);

-- 1097. Viaticos - Compra Pan 10 Unds + 01 Sobre Café Altomayp 15 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 10 Unds + 01 Sobre Café Altomayp 15 gr', 4.8, 'expense', 'Viaticos', '2025-03-27', 'Compra Pan 10 Unds + 01 Sobre Café Altomayp 15 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 10 Unds + 01 Sobre Café Altomayp 15 gr' AND date = '2025-03-27'
);

-- 1098. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-03-27', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-27'
);

-- 1099. Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 25.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 25.00.=', 500.0, 'expense', 'Pago de Remuneraciones', '2025-03-27', 'Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 25.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 25.00.=' AND date = '2025-03-27'
);

-- 1100. Equipos, Perifericos y Accesorios - Compra 01 Par Auriculares Inalambricos Lenovo / Saldo Pendiente S/. 50.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Par Auriculares Inalambricos Lenovo / Saldo Pendiente S/. 50.00.=', 50.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-03-27', 'Compra 01 Par Auriculares Inalambricos Lenovo / Saldo Pendiente S/. 50.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Par Auriculares Inalambricos Lenovo / Saldo Pendiente S/. 50.00.=' AND date = '2025-03-27'
);

-- 1101. Retiros Bancarios - Trasnferencias a Terceros / Yape a Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios - Trasnferencias a Terceros / Yape a Cuellar G Gustavo Adolfo', 7.0, 'expense', 'Retiros Bancarios', '2025-03-27', 'Trasnferencias a Terceros / Yape a Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Retiros Bancarios - Trasnferencias a Terceros / Yape a Cuellar G Gustavo Adolfo' AND date = '2025-03-27'
);

-- 1102. Viaticos - Compra de 01 Cancha
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Cancha', 2.0, 'expense', 'Viaticos', '2025-03-28', 'Compra de 01 Cancha'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Cancha' AND date = '2025-03-28'
);

-- 1103. Viaticos - Compra de Viveres en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Viveres en Supermercados Mass', 15.8, 'expense', 'Viaticos', '2025-03-28', 'Compra de Viveres en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Viveres en Supermercados Mass' AND date = '2025-03-28'
);

-- 1104. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 50.0, 'expense', 'Combustibles', '2025-03-28', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-03-28'
);

-- 1105. Equipos, Perifericos y Accesorios - Pago de Mantenimiento + Cambio de Aceite + Cambio Manija + Instalacion Mechas + Templadores
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Pago de Mantenimiento + Cambio de Aceite + Cambio Manija + Instalacion Mechas + Templadores', 150.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-03-29', 'Pago de Mantenimiento + Cambio de Aceite + Cambio Manija + Instalacion Mechas + Templadores'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Pago de Mantenimiento + Cambio de Aceite + Cambio Manija + Instalacion Mechas + Templadores' AND date = '2025-03-29'
);

-- 1106. Equipos, Perifericos y Accesorios - Compra e Instalacion de 01 Bujia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra e Instalacion de 01 Bujia', 15.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-03-29', 'Compra e Instalacion de 01 Bujia'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra e Instalacion de 01 Bujia' AND date = '2025-03-29'
);

-- 1107. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 15.8, 'expense', 'Viaticos', '2025-03-31', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-03-31'
);

-- 1108. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 150.0, 'expense', 'Depositos Bancarios', '2025-03-31', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-31'
);

-- 1109. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 10.0, 'expense', 'Depositos Bancarios', '2025-03-31', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-31'
);

-- 1110. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 70.0, 'expense', 'Depositos Bancarios', '2025-03-31', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-03-31'
);

-- 1111. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 29.1, 'expense', 'Viaticos', '2025-04-01', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-04-01'
);

-- 1112. Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 0.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 0.00.=', 25.0, 'expense', 'Pago de Remuneraciones', '2025-04-01', 'Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 0.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Remuneraciones - Profesor Oratoria Jorge Alvarez Bocanegra / Pago de  Saldo Pendiente S/. 0.00.=' AND date = '2025-04-01'
);

-- 1113. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 26.0, 'expense', 'Depositos Bancarios', '2025-04-02', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-02'
);

-- 1114. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 1.0, 'expense', 'Depositos Bancarios', '2025-04-03', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-03'
);

-- 1115. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 40.0, 'expense', 'Depositos Bancarios', '2025-04-03', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-03'
);

-- 1116. Equipos, Perifericos y Accesorios - Compra 01 Par Auriculares Inalambricos Lenovo / Saldo Pendiente S/. 0.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Par Auriculares Inalambricos Lenovo / Saldo Pendiente S/. 0.00.=', 50.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-04-03', 'Compra 01 Par Auriculares Inalambricos Lenovo / Saldo Pendiente S/. 0.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Par Auriculares Inalambricos Lenovo / Saldo Pendiente S/. 0.00.=' AND date = '2025-04-03'
);

-- 1117. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 50.0, 'expense', 'Combustibles', '2025-04-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-04-04'
);

-- 1118. Viaticos - Compra Pan 11 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 11 Unds', 2.0, 'expense', 'Viaticos', '2025-04-05', 'Compra Pan 11 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 11 Unds' AND date = '2025-04-05'
);

-- 1119. Viaticos - Compra 01 Bebida + Pack 02 Bocaditos + Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Bebida + Pack 02 Bocaditos + Pan', 19.2, 'expense', 'Viaticos', '2025-04-06', 'Compra 01 Bebida + Pack 02 Bocaditos + Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Bebida + Pack 02 Bocaditos + Pan' AND date = '2025-04-06'
);

-- 1120. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 35.0, 'expense', 'Depositos Bancarios', '2025-04-06', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-06'
);

-- 1121. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.4, 'expense', 'Ajuste por Diferencia', '2025-04-06', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2025-04-06'
);

-- 1122. Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo', 35.0, 'expense', 'Llamadas Telefonicas', '2025-04-06', 'Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo' AND date = '2025-04-06'
);

-- 1123. Viaticos - Compra de Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan', 2.0, 'expense', 'Viaticos', '2025-04-08', 'Compra de Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan' AND date = '2025-04-08'
);

-- 1124. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 130.0, 'expense', 'Depositos Bancarios', '2025-04-08', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-08'
);

-- 1125. Depositos Bancarios - Transferencia Yape de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Transferencia Yape de Cuellar G Gustavo Adolfo', 5.0, 'expense', 'Depositos Bancarios', '2025-04-08', 'Transferencia Yape de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Transferencia Yape de Cuellar G Gustavo Adolfo' AND date = '2025-04-08'
);

-- 1126. Viaticos - Compra de Pan + 25 Limones
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 25 Limones', 4.0, 'expense', 'Viaticos', '2025-04-09', 'Compra de Pan + 25 Limones'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 25 Limones' AND date = '2025-04-09'
);

-- 1127. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 45.0, 'expense', 'Depositos Bancarios', '2025-04-09', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-09'
);

-- 1128. Prestamos a Terceros - Calderon L Jhon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 22.0, 'expense', 'Prestamos a Terceros', '2025-04-09', 'Calderon L Jhon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Calderon L Jhon' AND date = '2025-04-09'
);

-- 1129. Prestamos a Terceros - Calderon L Jhon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 28.0, 'expense', 'Prestamos a Terceros', '2025-04-09', 'Calderon L Jhon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Calderon L Jhon' AND date = '2025-04-09'
);

-- 1130. Viaticos - Compra de 01 Queque
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque', 10.0, 'expense', 'Viaticos', '2025-04-10', 'Compra de 01 Queque'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Queque' AND date = '2025-04-10'
);

-- 1131. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 50.0, 'expense', 'Combustibles', '2025-04-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-04-11'
);

-- 1132. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 20.0, 'expense', 'Depositos Bancarios', '2025-04-11', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-11'
);

-- 1133. Prestamos a Terceros - Calderon L Jhon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 30.0, 'expense', 'Prestamos a Terceros', '2025-04-11', 'Calderon L Jhon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Calderon L Jhon' AND date = '2025-04-11'
);

-- 1134. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 15.0, 'expense', 'Depositos Bancarios', '2025-04-11', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-11'
);

-- 1135. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.0, 'expense', 'Pasajes', '2025-04-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-04-12'
);

-- 1136. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-04-12', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2025-04-12'
);

-- 1137. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 20.0, 'expense', 'Depositos Bancarios', '2025-04-13', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-13'
);

-- 1138. Mascotas - Compra de 02 Sacos Tierra para Gatos 25 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 02 Sacos Tierra para Gatos 25 Kg', 80.0, 'expense', 'Mascotas', '2025-04-13', 'Compra de 02 Sacos Tierra para Gatos 25 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de 02 Sacos Tierra para Gatos 25 Kg' AND date = '2025-04-13'
);

-- 1139. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.1, 'expense', 'Ajuste por Diferencia', '2025-04-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2025-04-13'
);

-- 1140. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 4.0, 'expense', 'Pasajes', '2025-04-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-04-14'
);

-- 1141. Viaticos - Compra de Pan 05 Unds + Papas 01 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Papas 01 Kg', 3.0, 'expense', 'Viaticos', '2025-04-14', 'Compra de Pan 05 Unds + Papas 01 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Papas 01 Kg' AND date = '2025-04-14'
);

-- 1142. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 250.0, 'expense', 'Depositos Bancarios', '2025-04-14', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-14'
);

-- 1143. Viaticos - Compra Pollo Entero 03 Unds / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pollo Entero 03 Unds / Cuellar G Gustavo Adolfo', 56.0, 'expense', 'Viaticos', '2025-04-14', 'Compra Pollo Entero 03 Unds / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pollo Entero 03 Unds / Cuellar G Gustavo Adolfo' AND date = '2025-04-14'
);

-- 1144. Viaticos - Compra de 01 Paneton 750 gr + 02 Paquetes Galletas Soda + 01 Café 100 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Paneton 750 gr + 02 Paquetes Galletas Soda + 01 Café 100 gr', 20.0, 'expense', 'Viaticos', '2025-04-14', 'Compra de 01 Paneton 750 gr + 02 Paquetes Galletas Soda + 01 Café 100 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Paneton 750 gr + 02 Paquetes Galletas Soda + 01 Café 100 gr' AND date = '2025-04-14'
);

-- 1145. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 20.0, 'expense', 'Combustibles', '2025-04-14', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-04-14'
);

-- 1146. Equipos, Perifericos y Accesorios - Compra 01 Filtro + 02 Gomitas Integrales + 01 Empaquetadura Culata + Mano de Obra / Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Filtro + 02 Gomitas Integrales + 01 Empaquetadura Culata + Mano de Obra / Moto Boxer 150', 90.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-04-14', 'Compra 01 Filtro + 02 Gomitas Integrales + 01 Empaquetadura Culata + Mano de Obra / Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Filtro + 02 Gomitas Integrales + 01 Empaquetadura Culata + Mano de Obra / Moto Boxer 150' AND date = '2025-04-14'
);

-- 1147. Pasajes - Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Cuellar G Gustavo Adolfo', 1.5, 'expense', 'Pasajes', '2025-04-14', 'Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Cuellar G Gustavo Adolfo' AND date = '2025-04-14'
);

-- 1148. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 4.0, 'expense', 'Depositos Bancarios', '2025-04-14', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-14'
);

-- 1149. Viaticos - Compra de Pan 05 Unds +  Viveres en Mcdo Bs As + Viveres en Supermercados Mas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds +  Viveres en Mcdo Bs As + Viveres en Supermercados Mas', 76.0, 'expense', 'Viaticos', '2025-04-15', 'Compra de Pan 05 Unds +  Viveres en Mcdo Bs As + Viveres en Supermercados Mas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds +  Viveres en Mcdo Bs As + Viveres en Supermercados Mas' AND date = '2025-04-15'
);

-- 1150. Materiales de Limpieza - Compra de 01 Pasta Lavavajilla 800 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 01 Pasta Lavavajilla 800 gr', 3.6, 'expense', 'Materiales de Limpieza', '2025-04-15', 'Compra de 01 Pasta Lavavajilla 800 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 01 Pasta Lavavajilla 800 gr' AND date = '2025-04-15'
);

-- 1151. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 190.0, 'expense', 'Depositos Bancarios', '2025-04-15', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-15'
);

-- 1152. Trámites - Consulta Ficha RENIEC / Silva Olivares Rina Cesia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Consulta Ficha RENIEC / Silva Olivares Rina Cesia', 4.5, 'expense', 'Trámites', '2025-04-15', 'Consulta Ficha RENIEC / Silva Olivares Rina Cesia'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Consulta Ficha RENIEC / Silva Olivares Rina Cesia' AND date = '2025-04-15'
);

-- 1153. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 50.0, 'expense', 'Combustibles', '2025-04-15', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-04-15'
);

-- 1154. Viaticos - Compra Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-04-16', 'Compra Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 05 Unds' AND date = '2025-04-16'
);

-- 1155. Materiales de Limpieza - Compra 02 Esponjas de Metal
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra 02 Esponjas de Metal', 2.0, 'expense', 'Materiales de Limpieza', '2025-04-16', 'Compra 02 Esponjas de Metal'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra 02 Esponjas de Metal' AND date = '2025-04-16'
);

-- 1156. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 30.0, 'expense', 'Depositos Bancarios', '2025-04-16', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-16'
);

-- 1157. Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo', 10.0, 'expense', 'Internet', '2025-04-16', 'Pago de Youtube Premium Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Youtube Premium Cuellar G Gustavo Adolfo' AND date = '2025-04-16'
);

-- 1158. Materiales de Limpieza - Compra de Acido Muriatico 01 Gl
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de Acido Muriatico 01 Gl', 20.0, 'expense', 'Materiales de Limpieza', '2025-04-16', 'Compra de Acido Muriatico 01 Gl'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de Acido Muriatico 01 Gl' AND date = '2025-04-16'
);

-- 1159. Viaticos - Compr de Pan 08 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compr de Pan 08 Unds', 2.0, 'expense', 'Viaticos', '2025-04-17', 'Compr de Pan 08 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compr de Pan 08 Unds' AND date = '2025-04-17'
);

-- 1160. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 15.4, 'expense', 'Viaticos', '2025-04-18', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-04-18'
);

-- 1161. Viaticos - Pollo y Especias para Pollo Broaster / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pollo y Especias para Pollo Broaster / Cuellar G Gustavo Adolfo', 10.0, 'expense', 'Viaticos', '2025-04-18', 'Pollo y Especias para Pollo Broaster / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pollo y Especias para Pollo Broaster / Cuellar G Gustavo Adolfo' AND date = '2025-04-18'
);

-- 1162. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-04-19', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-04-19'
);

-- 1163. Mascotas - Transporte de 02 Sacos Tierra para Gatos 25 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Transporte de 02 Sacos Tierra para Gatos 25 Kg', 30.0, 'expense', 'Mascotas', '2025-04-19', 'Transporte de 02 Sacos Tierra para Gatos 25 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Transporte de 02 Sacos Tierra para Gatos 25 Kg' AND date = '2025-04-19'
);

-- 1164. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 1.0, 'expense', 'Viaticos', '2025-04-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-04-20'
);

-- 1165. Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo', 10.0, 'expense', 'Depositos Bancarios', '2025-04-20', 'Deposto Yape a Cuellar G Gsutavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo' AND date = '2025-04-20'
);

-- 1166. Viaticos - Compra de Pan 05 Unds + 01 Arroz Chaufa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Arroz Chaufa', 14.0, 'expense', 'Viaticos', '2025-04-21', 'Compra de Pan 05 Unds + 01 Arroz Chaufa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Arroz Chaufa' AND date = '2025-04-21'
);

-- 1167. Depositos Bancarios - Deposito en Cta Wow Banco Compartamos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Wow Banco Compartamos', 400.0, 'expense', 'Depositos Bancarios', '2025-04-21', 'Deposito en Cta Wow Banco Compartamos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Wow Banco Compartamos' AND date = '2025-04-21'
);

-- 1168. Viaticos - Compra de Pan 05 Unds + Compras en Supermercado Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Compras en Supermercado Mass', 32.81, 'expense', 'Viaticos', '2025-04-22', 'Compra de Pan 05 Unds + Compras en Supermercado Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Compras en Supermercado Mass' AND date = '2025-04-22'
);

-- 1169. Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo', 55.0, 'expense', 'Depositos Bancarios', '2025-04-22', 'Deposto Yape a Cuellar G Gsutavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo' AND date = '2025-04-22'
);

-- 1170. Viaticos - Compra de Pan 05 Unds + Pan 10 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Pan 10 Unds', 3.0, 'expense', 'Viaticos', '2025-04-23', 'Compra de Pan 05 Unds + Pan 10 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Pan 10 Unds' AND date = '2025-04-23'
);

-- 1171. Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo', 58.0, 'expense', 'Depositos Bancarios', '2025-04-23', 'Deposto Yape a Cuellar G Gsutavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo' AND date = '2025-04-23'
);

-- 1172. Viaticos - Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Cuellar G Gustavo Adolfo', 10.0, 'expense', 'Viaticos', '2025-04-23', 'Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Cuellar G Gustavo Adolfo' AND date = '2025-04-23'
);

-- 1173. Equipos, Perifericos y Accesorios - Refaccion de Sistema de Arrastre + Ajustes Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Refaccion de Sistema de Arrastre + Ajustes Moto Boxer 150', 15.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-04-23', 'Refaccion de Sistema de Arrastre + Ajustes Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Refaccion de Sistema de Arrastre + Ajustes Moto Boxer 150' AND date = '2025-04-23'
);

-- 1174. Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo', 45.0, 'expense', 'Depositos Bancarios', '2025-04-23', 'Deposto Yape a Cuellar G Gsutavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposto Yape a Cuellar G Gsutavo Adolfo' AND date = '2025-04-23'
);

-- 1175. Viaticos - Compra de Pitahaya 01 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pitahaya 01 Kg', 10.0, 'expense', 'Viaticos', '2025-04-24', 'Compra de Pitahaya 01 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pitahaya 01 Kg' AND date = '2025-04-24'
);

-- 1176. Articulos Personales - Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo Pendiente S/. 30.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo Pendiente S/. 30.=', 40.0, 'expense', 'Articulos Personales', '2025-04-24', 'Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo Pendiente S/. 30.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo Pendiente S/. 30.=' AND date = '2025-04-24'
);

-- 1177. Viaticos - Compra de 01 Queque
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Queque', 10.0, 'expense', 'Viaticos', '2025-04-24', 'Compra de 01 Queque'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Queque' AND date = '2025-04-24'
);

-- 1178. Esparcimiento - Compra 01 Ron Emperador
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Ron Emperador', 21.5, 'expense', 'Esparcimiento', '2025-04-24', 'Compra 01 Ron Emperador'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 01 Ron Emperador' AND date = '2025-04-24'
);

-- 1179. Esparcimiento - Compra de 01 Bebida Sprite 1,50 Lt
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra de 01 Bebida Sprite 1,50 Lt', 7.0, 'expense', 'Esparcimiento', '2025-04-24', 'Compra de 01 Bebida Sprite 1,50 Lt'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra de 01 Bebida Sprite 1,50 Lt' AND date = '2025-04-24'
);

-- 1180. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 45.0, 'expense', 'Depositos Bancarios', '2025-04-24', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-24'
);

-- 1181. Gastos Medicos - 02 Pastillas Gasiovet
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - 02 Pastillas Gasiovet', 2.0, 'expense', 'Gastos Medicos', '2025-04-25', '02 Pastillas Gasiovet'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - 02 Pastillas Gasiovet' AND date = '2025-04-25'
);

-- 1182. Gastos Medicos - Lactulosa 80 ml + Simetoma 09 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Lactulosa 80 ml + Simetoma 09 Unds', 21.3, 'expense', 'Gastos Medicos', '2025-04-25', 'Lactulosa 80 ml + Simetoma 09 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Lactulosa 80 ml + Simetoma 09 Unds' AND date = '2025-04-25'
);

-- 1183. Gastos Medicos - Equipo Volutrol + 01 Equipo Autoadhesivo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Equipo Volutrol + 01 Equipo Autoadhesivo', 7.5, 'expense', 'Gastos Medicos', '2025-04-25', 'Equipo Volutrol + 01 Equipo Autoadhesivo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Equipo Volutrol + 01 Equipo Autoadhesivo' AND date = '2025-04-25'
);

-- 1184. Gastos Medicos - 01 Jarabe Latulosa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - 01 Jarabe Latulosa', 11.2, 'expense', 'Gastos Medicos', '2025-04-25', '01 Jarabe Latulosa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - 01 Jarabe Latulosa' AND date = '2025-04-25'
);

-- 1185. Internet - Pagp de Game Pass / Abr 2025 Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Game Pass / Abr 2025 Cuellar G Gustavo Adolfo', 32.99, 'expense', 'Internet', '2025-04-25', 'Pagp de Game Pass / Abr 2025 Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pagp de Game Pass / Abr 2025 Cuellar G Gustavo Adolfo' AND date = '2025-04-25'
);

-- 1186. Viaticos - Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Cuellar G Gustavo Adolfo', 20.0, 'expense', 'Viaticos', '2025-04-26', 'Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Cuellar G Gustavo Adolfo' AND date = '2025-04-26'
);

-- 1187. Equipos, Perifericos y Accesorios - Cambio de Manubrio + Mano de Obra
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Cambio de Manubrio + Mano de Obra', 37.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-04-26', 'Cambio de Manubrio + Mano de Obra'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Cambio de Manubrio + Mano de Obra' AND date = '2025-04-26'
);

-- 1188. Viaticos - Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Mcdo Bs As', 64.2, 'expense', 'Viaticos', '2025-04-27', 'Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Mcdo Bs As' AND date = '2025-04-27'
);

-- 1189. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-04-29', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-29'
);

-- 1190. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-04-30', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2025-04-30'
);

-- 1191. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 37.0, 'expense', 'Depositos Bancarios', '2025-04-30', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-04-30'
);

-- 1192. Viaticos - Compra de Pan 05 Unds + 01 Ceviche + Queso Fresco 500 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + 01 Ceviche + Queso Fresco 500 gr', 31.0, 'expense', 'Viaticos', '2025-05-01', 'Compra de Pan 05 Unds + 01 Ceviche + Queso Fresco 500 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + 01 Ceviche + Queso Fresco 500 gr' AND date = '2025-05-01'
);

-- 1193. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 100.0, 'expense', 'Depositos Bancarios', '2025-05-01', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-01'
);

-- 1194. Equipos, Perifericos y Accesorios -Cambio de Aceite Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Cambio de Aceite Moto Boxer 150', 31.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-05-01', 'Cambio de Aceite Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Cambio de Aceite Moto Boxer 150' AND date = '2025-05-01'
);

-- 1195. Viaticos - Compra Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-05-02', 'Compra Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 05 Unds' AND date = '2025-05-02'
);

-- 1196. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 50.0, 'expense', 'Combustibles', '2025-05-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-05-02'
);

-- 1197. Viaticos - Compra de Pan 05 Unds + Vienesas 01 kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Vienesas 01 kg', 10.0, 'expense', 'Viaticos', '2025-05-03', 'Compra de Pan 05 Unds + Vienesas 01 kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Vienesas 01 kg' AND date = '2025-05-03'
);

-- 1198. Articulos Personales - Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo Pendiente S/. 0.0.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo Pendiente S/. 0.0.=', 30.0, 'expense', 'Articulos Personales', '2025-05-03', 'Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo Pendiente S/. 0.0.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Cambiar Suela de Cuero + Taco de 01 Par Zapatos / Saldo Pendiente S/. 0.0.=' AND date = '2025-05-03'
);

-- 1199. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 30.0, 'expense', 'Depositos Bancarios', '2025-05-03', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-03'
);

-- 1200. Viaticos - Compra de Pan 05 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds', 1.0, 'expense', 'Viaticos', '2025-05-04', 'Compra de Pan 05 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds' AND date = '2025-05-04'
);

-- 1201. Transportes Interprovinciales - Pasajes de Chimbote a Huaraz Ida y Vuelta
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Huaraz Ida y Vuelta', 60.0, 'expense', 'Transportes Interprovinciales', '2025-05-05', 'Pasajes de Chimbote a Huaraz Ida y Vuelta'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Chimbote a Huaraz Ida y Vuelta' AND date = '2025-05-05'
);

-- 1202. Viaticos - Compra de 02 Menus
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Menus', 26.0, 'expense', 'Viaticos', '2025-05-05', 'Compra de 02 Menus'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 02 Menus' AND date = '2025-05-05'
);

-- 1203. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 13.0, 'expense', 'Depositos Bancarios', '2025-05-05', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-05'
);

-- 1204. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-05-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-05-05'
);

-- 1205. Viaticos - Compra Pan 05 Unds + Mcd Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 05 Unds + Mcd Bs As', 69.3, 'expense', 'Viaticos', '2025-05-06', 'Compra Pan 05 Unds + Mcd Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 05 Unds + Mcd Bs As' AND date = '2025-05-06'
);

-- 1206. Viaticos - Compras en Supermercado Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Supermercado Mass', 18.5, 'expense', 'Viaticos', '2025-05-06', 'Compras en Supermercado Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Supermercado Mass' AND date = '2025-05-06'
);

-- 1207. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-05-06', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-06'
);

-- 1208. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-05-06', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-06'
);

-- 1209. Equipos, Perifericos y Accesorios - Refaccion de Llanta Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Refaccion de Llanta Moto Boxer 150', 50.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-05-06', 'Refaccion de Llanta Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Refaccion de Llanta Moto Boxer 150' AND date = '2025-05-06'
);

-- 1210. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 27.0, 'expense', 'Viaticos', '2025-05-07', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-05-07'
);

-- 1211. Viaticos - Compra de 02 Pollos Enteros / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Pollos Enteros / Cuellar G Gustavo Adolfo', 42.0, 'expense', 'Viaticos', '2025-05-07', 'Compra de 02 Pollos Enteros / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 02 Pollos Enteros / Cuellar G Gustavo Adolfo' AND date = '2025-05-07'
);

-- 1212. Materiales de Limpieza - Compra 02 Rollos Papel Toalla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra 02 Rollos Papel Toalla', 4.0, 'expense', 'Materiales de Limpieza', '2025-05-07', 'Compra 02 Rollos Papel Toalla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra 02 Rollos Papel Toalla' AND date = '2025-05-07'
);

-- 1213. Articulos Personales - Compra 02 Jarras de Vidrio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra 02 Jarras de Vidrio', 23.0, 'expense', 'Articulos Personales', '2025-05-07', 'Compra 02 Jarras de Vidrio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra 02 Jarras de Vidrio' AND date = '2025-05-07'
);

-- 1214. Materiales de Limpieza - Compra de 01 Tachos Plasticos para Basura
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 01 Tachos Plasticos para Basura', 28.0, 'expense', 'Materiales de Limpieza', '2025-05-07', 'Compra de 01 Tachos Plasticos para Basura'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 01 Tachos Plasticos para Basura' AND date = '2025-05-07'
);

-- 1215. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 30.0, 'expense', 'Depositos Bancarios', '2025-05-08', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-08'
);

-- 1216. Prestamos a Terceros - Pasajes Ginocchio Mutto Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes Ginocchio Mutto Karla', 5.0, 'expense', 'Prestamos a Terceros', '2025-05-08', 'Pasajes Ginocchio Mutto Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes Ginocchio Mutto Karla' AND date = '2025-05-08'
);

-- 1217. Viaticos - Compras + Almuerzo en Restaurante Huaraz
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras + Almuerzo en Restaurante Huaraz', 37.0, 'expense', 'Viaticos', '2025-05-09', 'Compras + Almuerzo en Restaurante Huaraz'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras + Almuerzo en Restaurante Huaraz' AND date = '2025-05-09'
);

-- 1218. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 72.0, 'expense', 'Depositos Bancarios', '2025-05-09', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-09'
);

-- 1219. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-05-09', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-05-09'
);

-- 1220. Equipos, Perifericos y Accesorios - Compra de 01 Camara para Llanta Trasera Moto Boxer 150 + Mano de Obra
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de 01 Camara para Llanta Trasera Moto Boxer 150 + Mano de Obra', 50.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-05-09', 'Compra de 01 Camara para Llanta Trasera Moto Boxer 150 + Mano de Obra'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de 01 Camara para Llanta Trasera Moto Boxer 150 + Mano de Obra' AND date = '2025-05-09'
);

-- 1221. Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo', 34.9, 'expense', 'Llamadas Telefonicas', '2025-05-09', 'Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo' AND date = '2025-05-09'
);

-- 1222. Prestamos a Terceros - Ginocchio Mutto Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio Mutto Karla', 47.0, 'expense', 'Prestamos a Terceros', '2025-05-09', 'Ginocchio Mutto Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio Mutto Karla' AND date = '2025-05-09'
);

-- 1223. Prestamos a Terceros - Pasajes Ginocchio Mutto Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes Ginocchio Mutto Karla', 7.0, 'expense', 'Prestamos a Terceros', '2025-05-09', 'Pasajes Ginocchio Mutto Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes Ginocchio Mutto Karla' AND date = '2025-05-09'
);

-- 1224. Transportes Interprovinciales - Diferencia de Pasajes de Huaraz a Chimbote
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Diferencia de Pasajes de Huaraz a Chimbote', 10.0, 'expense', 'Transportes Interprovinciales', '2025-05-09', 'Diferencia de Pasajes de Huaraz a Chimbote'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Diferencia de Pasajes de Huaraz a Chimbote' AND date = '2025-05-09'
);

-- 1225. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 27.799999999999997, 'expense', 'Viaticos', '2025-05-10', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-05-10'
);

-- 1226. Esparcimiento - Compra 01 Ron Emperador
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Ron Emperador', 21.9, 'expense', 'Esparcimiento', '2025-05-10', 'Compra 01 Ron Emperador'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 01 Ron Emperador' AND date = '2025-05-10'
);

-- 1227. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 140.0, 'expense', 'Depositos Bancarios', '2025-05-10', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-10'
);

-- 1228. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-05-10', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-10'
);

-- 1229. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-05-11', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-05-11'
);

-- 1230. Viaticos - Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Cuellar G Gustavo Adolfo', 30.0, 'expense', 'Viaticos', '2025-05-11', 'Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Cuellar G Gustavo Adolfo' AND date = '2025-05-11'
);

-- 1231. Materiales de Limpieza - Compra de 01 Soda Caustica + 01 Desatorador
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 01 Soda Caustica + 01 Desatorador', 23.0, 'expense', 'Materiales de Limpieza', '2025-05-11', 'Compra de 01 Soda Caustica + 01 Desatorador'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 01 Soda Caustica + 01 Desatorador' AND date = '2025-05-11'
);

-- 1232. Viaticos - Compra de Pan 04 Unds + Compras en Mcdo Bs As + Compras en SuperMercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + Compras en Mcdo Bs As + Compras en SuperMercados Mass', 14.6, 'expense', 'Viaticos', '2025-05-12', 'Compra de Pan 04 Unds + Compras en Mcdo Bs As + Compras en SuperMercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + Compras en Mcdo Bs As + Compras en SuperMercados Mass' AND date = '2025-05-12'
);

-- 1233. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 51.0, 'expense', 'Depositos Bancarios', '2025-05-12', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-12'
);

-- 1234. Materiales de Limpieza - 01 Spray Ambientador Lavanda
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Spray Ambientador Lavanda', 6.5, 'expense', 'Materiales de Limpieza', '2025-05-12', '01 Spray Ambientador Lavanda'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Spray Ambientador Lavanda' AND date = '2025-05-12'
);

-- 1235. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-05-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-05-12'
);

-- 1236. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-05-13', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-05-13'
);

-- 1237. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 19.0, 'expense', 'Depositos Bancarios', '2025-05-13', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-13'
);

-- 1238. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 170.0, 'expense', 'Depositos Bancarios', '2025-05-13', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-13'
);

-- 1239. Viaticos - Compra de Pan 04 + 08 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 + 08 Unds', 3.0, 'expense', 'Viaticos', '2025-05-14', 'Compra de Pan 04 + 08 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 + 08 Unds' AND date = '2025-05-14'
);

-- 1240. Viaticos - Compras de Viveres + Materailes de Limpieza en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras de Viveres + Materailes de Limpieza en Supermercados Mass', 18.450000000000003, 'expense', 'Viaticos', '2025-05-14', 'Compras de Viveres + Materailes de Limpieza en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras de Viveres + Materailes de Limpieza en Supermercados Mass' AND date = '2025-05-14'
);

-- 1241. Materiales de Limpieza - 01 Superglue
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Superglue', 1.0, 'expense', 'Materiales de Limpieza', '2025-05-14', '01 Superglue'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Superglue' AND date = '2025-05-14'
);

-- 1242. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 86.0, 'expense', 'Depositos Bancarios', '2025-05-14', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-14'
);

-- 1243. Retiros Bancarios - Transferencia Interbancaria desde Yape / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Retiros Bancarios - Transferencia Interbancaria desde Yape / Cuellar G Gustavo Adolfo', 40.0, 'expense', 'Retiros Bancarios', '2025-05-14', 'Transferencia Interbancaria desde Yape / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Retiros Bancarios - Transferencia Interbancaria desde Yape / Cuellar G Gustavo Adolfo' AND date = '2025-05-14'
);

-- 1244. Ajuste por Diferencia - Perdida de Efectivo de Caja Chica / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia - Perdida de Efectivo de Caja Chica / Cuellar G Gustavo Adolfo', 100.0, 'expense', 'Ajuste por Diferencia', '2025-05-14', 'Perdida de Efectivo de Caja Chica / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia - Perdida de Efectivo de Caja Chica / Cuellar G Gustavo Adolfo' AND date = '2025-05-14'
);

-- 1245. Prestamos a Terceros - Calderon L Jhon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon', 100.0, 'expense', 'Prestamos a Terceros', '2025-05-14', 'Calderon L Jhon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Calderon L Jhon' AND date = '2025-05-14'
);

-- 1246. Viaticos - Compra 01 kg Salchichas + Ajo Molido
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 kg Salchichas + Ajo Molido', 11.0, 'expense', 'Viaticos', '2025-05-15', 'Compra 01 kg Salchichas + Ajo Molido'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 kg Salchichas + Ajo Molido' AND date = '2025-05-15'
);

-- 1247. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 57.5, 'expense', 'Depositos Bancarios', '2025-05-15', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-15'
);

-- 1248. Viaticos - Compra de Pan 08 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 08 Unds', 2.0, 'expense', 'Viaticos', '2025-05-16', 'Compra de Pan 08 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 08 Unds' AND date = '2025-05-16'
);

-- 1249. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 21.0, 'expense', 'Depositos Bancarios', '2025-05-16', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-16'
);

-- 1250. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 30.0, 'expense', 'Combustibles', '2025-05-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-05-16'
);

-- 1251. Viaticos - Compra de Pan 08 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 08 Unds', 2.0, 'expense', 'Viaticos', '2025-05-17', 'Compra de Pan 08 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 08 Unds' AND date = '2025-05-17'
);

-- 1252. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 5.5, 'expense', 'Depositos Bancarios', '2025-05-17', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-17'
);

-- 1253. Viaticos - Compra de 02 Pollos Enteros / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Pollos Enteros / Cuellar G Gustavo Adolfo', 37.0, 'expense', 'Viaticos', '2025-05-17', 'Compra de 02 Pollos Enteros / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 02 Pollos Enteros / Cuellar G Gustavo Adolfo' AND date = '2025-05-17'
);

-- 1254. Viaticos - Compra de 02 Cachangas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 02 Cachangas', 3.0, 'expense', 'Viaticos', '2025-05-18', 'Compra de 02 Cachangas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 02 Cachangas' AND date = '2025-05-18'
);

-- 1255. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 34.0, 'expense', 'Depositos Bancarios', '2025-05-18', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-18'
);

-- 1256. Viaticos - Compra Pan 04 Unds + 01 Menu - Compra Pan 08 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 04 Unds + 01 Menu - Compra Pan 08 Unds', 16.0, 'expense', 'Viaticos', '2025-05-19', 'Compra Pan 04 Unds + 01 Menu - Compra Pan 08 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 04 Unds + 01 Menu - Compra Pan 08 Unds' AND date = '2025-05-19'
);

-- 1257. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 130.0, 'expense', 'Depositos Bancarios', '2025-05-19', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-19'
);

-- 1258. Depositos Bancarios - Vuelto de S/. 20..0.= por 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Vuelto de S/. 20..0.= por 01 Menu', 7.0, 'expense', 'Depositos Bancarios', '2025-05-19', 'Vuelto de S/. 20..0.= por 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Vuelto de S/. 20..0.= por 01 Menu' AND date = '2025-05-19'
);

-- 1259. Viaticos - Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Supermercados Mass', 17.009999999999998, 'expense', 'Viaticos', '2025-05-19', 'Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Supermercados Mass' AND date = '2025-05-19'
);

-- 1260. Esparcimiento - Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compras en Supermercados Mass', 20.4, 'expense', 'Esparcimiento', '2025-05-19', 'Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compras en Supermercados Mass' AND date = '2025-05-19'
);

-- 1261. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-05-20', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-20'
);

-- 1262. Depositos Bancarios - Devolucion de Prestamos / Ginocchio Mutto Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Devolucion de Prestamos / Ginocchio Mutto Karla', 40.0, 'expense', 'Depositos Bancarios', '2025-05-20', 'Devolucion de Prestamos / Ginocchio Mutto Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Devolucion de Prestamos / Ginocchio Mutto Karla' AND date = '2025-05-20'
);

-- 1263. Trámites - Examen Medico Legista + Pasajes / Cuellar G Gustavo Aolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Examen Medico Legista + Pasajes / Cuellar G Gustavo Aolfo', 40.0, 'expense', 'Trámites', '2025-05-20', 'Examen Medico Legista + Pasajes / Cuellar G Gustavo Aolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Examen Medico Legista + Pasajes / Cuellar G Gustavo Aolfo' AND date = '2025-05-20'
);

-- 1264. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-05-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-05-20'
);

-- 1265. Depositos Bancarios - Cuellar G Gustavo Adolfo / Restitucion de Efectivo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Cuellar G Gustavo Adolfo / Restitucion de Efectivo', 70.0, 'expense', 'Depositos Bancarios', '2025-05-20', 'Cuellar G Gustavo Adolfo / Restitucion de Efectivo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Cuellar G Gustavo Adolfo / Restitucion de Efectivo' AND date = '2025-05-20'
);

-- 1266. Viaticos - Pan 05 Unds + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + Compras en Mcdo Bs As', 42.0, 'expense', 'Viaticos', '2025-05-21', 'Pan 05 Unds + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + Compras en Mcdo Bs As' AND date = '2025-05-21'
);

-- 1267. Pago de Servicios Publicos - Pago Consumo de Energia Electrica Abr y May 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Abr y May 2025', 93.1, 'expense', 'Pago de Servicios Publicos', '2025-05-21', 'Pago Consumo de Energia Electrica Abr y May 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica Abr y May 2025' AND date = '2025-05-21'
);

-- 1268. Pago de Servicios Publicos - Pago Consumo de Agua Potable May 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable May 2025', 41.0, 'expense', 'Pago de Servicios Publicos', '2025-05-21', 'Pago Consumo de Agua Potable May 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable May 2025' AND date = '2025-05-21'
);

-- 1269. Internet - Pago de Plan Win May 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pago de Plan Win May 2025', 69.0, 'expense', 'Internet', '2025-05-21', 'Pago de Plan Win May 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pago de Plan Win May 2025' AND date = '2025-05-21'
);

-- 1270. Habilitacion de Infraestructura - Compra de 01 Caños tipo Cisne Marca Hardmann + 01 Cinta Teflon para Cocina 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Caños tipo Cisne Marca Hardmann + 01 Cinta Teflon para Cocina 2do Nivel', 56.0, 'expense', 'Habilitacion de Infraestructura', '2025-05-21', 'Compra de 01 Caños tipo Cisne Marca Hardmann + 01 Cinta Teflon para Cocina 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Caños tipo Cisne Marca Hardmann + 01 Cinta Teflon para Cocina 2do Nivel' AND date = '2025-05-21'
);

-- 1271. Habilitacion de Infraestructura - Pago de Mano de Ibra por Instalacion de 02 Caños en Cocina 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Ibra por Instalacion de 02 Caños en Cocina 2do Nivel', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-05-21', 'Pago de Mano de Ibra por Instalacion de 02 Caños en Cocina 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Ibra por Instalacion de 02 Caños en Cocina 2do Nivel' AND date = '2025-05-21'
);

-- 1272. Prestamos a Terceros - Calderon L Jhon / Prestamo Total S/. 300.00.= a Pagar el 10 Jun 2025- Pago Final S/. 360.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Calderon L Jhon / Prestamo Total S/. 300.00.= a Pagar el 10 Jun 2025- Pago Final S/. 360.00.=', 200.0, 'expense', 'Prestamos a Terceros', '2025-05-21', 'Calderon L Jhon / Prestamo Total S/. 300.00.= a Pagar el 10 Jun 2025- Pago Final S/. 360.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Calderon L Jhon / Prestamo Total S/. 300.00.= a Pagar el 10 Jun 2025- Pago Final S/. 360.00.=' AND date = '2025-05-21'
);

-- 1273. Prestamos a Terceros - Perdida de Dinero por Apuesta / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Perdida de Dinero por Apuesta / Cuellar G Gustavo Adolfo', 500.0, 'expense', 'Prestamos a Terceros', '2025-05-21', 'Perdida de Dinero por Apuesta / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Perdida de Dinero por Apuesta / Cuellar G Gustavo Adolfo' AND date = '2025-05-21'
);

-- 1274. Prestamos a Terceros - Perdida de Dinero por Apuesta / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Perdida de Dinero por Apuesta / Cuellar G Gustavo Adolfo', 200.0, 'expense', 'Prestamos a Terceros', '2025-05-21', 'Perdida de Dinero por Apuesta / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Perdida de Dinero por Apuesta / Cuellar G Gustavo Adolfo' AND date = '2025-05-21'
);

-- 1275. Ajuste por Diferencia - Perdida de Efectivo de Caja Chica / Cuellar V Jorge Eduardo (S/. 10.00.=)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia - Perdida de Efectivo de Caja Chica / Cuellar V Jorge Eduardo (S/. 10.00.=)', 1.4000000000000004, 'expense', 'Ajuste por Diferencia', '2025-05-21', 'Perdida de Efectivo de Caja Chica / Cuellar V Jorge Eduardo (S/. 10.00.=)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia - Perdida de Efectivo de Caja Chica / Cuellar V Jorge Eduardo (S/. 10.00.=)' AND date = '2025-05-21'
);

-- 1276. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 3.0, 'expense', 'Viaticos', '2025-05-22', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-05-22'
);

-- 1277. Prestamos a Terceros - Vuaticos / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Vuaticos / Cuellar G Gustavo Adolfo', 20.0, 'expense', 'Prestamos a Terceros', '2025-05-22', 'Vuaticos / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Vuaticos / Cuellar G Gustavo Adolfo' AND date = '2025-05-22'
);

-- 1278. Viaticos- Compra de Pan 08 Unds + Compras en Supermercado Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 29.1, 'expense', 'Viaticos', '2025-05-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-05-23'
);

-- 1279. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 35.0, 'expense', 'Combustibles', '2025-05-23', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-05-23'
);

-- 1280. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 60.0, 'expense', 'Depositos Bancarios', '2025-05-23', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-23'
);

-- 1281. Viaticos - Compras en Supermercado Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Supermercado Mass', 2.3, 'expense', 'Viaticos', '2025-05-24', 'Compras en Supermercado Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Supermercado Mass' AND date = '2025-05-24'
);

-- 1282. Viaticos - Arroz Chafa + 01 Bebida
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Arroz Chafa + 01 Bebida', 17.0, 'expense', 'Viaticos', '2025-05-24', 'Arroz Chafa + 01 Bebida'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Arroz Chafa + 01 Bebida' AND date = '2025-05-24'
);

-- 1283. Materiales de Limpieza - Compra de 02 Trapeadores de Franela
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de 02 Trapeadores de Franela', 9.8, 'expense', 'Materiales de Limpieza', '2025-05-24', 'Compra de 02 Trapeadores de Franela'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de 02 Trapeadores de Franela' AND date = '2025-05-24'
);

-- 1284. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 31.0, 'expense', 'Depositos Bancarios', '2025-05-24', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-24'
);

-- 1285. Equipos, Perifericos y Accesorios - Compra e Instalacion de Carburador Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra e Instalacion de Carburador Moto Boxer 150', 80.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-05-24', 'Compra e Instalacion de Carburador Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra e Instalacion de Carburador Moto Boxer 150' AND date = '2025-05-24'
);

-- 1286. Equipos, Perifericos y Accesorios - Compra de Bateria + Partes + Mantenimiento + Cambio de Aceite Moto Boxer 150
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra de Bateria + Partes + Mantenimiento + Cambio de Aceite Moto Boxer 150', 302.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-05-24', 'Compra de Bateria + Partes + Mantenimiento + Cambio de Aceite Moto Boxer 150'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra de Bateria + Partes + Mantenimiento + Cambio de Aceite Moto Boxer 150' AND date = '2025-05-24'
);

-- 1287. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 25.099999999999998, 'expense', 'Viaticos', '2025-05-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-05-25'
);

-- 1288. Materiales de Limpieza - Compra PH 20 Unds + 02 Lejias 580 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra PH 20 Unds + 02 Lejias 580 ml', 24.4, 'expense', 'Materiales de Limpieza', '2025-05-25', 'Compra PH 20 Unds + 02 Lejias 580 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra PH 20 Unds + 02 Lejias 580 ml' AND date = '2025-05-25'
);

-- 1289. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 32.0, 'expense', 'Depositos Bancarios', '2025-05-25', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-25'
);

-- 1290. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 100.0, 'expense', 'Depositos Bancarios', '2025-05-26', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-26'
);

-- 1291. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-05-26', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-05-26'
);

-- 1292. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-05-27', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-05-27'
);

-- 1293. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 60.0, 'expense', 'Depositos Bancarios', '2025-05-27', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-27'
);

-- 1294. Viaticos - Compra de Pan 04 Unds + 01 Tarro Leche 390 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + 01 Tarro Leche 390 gr', 3.5, 'expense', 'Viaticos', '2025-05-28', 'Compra de Pan 04 Unds + 01 Tarro Leche 390 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + 01 Tarro Leche 390 gr' AND date = '2025-05-28'
);

-- 1295. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-05-28', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-05-28'
);

-- 1296. Viaticos - Pan 05 Unds + Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Pan 05 Unds + Compras en Supermercados Mass', 21.0, 'expense', 'Viaticos', '2025-05-29', 'Pan 05 Unds + Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Pan 05 Unds + Compras en Supermercados Mass' AND date = '2025-05-29'
);

-- 1297. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 5.5, 'expense', 'Pasajes', '2025-05-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-05-30'
);

-- 1298. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 9.0, 'expense', 'Viaticos', '2025-05-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-05-30'
);

-- 1299. Corte de Pelo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Corte de Pelo', 8.0, 'expense', 'Corte de Pelo', '2025-05-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Corte de Pelo' AND date = '2025-05-30'
);

-- 1300. Articulos Personales - Compra de 01 Juego de 04 Coladores
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Juego de 04 Coladores', 3.8, 'expense', 'Articulos Personales', '2025-05-30', 'Compra de 01 Juego de 04 Coladores'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Juego de 04 Coladores' AND date = '2025-05-30'
);

-- 1301. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-05-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-05-30'
);

-- 1302. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 23.5, 'expense', 'Viaticos', '2025-05-31', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-05-31'
);

-- 1303. Materiales de Limpieza - 01 Soda Caustica
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Soda Caustica', 13.0, 'expense', 'Materiales de Limpieza', '2025-05-31', '01 Soda Caustica'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Soda Caustica' AND date = '2025-05-31'
);

-- 1304. Viaticos - Compra de Pan 05 Unds + Compras en Mcd Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Compras en Mcd Bs As', 9.5, 'expense', 'Viaticos', '2025-06-01', 'Compra de Pan 05 Unds + Compras en Mcd Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Compras en Mcd Bs As' AND date = '2025-06-01'
);

-- 1305. Habilitacion de Infraestructura - Compra de 01 Foco LED + 01 Pestillo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Foco LED + 01 Pestillo', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-01', 'Compra de 01 Foco LED + 01 Pestillo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Foco LED + 01 Pestillo' AND date = '2025-06-01'
);

-- 1306. Habilitacion de Infraestructura - Pago de Mano de Obra por Refaccion + Instalacion Puerta Azotea / Calderon L Jhon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Refaccion + Instalacion Puerta Azotea / Calderon L Jhon', 60.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-01', 'Pago de Mano de Obra por Refaccion + Instalacion Puerta Azotea / Calderon L Jhon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Refaccion + Instalacion Puerta Azotea / Calderon L Jhon' AND date = '2025-06-01'
);

-- 1307. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-06-01', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-06-01'
);

-- 1308. Combustibles Motocicleta / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Combustibles', 40.0, 'expense', 'Combustibles', '2025-06-02', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Combustibles' AND date = '2025-06-02'
);

-- 1309. Viaticos - Compra 01 Mantequilla 100 gr +  Bocaditos 90 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Mantequilla 100 gr +  Bocaditos 90 gr', 6.8, 'expense', 'Viaticos', '2025-06-03', 'Compra 01 Mantequilla 100 gr +  Bocaditos 90 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Mantequilla 100 gr +  Bocaditos 90 gr' AND date = '2025-06-03'
);

-- 1310. Viaticos - 01 Arroz Chaufa + 01 Caldo de Gallina
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - 01 Arroz Chaufa + 01 Caldo de Gallina', 30.0, 'expense', 'Viaticos', '2025-06-03', '01 Arroz Chaufa + 01 Caldo de Gallina'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - 01 Arroz Chaufa + 01 Caldo de Gallina' AND date = '2025-06-03'
);

-- 1311. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-06-03', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-06-03'
);

-- 1312. Trámites - Licencia de Conducir A1 Pago a Cuenta S/. 350.00.= Saldo Pendiente S/. 1,000.00.= / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Licencia de Conducir A1 Pago a Cuenta S/. 350.00.= Saldo Pendiente S/. 1,000.00.= / Cuellar G Gustavo Adolfo', 350.0, 'expense', 'Trámites', '2025-06-03', 'Licencia de Conducir A1 Pago a Cuenta S/. 350.00.= Saldo Pendiente S/. 1,000.00.= / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Licencia de Conducir A1 Pago a Cuenta S/. 350.00.= Saldo Pendiente S/. 1,000.00.= / Cuellar G Gustavo Adolfo' AND date = '2025-06-03'
);

-- 1313. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 9.5, 'expense', 'Pasajes', '2025-06-04', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-06-04'
);

-- 1314. Viaticos - Compra 01 Yogurth 800 ml + Pan 05 Unds + Porcion Chicharrones
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Yogurth 800 ml + Pan 05 Unds + Porcion Chicharrones', 18.5, 'expense', 'Viaticos', '2025-06-04', 'Compra 01 Yogurth 800 ml + Pan 05 Unds + Porcion Chicharrones'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Yogurth 800 ml + Pan 05 Unds + Porcion Chicharrones' AND date = '2025-06-04'
);

-- 1315. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-06-04', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-06-04'
);

-- 1316. Equipos, Perifericos y Accesorios - Cambio de Pantalla Smartphone Huawei Y6 2019 + Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Cambio de Pantalla Smartphone Huawei Y6 2019 + Pasajes', 80.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-06-04', 'Cambio de Pantalla Smartphone Huawei Y6 2019 + Pasajes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Cambio de Pantalla Smartphone Huawei Y6 2019 + Pasajes' AND date = '2025-06-04'
);

-- 1317. Equipos, Perifericos y Accesorios - Cambio de Base Conector Smartphone Huawei Y6 2019 + Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Cambio de Base Conector Smartphone Huawei Y6 2019 + Pasajes', 20.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-06-04', 'Cambio de Base Conector Smartphone Huawei Y6 2019 + Pasajes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Cambio de Base Conector Smartphone Huawei Y6 2019 + Pasajes' AND date = '2025-06-04'
);

-- 1318. Equipos, Perifericos y Accesorios - Formateo Smartphone Huawei Y6 2019 + Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Formateo Smartphone Huawei Y6 2019 + Pasajes', 20.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-06-04', 'Formateo Smartphone Huawei Y6 2019 + Pasajes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Formateo Smartphone Huawei Y6 2019 + Pasajes' AND date = '2025-06-04'
);

-- 1319. Pago de Remuneraciones - Pago por 02 Horas Aprendizaje de Conduccion Automovil / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Pago por 02 Horas Aprendizaje de Conduccion Automovil / Cuellar G Gustavo A', 70.0, 'expense', 'Pago de Remuneraciones', '2025-06-04', 'Pago por 02 Horas Aprendizaje de Conduccion Automovil / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Remuneraciones - Pago por 02 Horas Aprendizaje de Conduccion Automovil / Cuellar G Gustavo A' AND date = '2025-06-04'
);

-- 1320. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 6.0, 'expense', 'Pasajes', '2025-06-05', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-06-05'
);

-- 1321. Transportes Interprovinciales - Transporte de Nuevo Chimbote a Huacho ida y vuelta / Cuellat G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Transporte de Nuevo Chimbote a Huacho ida y vuelta / Cuellat G Gustavo Adolfo', 120.0, 'expense', 'Transportes Interprovinciales', '2025-06-05', 'Transporte de Nuevo Chimbote a Huacho ida y vuelta / Cuellat G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Transporte de Nuevo Chimbote a Huacho ida y vuelta / Cuellat G Gustavo Adolfo' AND date = '2025-06-05'
);

-- 1322. Equipos, Perifericos y Accesorios - Comrpra de Cargador para Smartphone Huawei Y6 2019
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Comrpra de Cargador para Smartphone Huawei Y6 2019', 15.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-06-05', 'Comrpra de Cargador para Smartphone Huawei Y6 2019'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Comrpra de Cargador para Smartphone Huawei Y6 2019' AND date = '2025-06-05'
);

-- 1323. Equipos, Perifericos y Accesorios - Cambio de Pantalla Smartphone Samsung A21 S
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Cambio de Pantalla Smartphone Samsung A21 S', 85.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-06-05', 'Cambio de Pantalla Smartphone Samsung A21 S'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Cambio de Pantalla Smartphone Samsung A21 S' AND date = '2025-06-05'
);

-- 1324. Equipos, Perifericos y Accesorios - Parchado Rueda Moto Boer 150 / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Parchado Rueda Moto Boer 150 / Cuellar G Gustavo A', 15.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-06-05', 'Parchado Rueda Moto Boer 150 / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Parchado Rueda Moto Boer 150 / Cuellar G Gustavo A' AND date = '2025-06-05'
);

-- 1325. Pago de Remuneraciones - Pago por 02 Horas Aprendizaje de Conduccion Automovil / Cuellar G Gustavo A
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Remuneraciones - Pago por 02 Horas Aprendizaje de Conduccion Automovil / Cuellar G Gustavo A', 70.0, 'expense', 'Pago de Remuneraciones', '2025-06-05', 'Pago por 02 Horas Aprendizaje de Conduccion Automovil / Cuellar G Gustavo A'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Remuneraciones - Pago por 02 Horas Aprendizaje de Conduccion Automovil / Cuellar G Gustavo A' AND date = '2025-06-05'
);

-- 1326. Trámites - Pago de Saldo Pendiente por Tramite Licencia de Conducir A1 / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago de Saldo Pendiente por Tramite Licencia de Conducir A1 / Cuellar G Gustavo Adolfo', 1000.0, 'expense', 'Trámites', '2025-06-05', 'Pago de Saldo Pendiente por Tramite Licencia de Conducir A1 / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Pago de Saldo Pendiente por Tramite Licencia de Conducir A1 / Cuellar G Gustavo Adolfo' AND date = '2025-06-05'
);

-- 1327. Fotocopias - DNI + Certificado Medico + 03 Vouchers de Pago BN
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Fotocopias - DNI + Certificado Medico + 03 Vouchers de Pago BN', 3.1, 'expense', 'Fotocopias', '2025-06-05', 'DNI + Certificado Medico + 03 Vouchers de Pago BN'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Fotocopias - DNI + Certificado Medico + 03 Vouchers de Pago BN' AND date = '2025-06-05'
);

-- 1328. Viaticos - Compra de Pam 05 Unds + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pam 05 Unds + Compras en Mcdo Bs As', 25.5, 'expense', 'Viaticos', '2025-06-06', 'Compra de Pam 05 Unds + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pam 05 Unds + Compras en Mcdo Bs As' AND date = '2025-06-06'
);

-- 1329. Prestamos a Terceros - Alquiler Auto Automatico + Pago 01 Hora clases + Puesto en Cola / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Alquiler Auto Automatico + Pago 01 Hora clases + Puesto en Cola / Cuellar G Gustavo Adolfo', 110.0, 'expense', 'Prestamos a Terceros', '2025-06-06', 'Alquiler Auto Automatico + Pago 01 Hora clases + Puesto en Cola / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Alquiler Auto Automatico + Pago 01 Hora clases + Puesto en Cola / Cuellar G Gustavo Adolfo' AND date = '2025-06-06'
);

-- 1330. Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo', 35.0, 'expense', 'Llamadas Telefonicas', '2025-06-06', 'Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Pago de Servicio Mensual Movistar / Cuellar G Gustavo Adolfo' AND date = '2025-06-06'
);

-- 1331. Esparcimiento - Compra 01 Ron Cartavio 750 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra 01 Ron Cartavio 750 ml', 33.9, 'expense', 'Esparcimiento', '2025-06-06', 'Compra 01 Ron Cartavio 750 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra 01 Ron Cartavio 750 ml' AND date = '2025-06-06'
);

-- 1332. Esparcimiento - Compra de 01 Bebida Coca Cola 1,50 Lt + Bocaditos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra de 01 Bebida Coca Cola 1,50 Lt + Bocaditos', 10.0, 'expense', 'Esparcimiento', '2025-06-06', 'Compra de 01 Bebida Coca Cola 1,50 Lt + Bocaditos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra de 01 Bebida Coca Cola 1,50 Lt + Bocaditos' AND date = '2025-06-06'
);

-- 1333. Viaticos - Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Supermercados Mass', 22.5, 'expense', 'Viaticos', '2025-06-07', 'Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Supermercados Mass' AND date = '2025-06-07'
);

-- 1334. Viaticos - Compra 01 Fuente Ceviche + 01 Cerveza de Trigo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Fuente Ceviche + 01 Cerveza de Trigo', 40.0, 'expense', 'Viaticos', '2025-06-07', 'Compra 01 Fuente Ceviche + 01 Cerveza de Trigo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Fuente Ceviche + 01 Cerveza de Trigo' AND date = '2025-06-07'
);

-- 1335. Articulos Personales - Compra de 06 Vasos de Vidrio
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 06 Vasos de Vidrio', 6.8, 'expense', 'Articulos Personales', '2025-06-07', 'Compra de 06 Vasos de Vidrio'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 06 Vasos de Vidrio' AND date = '2025-06-07'
);

-- 1336. Viaticos - Compras en Supermercado Mass + Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Supermercado Mass + Menu', 9.459999999999999, 'expense', 'Viaticos', '2025-06-08', 'Compras en Supermercado Mass + Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Supermercado Mass + Menu' AND date = '2025-06-08'
);

-- 1337. Viaticos - Compra de 01 Menu + Platanos 10 Unds + Mandarinas 02 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Menu + Platanos 10 Unds + Mandarinas 02 Kg', 19.0, 'expense', 'Viaticos', '2025-06-09', 'Compra de 01 Menu + Platanos 10 Unds + Mandarinas 02 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Menu + Platanos 10 Unds + Mandarinas 02 Kg' AND date = '2025-06-09'
);

-- 1338. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 38.0, 'expense', 'Depositos Bancarios', '2025-06-09', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-06-09'
);

-- 1339. Trámites - Pago por Permiso Internacional de Conduccion Automovol Touring del Peru / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - Pago por Permiso Internacional de Conduccion Automovol Touring del Peru / Cuellar G Gustavo Adolfo', 275.0, 'expense', 'Trámites', '2025-06-09', 'Pago por Permiso Internacional de Conduccion Automovol Touring del Peru / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - Pago por Permiso Internacional de Conduccion Automovol Touring del Peru / Cuellar G Gustavo Adolfo' AND date = '2025-06-09'
);

-- 1340. Viaticos - Compras en Mcdo Bs As + Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Mcdo Bs As + Pan 04 Unds', 38.37, 'expense', 'Viaticos', '2025-06-10', 'Compras en Mcdo Bs As + Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Mcdo Bs As + Pan 04 Unds' AND date = '2025-06-10'
);

-- 1341. Mascotas - Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos', 113.0, 'expense', 'Mascotas', '2025-06-10', 'Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de 01 Saco MiMascot 18 Kg Alimento para Gatos' AND date = '2025-06-10'
);

-- 1342. Mascotas - Compra de 02 Platos de Mascotas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Mascotas - Compra de 02 Platos de Mascotas', 8.0, 'expense', 'Mascotas', '2025-06-10', 'Compra de 02 Platos de Mascotas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Mascotas - Compra de 02 Platos de Mascotas' AND date = '2025-06-10'
);

-- 1343. Trámites - 02 Fichas RENIEC / Ginocchio Mutto Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Trámites - 02 Fichas RENIEC / Ginocchio Mutto Karla', 9.0, 'expense', 'Trámites', '2025-06-10', '02 Fichas RENIEC / Ginocchio Mutto Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Trámites - 02 Fichas RENIEC / Ginocchio Mutto Karla' AND date = '2025-06-10'
);

-- 1344. Viaticos - Fuente de Ceviche + Fuente de Chicharrones
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Fuente de Ceviche + Fuente de Chicharrones', 10.0, 'expense', 'Viaticos', '2025-06-11', 'Fuente de Ceviche + Fuente de Chicharrones'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Fuente de Ceviche + Fuente de Chicharrones' AND date = '2025-06-11'
);

-- 1345. Materiales de Limpieza - Compra de Desatorador de Desague 01 Gl
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compra de Desatorador de Desague 01 Gl', 38.0, 'expense', 'Materiales de Limpieza', '2025-06-11', 'Compra de Desatorador de Desague 01 Gl'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compra de Desatorador de Desague 01 Gl' AND date = '2025-06-11'
);

-- 1346. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.43, 'expense', 'Ajuste por Diferencia', '2025-06-11', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2025-06-11'
);

-- 1347. Viaticos - Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en Supermercados Mass', 23.4, 'expense', 'Viaticos', '2025-06-12', 'Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en Supermercados Mass' AND date = '2025-06-12'
);

-- 1348. Materiales de Limpieza - 01 Paño para Mopear
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - 01 Paño para Mopear', 6.5, 'expense', 'Materiales de Limpieza', '2025-06-12', '01 Paño para Mopear'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - 01 Paño para Mopear' AND date = '2025-06-12'
);

-- 1349. Esparcimiento
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento', 5.9, 'expense', 'Esparcimiento', '2025-06-12', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento' AND date = '2025-06-12'
);

-- 1350. Llamadas Telefonicas - Recarga Celular 9 43378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 3.0, 'expense', 'Llamadas Telefonicas', '2025-06-12', 'Recarga Celular 9 43378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 43378708' AND date = '2025-06-12'
);

-- 1351. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 7.0, 'expense', 'Pasajes', '2025-06-13', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-06-13'
);

-- 1352. Viaticos - Compta de Pan 06 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compta de Pan 06 Unds', 1.5, 'expense', 'Viaticos', '2025-06-13', 'Compta de Pan 06 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compta de Pan 06 Unds' AND date = '2025-06-13'
);

-- 1353. Articulos Personales - Compra de 01 Maleta de Viaje 10 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Maleta de Viaje 10 Kg', 100.0, 'expense', 'Articulos Personales', '2025-06-13', 'Compra de 01 Maleta de Viaje 10 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Maleta de Viaje 10 Kg' AND date = '2025-06-13'
);

-- 1354. Transportes Interprovinciales - Compra 02 Pasajes de Chimbote a Lima
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Compra 02 Pasajes de Chimbote a Lima', 100.0, 'expense', 'Transportes Interprovinciales', '2025-06-13', 'Compra 02 Pasajes de Chimbote a Lima'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Compra 02 Pasajes de Chimbote a Lima' AND date = '2025-06-13'
);

-- 1355. Viaticos - Compra Pan 04 Unds + Filete de Caballa 04 Unds + 02 Cachangas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 04 Unds + Filete de Caballa 04 Unds + 02 Cachangas', 14.0, 'expense', 'Viaticos', '2025-06-14', 'Compra Pan 04 Unds + Filete de Caballa 04 Unds + 02 Cachangas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 04 Unds + Filete de Caballa 04 Unds + 02 Cachangas' AND date = '2025-06-14'
);

-- 1356. Equipos, Perifericos y Accesorios - Compra 01 Par Audifonos Lenovo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Equipos, Perifericos y Accesorios - Compra 01 Par Audifonos Lenovo', 43.0, 'expense', 'Equipos, Perifericos y Accesorios', '2025-06-14', 'Compra 01 Par Audifonos Lenovo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Equipos, Perifericos y Accesorios - Compra 01 Par Audifonos Lenovo' AND date = '2025-06-14'
);

-- 1357. Pasajes - Taxi desde 03 Octubre al Mcdo Alfonso Ugarte + Colectvo a Amercia Express 03 de Octubre
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Taxi desde 03 Octubre al Mcdo Alfonso Ugarte + Colectvo a Amercia Express 03 de Octubre', 14.0, 'expense', 'Pasajes', '2025-06-15', 'Taxi desde 03 Octubre al Mcdo Alfonso Ugarte + Colectvo a Amercia Express 03 de Octubre'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Taxi desde 03 Octubre al Mcdo Alfonso Ugarte + Colectvo a Amercia Express 03 de Octubre' AND date = '2025-06-15'
);

-- 1358. Viaticos - Compra Pan 02 Unds + 02 Emolientes+ 01 Clarito
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 02 Unds + 02 Emolientes+ 01 Clarito', 6.5, 'expense', 'Viaticos', '2025-06-15', 'Compra Pan 02 Unds + 02 Emolientes+ 01 Clarito'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 02 Unds + 02 Emolientes+ 01 Clarito' AND date = '2025-06-15'
);

-- 1359. Gastos Medicos - Compra 01 Frasco Lactulosa 180 ml
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra 01 Frasco Lactulosa 180 ml', 15.5, 'expense', 'Gastos Medicos', '2025-06-15', 'Compra 01 Frasco Lactulosa 180 ml'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra 01 Frasco Lactulosa 180 ml' AND date = '2025-06-15'
);

-- 1360. Gastos Medicos - 10 Compra 10 Grageas Simeticina
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - 10 Compra 10 Grageas Simeticina', 4.0, 'expense', 'Gastos Medicos', '2025-06-15', '10 Compra 10 Grageas Simeticina'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - 10 Compra 10 Grageas Simeticina' AND date = '2025-06-15'
);

-- 1361. Articulos Personales - 01 Par Lentes de Sol
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - 01 Par Lentes de Sol', 20.0, 'expense', 'Articulos Personales', '2025-06-15', '01 Par Lentes de Sol'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - 01 Par Lentes de Sol' AND date = '2025-06-15'
);

-- 1362. Articulos Personales para Terceros  - 01 Par Lentes de Sol / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - 01 Par Lentes de Sol / Cuellar G Gustavo Adolfo', 20.0, 'expense', 'Articulos Personales', '2025-06-15', '01 Par Lentes de Sol / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - 01 Par Lentes de Sol / Cuellar G Gustavo Adolfo' AND date = '2025-06-15'
);

-- 1363. Prestamos a Terceros - Deposito Cta Ahorros BCP de Cuellar G Gustavo Adolfo / Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Deposito Cta Ahorros BCP de Cuellar G Gustavo Adolfo / Viaticos', 20.0, 'expense', 'Prestamos a Terceros', '2025-06-15', 'Deposito Cta Ahorros BCP de Cuellar G Gustavo Adolfo / Viaticos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Deposito Cta Ahorros BCP de Cuellar G Gustavo Adolfo / Viaticos' AND date = '2025-06-15'
);

-- 1364. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 2.0, 'expense', 'Pasajes', '2025-06-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-06-16'
);

-- 1365. Prestamos a Terceros - Pasajes - Taxi desde Dpto La Victoria hacia Migraciones Jr Lampa 545
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes - Taxi desde Dpto La Victoria hacia Migraciones Jr Lampa 545', 10.0, 'expense', 'Prestamos a Terceros', '2025-06-16', 'Pasajes - Taxi desde Dpto La Victoria hacia Migraciones Jr Lampa 545'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes - Taxi desde Dpto La Victoria hacia Migraciones Jr Lampa 545' AND date = '2025-06-16'
);

-- 1366. Prestamos a Terceros - Pasajes - Taxi desde Migraciones hacia Ministerio de Interior Pza Santa Rosa - San Isidro
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes - Taxi desde Migraciones hacia Ministerio de Interior Pza Santa Rosa - San Isidro', 18.0, 'expense', 'Prestamos a Terceros', '2025-06-16', 'Pasajes - Taxi desde Migraciones hacia Ministerio de Interior Pza Santa Rosa - San Isidro'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes - Taxi desde Migraciones hacia Ministerio de Interior Pza Santa Rosa - San Isidro' AND date = '2025-06-16'
);

-- 1367. Prestamos a Terceros - Pasajes - Taxi desde Ministerio de Interior Pza Santa Rosa - San Isidro a Comisaria San Isidro Calle Antequera - San Isidro
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes - Taxi desde Ministerio de Interior Pza Santa Rosa - San Isidro a Comisaria San Isidro Calle Antequera - San Isidro', 8.0, 'expense', 'Prestamos a Terceros', '2025-06-16', 'Pasajes - Taxi desde Ministerio de Interior Pza Santa Rosa - San Isidro a Comisaria San Isidro Calle Antequera - San Isidro'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes - Taxi desde Ministerio de Interior Pza Santa Rosa - San Isidro a Comisaria San Isidro Calle Antequera - San Isidro' AND date = '2025-06-16'
);

-- 1368. Prestamos a Terceros - Pasajes - Taxi desde Comisaria San Isidro Calle Antequera - San Isidro a Automovil Touring Club del Peru - Lince
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes - Taxi desde Comisaria San Isidro Calle Antequera - San Isidro a Automovil Touring Club del Peru - Lince', 8.0, 'expense', 'Prestamos a Terceros', '2025-06-16', 'Pasajes - Taxi desde Comisaria San Isidro Calle Antequera - San Isidro a Automovil Touring Club del Peru - Lince'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes - Taxi desde Comisaria San Isidro Calle Antequera - San Isidro a Automovil Touring Club del Peru - Lince' AND date = '2025-06-16'
);

-- 1369. Prestamos a Terceros - Pasajes - Taxi desde Automovil Touring Club del Peru - Lince a Supermercados Metro - La Victoria
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Pasajes - Taxi desde Automovil Touring Club del Peru - Lince a Supermercados Metro - La Victoria', 10.0, 'expense', 'Prestamos a Terceros', '2025-06-16', 'Pasajes - Taxi desde Automovil Touring Club del Peru - Lince a Supermercados Metro - La Victoria'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Pasajes - Taxi desde Automovil Touring Club del Peru - Lince a Supermercados Metro - La Victoria' AND date = '2025-06-16'
);

-- 1370. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 2.7, 'expense', 'Viaticos', '2025-06-16', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-06-16'
);

-- 1371. Viaticos - Compras de Viveres en Supermercados Metro La Victoria
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras de Viveres en Supermercados Metro La Victoria', 27.49, 'expense', 'Viaticos', '2025-06-16', 'Compras de Viveres en Supermercados Metro La Victoria'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras de Viveres en Supermercados Metro La Victoria' AND date = '2025-06-16'
);

-- 1372. Prestamos a Terceros - Fotocopias - Scaneos e Impresiones / DNI + Licencia de Conducir + Boleto de Viaje + Invitto a Itala
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Fotocopias - Scaneos e Impresiones / DNI + Licencia de Conducir + Boleto de Viaje + Invitto a Itala', 11.8, 'expense', 'Prestamos a Terceros', '2025-06-16', 'Fotocopias - Scaneos e Impresiones / DNI + Licencia de Conducir + Boleto de Viaje + Invitto a Itala'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Fotocopias - Scaneos e Impresiones / DNI + Licencia de Conducir + Boleto de Viaje + Invitto a Itala' AND date = '2025-06-16'
);

-- 1373. Prestamos a Terceros - Fotocopias - Impresion de Formato de Automovil Touring Club del Peru
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Fotocopias - Impresion de Formato de Automovil Touring Club del Peru', 1.0, 'expense', 'Prestamos a Terceros', '2025-06-16', 'Fotocopias - Impresion de Formato de Automovil Touring Club del Peru'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Fotocopias - Impresion de Formato de Automovil Touring Club del Peru' AND date = '2025-06-16'
);

-- 1374. Prestamos a Terceros - Ginocchio Mutto Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio Mutto Karla', 500.0, 'expense', 'Prestamos a Terceros', '2025-06-17', 'Ginocchio Mutto Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio Mutto Karla' AND date = '2025-06-17'
);

-- 1375. Prestamos a Terceros - Ginocchio Mutto Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio Mutto Karla', 300.0, 'expense', 'Prestamos a Terceros', '2025-06-17', 'Ginocchio Mutto Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio Mutto Karla' AND date = '2025-06-17'
);

-- 1376. Prestamos a Terceros - Fotocopias - Fotocopia DNI + Carta Poder para recoger Denuncia Policial Apostillada
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Fotocopias - Fotocopia DNI + Carta Poder para recoger Denuncia Policial Apostillada', 5.0, 'expense', 'Prestamos a Terceros', '2025-06-17', 'Fotocopias - Fotocopia DNI + Carta Poder para recoger Denuncia Policial Apostillada'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Fotocopias - Fotocopia DNI + Carta Poder para recoger Denuncia Policial Apostillada' AND date = '2025-06-17'
);

-- 1377. Prestamos a Terceros - Efectivo para Comprar 180.00.= EUROS / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Efectivo para Comprar 180.00.= EUROS / Cuellar G Gustavo Adolfo', 770.0, 'expense', 'Prestamos a Terceros', '2025-06-17', 'Efectivo para Comprar 180.00.= EUROS / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Efectivo para Comprar 180.00.= EUROS / Cuellar G Gustavo Adolfo' AND date = '2025-06-17'
);

-- 1378. Prestamos a Terceros - Trámites - Checkin del Pasaje Aereo de Lima - Madrid - Milano
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Trámites - Checkin del Pasaje Aereo de Lima - Madrid - Milano', 6.0, 'expense', 'Prestamos a Terceros', '2025-06-17', 'Trámites - Checkin del Pasaje Aereo de Lima - Madrid - Milano'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Trámites - Checkin del Pasaje Aereo de Lima - Madrid - Milano' AND date = '2025-06-17'
);

-- 1379. Pasajes - Pje AeroDirecto desde Aeropuerto a Pza San Martin + Pje desde Av Abancay a Dpto La Victoria + Pje desde America Express Nvo Chimbote a Casa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Pje AeroDirecto desde Aeropuerto a Pza San Martin + Pje desde Av Abancay a Dpto La Victoria + Pje desde America Express Nvo Chimbote a Casa', 7.5, 'expense', 'Pasajes', '2025-06-18', 'Pje AeroDirecto desde Aeropuerto a Pza San Martin + Pje desde Av Abancay a Dpto La Victoria + Pje desde America Express Nvo Chimbote a Casa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Pje AeroDirecto desde Aeropuerto a Pza San Martin + Pje desde Av Abancay a Dpto La Victoria + Pje desde America Express Nvo Chimbote a Casa' AND date = '2025-06-18'
);

-- 1380. Transportes Interprovinciales - Pasaje de Lima a Nuevo Chimbote
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasaje de Lima a Nuevo Chimbote', 40.0, 'expense', 'Transportes Interprovinciales', '2025-06-18', 'Pasaje de Lima a Nuevo Chimbote'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasaje de Lima a Nuevo Chimbote' AND date = '2025-06-18'
);

-- 1381. Viaticos - Compra Infusiones Tentaciones de los Andes + Chia de los Apus
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Infusiones Tentaciones de los Andes + Chia de los Apus', 23.0, 'expense', 'Viaticos', '2025-06-18', 'Compra Infusiones Tentaciones de los Andes + Chia de los Apus'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Infusiones Tentaciones de los Andes + Chia de los Apus' AND date = '2025-06-18'
);

-- 1382. Viaticos - Compras en SuperMercados Plaza Vea Manco Capac
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compras en SuperMercados Plaza Vea Manco Capac', 5.89, 'expense', 'Viaticos', '2025-06-18', 'Compras en SuperMercados Plaza Vea Manco Capac'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compras en SuperMercados Plaza Vea Manco Capac' AND date = '2025-06-18'
);

-- 1383. Pasajes - Compra de Tarjeta Transporte Local AEMUS / Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Compra de Tarjeta Transporte Local AEMUS / Cuellar G Gustavo Adolfo', 4.0, 'expense', 'Pasajes', '2025-06-18', 'Compra de Tarjeta Transporte Local AEMUS / Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Compra de Tarjeta Transporte Local AEMUS / Cuellar G Gustavo Adolfo' AND date = '2025-06-18'
);

-- 1384. Materiales de Limpieza - Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza - Compras en Supermercados Mass', 36.3, 'expense', 'Materiales de Limpieza', '2025-06-19', 'Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza - Compras en Supermercados Mass' AND date = '2025-06-19'
);

-- 1385. Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo', 50.0, 'expense', 'Depositos Bancarios', '2025-06-19', 'Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Deposito en Cta Ahorros M/N a cuenta de Cuellar G Gustavo Adolfo' AND date = '2025-06-19'
);

-- 1386. Viaticos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos', 9.5, 'expense', 'Viaticos', '2025-06-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos' AND date = '2025-06-20'
);

-- 1387. Llamadas Telefonicas - Recarga Celular 9 43378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga Celular 9 43378708', 5.0, 'expense', 'Llamadas Telefonicas', '2025-06-20', 'Recarga Celular 9 43378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga Celular 9 43378708' AND date = '2025-06-20'
);

-- 1388. Devolucion de Prestamos - Prestamo Yape
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Devolucion de Prestamos - Prestamo Yape', 530.67, 'expense', 'Devolucion de Prestamos', '2025-06-20', 'Prestamo Yape'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Devolucion de Prestamos - Prestamo Yape' AND date = '2025-06-20'
);

-- 1389. Viaticos - Compra Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-06-21', 'Compra Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 04 Unds' AND date = '2025-06-21'
);

-- 1390. Pago de Servicios Publicos - Pago Consumo de Energia Electrica May y Jun 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica May y Jun 2025', 112.7, 'expense', 'Pago de Servicios Publicos', '2025-06-21', 'Pago Consumo de Energia Electrica May y Jun 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Energia Electrica May y Jun 2025' AND date = '2025-06-21'
);

-- 1391. Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2025
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2025', 25.2, 'expense', 'Pago de Servicios Publicos', '2025-06-21', 'Pago Consumo de Agua Potable Jun 2025'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pago de Servicios Publicos - Pago Consumo de Agua Potable Jun 2025' AND date = '2025-06-21'
);

-- 1392. Viaticos - Compra Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-06-22', 'Compra Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 04 Unds' AND date = '2025-06-22'
);

-- 1393. Viaticos - Compra Pan 04 Unds + Hotdog 01 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 04 Unds + Hotdog 01 Kg', 9.0, 'expense', 'Viaticos', '2025-06-23', 'Compra Pan 04 Unds + Hotdog 01 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 04 Unds + Hotdog 01 Kg' AND date = '2025-06-23'
);

-- 1394. Habilitacion de Infraestructura - Retiro de Escombros Sistema de Desague 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Retiro de Escombros Sistema de Desague 2do Nivel', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Retiro de Escombros Sistema de Desague 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Retiro de Escombros Sistema de Desague 2do Nivel' AND date = '2025-06-23'
);

-- 1395. Habilitacion de Infraestructura - Compra de 08 Tubos Grises 4" / Articulos Sanitarios para Sistema de Desague 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 08 Tubos Grises 4" / Articulos Sanitarios para Sistema de Desague 2do Nivel', 124.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Compra de 08 Tubos Grises 4" / Articulos Sanitarios para Sistema de Desague 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 08 Tubos Grises 4" / Articulos Sanitarios para Sistema de Desague 2do Nivel' AND date = '2025-06-23'
);

-- 1396. Habilitacion de Infraestructura - Compra de Pegamento Oatey 16 Oz / Articulos Sanitarios para Sistema de Desague 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Pegamento Oatey 16 Oz / Articulos Sanitarios para Sistema de Desague 2do Nivel', 40.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Compra de Pegamento Oatey 16 Oz / Articulos Sanitarios para Sistema de Desague 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Pegamento Oatey 16 Oz / Articulos Sanitarios para Sistema de Desague 2do Nivel' AND date = '2025-06-23'
);

-- 1397. Habilitacion de Infraestructura - Compra de 04 Codos 4" 90 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 04 Codos 4" 90 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Compra de 04 Codos 4" 90 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 04 Codos 4" 90 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel' AND date = '2025-06-23'
);

-- 1398. Habilitacion de Infraestructura - Compra de 03 Codos 2" 45 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 03 Codos 2" 45 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel', 4.5, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Compra de 03 Codos 2" 45 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 03 Codos 2" 45 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel' AND date = '2025-06-23'
);

-- 1399. Habilitacion de Infraestructura - Compra de 01 Codo 4" 90 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Codo 4" 90 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel', 4.5, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Compra de 01 Codo 4" 90 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Codo 4" 90 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel' AND date = '2025-06-23'
);

-- 1400. Habilitacion de Infraestructura - Compra de 01 Yee 2" 90 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Yee 2" 90 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel', 7.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Compra de 01 Yee 2" 90 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Yee 2" 90 grados / Articulos Sanitarios para Sistema de Desague 2do Nivel' AND date = '2025-06-23'
);

-- 1401. Habilitacion de Infraestructura - Compra de 01 Union 4" / Articulos Sanitarios para Sistema de Desague 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Union 4" / Articulos Sanitarios para Sistema de Desague 2do Nivel', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Compra de 01 Union 4" / Articulos Sanitarios para Sistema de Desague 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Union 4" / Articulos Sanitarios para Sistema de Desague 2do Nivel' AND date = '2025-06-23'
);

-- 1402. Habilitacion de Infraestructura - Compra de 01 Lija 80 / Articulos Sanitarios para Sistema de Desague 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Lija 80 / Articulos Sanitarios para Sistema de Desague 2do Nivel', 2.5, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Compra de 01 Lija 80 / Articulos Sanitarios para Sistema de Desague 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Lija 80 / Articulos Sanitarios para Sistema de Desague 2do Nivel' AND date = '2025-06-23'
);

-- 1403. Habilitacion de Infraestructura - Compra de 01 Hoja Sierra Metalica / Articulos Sanitarios para Sistema de Desague 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Hoja Sierra Metalica / Articulos Sanitarios para Sistema de Desague 2do Nivel', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Compra de 01 Hoja Sierra Metalica / Articulos Sanitarios para Sistema de Desague 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Hoja Sierra Metalica / Articulos Sanitarios para Sistema de Desague 2do Nivel' AND date = '2025-06-23'
);

-- 1404. Habilitacion de Infraestructura - Compra de 1/2  Tubo Gris 4" / Articulos Sanitarios para Sistema de Desague 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 1/2  Tubo Gris 4" / Articulos Sanitarios para Sistema de Desague 2do Nivel', 2.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Compra de 1/2  Tubo Gris 4" / Articulos Sanitarios para Sistema de Desague 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 1/2  Tubo Gris 4" / Articulos Sanitarios para Sistema de Desague 2do Nivel' AND date = '2025-06-23'
);

-- 1405. Habilitacion de Infraestructura - Compra de 01 Par de Guantes / Articulos Sanitarios para Sistema de Desague 2do Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Par de Guantes / Articulos Sanitarios para Sistema de Desague 2do Nivel', 2.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Compra de 01 Par de Guantes / Articulos Sanitarios para Sistema de Desague 2do Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Par de Guantes / Articulos Sanitarios para Sistema de Desague 2do Nivel' AND date = '2025-06-23'
);

-- 1406. Habilitacion de Infraestructura - Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pasajes', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-23', 'Pasajes'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pasajes' AND date = '2025-06-23'
);

-- 1407. Habilitacion de Infraestructura - Compra de 02 Codos 45 de 4" Desague
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 02 Codos 45 de 4" Desague', 16.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-24', 'Compra de 02 Codos 45 de 4" Desague'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 02 Codos 45 de 4" Desague' AND date = '2025-06-24'
);

-- 1408. Habilitacion de Infraestructura - Compra Manguera Corrugada 3/4" 01 Mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra Manguera Corrugada 3/4" 01 Mts', 1.2, 'expense', 'Habilitacion de Infraestructura', '2025-06-24', 'Compra Manguera Corrugada 3/4" 01 Mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra Manguera Corrugada 3/4" 01 Mts' AND date = '2025-06-24'
);

-- 1409. Habilitacion de Infraestructura - Pago de Mano de Obra / Adelanto: S/. 20.00.= Saldo Pendiente: S/. 2,480.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Adelanto: S/. 20.00.= Saldo Pendiente: S/. 2,480.00.=', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-24', 'Pago de Mano de Obra / Adelanto: S/. 20.00.= Saldo Pendiente: S/. 2,480.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra / Adelanto: S/. 20.00.= Saldo Pendiente: S/. 2,480.00.=' AND date = '2025-06-24'
);

-- 1410. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 16.5, 'expense', 'Pasajes', '2025-06-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-06-25'
);

-- 1411. Viaticos - Compra Mandarinas 02 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Mandarinas 02 Kg', 5.0, 'expense', 'Viaticos', '2025-06-25', 'Compra Mandarinas 02 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Mandarinas 02 Kg' AND date = '2025-06-25'
);

-- 1412. Habilitacion de Infraestructura - Compra de Cemento 04 Kg + Yeso 04 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Cemento 04 Kg + Yeso 04 Kg', 8.5, 'expense', 'Habilitacion de Infraestructura', '2025-06-25', 'Compra de Cemento 04 Kg + Yeso 04 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Cemento 04 Kg + Yeso 04 Kg' AND date = '2025-06-25'
);

-- 1413. Habilitacion de Infraestructura - Compra de Manguera Corrugada 3/4" 02 Mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Manguera Corrugada 3/4" 02 Mts', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-25', 'Compra de Manguera Corrugada 3/4" 02 Mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Manguera Corrugada 3/4" 02 Mts' AND date = '2025-06-25'
);

-- 1414. Llamadas Telefonicas - Recarga de Celular Claro 961862207
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 961862207', 8.0, 'expense', 'Llamadas Telefonicas', '2025-06-25', 'Recarga de Celular Claro 961862207'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Celular Claro 961862207' AND date = '2025-06-25'
);

-- 1415. Esparcimiento - Viaticos / Pollo a la Brasa + 01 Bebida 1.50 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Viaticos / Pollo a la Brasa + 01 Bebida 1.50 Lts', 24.0, 'expense', 'Esparcimiento', '2025-06-25', 'Viaticos / Pollo a la Brasa + 01 Bebida 1.50 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Viaticos / Pollo a la Brasa + 01 Bebida 1.50 Lts' AND date = '2025-06-25'
);

-- 1416. Ajuste por Diferencia
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Ajuste por Diferencia', 0.3, 'expense', 'Ajuste por Diferencia', '2025-06-25', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Ajuste por Diferencia' AND date = '2025-06-25'
);

-- 1417. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-06-26', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-06-26'
);

-- 1418. Habilitacion de Infraestructura - Compra de 01 Tapa Desague 4" + Alambre No 16 01 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Tapa Desague 4" + Alambre No 16 01 Kg', 11.5, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de 01 Tapa Desague 4" + Alambre No 16 01 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Tapa Desague 4" + Alambre No 16 01 Kg' AND date = '2025-06-26'
);

-- 1419. Habilitacion de Infraestructura - Compra de 02 Bolsas de Cemento
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 02 Bolsas de Cemento', 63.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de 02 Bolsas de Cemento'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 02 Bolsas de Cemento' AND date = '2025-06-26'
);

-- 1420. Habilitacion de Infraestructura - Compra de 04 Carretillas de Arena Gruesa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 04 Carretillas de Arena Gruesa', 30.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de 04 Carretillas de Arena Gruesa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 04 Carretillas de Arena Gruesa' AND date = '2025-06-26'
);

-- 1421. Habilitacion de Infraestructura - Compra de 70 Ladrillos Pandereta
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 70 Ladrillos Pandereta', 56.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de 70 Ladrillos Pandereta'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 70 Ladrillos Pandereta' AND date = '2025-06-26'
);

-- 1422. Habilitacion de Infraestructura - Compra de Malla Metalica 02 mts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Malla Metalica 02 mts', 11.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de Malla Metalica 02 mts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Malla Metalica 02 mts' AND date = '2025-06-26'
);

-- 1423. Habilitacion de Infraestructura - Compra de 01 Placa Tecnopor 1/2" de espesor
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Placa Tecnopor 1/2" de espesor', 12.5, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de 01 Placa Tecnopor 1/2" de espesor'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Placa Tecnopor 1/2" de espesor' AND date = '2025-06-26'
);

-- 1424. Habilitacion de Infraestructura - Compra de 01 Carretilla de Ripio Fino (Confitillo)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Carretilla de Ripio Fino (Confitillo)', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de 01 Carretilla de Ripio Fino (Confitillo)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Carretilla de Ripio Fino (Confitillo)' AND date = '2025-06-26'
);

-- 1425. Habilitacion de Infraestructura - Compra de 03 Tornillos 3" Spa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 03 Tornillos 3" Spa', 1.5, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de 03 Tornillos 3" Spa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 03 Tornillos 3" Spa' AND date = '2025-06-26'
);

-- 1426. Habilitacion de Infraestructura - Pasajes para Acarreo de Ceramicos + Accesorios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pasajes para Acarreo de Ceramicos + Accesorios', 7.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Pasajes para Acarreo de Ceramicos + Accesorios'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pasajes para Acarreo de Ceramicos + Accesorios' AND date = '2025-06-26'
);

-- 1427. Habilitacion de Infraestructura - Compra de Ceramicos 12.60 m2
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Ceramicos 12.60 m2', 367.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de Ceramicos 12.60 m2'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Ceramicos 12.60 m2' AND date = '2025-06-26'
);

-- 1428. Habilitacion de Infraestructura - Compra de 06 Bolsas de Cemento para Mayolicas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 06 Bolsas de Cemento para Mayolicas', 84.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de 06 Bolsas de Cemento para Mayolicas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 06 Bolsas de Cemento para Mayolicas' AND date = '2025-06-26'
);

-- 1429. Habilitacion de Infraestructura - Compra de 12 Perfiles color Negro
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 12 Perfiles color Negro', 72.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de 12 Perfiles color Negro'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 12 Perfiles color Negro' AND date = '2025-06-26'
);

-- 1430. Habilitacion de Infraestructura - Compra de 100 Crucetas Separadores de Mayolicas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 100 Crucetas Separadores de Mayolicas', 7.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de 100 Crucetas Separadores de Mayolicas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 100 Crucetas Separadores de Mayolicas' AND date = '2025-06-26'
);

-- 1431. Habilitacion de Infraestructura - Compra de 05 Kg de Fragua Color Negro
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 05 Kg de Fragua Color Negro', 40.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Compra de 05 Kg de Fragua Color Negro'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 05 Kg de Fragua Color Negro' AND date = '2025-06-26'
);

-- 1432. Habilitacion de Infraestructura - Pasajes para Acarreo de Ceramicos + Accesorios
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pasajes para Acarreo de Ceramicos + Accesorios', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Pasajes para Acarreo de Ceramicos + Accesorios'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pasajes para Acarreo de Ceramicos + Accesorios' AND date = '2025-06-26'
);

-- 1433. Habilitacion de Infraestructura - Pago de Mano de Obra Sistema de Desague 2do Nivel / A Cuenta S/. 500.00.= Saldo Pendiente S/. 2,000.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra Sistema de Desague 2do Nivel / A Cuenta S/. 500.00.= Saldo Pendiente S/. 2,000.00.=', 480.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-26', 'Pago de Mano de Obra Sistema de Desague 2do Nivel / A Cuenta S/. 500.00.= Saldo Pendiente S/. 2,000.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra Sistema de Desague 2do Nivel / A Cuenta S/. 500.00.= Saldo Pendiente S/. 2,000.00.=' AND date = '2025-06-26'
);

-- 1434. Esparcimiento - Compra de 01 Bebida 1,50 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Esparcimiento - Compra de 01 Bebida 1,50 Lts', 7.5, 'expense', 'Esparcimiento', '2025-06-26', 'Compra de 01 Bebida 1,50 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Esparcimiento - Compra de 01 Bebida 1,50 Lts' AND date = '2025-06-26'
);

-- 1435. Viaticos - Compra de Pan 04 Unds + Cancha 500 gr
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds + Cancha 500 gr', 5.5, 'expense', 'Viaticos', '2025-06-27', 'Compra de Pan 04 Unds + Cancha 500 gr'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds + Cancha 500 gr' AND date = '2025-06-27'
);

-- 1436. Habilitacion de Infraestructura - Compra de 1/2 Bolsa de Cemento + 01 Saco de Arena Fina
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 1/2 Bolsa de Cemento + 01 Saco de Arena Fina', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-27', 'Compra de 1/2 Bolsa de Cemento + 01 Saco de Arena Fina'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 1/2 Bolsa de Cemento + 01 Saco de Arena Fina' AND date = '2025-06-27'
);

-- 1437. Habilitacion de Infraestructura - Compra de Yeso 03 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Yeso 03 Kg', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-27', 'Compra de Yeso 03 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Yeso 03 Kg' AND date = '2025-06-27'
);

-- 1438. Habilitacion de Infraestructura - Compra de 01 Disco de Corte Norton
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Disco de Corte Norton', 18.5, 'expense', 'Habilitacion de Infraestructura', '2025-06-27', 'Compra de 01 Disco de Corte Norton'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Disco de Corte Norton' AND date = '2025-06-27'
);

-- 1439. Prestamos a Terceros - Prestamo Personal a Calderon L Jhon
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Prestamo Personal a Calderon L Jhon', 100.0, 'expense', 'Prestamos a Terceros', '2025-06-27', 'Prestamo Personal a Calderon L Jhon'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Prestamo Personal a Calderon L Jhon' AND date = '2025-06-27'
);

-- 1440. Viaticos - Compra de Pan 04 Unds
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 04 Unds', 1.0, 'expense', 'Viaticos', '2025-06-28', 'Compra de Pan 04 Unds'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 04 Unds' AND date = '2025-06-28'
);

-- 1441. Internet - Pagp de Cuota Mensual Win
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Internet - Pagp de Cuota Mensual Win', 69.0, 'expense', 'Internet', '2025-06-28', 'Pagp de Cuota Mensual Win'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Internet - Pagp de Cuota Mensual Win' AND date = '2025-06-28'
);

-- 1442. Habilitacion de Infraestructura - Compra de 01 Bolsa Pegamento para Mayolicas
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Bolsa Pegamento para Mayolicas', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-28', 'Compra de 01 Bolsa Pegamento para Mayolicas'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Bolsa Pegamento para Mayolicas' AND date = '2025-06-28'
);

-- 1443. Habilitacion de Infraestructura - Compra de 01 Listelo Negro
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Listelo Negro', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-28', 'Compra de 01 Listelo Negro'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Listelo Negro' AND date = '2025-06-28'
);

-- 1444. Habilitacion de Infraestructura - Pago de Mano de Obra / Sistema de Desague - Retiro desde Cta WOW Banco Compartamos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Sistema de Desague - Retiro desde Cta WOW Banco Compartamos', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-28', 'Pago de Mano de Obra / Sistema de Desague - Retiro desde Cta WOW Banco Compartamos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra / Sistema de Desague - Retiro desde Cta WOW Banco Compartamos' AND date = '2025-06-28'
);

-- 1445. Habilitacion de Infraestructura - Pago de Mano de Obra / Sistema de Desague - Retiro desde Cta WOW Banco Compartamos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Sistema de Desague - Retiro desde Cta WOW Banco Compartamos', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-28', 'Pago de Mano de Obra / Sistema de Desague - Retiro desde Cta WOW Banco Compartamos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra / Sistema de Desague - Retiro desde Cta WOW Banco Compartamos' AND date = '2025-06-28'
);

-- 1446. Habilitacion de Infraestructura - Pago de Mano de Obra / Sistema de Desague - Yape Cta BCP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Sistema de Desague - Yape Cta BCP', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-28', 'Pago de Mano de Obra / Sistema de Desague - Yape Cta BCP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra / Sistema de Desague - Yape Cta BCP' AND date = '2025-06-28'
);

-- 1447. Habilitacion de Infraestructura - Pago de Mano de Obra / Sistema de Desague - Yape Cta BCP
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra / Sistema de Desague - Yape Cta BCP', 500.0, 'expense', 'Habilitacion de Infraestructura', '2025-06-28', 'Pago de Mano de Obra / Sistema de Desague - Yape Cta BCP'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra / Sistema de Desague - Yape Cta BCP' AND date = '2025-06-28'
);

-- 1448. Pasajes
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes', 10.0, 'expense', 'Pasajes', '2025-06-29', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes' AND date = '2025-06-29'
);

-- 1449. Viaticos - Compra Pan 08 Unds + Compras en Mcdo Bs + Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Pan 08 Unds + Compras en Mcdo Bs + Compras en Supermercados Mass', 64.8, 'expense', 'Viaticos', '2025-06-29', 'Compra Pan 08 Unds + Compras en Mcdo Bs + Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Pan 08 Unds + Compras en Mcdo Bs + Compras en Supermercados Mass' AND date = '2025-06-29'
);

-- 1450. Gastos Medicos - Compra de 01 Mentolathum
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Gastos Medicos - Compra de 01 Mentolathum', 1.5, 'expense', 'Gastos Medicos', '2025-06-29', 'Compra de 01 Mentolathum'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Gastos Medicos - Compra de 01 Mentolathum' AND date = '2025-06-29'
);

-- 1451. Pasajes - Pasaje Interurbano + Taxi desde Dpto Lima hacia Terminal Las Flores
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Pasaje Interurbano + Taxi desde Dpto Lima hacia Terminal Las Flores', 10.5, 'expense', 'Pasajes', '2025-06-30', 'Pasaje Interurbano + Taxi desde Dpto Lima hacia Terminal Las Flores'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Pasaje Interurbano + Taxi desde Dpto Lima hacia Terminal Las Flores' AND date = '2025-06-30'
);

-- 1452. Viaticos - Compra Mandarinas 02 Kg
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra Mandarinas 02 Kg', 3.0, 'expense', 'Viaticos', '2025-06-30', 'Compra Mandarinas 02 Kg'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra Mandarinas 02 Kg' AND date = '2025-06-30'
);

-- 1453. Transportes Interprovinciales - Pasaje de Lima a Tacna
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasaje de Lima a Tacna', 100.0, 'expense', 'Transportes Interprovinciales', '2025-06-30', 'Pasaje de Lima a Tacna'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasaje de Lima a Tacna' AND date = '2025-06-30'
);

-- 1454. Compra de US$ 300.00.= (TC S/. 3.56.=)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de US$', 1068.0, 'expense', 'Compra de US$', '2025-06-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de US$' AND date = '2025-06-30'
);

-- 1455. Compra de US$ 200.00.= (TC S/. 3,555,=)
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Compra de US$', 711.0, 'expense', 'Compra de US$', '2025-06-30', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Compra de US$' AND date = '2025-06-30'
);

-- 1456. Articulos Personales - Compra de 01 Candado Pequeño
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Candado Pequeño', 3.0, 'expense', 'Articulos Personales', '2025-06-30', 'Compra de 01 Candado Pequeño'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Candado Pequeño' AND date = '2025-06-30'
);

-- 1457. Articulos Personales - Compra de 01 Correa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Compra de 01 Correa', 20.0, 'expense', 'Articulos Personales', '2025-06-30', 'Compra de 01 Correa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Compra de 01 Correa' AND date = '2025-06-30'
);

-- 1458. Cambio de Divisas - Compra de 52,000.00.= Pesos Chilenos
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Cambio de Divisas - Compra de 52,000.00.= Pesos Chilenos', 200.0, 'expense', 'Cambio de Divisas', '2025-06-30', 'Compra de 52,000.00.= Pesos Chilenos'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Cambio de Divisas - Compra de 52,000.00.= Pesos Chilenos' AND date = '2025-06-30'
);

-- 1459. Pasajes - Ticket de Terminal Internacional Tacna + Colectivo desde Tacna a Arica
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Ticket de Terminal Internacional Tacna + Colectivo desde Tacna a Arica', 27.0, 'expense', 'Pasajes', '2025-07-01', 'Ticket de Terminal Internacional Tacna + Colectivo desde Tacna a Arica'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Ticket de Terminal Internacional Tacna + Colectivo desde Tacna a Arica' AND date = '2025-07-01'
);

-- 1460. Depositos Bancarios - Yape de Tercera Persona
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Depositos Bancarios - Yape de Tercera Persona', 80.0, 'expense', 'Depositos Bancarios', '2025-07-03', 'Yape de Tercera Persona'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Depositos Bancarios - Yape de Tercera Persona' AND date = '2025-07-03'
);

-- 1461. Prestamos a Terceros - Ginocchio Mutto Karla / Pasajes a Chiquian, Bolognesi
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio Mutto Karla / Pasajes a Chiquian, Bolognesi', 80.0, 'expense', 'Prestamos a Terceros', '2025-07-07', 'Ginocchio Mutto Karla / Pasajes a Chiquian, Bolognesi'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio Mutto Karla / Pasajes a Chiquian, Bolognesi' AND date = '2025-07-07'
);

-- 1462. Prestamos a Terceros - Ginocchio Mutto Karla / Pago de Curso Marketing Digital y Monetizacion de RRSS
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio Mutto Karla / Pago de Curso Marketing Digital y Monetizacion de RRSS', 397.0, 'expense', 'Prestamos a Terceros', '2025-07-08', 'Ginocchio Mutto Karla / Pago de Curso Marketing Digital y Monetizacion de RRSS'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio Mutto Karla / Pago de Curso Marketing Digital y Monetizacion de RRSS' AND date = '2025-07-08'
);

-- 1463. Prestamos a Terceros - Ginocchio M Karla / Caja Chica
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Prestamos a Terceros - Ginocchio M Karla / Caja Chica', 250.0, 'expense', 'Prestamos a Terceros', '2025-07-10', 'Ginocchio M Karla / Caja Chica'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Prestamos a Terceros - Ginocchio M Karla / Caja Chica' AND date = '2025-07-10'
);

-- 1464. Transportes Interprovinciales - Pasajes de Tacna a Lima
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Tacna a Lima', 100.0, 'expense', 'Transportes Interprovinciales', '2025-07-15', 'Pasajes de Tacna a Lima'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Tacna a Lima' AND date = '2025-07-15'
);

-- 1465. Transportes Interprovinciales - Pasajes de Chimbote a Lima / Ginocchio M Karla
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Chimbote a Lima / Ginocchio M Karla', 46.35, 'expense', 'Transportes Interprovinciales', '2025-07-15', 'Pasajes de Chimbote a Lima / Ginocchio M Karla'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Chimbote a Lima / Ginocchio M Karla' AND date = '2025-07-15'
);

-- 1466. Pasajes - Acarreo de Equipaje en Terminal Interprovincial de Tacna
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Acarreo de Equipaje en Terminal Interprovincial de Tacna', 1.0, 'expense', 'Pasajes', '2025-07-17', 'Acarreo de Equipaje en Terminal Interprovincial de Tacna'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Acarreo de Equipaje en Terminal Interprovincial de Tacna' AND date = '2025-07-17'
);

-- 1467. Viaticos - Compra de 01 Jugo Naranja 1,50 Lts
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de 01 Jugo Naranja 1,50 Lts', 8.0, 'expense', 'Viaticos', '2025-07-17', 'Compra de 01 Jugo Naranja 1,50 Lts'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de 01 Jugo Naranja 1,50 Lts' AND date = '2025-07-17'
);

-- 1468. Llamadas Telefonicas - Recarga de Celular Claro 943378708
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Llamadas Telefonicas - Recarga de Celular Claro 943378708', 5.0, 'expense', 'Llamadas Telefonicas', '2025-07-17', 'Recarga de Celular Claro 943378708'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Llamadas Telefonicas - Recarga de Celular Claro 943378708' AND date = '2025-07-17'
);

-- 1469. Transportes Interprovinciales - Pago por Exceso de Equipaje de Tacna a Lima
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pago por Exceso de Equipaje de Tacna a Lima', 20.0, 'expense', 'Transportes Interprovinciales', '2025-07-17', 'Pago por Exceso de Equipaje de Tacna a Lima'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pago por Exceso de Equipaje de Tacna a Lima' AND date = '2025-07-17'
);

-- 1470. Pasajes - Taxi desde America Express hacia Terminal Transportes Linea
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Taxi desde America Express hacia Terminal Transportes Linea', 8.0, 'expense', 'Pasajes', '2025-07-18', 'Taxi desde America Express hacia Terminal Transportes Linea'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Taxi desde America Express hacia Terminal Transportes Linea' AND date = '2025-07-18'
);

-- 1471. Pasajes - Colectivo desde Terminal El Chimbdor hacia Casa
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Pasajes - Colectivo desde Terminal El Chimbdor hacia Casa', 3.0, 'expense', 'Pasajes', '2025-07-18', 'Colectivo desde Terminal El Chimbdor hacia Casa'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Pasajes - Colectivo desde Terminal El Chimbdor hacia Casa' AND date = '2025-07-18'
);

-- 1472. Transportes Interprovinciales - Pasajes de Lima a Chimbote
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Pasajes de Lima a Chimbote', 45.0, 'expense', 'Transportes Interprovinciales', '2025-07-18', 'Pasajes de Lima a Chimbote'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Pasajes de Lima a Chimbote' AND date = '2025-07-18'
);

-- 1473. Transportes Interprovinciales - Uso de SSHH
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Transportes Interprovinciales - Uso de SSHH', 0.5, 'expense', 'Transportes Interprovinciales', '2025-07-18', 'Uso de SSHH'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Transportes Interprovinciales - Uso de SSHH' AND date = '2025-07-18'
);

-- 1474. Viaticos - Compra 01 Vaso de Maca + 01 Sandwich + Seco de Cordero + 01 Bebida
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra 01 Vaso de Maca + 01 Sandwich + Seco de Cordero + 01 Bebida', 23.5, 'expense', 'Viaticos', '2025-07-18', 'Compra 01 Vaso de Maca + 01 Sandwich + Seco de Cordero + 01 Bebida'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra 01 Vaso de Maca + 01 Sandwich + Seco de Cordero + 01 Bebida' AND date = '2025-07-18'
);

-- 1475. Viaticos - Compra de Pan + 02 Paltas + Compras en Supermercados Mass
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 02 Paltas + Compras en Supermercados Mass', 32.199999999999996, 'expense', 'Viaticos', '2025-07-18', 'Compra de Pan + 02 Paltas + Compras en Supermercados Mass'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 02 Paltas + Compras en Supermercados Mass' AND date = '2025-07-18'
);

-- 1476. Viaticos - Compra de Pan 05 Unds + Cebolla de Cabeza + 02 Limones + 01 Menu
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan 05 Unds + Cebolla de Cabeza + 02 Limones + 01 Menu', 13.5, 'expense', 'Viaticos', '2025-07-19', 'Compra de Pan 05 Unds + Cebolla de Cabeza + 02 Limones + 01 Menu'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan 05 Unds + Cebolla de Cabeza + 02 Limones + 01 Menu' AND date = '2025-07-19'
);

-- 1477. Habilitacion de Infraestructura - Compra de 01 Lija para Acabados Columneta Sistema de Deague
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Lija para Acabados Columneta Sistema de Deague', 2.5, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Compra de 01 Lija para Acabados Columneta Sistema de Deague'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Lija para Acabados Columneta Sistema de Deague' AND date = '2025-07-19'
);

-- 1478. Habilitacion de Infraestructura - Compra 02 Baldes 16 Lts Pintura Latex Pato Blanco / Pinturas de Paresde, Columnas y Vigas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 02 Baldes 16 Lts Pintura Latex Pato Blanco / Pinturas de Paresde, Columnas y Vigas 3er Nivel', 256.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Compra 02 Baldes 16 Lts Pintura Latex Pato Blanco / Pinturas de Paresde, Columnas y Vigas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 02 Baldes 16 Lts Pintura Latex Pato Blanco / Pinturas de Paresde, Columnas y Vigas 3er Nivel' AND date = '2025-07-19'
);

-- 1479. Habilitacion de Infraestructura - Compra de 05 Galones Pintura Latex CPP Negro  / Pinturas de Paresde, Columnas y Vigas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 05 Galones Pintura Latex CPP Negro  / Pinturas de Paresde, Columnas y Vigas 3er Nivel', 175.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Compra de 05 Galones Pintura Latex CPP Negro  / Pinturas de Paresde, Columnas y Vigas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 05 Galones Pintura Latex CPP Negro  / Pinturas de Paresde, Columnas y Vigas 3er Nivel' AND date = '2025-07-19'
);

-- 1480. Habilitacion de Infraestructura - Compra 04 Cintas de Pintor de 2" / Pinturas de Paresde, Columnas y Vigas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra 04 Cintas de Pintor de 2" / Pinturas de Paresde, Columnas y Vigas 3er Nivel', 32.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Compra 04 Cintas de Pintor de 2" / Pinturas de Paresde, Columnas y Vigas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra 04 Cintas de Pintor de 2" / Pinturas de Paresde, Columnas y Vigas 3er Nivel' AND date = '2025-07-19'
);

-- 1481. Habilitacion de Infraestructura - Compra de 05 Lijas al Agua No 220 / Pinturas de Paresde, Columnas y Vigas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 05 Lijas al Agua No 220 / Pinturas de Paresde, Columnas y Vigas 3er Nivel', 10.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Compra de 05 Lijas al Agua No 220 / Pinturas de Paresde, Columnas y Vigas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 05 Lijas al Agua No 220 / Pinturas de Paresde, Columnas y Vigas 3er Nivel' AND date = '2025-07-19'
);

-- 1482. Habilitacion de Infraestructura - Compra de 01 Rodillo Toro Blanco de 9" / Pinturas de Paresde, Columnas y Vigas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Rodillo Toro Blanco de 9" / Pinturas de Paresde, Columnas y Vigas 3er Nivel', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Compra de 01 Rodillo Toro Blanco de 9" / Pinturas de Paresde, Columnas y Vigas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Rodillo Toro Blanco de 9" / Pinturas de Paresde, Columnas y Vigas 3er Nivel' AND date = '2025-07-19'
);

-- 1483. Habilitacion de Infraestructura - Compra de 01 Brocha de 3" / Pinturas de Paresde, Columnas y Vigas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Brocha de 3" / Pinturas de Paresde, Columnas y Vigas 3er Nivel', 5.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Compra de 01 Brocha de 3" / Pinturas de Paresde, Columnas y Vigas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Brocha de 3" / Pinturas de Paresde, Columnas y Vigas 3er Nivel' AND date = '2025-07-19'
);

-- 1484. Habilitacion de Infraestructura - Compra de 01 Brocha de 2" / Pinturas de Paresde, Columnas y Vigas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Brocha de 2" / Pinturas de Paresde, Columnas y Vigas 3er Nivel', 4.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Compra de 01 Brocha de 2" / Pinturas de Paresde, Columnas y Vigas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Brocha de 2" / Pinturas de Paresde, Columnas y Vigas 3er Nivel' AND date = '2025-07-19'
);

-- 1485. Habilitacion de Infraestructura - Compra de Masilla para Paredes / Pinturas de Paresde, Columnas y Vigas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Masilla para Paredes / Pinturas de Paresde, Columnas y Vigas 3er Nivel', 3.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Compra de Masilla para Paredes / Pinturas de Paresde, Columnas y Vigas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Masilla para Paredes / Pinturas de Paresde, Columnas y Vigas 3er Nivel' AND date = '2025-07-19'
);

-- 1486. Habilitacion de Infraestructura - Compra de 01 Galon Thinner 405 / Pinturas de Paresde, Columnas y Vigas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 01 Galon Thinner 405 / Pinturas de Paresde, Columnas y Vigas 3er Nivel', 20.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Compra de 01 Galon Thinner 405 / Pinturas de Paresde, Columnas y Vigas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 01 Galon Thinner 405 / Pinturas de Paresde, Columnas y Vigas 3er Nivel' AND date = '2025-07-19'
);

-- 1487. Habilitacion de Infraestructura - Pasajes para Acarreo de Materiales para Pintura de Escaleras, 2do y 3er Niveles
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pasajes para Acarreo de Materiales para Pintura de Escaleras, 2do y 3er Niveles', 11.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Pasajes para Acarreo de Materiales para Pintura de Escaleras, 2do y 3er Niveles'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pasajes para Acarreo de Materiales para Pintura de Escaleras, 2do y 3er Niveles' AND date = '2025-07-19'
);

-- 1488. Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 50.00.= Saldo Pendiente S/. 2450.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 50.00.= Saldo Pendiente S/. 2450.00.=', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 50.00.= Saldo Pendiente S/. 2450.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 50.00.= Saldo Pendiente S/. 2450.00.=' AND date = '2025-07-19'
);

-- 1489. Habilitacion de Infraestructura - Compra de 06 Mts de Plastico
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 06 Mts de Plastico', 15.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-19', 'Compra de 06 Mts de Plastico'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 06 Mts de Plastico' AND date = '2025-07-19'
);

-- 1490. Viaticos - Compra de Pan + 2 Limones + 01 Cebolla + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + 2 Limones + 01 Cebolla + Compras en Mcdo Bs As', 65.2, 'expense', 'Viaticos', '2025-07-20', 'Compra de Pan + 2 Limones + 01 Cebolla + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + 2 Limones + 01 Cebolla + Compras en Mcdo Bs As' AND date = '2025-07-20'
);

-- 1491. Materiales de Limpieza
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Materiales de Limpieza', 23.9, 'expense', 'Materiales de Limpieza', '2025-07-20', ''
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Materiales de Limpieza' AND date = '2025-07-20'
);

-- 1492. Articulos Personales - Refaccion de Mochila / A Cuenta S/. 10.00.= Saldo Pdte S/. 5.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Refaccion de Mochila / A Cuenta S/. 10.00.= Saldo Pdte S/. 5.00.=', 10.0, 'expense', 'Articulos Personales', '2025-07-20', 'Refaccion de Mochila / A Cuenta S/. 10.00.= Saldo Pdte S/. 5.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Refaccion de Mochila / A Cuenta S/. 10.00.= Saldo Pdte S/. 5.00.=' AND date = '2025-07-20'
);

-- 1493. Habilitacion de Infraestructura - Compra de 02 Siliconas / Instalaciones Electricas 3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 02 Siliconas / Instalaciones Electricas 3er Nivel', 7.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-20', 'Compra de 02 Siliconas / Instalaciones Electricas 3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 02 Siliconas / Instalaciones Electricas 3er Nivel' AND date = '2025-07-20'
);

-- 1494. Viaticos - Compra de Pan + Compras en Mcdo Bs As
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan + Compras en Mcdo Bs As', 30.7, 'expense', 'Viaticos', '2025-07-21', 'Compra de Pan + Compras en Mcdo Bs As'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan + Compras en Mcdo Bs As' AND date = '2025-07-21'
);

-- 1495. Habilitacion de Infraestructura - Compra de 06 Mts de Plastico / Pintura de Paredes, Columnas y Vigas  3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de 06 Mts de Plastico / Pintura de Paredes, Columnas y Vigas  3er Nivel', 13.2, 'expense', 'Habilitacion de Infraestructura', '2025-07-21', 'Compra de 06 Mts de Plastico / Pintura de Paredes, Columnas y Vigas  3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de 06 Mts de Plastico / Pintura de Paredes, Columnas y Vigas  3er Nivel' AND date = '2025-07-21'
);

-- 1496. Habilitacion de Infraestructura - Compra de Rodillo 9" + Brocha 3" + 01 Cinta 2" / Pintura de Paredes, Columnas y Vigas  3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Compra de Rodillo 9" + Brocha 3" + 01 Cinta 2" / Pintura de Paredes, Columnas y Vigas  3er Nivel', 30.5, 'expense', 'Habilitacion de Infraestructura', '2025-07-21', 'Compra de Rodillo 9" + Brocha 3" + 01 Cinta 2" / Pintura de Paredes, Columnas y Vigas  3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Compra de Rodillo 9" + Brocha 3" + 01 Cinta 2" / Pintura de Paredes, Columnas y Vigas  3er Nivel' AND date = '2025-07-21'
);

-- 1497. Habilitacion de Infraestructura - Pago Diferencia de Roidllo Toro 9" + 03 Cintas de 2" / Pintura de Paredes, Columnas y Vigas  3er Nivel
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago Diferencia de Roidllo Toro 9" + 03 Cintas de 2" / Pintura de Paredes, Columnas y Vigas  3er Nivel', 28.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-21', 'Pago Diferencia de Roidllo Toro 9" + 03 Cintas de 2" / Pintura de Paredes, Columnas y Vigas  3er Nivel'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago Diferencia de Roidllo Toro 9" + 03 Cintas de 2" / Pintura de Paredes, Columnas y Vigas  3er Nivel' AND date = '2025-07-21'
);

-- 1498. Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 100.00.= Saldo Pendiente S/. 2400.00.=
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 100.00.= Saldo Pendiente S/. 2400.00.=', 50.0, 'expense', 'Habilitacion de Infraestructura', '2025-07-21', 'Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 100.00.= Saldo Pendiente S/. 2400.00.='
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Habilitacion de Infraestructura - Pago de Mano de Obra por Pintura de Escaleras, 2do y 3er Niveles / A cuenta S/. 100.00.= Saldo Pendiente S/. 2400.00.=' AND date = '2025-07-21'
);

-- 1499. Viaticos - Compra de Pan
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Viaticos - Compra de Pan', 1.0, 'expense', 'Viaticos', '2025-07-22', 'Compra de Pan'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Viaticos - Compra de Pan' AND date = '2025-07-22'
);

-- 1500. Articulos Personales - Refaccion de Mochila / Pago de Saldo Pendiente
INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, notes)
SELECT uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'Articulos Personales - Refaccion de Mochila / Pago de Saldo Pendiente', 5.0, 'expense', 'Articulos Personales', '2025-07-22', 'Refaccion de Mochila / Pago de Saldo Pendiente'
WHERE NOT EXISTS (
  SELECT 1 FROM public.transactions WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' AND name = 'Articulos Personales - Refaccion de Mochila / Pago de Saldo Pendiente' AND date = '2025-07-22'
);
