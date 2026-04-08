-- ============================================
-- Script COMPLETO para importar BCP_CtaAhorros_MN
-- PASO 1: Crear entidad financiera (si no existe)
-- PASO 2: Importar 2,028 transacciones
-- ============================================
-- Ejecutar en: https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public
-- ============================================

BEGIN;

-- ============================================
-- PASO 1: Crear entidad financiera BCP
-- ============================================
INSERT INTO public.entidades_financieras (id, user_id, entidad, tipo_cuenta, numero_cuenta, monto_inicial, tipo_moneda, fecha_apertura)
SELECT 
  uuid_generate_v4(),
  'ad25f1b8-2247-45b4-9b12-e6991fb71899',
  'BCP',
  'Ahorros',
  '002-0000000000',
  0,
  'PEN',
  '2023-11-03'
WHERE NOT EXISTS (
  SELECT 1 FROM public.entidades_financieras 
  WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
  AND entidad = 'BCP'
);

-- Obtener el ID de la entidad (para referencia)
DO $$
DECLARE
    entidad_id UUID;
BEGIN
    SELECT id INTO entidad_id 
    FROM public.entidades_financieras 
    WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
    AND entidad = 'BCP'
    LIMIT 1;
    
    RAISE NOTICE '✅ Entidad financiera BCP ID: %', entidad_id;
END $$;

COMMIT;

-- ============================================
-- VERIFICAR que la entidad fue creada
-- ============================================
SELECT id, entidad, tipo_cuenta, tipo_moneda 
FROM public.entidades_financieras 
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899';

-- ============================================
-- INSTRUCCIONES:
-- 1. Ejecuta ESTE script primero para crear la entidad
-- 2. Copia el ID que aparece en los resultados
-- 3. Luego ejecuta: /tmp/import_bcp_complete.sql
-- ============================================
