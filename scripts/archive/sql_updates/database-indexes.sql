-- =====================================================
-- OPTIMIZACIÓN DE ÍNDICES PARA MEJORAR RENDIMIENTO
-- Ejecutar en el SQL Editor de Supabase
-- =====================================================

-- Índice para transacciones por usuario y fecha
CREATE INDEX IF NOT EXISTS idx_transactions_user_date 
ON transactions(user_id, date DESC);

-- Índice para categorías por usuario
CREATE INDEX IF NOT EXISTS idx_categories_user 
ON categories(user_id);

-- Índice para entidades por usuario
CREATE INDEX IF NOT EXISTS idx_entidades_user 
ON entidades(user_id);

-- Índice para saldos por usuario
CREATE INDEX IF NOT EXISTS idx_saldos_user 
ON saldos(user_id);

-- =====================================================
-- VERIFICAR ÍNDICES CREADOS
-- =====================================================
SELECT 
  tablename, 
  indexname, 
  indexdef 
FROM pg_indexes 
WHERE tablename IN ('transactions', 'categories', 'entidades', 'saldos')
ORDER BY tablename, indexname;
