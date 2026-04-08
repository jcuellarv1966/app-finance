# Poblating Categories Table - Instrucciones

## Resumen

Este script pobla la tabla `categories` con las categorías extraídas del archivo Excel `RegistroIngresosEgresos_2026.xls`.

**Fuente:** Hoja "Resumen", Columna A

**Total de Categorías:**
- **6 categorías de Ingresos (income)** - Estándar (no están en el Excel)
- **35 categorías de Egresos (expense)** - Extraídas del Excel

## Categorías de Ingresos (Income)

| # | Categoría |
|---|-----------|
| 1 | Sueldo |
| 2 | Venta |
| 3 | Inversión |
| 4 | Regalo |
| 5 | Ingresos Extra |
| 6 | Otros |

## Categorías de Egresos (Expense) - Del Excel

| # | Categoría |
|---|-----------|
| 1 | Pasajes |
| 2 | Transportes Interprovinciales |
| 3 | Combustibles |
| 4 | Viaticos |
| 5 | Llamadas Telefonicas |
| 6 | Internet |
| 7 | Alquileres de Inmuebles |
| 8 | Pago de Servicios Publicos |
| 9 | Corte de Pelo |
| 10 | Articulos Personales |
| 11 | Articulos Personales para Terceros |
| 12 | Ropa y Accesorios |
| 13 | Materiales de Limpieza |
| 14 | Servicios de Lavanderia |
| 15 | Gastos Medicos |
| 16 | Mascotas |
| 17 | Materiales Educativos |
| 18 | Materiales de Oficina |
| 19 | Propaganda y Publicidad |
| 20 | Fotocopias |
| 21 | Trámites |
| 22 | Esparcimiento |
| 23 | Equipos, Perifericos y Accesorios |
| 24 | Compra de US$ |
| 25 | Cambio de Divisas |
| 26 | Envios de Dinero |
| 27 | Costos por Envios de Dinero |
| 28 | Depositos Bancarios |
| 29 | Retiros Bancarios |
| 30 | Tributos por Pagar |
| 31 | Ajuste por Diferencia |
| 32 | Habilitacion de Infraestructura |
| 33 | Resarcimiento para Terceros |
| 34 | Prestamos a Terceros |
| 35 | Devolucion de Prestamos |

## Prerrequisitos

### 1. Obtener tu User ID de Supabase

Antes de ejecutar el script, necesitas obtener tu UUID de usuario:

```sql
-- Ejecuta esto en el SQL Editor de Supabase
SELECT id, email FROM auth.users;
```

Copia el UUID de tu cuenta de usuario.

### 2. Reemplazar el Placeholder

Abre el archivo `003_populate_categories.sql` y reemplaza todas las ocurrencias de:
```
'YOUR_USER_ID_HERE'
```

Con tu UUID real, por ejemplo:
```
'550e8400-e29b-41d4-a716-446655440000'
```

**Tip:** Usa la función "Buscar y Reemplazar Todo" de tu editor de código.

## Pasos para Importar

### Opción 1: Usando Supabase Dashboard (Recomendado)

1. Ve a tu proyecto Supabase: https://app-finance-supabase.educadigital.cloud/project/default/database/schemas

2. Navega a **SQL Editor**

3. Click en **New Query**

4. Copia y pega el contenido completo de `003_populate_categories.sql`

5. Click en **Run** (o presiona Cmd/Ctrl + Enter)

6. Verifica que las categorías se hayan creado en la tabla `categories`

### Opción 2: Usando Supabase CLI

Si tienes la CLI de Supabase instalada:

```bash
# Navega al directorio del proyecto
cd /path/to/app-finance

# Ejecuta la migración
supabase db push
```

## Verificar la Importación

Ejecuta esta consulta para verificar que las categorías se crearon correctamente:

```sql
SELECT 
  type,
  name,
  created_at
FROM public.categories
WHERE user_id = 'YOUR_USER_ID_HERE'
ORDER BY type, name;
```

Resultado esperado:
- 6 filas con type = 'income'
- 35 filas con type = 'expense'
- Total: 41 categorías

## Verificar Categorías por Tipo

```sql
-- Contar categorías por tipo
SELECT type, COUNT(*) as count
FROM public.categories
WHERE user_id = 'YOUR_USER_ID_HERE'
GROUP BY type;

-- Ver todas las categorías de ingresos
SELECT name FROM public.categories 
WHERE user_id = 'YOUR_USER_ID_HERE' AND type = 'income'
ORDER BY name;

-- Ver todas las categorías de egresos
SELECT name FROM public.categories 
WHERE user_id = 'YOUR_USER_ID_HERE' AND type = 'expense'
ORDER BY name;
```

## Solución de Problemas

### Error: "violates unique constraint"

Esto significa que las categorías ya existen. El script usa `ON CONFLICT DO NOTHING` para evitar errores duplicados.

### Error: "permission denied for table categories"

Asegúrate de estar logueado con el usuario correcto y que las políticas RLS estén configuradas.

### Error: "insert or update on table 'categories' violates foreign key constraint"

Verifica que el `user_id` que estás usando exista en la tabla `auth.users`.

## Rollback (Si es Necesario)

Si necesitas eliminar las categorías importadas:

```sql
DELETE FROM public.categories
WHERE user_id = 'YOUR_USER_ID_HERE';
```

## Flujo Completo de Importación

Para importar todos los datos del Excel `RegistroIngresosEgresos_2026.xls`:

1. **Paso 1:** Ejecutar `001_initial_schema.sql` (ya debería estar ejecutado)
   - Crea las tablas: profiles, categories, transactions

2. **Paso 2:** Ejecutar `003_populate_categories.sql` (este script)
   - Pobla la tabla categories con 41 categorías (6 income + 35 expense)

3. **Paso 3:** Ejecutar `002_import_excel_data.sql`
   - Importa las 373 transacciones del Excel

## Archivos Relacionados

- `001_initial_schema.sql` - Schema inicial de la base de datos
- `003_populate_categories.sql` - Script para poblar categorías (este archivo)
- `002_import_excel_data.sql` - Script para importar transacciones del Excel
- `RegistroIngresosEgresos_2026.xls` - Archivo Excel original

## Notas Adicionales

- Las categorías se crean con `ON CONFLICT DO NOTHING` para evitar duplicados
- El script es idempotente (puede ejecutarse múltiples veces sin efectos secundarios)
- Todas las categorías incluyen un timestamp `created_at` con la fecha de creación
- Las 35 categorías de egresos fueron extraídas directamente de la Columna A de la hoja "Resumen" del Excel
- Las 6 categorías de ingresos son estándar y necesarias para la aplicación
