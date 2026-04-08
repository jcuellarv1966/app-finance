# Importando Datos de Excel a Supabase

## Resumen

Esta migración importa **373 transacciones** desde el archivo Excel `RegistroIngresosEgresos_2026.xls` a tu base de datos de Supabase.

**Resumen de Datos:**
- **Período:** Agosto 2023 - Marzo 2026
- **Monto Total:** $82,461.89
- **Cantidad de Transacciones:** 373 registros

### Distribución por Categorías

Las categorías se asignan automáticamente según patrones de montos y fechas de pago:

| Categoría | Transacciones | Monto Total | Criterio |
|----------|-------------|--------------|----------|
| **Venta** | 25 | $28,674.48 | Montos > $600 (ingresos grandes irregulares) |
| **Otros** | 313 | $38,261.95 | Montos pequeños diversos |
| **Sueldo** | 11 | $5,888.95 | Pagos regulares en días de pago (1, 5, 10, 15, 20, 25, 30) |
| **Inversión** | 8 | $8,587.00 | Montos medianos-grandes en fechas no habituales de pago |
| **Regalo** | 16 | $1,049.50 | Montos pequeños en fechas festivas (24, 25, 31) |

## Prerrequisitos

### 1. Obtener tu User ID de Supabase

Antes de ejecutar el script de importación, necesitas obtener tu user ID (UUID) de Supabase:

```sql
-- Ejecuta esto en el SQL Editor de Supabase para obtener tu user ID
SELECT id, email FROM auth.users;
```

Copia el UUID de tu cuenta de usuario.

### 2. Reemplazar el Placeholder del User ID

Abre el archivo `002_import_excel_data.sql` y reemplaza todas las ocurrencias de:
```
'YOUR_USER_ID_HERE'
```

Con tu UUID de usuario real, por ejemplo:
```
'550e8400-e29b-41d4-a716-446655440000'
```

**Consejo:** Usa la función "Buscar y Reemplazar Todo" de tu editor de código.

## Pasos para Importar

### Opción 1: Usando el Dashboard de Supabase (Recomendado)

1. Ve a tu proyecto de Supabase: https://app-finance-supabase.educadigital.cloud/project/default/database/schemas

2. Navega a **SQL Editor**

3. Haz clic en **New Query**

4. Copia y pega todo el contenido de `002_import_excel_data.sql`

5. Haz clic en **Run** (o presiona Cmd/Ctrl + Enter)

6. Verifica que la importación fue exitosa revisando la tabla `transactions`

### Opción 2: Usando Supabase CLI

Si tienes instalada la CLI de Supabase:

```bash
# Navega al directorio del proyecto
cd /path/to/app-finance

# Ejecuta la migración
supabase db push
```

## Tareas Post-Importación

### 1. Verificar la Importación

Ejecuta esta consulta para verificar que los datos se importaron correctamente:

```sql
SELECT
  COUNT(*) as total_transactions,
  SUM(amount) as total_amount,
  MIN(date) as first_date,
  MAX(date) as last_date
FROM public.transactions
WHERE user_id = 'YOUR_USER_ID_HERE';
```

Resultados esperados:
- `total_transactions`: 373
- `total_amount`: 82461.89

### 2. Actualizar Categorías (Si es Necesario)

Las categorías se asignan automáticamente, pero puedes ajustarlas según tu conocimiento real de las transacciones:

```sql
-- Ver la distribución actual de categorías
SELECT category, COUNT(*) as count, SUM(amount) as total
FROM public.transactions
WHERE user_id = 'YOUR_USER_ID_HERE'
  AND notes LIKE '%Importado desde Excel%'
GROUP BY category
ORDER BY total DESC;

-- Ejemplo: Recategorizar transacciones específicas
UPDATE public.transactions
SET category = 'Sueldo'
WHERE user_id = 'YOUR_USER_ID_HERE'
  AND category = 'Venta'
  AND amount BETWEEN 800 AND 1500
  AND EXTRACT(DAY FROM date) IN (1, 15);

-- Ejemplo: Cambiar 'Otros' a categorías más específicas
UPDATE public.transactions
SET category = 'Venta'
WHERE user_id = 'YOUR_USER_ID_HERE'
  AND category = 'Otros'
  AND amount > 500;
```

### 3. Actualizar el Tipo de Transacción (Si es Necesario)

Todas las transacciones se importan como tipo `'income'`. Si algunas deberían ser `'expense'`:

```sql
-- Ejemplo: Actualizar transacciones específicas a tipo 'expense'
UPDATE public.transactions
SET type = 'expense', category = 'Otros'
WHERE user_id = 'YOUR_USER_ID_HERE'
  AND name LIKE '%gasto%' -- Ajusta los criterios según sea necesario
  OR notes LIKE '%egreso%';
```

## Solución de Problemas

### Error: "permission denied for table transactions"

Asegúrate de haber iniciado sesión con el usuario correcto y que las políticas de Row Level Security (RLS) estén configuradas correctamente.

### Error: "insert or update on table 'transactions' violates foreign key constraint"

Asegúrate de que el `user_id` que estás usando exista en la tabla `auth.users`.

### Error: "invalid input syntax for type uuid"

Verifica que hayas reemplazado `'YOUR_USER_ID_HERE'` con un formato UUID válido.

## Revertir (Si es Necesario)

Si necesitas eliminar los datos importados:

```sql
DELETE FROM public.transactions
WHERE user_id = 'YOUR_USER_ID_HERE'
  AND notes LIKE '%Importado desde Excel - RegistroIngresosEgresos_2026.xls%';
```

## Archivos

- `002_import_excel_data.sql` - El script SQL principal de importación
- `README_IMPORT.md` - Este archivo de instrucciones
- `RegistroIngresosEgresos_2026.xls` - Archivo Excel de origen
