-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create profiles table (extends auth.users)
CREATE TABLE IF NOT EXISTS public.profiles (
  id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
  email TEXT,
  full_name TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

-- Create categories table
CREATE TABLE IF NOT EXISTS public.categories (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE NOT NULL,
  name TEXT NOT NULL,
  type TEXT NOT NULL CHECK (type IN ('income', 'expense')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()),
  UNIQUE(user_id, name, type)
);

-- Create transactions table
CREATE TABLE IF NOT EXISTS public.transactions (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE NOT NULL,
  name TEXT NOT NULL,
  amount DECIMAL(12, 2) NOT NULL,
  type TEXT NOT NULL CHECK (type IN ('income', 'expense')),
  category TEXT NOT NULL,
  date DATE NOT NULL,
  frequency TEXT DEFAULT 'one-time' CHECK (frequency IN ('one-time', 'daily', 'weekly', 'monthly', 'yearly')),
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS transactions_user_id_idx ON public.transactions(user_id);
CREATE INDEX IF NOT EXISTS transactions_type_idx ON public.transactions(type);
CREATE INDEX IF NOT EXISTS transactions_date_idx ON public.transactions(date);
CREATE INDEX IF NOT EXISTS categories_user_id_idx ON public.categories(user_id);

-- Enable Row Level Security (RLS)
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.transactions ENABLE ROW LEVEL SECURITY;

-- Profiles policies
CREATE POLICY "Users can view their own profile"
  ON public.profiles FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Users can insert their own profile"
  ON public.profiles FOR INSERT
  WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can update their own profile"
  ON public.profiles FOR UPDATE
  USING (auth.uid() = id);

-- Categories policies
CREATE POLICY "Users can view their own categories"
  ON public.categories FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own categories"
  ON public.categories FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own categories"
  ON public.categories FOR UPDATE
  USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own categories"
  ON public.categories FOR DELETE
  USING (auth.uid() = user_id);

-- Transactions policies
CREATE POLICY "Users can view their own transactions"
  ON public.transactions FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own transactions"
  ON public.transactions FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own transactions"
  ON public.transactions FOR UPDATE
  USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own transactions"
  ON public.transactions FOR DELETE
  USING (auth.uid() = user_id);

-- Function to handle new user creation
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.profiles (id, email, full_name)
  VALUES (NEW.id, NEW.email, NEW.raw_user_meta_data->>'full_name');
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger to create profile on user signup
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION public.update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = TIMEZONE('utc', NOW());
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Triggers for updated_at
CREATE TRIGGER update_profiles_updated_at BEFORE UPDATE ON public.profiles
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

CREATE TRIGGER update_transactions_updated_at BEFORE UPDATE ON public.transactions
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

-- Insert default categories for new users (optional trigger)
CREATE OR REPLACE FUNCTION public.insert_default_categories()
RETURNS TRIGGER AS $$
BEGIN
  -- Default expense categories (from Categories.csv)
  INSERT INTO public.categories (user_id, name, type) VALUES
    (NEW.id, 'Ajuste por Diferencia', 'expense'),
    (NEW.id, 'Alquiler', 'expense'),
    (NEW.id, 'Alquileres de Inmuebles', 'expense'),
    (NEW.id, 'Articulos Personales', 'expense'),
    (NEW.id, 'Articulos Personales para Terceros', 'expense'),
    (NEW.id, 'Cambio de Divisas', 'expense'),
    (NEW.id, 'Combustibles', 'expense'),
    (NEW.id, 'Comida', 'expense'),
    (NEW.id, 'Compra de 01 Balon de Gas', 'expense'),
    (NEW.id, 'Compra de US$', 'expense'),
    (NEW.id, 'Compras', 'expense'),
    (NEW.id, 'Corte de Pelo', 'expense'),
    (NEW.id, 'Costos por Envios de Dinero', 'expense'),
    (NEW.id, 'Depositos Bancarios', 'expense'),
    (NEW.id, 'Devolucion de Prestamos', 'expense'),
    (NEW.id, 'Envios de Dinero', 'expense'),
    (NEW.id, 'Equipos, Perifericos y Accesorios', 'expense'),
    (NEW.id, 'Esparcimiento', 'expense'),
    (NEW.id, 'Fotocopias', 'expense'),
    (NEW.id, 'Gastos Medicos', 'expense'),
    (NEW.id, 'Gastos Varios', 'expense'),
    (NEW.id, 'Habilitacion de Infraestructura', 'expense'),
    (NEW.id, 'Internet', 'expense'),
    (NEW.id, 'Llamadas Telefonicas', 'expense'),
    (NEW.id, 'Mascotas', 'expense'),
    (NEW.id, 'Materiales de Limpieza', 'expense'),
    (NEW.id, 'Materiales de Oficina', 'expense'),
    (NEW.id, 'Materiales Educativos', 'expense'),
    (NEW.id, 'Ocio', 'expense'),
    (NEW.id, 'Otros', 'expense'),
    (NEW.id, 'Pago de Remuneraciones', 'expense'),
    (NEW.id, 'Pago de Servicios Publicos', 'expense'),
    (NEW.id, 'Pasajes', 'expense'),
    (NEW.id, 'Prestamos a Terceros', 'expense'),
    (NEW.id, 'Propaganda y Publicidad', 'expense'),
    (NEW.id, 'Resarcimiento para Terceros', 'expense'),
    (NEW.id, 'Retiros Bancarios', 'expense'),
    (NEW.id, 'Ropa y Accesorios', 'expense'),
    (NEW.id, 'Salud', 'expense'),
    (NEW.id, 'Servicios', 'expense'),
    (NEW.id, 'Servicios de Lavanderia', 'expense'),
    (NEW.id, 'Trámites', 'expense'),
    (NEW.id, 'Transporte', 'expense'),
    (NEW.id, 'Transportes Interprovinciales', 'expense'),
    (NEW.id, 'Tributos por Pagar', 'expense'),
    (NEW.id, 'Viaticos', 'expense');

  -- Default income categories
  INSERT INTO public.categories (user_id, name, type) VALUES
    (NEW.id, 'Sueldo', 'income'),
    (NEW.id, 'Venta', 'income'),
    (NEW.id, 'Inversión', 'income'),
    (NEW.id, 'Regalo', 'income'),
    (NEW.id, 'Ingresos Extra', 'income'),
    (NEW.id, 'Otros', 'income'),
    (NEW.id, 'Alquileres de Locales', 'income'),
    (NEW.id, 'TEC DATA - Ingresos x Matriculas y Pensiones', 'income'),
    (NEW.id, 'Prestamos de Terceros', 'income'),
    (NEW.id, 'Aportes de Terceros', 'income');

  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger to insert default categories on user creation
DROP TRIGGER IF EXISTS insert_default_categories_on_signup ON public.profiles;
CREATE TRIGGER insert_default_categories_on_signup
  AFTER INSERT ON public.profiles
  FOR EACH ROW EXECUTE FUNCTION public.insert_default_categories();
