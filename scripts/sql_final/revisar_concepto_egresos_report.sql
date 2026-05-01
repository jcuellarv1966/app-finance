-- ============================================================
-- REPORTE: Registros con CONCEPTO mal formateado
-- Fuente   : RegistroIngresosEgresos_2026.xls  /  Hoja: Egresos
-- Generado : 2026-05-01 03:04:17
-- Regla    : El campo Concepto debe tener EXACTAMENTE UN
--            espacio antes del primer guión '-'.
-- Casos detectados:
--   (A) SIN_ESPACIO  : cero espacios antes del primer '-'
--   (B) MULTI_ESPACIO: dos o más espacios antes del primer '-'
-- ============================================================

-- Total registros revisados  : 4356
-- Total registros con guión  : 2140
-- Total registros PROBLEMA   : 4

-- Visualización de registros problemáticos:
-- (Ejecutar en Supabase SQL Editor o cualquier PostgreSQL)

SELECT
    fila_excel,
    fecha,
    tipo_problema,
    espacios_antes_guion,
    concepto_original,
    concepto_sugerido
FROM (VALUES
    (95, '2023-08-30', 'MULTI_ESPACIO', 2, 'Ropa y Accesorios  - Compra de 01 Buzo', 'Ropa y Accesorios - Compra de 01 Buzo'),
    (2879, '2025-05-23', 'SIN_ESPACIO', 0, 'Viaticos- Compra de Pan 08 Unds + Compras en Supermercado Mass', 'Viaticos - Compra de Pan 08 Unds + Compras en Supermercado Mass'),
    (3023, '2025-06-15', 'MULTI_ESPACIO', 2, 'Articulos Personales para Terceros  - 01 Par Lentes de Sol / Cuellar G Gustavo Adolfo', 'Articulos Personales para Terceros - 01 Par Lentes de Sol / Cuellar G Gustavo Adolfo'),
    (4623, '2026-01-09', 'SIN_ESPACIO', 0, 'Materiales de Limpieza- 01 Esponja + 01 Esponja Alambrada', 'Materiales de Limpieza - 01 Esponja + 01 Esponja Alambrada')
) AS t(fila_excel, fecha, tipo_problema, espacios_antes_guion, concepto_original, concepto_sugerido)
ORDER BY fila_excel;


-- ============================================================
-- UPDATE SUGERIDOS (aplicar sobre la tabla transactions)
-- Ajusta la condición WHERE según el identificador real
-- ============================================================

-- Fila Excel: 95  |  Tipo: MULTI_ESPACIO  |  Fecha: 2023-08-30
-- ORIGINAL : [Ropa y Accesorios  - Compra de 01 Buzo]
-- SUGERIDO : [Ropa y Accesorios - Compra de 01 Buzo]
UPDATE transactions
SET    description = 'Ropa y Accesorios - Compra de 01 Buzo'
WHERE  description = 'Ropa y Accesorios  - Compra de 01 Buzo'
  AND  type        = 'expense'
  AND  date        = '2023-08-30';

-- Fila Excel: 2879  |  Tipo: SIN_ESPACIO  |  Fecha: 2025-05-23
-- ORIGINAL : [Viaticos- Compra de Pan 08 Unds + Compras en Supermercado Mass]
-- SUGERIDO : [Viaticos - Compra de Pan 08 Unds + Compras en Supermercado Mass]
UPDATE transactions
SET    description = 'Viaticos - Compra de Pan 08 Unds + Compras en Supermercado Mass'
WHERE  description = 'Viaticos- Compra de Pan 08 Unds + Compras en Supermercado Mass'
  AND  type        = 'expense'
  AND  date        = '2025-05-23';

-- Fila Excel: 3023  |  Tipo: MULTI_ESPACIO  |  Fecha: 2025-06-15
-- ORIGINAL : [Articulos Personales para Terceros  - 01 Par Lentes de Sol / Cuellar G Gustavo Adolfo]
-- SUGERIDO : [Articulos Personales para Terceros - 01 Par Lentes de Sol / Cuellar G Gustavo Adolfo]
UPDATE transactions
SET    description = 'Articulos Personales para Terceros - 01 Par Lentes de Sol / Cuellar G Gustavo Adolfo'
WHERE  description = 'Articulos Personales para Terceros  - 01 Par Lentes de Sol / Cuellar G Gustavo Adolfo'
  AND  type        = 'expense'
  AND  date        = '2025-06-15';

-- Fila Excel: 4623  |  Tipo: SIN_ESPACIO  |  Fecha: 2026-01-09
-- ORIGINAL : [Materiales de Limpieza- 01 Esponja + 01 Esponja Alambrada]
-- SUGERIDO : [Materiales de Limpieza - 01 Esponja + 01 Esponja Alambrada]
UPDATE transactions
SET    description = 'Materiales de Limpieza - 01 Esponja + 01 Esponja Alambrada'
WHERE  description = 'Materiales de Limpieza- 01 Esponja + 01 Esponja Alambrada'
  AND  type        = 'expense'
  AND  date        = '2026-01-09';
