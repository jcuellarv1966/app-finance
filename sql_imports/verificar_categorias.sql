-- ============================================================
-- PASO 1: Ejecutar esta consulta para ver las categorías
-- de egresos registrados desde 2026-04-01 que NO coinciden 
-- con las categorías válidas del Excel (hoja Resumen A4:A41)
-- ============================================================

WITH categorias_validas AS (
  SELECT unnest(ARRAY[
    'Pasajes',
    'Transportes Interprovinciales',
    'Combustibles',
    'Viaticos',
    'Llamadas Telefonicas',
    'Internet',
    'Alquileres de Inmuebles',
    'Pago de Servicios Publicos',
    'Compra de 01 Balon de Gas',
    'Corte de Pelo',
    'Articulos Personales',
    'Articulos Personales para Terceros',
    'Ropa y Accesorios',
    'Materiales de Limpieza',
    'Servicios de Lavanderia',
    'Gastos Medicos',
    'Mascotas',
    'Materiales Educativos',
    'Materiales de Oficina',
    'Propaganda y Publicidad',
    'Fotocopias',
    'Trámites',
    'Pago de Remuneraciones',
    'Esparcimiento',
    'Equipos, Perifericos y Accesorios',
    'Compra de US$',
    'Cambio de Divisas',
    'Envios de Dinero',
    'Costos por Envios de Dinero',
    'Depositos Bancarios',
    'Retiros Bancarios',
    'Tributos por Pagar',
    'Ajuste por Diferencia',
    'Habilitacion de Infraestructura',
    'Resarcimiento para Terceros',
    'Prestamos a Terceros',
    'Devolucion de Prestamos'
  ]) AS nombre
)
SELECT 
  t.category AS categoria_actual,
  COUNT(*) AS cantidad_registros
FROM public.transactions t
WHERE t.type = 'expense'
  AND t.date >= '2026-04-01'
  AND t.user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND t.category NOT IN (SELECT nombre FROM categorias_validas)
GROUP BY t.category
ORDER BY t.category;
