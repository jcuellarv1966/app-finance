# Configuración de Supabase - Finance App

## Pasos para configurar la base de datos

### 1. Ejecutar el script SQL en Supabase

1. Abre el panel de control de Supabase (http://appfinance-supabase-557108-62-72-8-25.traefik.me)
2. Inicia sesión con las credenciales:
   - Usuario: `supabase`
   - Contraseña: `oh2w1ywfafejmuqlotr2ee84qxsssy7i3`

3. Ve al **SQL Editor** en el menú lateral

4. Copia y pega el contenido del archivo `supabase/migrations/001_initial_schema.sql`

5. Ejecuta el script para crear:
   - Tabla `profiles` (extiende auth.users)
   - Tabla `categories` (categorías de ingresos/gastos)
   - Tabla `transactions` (transacciones financieras)
   - Índices para mejor rendimiento
   - Políticas de Row Level Security (RLS)
   - Triggers para creación automática de perfiles y categorías

### 2. Configurar las variables de entorno

El archivo `.env` ya está configurado con las credenciales correctas:

```env
VITE_SUPABASE_URL=http://appfinance-supabase-557108-62-72-8-25.traefik.me
VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3NzQ3NTE5NDcsImV4cCI6MTg5MzQ1NjAwMCwicm9sZSI6ImFub24iLCJpc3MiOiJzdXBhYmFzZSJ9.BJ2e2_ImPM-UmQ1-4ZFNQbFqwnPKUp0_Cf5ov6QXz0o
```

### 3. Configurar Email (Opcional)

Si deseas habilitar la confirmación de email:

1. Ve a **Authentication** > **Providers** en el dashboard de Supabase
2. Habilita **Email** como proveedor
3. Configura los ajustes SMTP en la configuración de Docker de Supabase

Para desarrollo local, puedes deshabilitar la confirmación de email modificando:
- `ENABLE_EMAIL_AUTOCONFIRM=true` en la configuración de Docker

### 4. Verificar la conexión

1. Inicia la aplicación con `npm run dev`
2. Registra un nuevo usuario en la página de registro
3. Verifica que se cree automáticamente:
   - El usuario en `auth.users`
   - El perfil en `public.profiles`
   - Las categorías por defecto en `public.categories`

## Estructura de la Base de Datos

### Tabla `profiles`
- `id` (UUID, PK) - Referencia a auth.users
- `email` (TEXT)
- `full_name` (TEXT)
- `created_at` (TIMESTAMP)
- `updated_at` (TIMESTAMP)

### Tabla `categories`
- `id` (UUID, PK)
- `user_id` (UUID, FK) - Referencia a profiles
- `name` (TEXT)
- `type` (TEXT) - 'income' o 'expense'
- `created_at` (TIMESTAMP)

### Tabla `transactions`
- `id` (UUID, PK)
- `user_id` (UUID, FK) - Referencia a profiles
- `name` (TEXT)
- `amount` (DECIMAL)
- `type` (TEXT) - 'income' o 'expense'
- `category` (TEXT)
- `date` (DATE)
- `frequency` (TEXT) - 'one-time', 'daily', 'weekly', 'monthly', 'yearly'
- `notes` (TEXT)
- `created_at` (TIMESTAMP)
- `updated_at` (TIMESTAMP)

## Row Level Security (RLS)

Todas las tablas tienen RLS habilitado. Las políticas aseguran que:
- Cada usuario solo puede ver sus propios datos
- Cada usuario solo puede crear/actualizar/eliminar sus propios datos
- Los datos están completamente aislados por usuario

## Características Automáticas

1. **Creación de perfil**: Al registrar un nuevo usuario, se crea automáticamente un perfil en `public.profiles`
2. **Categorías por defecto**: Se insertan automáticamente las categorías predeterminadas para cada nuevo usuario
3. **Timestamps automáticos**: Los campos `updated_at` se actualizan automáticamente

## Solución de Problemas

### Error: "JWT expired"
- Verifica que `JWT_EXPIRY` esté configurado correctamente en Docker
- Cierra sesión y vuelve a iniciar

### Error: "permission denied for table"
- Verifica que las políticas RLS estén creadas
- Asegúrate de que el usuario esté autenticado

### Error: "relation does not exist"
- Ejecuta el script SQL en el dashboard de Supabase
- Verifica que las tablas se hayan creado en el schema `public`
