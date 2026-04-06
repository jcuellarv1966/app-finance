-- ============================================================================
-- Configuración completa de políticas RLS para transactions
-- ============================================================================

-- 1. Habilitar RLS en la tabla (si no está habilitado)
ALTER TABLE public.transactions ENABLE ROW LEVEL SECURITY;

-- 2. Eliminar políticas existentes si es necesario (opcional)
-- DROP POLICY IF EXISTS "users_can_select_own_transactions" ON public.transactions;
-- DROP POLICY IF EXISTS "users_can_insert_own_transactions" ON public.transactions;
-- DROP POLICY IF EXISTS "users_can_update_own_transactions" ON public.transactions;
-- DROP POLICY IF EXISTS "users_can_delete_own_transactions" ON public.transactions;

-- 3. Crear política SELECT - usuarios ven solo sus transacciones
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_policies 
        WHERE tablename = 'transactions' 
        AND policyname = 'users_can_select_own_transactions'
    ) THEN
        CREATE POLICY users_can_select_own_transactions
        ON public.transactions
        FOR SELECT
        TO authenticated
        USING (auth.uid() = user_id);
        RAISE NOTICE '✅ Política SELECT creada';
    ELSE
        RAISE NOTICE 'ℹ️  Política SELECT ya existe';
    END IF;
END $$;

-- 4. Crear política INSERT - usuarios pueden insertar sus transacciones
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_policies 
        WHERE tablename = 'transactions' 
        AND policyname = 'users_can_insert_own_transactions'
    ) THEN
        CREATE POLICY users_can_insert_own_transactions
        ON public.transactions
        FOR INSERT
        TO authenticated
        WITH CHECK (auth.uid() = user_id);
        RAISE NOTICE '✅ Política INSERT creada';
    ELSE
        RAISE NOTICE 'ℹ️  Política INSERT ya existe';
    END IF;
END $$;

-- 5. Crear política UPDATE - usuarios pueden actualizar sus transacciones
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_policies 
        WHERE tablename = 'transactions' 
        AND policyname = 'users_can_update_own_transactions'
    ) THEN
        CREATE POLICY users_can_update_own_transactions
        ON public.transactions
        FOR UPDATE
        TO authenticated
        USING (auth.uid() = user_id)
        WITH CHECK (auth.uid() = user_id);
        RAISE NOTICE '✅ Política UPDATE creada';
    ELSE
        RAISE NOTICE 'ℹ️  Política UPDATE ya existe';
    END IF;
END $$;

-- 6. Crear política DELETE - usuarios pueden eliminar sus transacciones
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_policies 
        WHERE tablename = 'transactions' 
        AND policyname = 'users_can_delete_own_transactions'
    ) THEN
        CREATE POLICY users_can_delete_own_transactions
        ON public.transactions
        FOR DELETE
        TO authenticated
        USING (auth.uid() = user_id);
        RAISE NOTICE '✅ Política DELETE creada';
    ELSE
        RAISE NOTICE 'ℹ️  Política DELETE ya existe';
    END IF;
END $$;

-- 7. Verificar todas las políticas
SELECT 
    policyname,
    cmd as operation
FROM pg_policies 
WHERE tablename = 'transactions'
ORDER BY cmd, policyname;
