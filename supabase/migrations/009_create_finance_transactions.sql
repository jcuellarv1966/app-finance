-- ============================================
-- Tabla: finance_transactions (Movimientos Bancarios)
-- Relacionada con: entidades_financieras
-- Modelo basado en: BCP_CtaAhorros_MN de RegistroIngresosEgresos_2026.xls
-- ============================================

-- Create finance_transactions table
CREATE TABLE IF NOT EXISTS public.finance_transactions (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE NOT NULL,
  entidad_id UUID REFERENCES public.entidades_financieras(id) ON DELETE CASCADE NOT NULL,
  fecha DATE NOT NULL,
  concepto TEXT NOT NULL,
  tipo_transaccion TEXT NOT NULL CHECK (tipo_transaccion IN ('Cargo', 'Abono')),
  monto DECIMAL(12, 2) NOT NULL,
  saldo_contable DECIMAL(12, 2),
  categoria TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS finance_transactions_user_id_idx ON public.finance_transactions(user_id);
CREATE INDEX IF NOT EXISTS finance_transactions_entidad_id_idx ON public.finance_transactions(entidad_id);
CREATE INDEX IF NOT EXISTS finance_transactions_fecha_idx ON public.finance_transactions(fecha);
CREATE INDEX IF NOT EXISTS finance_transactions_tipo_idx ON public.finance_transactions(tipo_transaccion);
CREATE INDEX IF NOT EXISTS finance_transactions_categoria_idx ON public.finance_transactions(categoria);

-- Enable Row Level Security (RLS)
ALTER TABLE public.finance_transactions ENABLE ROW LEVEL SECURITY;

-- RLS Policies
CREATE POLICY "Users can view their own finance transactions"
  ON public.finance_transactions FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own finance transactions"
  ON public.finance_transactions FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own finance transactions"
  ON public.finance_transactions FOR UPDATE
  USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own finance transactions"
  ON public.finance_transactions FOR DELETE
  USING (auth.uid() = user_id);

-- Trigger for updated_at
CREATE TRIGGER update_finance_transactions_updated_at 
  BEFORE UPDATE ON public.finance_transactions
  FOR EACH ROW 
  EXECUTE FUNCTION public.update_updated_at_column();

-- ============================================
-- Notas sobre el modelo:
-- ============================================
-- fecha: Fecha del movimiento bancario
-- concepto: Descripción del movimiento (ej. "Deposito en Efectivo", "Pago de Servicios", etc.)
-- tipo_transaccion: 
--   - 'Cargo': Dinero que SALE de la cuenta (retiros, pagos, transferencias enviadas)
--   - 'Abono': Dinero que ENTRA a la cuenta (depósitos, transferencias recibidas, intereses)
-- monto: Importe del movimiento (siempre positivo, el signo se determina por tipo_transaccion)
-- saldo_contable: Saldo después del movimiento (opcional, para conciliación)
-- categoria: Categoría extraída del concepto (ej. "Retiro en Efectivo", "Pago de Servicios", etc.)
-- entidad_id: Relación con la tabla entidades_financieras (cuenta bancaria específica)
-- ============================================
