-- Fix mismatched expense categories from Excel import (018_import_egresos_all_from_excel.sql)
-- The import script used raw Excel text as categories instead of mapping to DEFAULT_CATEGORIES.
-- This affects 46 records across 16 distinct wrong category names.
-- All target categories exist in DEFAULT_CATEGORIES (src/App.jsx).
--
-- Generated: 2026-04-06
-- Total records fixed: 46
-- Total category names corrected: 16

-- 1. Combustibles Motocicleta / Cuellar G Gustavo A -> Combustibles (28 records)
UPDATE public.transactions SET category = 'Combustibles' WHERE category = 'Combustibles Motocicleta / Cuellar G Gustavo A';

-- 2. Combustibles Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo -> Combustibles (2 records)
UPDATE public.transactions SET category = 'Combustibles' WHERE category = 'Combustibles Motocicleta Boxer 150 / Cuellar G Gustavo Adolfo';

-- 3. Habilitacion de Infraestructura / Azotea -> Habilitacion de Infraestructura (2 records)
UPDATE public.transactions SET category = 'Habilitacion de Infraestructura' WHERE category = 'Habilitacion de Infraestructura / Azotea';

-- 4. Habilitacion de Infraestructura / Pago de Mano de Obra -> Habilitacion de Infraestructura (2 records)
UPDATE public.transactions SET category = 'Habilitacion de Infraestructura' WHERE category = 'Habilitacion de Infraestructura / Pago de Mano de Obra';

-- 5. Habilitacion de Infraestructura / Materiales Electricos -> Habilitacion de Infraestructura (1 record)
UPDATE public.transactions SET category = 'Habilitacion de Infraestructura' WHERE category = 'Habilitacion de Infraestructura / Materiales Electricos';

-- 6. Habilitacion de Infraestructura / Materiales Electricos / 01 Interruptor + 01 Tomacorriente + Saldo Pdte de 01 Silicona -> Habilitacion de Infraestructura (1 record)
UPDATE public.transactions SET category = 'Habilitacion de Infraestructura' WHERE category = 'Habilitacion de Infraestructura / Materiales Electricos / 01 Interruptor + 01 Tomacorriente + Saldo Pdte de 01 Silicona';

-- 7. Habilitacion de Infraestructura / Materiales Electricos / Tomacorriente 03 puntos -> Habilitacion de Infraestructura (1 record)
UPDATE public.transactions SET category = 'Habilitacion de Infraestructura' WHERE category = 'Habilitacion de Infraestructura / Materiales Electricos / Tomacorriente 03 puntos';

-- 8. Materiales de Oficina  Compra de 01 Sobre Manila + 01 Lapicero -> Materiales de Oficina (1 record)
UPDATE public.transactions SET category = 'Materiales de Oficina' WHERE category = 'Materiales de Oficina  Compra de 01 Sobre Manila + 01 Lapicero';

-- 9. Prestamos a Terceros / Internet -> Internet (1 record)
UPDATE public.transactions SET category = 'Internet' WHERE category = 'Prestamos a Terceros / Internet';

-- 10. Materiales de Limpieza . Compra de 01 Kit de Limpieza para PCs -> Materiales de Limpieza (1 record)
UPDATE public.transactions SET category = 'Materiales de Limpieza' WHERE category = 'Materiales de Limpieza . Compra de 01 Kit de Limpieza para PCs';

-- 11. Equipos, Perifericos y Accesorios Compra de Smartphone XIA Redmi A3 64 Gb -> Equipos, Perifericos y Accesorios (1 record)
UPDATE public.transactions SET category = 'Equipos, Perifericos y Accesorios' WHERE category = 'Equipos, Perifericos y Accesorios Compra de Smartphone XIA Redmi A3 64 Gb';

-- 12. Retiros Bancarios (Efectivo entregado a Cuellar G Gustavo Adolfo) -> Retiros Bancarios (1 record)
UPDATE public.transactions SET category = 'Retiros Bancarios' WHERE category = 'Retiros Bancarios (Efectivo entregado a Cuellar G Gustavo Adolfo)';

-- 13. Corte de Pelo / Cuellar g Gustavo Adolfo -> Corte de Pelo (1 record)
UPDATE public.transactions SET category = 'Corte de Pelo' WHERE category = 'Corte de Pelo / Cuellar g Gustavo Adolfo';

-- 14. Compra de US$ 300.00.= (TC S/. 3.56.=) -> Compra de US$ (1 record)
UPDATE public.transactions SET category = 'Compra de US$' WHERE category = 'Compra de US$ 300.00.= (TC S/. 3.56.=)';

-- 15. Compra de US$ 200.00.= (TC S/. 3,555,=) -> Compra de US$ (1 record)
UPDATE public.transactions SET category = 'Compra de US$' WHERE category = 'Compra de US$ 200.00.= (TC S/. 3,555,=)';

-- 16. Esparcimiento / Compra Pack 06 Latas Vodka c/. Maracuya + 01 Ron Don Roque + 01 Bebida 1,50 Lt -> Esparcimiento (1 record)
UPDATE public.transactions SET category = 'Esparcimiento' WHERE category = 'Esparcimiento / Compra Pack 06 Latas Vodka c/. Maracuya + 01 Ron Don Roque + 01 Bebida 1,50 Lt';

-- Verification: should return 0 rows after fix
SELECT category, COUNT(*) as cnt
FROM public.transactions
WHERE type = 'expense'
  AND category NOT IN (
    'Ajuste por Diferencia', 'Alquiler', 'Alquileres de Inmuebles',
    'Articulos Personales', 'Articulos Personales para Terceros',
    'Cambio de Divisas', 'Combustibles', 'Comida', 'Compra de 01 Balon de Gas',
    'Compra de US$', 'Compras', 'Corte de Pelo', 'Costos por Envios de Dinero',
    'Depositos Bancarios', 'Devolucion de Prestamos', 'Envios de Dinero',
    'Equipos, Perifericos y Accesorios', 'Esparcimiento', 'Fotocopias',
    'Gastos Medicos', 'Gastos Varios', 'Habilitacion de Infraestructura',
    'Internet', 'Llamadas Telefonicas', 'Mascotas', 'Materiales de Limpieza',
    'Materiales de Oficina', 'Materiales Educativos', 'Ocio', 'Otros',
    'Pago de Remuneraciones', 'Pago de Servicios Publicos', 'Pasajes',
    'Prestamos a Terceros', 'Propaganda y Publicidad', 'Resarcimiento para Terceros',
    'Retiros Bancarios', 'Ropa y Accesorios', 'Salud', 'Servicios',
    'Servicios de Lavanderia', 'Trámites', 'Transporte',
    'Transportes Interprovinciales', 'Tributos por Pagar', 'Viaticos'
  )
GROUP BY category
ORDER BY cnt DESC;
