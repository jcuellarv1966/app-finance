-- Create entidades_financieras table
CREATE TABLE IF NOT EXISTS public.entidades_financieras (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE NOT NULL,
  entidad TEXT NOT NULL,
  tipo_cuenta TEXT NOT NULL CHECK (tipo_cuenta IN ('Ahorros', 'Plazo Fijo', 'Cuenta Corriente')),
  numero_cuenta TEXT NOT NULL,
  cci TEXT,
  tipo_tarjeta TEXT DEFAULT 'Ninguna' CHECK (tipo_tarjeta IN ('Debito', 'Credito', 'Ninguna')),
  monto_inicial DECIMAL(12, 2) NOT NULL DEFAULT 0,
  tipo_moneda TEXT NOT NULL DEFAULT 'PEN' CHECK (tipo_moneda IN ('PEN', 'USD', 'EUR')),
  fecha_apertura DATE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS entidades_financieras_user_id_idx ON public.entidades_financieras(user_id);
CREATE INDEX IF NOT EXISTS entidades_financieras_entidad_idx ON public.entidades_financieras(entidad);
CREATE INDEX IF NOT EXISTS entidades_financieras_fecha_apertura_idx ON public.entidades_financieras(fecha_apertura);

-- Enable Row Level Security (RLS)
ALTER TABLE public.entidades_financieras ENABLE ROW LEVEL SECURITY;

-- RLS Policies
CREATE POLICY "Users can view their own entidades financieras"
  ON public.entidades_financieras FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own entidades financieras"
  ON public.entidades_financieras FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own entidades financieras"
  ON public.entidades_financieras FOR UPDATE
  USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own entidades financieras"
  ON public.entidades_financieras FOR DELETE
  USING (auth.uid() = user_id);

-- Trigger for updated_at
CREATE TRIGGER update_entidades_financieras_updated_at 
  BEFORE UPDATE ON public.entidades_financieras
  FOR EACH ROW 
  EXECUTE FUNCTION public.update_updated_at_column();
