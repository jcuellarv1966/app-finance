-- ============================================================================
-- Importación directa de gastos de Abril 2026
-- Ejecutar en SQL Editor de Supabase
-- ============================================================================

-- Primero, verificar si ya existen para evitar duplicados
DO $$
DECLARE
    existing_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO existing_count
    FROM public.transactions
    WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
      AND type = 'expense'
      AND date >= '2026-04-01'
      AND date <= '2026-04-06';
    
    RAISE NOTICE '===========================================';
    RAISE NOTICE '📊 Transacciones existentes (Abril 1-6): %', existing_count;
    RAISE NOTICE '===========================================';
END $$;

-- Mostrar transacciones actuales si existen
DO $$
DECLARE
    rec RECORD;
BEGIN
    FOR rec IN 
        SELECT date, category, name, amount 
        FROM public.transactions
        WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
          AND type = 'expense'
          AND date >= '2026-04-01'
          AND date <= '2026-04-06'
        ORDER BY date
    LOOP
        RAISE NOTICE '📝 % | % | % | $%', rec.date, rec.category, rec.name, rec.amount;
    END LOOP;
END $$;

-- Función para insertar solo si no existe
CREATE OR REPLACE FUNCTION insert_if_not_exists(
    p_user_id UUID,
    p_type TEXT,
    p_category TEXT,
    p_name TEXT,
    p_amount NUMERIC,
    p_date DATE,
    p_notes TEXT
) RETURNS BOOLEAN AS $$
DECLARE
    exists_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO exists_count
    FROM public.transactions
    WHERE user_id = p_user_id
      AND type = p_type
      AND category = p_category
      AND name = p_name
      AND amount = p_amount
      AND date = p_date;
    
    IF exists_count = 0 THEN
        INSERT INTO public.transactions (id, user_id, type, category, name, amount, date, notes)
        VALUES (uuid_generate_v4(), p_user_id, p_type, p_category, p_name, p_amount, p_date, p_notes);
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- ============================================================================
-- INSERTAR LAS 10 TRANSACCIONES
-- ============================================================================

DO $$
DECLARE
    inserted BOOLEAN;
    total_inserted INTEGER := 0;
BEGIN
    -- Transacción 1
    SELECT * INTO inserted FROM insert_if_not_exists(
        'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'expense', 'Viaticos', 
        'Viaticos - 05 Panes', 1.0, '2026-04-02', 'Viaticos - 05 Panes'
    );
    IF inserted THEN total_inserted := total_inserted + 1; END IF;
    
    -- Transacción 2
    SELECT * INTO inserted FROM insert_if_not_exists(
        'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'expense', 'Retiros Bancarios', 
        'Retiros Bancarios', -1.0, '2026-04-02', 'Retiros Bancarios'
    );
    IF inserted THEN total_inserted := total_inserted + 1; END IF;
    
    -- Transacción 3
    SELECT * INTO inserted FROM insert_if_not_exists(
        'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'expense', 'Viaticos', 
        'Viaticos - 03 Panes + 01 Sopa de Menu', 5.5, '2026-04-03', 'Viaticos - 03 Panes + 01 Sopa de Menu'
    );
    IF inserted THEN total_inserted := total_inserted + 1; END IF;
    
    -- Transacción 4
    SELECT * INTO inserted FROM insert_if_not_exists(
        'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'expense', 'Retiros Bancarios', 
        'Retiros Bancarios', -108.5, '2026-04-03', 'Retiros Bancarios'
    );
    IF inserted THEN total_inserted := total_inserted + 1; END IF;
    
    -- Transacción 5
    SELECT * INTO inserted FROM insert_if_not_exists(
        'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'expense', 'Mascotas', 
        'Mascotas - Compra 01 Saco de Comida Gatos x 15 Kg MiMascot ', 103.0, '2026-04-03', 'Mascotas - Compra 01 Saco de Comida Gatos x 15 Kg MiMascot '
    );
    IF inserted THEN total_inserted := total_inserted + 1; END IF;
    
    -- Transacción 6
    SELECT * INTO inserted FROM insert_if_not_exists(
        'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'expense', 'Viaticos', 
        'Viaticos - 03 Panes ', 0.6, '2026-04-04', 'Viaticos - 03 Panes '
    );
    IF inserted THEN total_inserted := total_inserted + 1; END IF;
    
    -- Transacción 7
    SELECT * INTO inserted FROM insert_if_not_exists(
        'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'expense', 'Viaticos', 
        'Viaticos - Compra 05 Panes + Compras en Mcdo Bs As', 21.0, '2026-04-05', 'Viaticos - Compra 05 Panes + Compras en Mcdo Bs As'
    );
    IF inserted THEN total_inserted := total_inserted + 1; END IF;
    
    -- Transacción 8
    SELECT * INTO inserted FROM insert_if_not_exists(
        'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'expense', 'Retiros Bancarios', 
        'Retiros Bancarios', -21.0, '2026-04-05', 'Retiros Bancarios'
    );
    IF inserted THEN total_inserted := total_inserted + 1; END IF;
    
    -- Transacción 9
    SELECT * INTO inserted FROM insert_if_not_exists(
        'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'expense', 'Viaticos', 
        'Viaticos', 1.0, '2026-04-06', 'Viaticos'
    );
    IF inserted THEN total_inserted := total_inserted + 1; END IF;
    
    -- Transacción 10
    SELECT * INTO inserted FROM insert_if_not_exists(
        'ad25f1b8-2247-45b4-9b12-e6991fb71899', 'expense', 'Retiros Bancarios', 
        'Retiros Bancarios', -1.0, '2026-04-06', 'Retiros Bancarios'
    );
    IF inserted THEN total_inserted := total_inserted + 1; END IF;
    
    RAISE NOTICE '===========================================';
    RAISE NOTICE '✅ Transacciones insertadas: %', total_inserted;
    RAISE NOTICE '===========================================';
END $$;

-- Verificación final
DO $$
DECLARE
    final_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO final_count
    FROM public.transactions
    WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
      AND type = 'expense'
      AND date >= '2026-04-01'
      AND date <= '2026-04-06';
    
    RAISE NOTICE '📊 Total final de transacciones: %', final_count;
    RAISE NOTICE '===========================================';
END $$;

-- Limpiar función temporal
DROP FUNCTION IF EXISTS insert_if_not_exists;
