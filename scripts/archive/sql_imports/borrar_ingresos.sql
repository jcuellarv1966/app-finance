-- ============================================================
-- SCRIPT PARA BORRAR REGISTROS DE INGRESOS
-- Tabla: public.transactions
-- Filtro: type = 'income'
-- Usuario: ad25f1b8-2247-45b4-9b12-e6991fb71899
--
-- ADVERTENCIA: Esta acción eliminará permanentemente todos los
-- registros de ingresos para este usuario. No se puede deshacer.
-- ============================================================

DELETE FROM public.transactions
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
  AND type = 'income';

-- Opcional: También puedes borrar ingresos de forma general sin 
-- especificar el user_id (si quieres borrar los ingresos de 
-- todos los usuarios) descomentando la siguiente línea y 
-- comentando la consulta anterior:
-- DELETE FROM public.transactions WHERE type = 'income';
