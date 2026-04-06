# Import Ingresos desde Excel a Supabase

## Resumen

Se ha generado un script SQL para importar **373 registros de ingresos** desde el archivo Excel `RegistroIngresosEgresos_2026.xls` (hoja "Ingresos", desde la fila 5) hacia la tabla `transactions` de Supabase.

**¡IMPORTANTE!** Las categorías ahora se asignan según la hoja **Consolidado** (rango A5:AI9) del mismo libro Excel.

## Archivos Generados

### 1. Script SQL
- **Ubicación**: `supabase/migrations/005_import_ingresos_from_excel.sql`
- **Contenido**: 373 sentencias INSERT organizadas por mes
- **Período**: Agosto 2023 - Marzo 2026

### 2. Script Python (generador)
- **Ubicación**: `scripts/generate_ingressos_sql.py`
- **Propósito**: Generar el SQL automáticamente desde el Excel
- **Uso**: `python3 scripts/generate_ingressos_sql.py`

## Categorías del Consolidado (A5:AI9)

Las categorías se asignan automáticamente cruzando los datos de la hoja **"Ingresos"** con los totales mensuales de la hoja **"Consolidado"**:

| Categoría en BD | Nombre Completo en Excel | Descripción |
|-----------------|-------------------------|-------------|
| **Remuneraciones** | Ingresos por Remuneraciones / Intereses Devengados | Sueldos, salarios e intereses generados |
| **Alquileres** | Alquileres de Locales | Ingresos por alquiler de propiedades |
| **TEC DATA** | TEC DATA - Ingresos x Matriculas y Pensiones | Ingresos por concepto de educación |
| **Prestamos** | Prestamos de Terceros | Dinero recibido como préstamo |
| **Aportes** | Aportes de Terceros | Aportes y contribuciones varias |

### Lógica de Categorización

El script asigna cada ingreso individual a la categoría del Consolidado cuyo monto total mensual es **más cercano** al monto del ingreso individual. Esto asegura que los ingresos se distribuyan coherentemente según los totales reportados en el Consolidado.

## Distribución de Registros

De los 373 ingresos importados:

| Categoría | Cantidad | Porcentaje |
|-----------|----------|------------|
| Aportes | 183 | 49.1% |
| Remuneraciones | 69 | 18.5% |
| TEC DATA | 60 | 16.1% |
| Alquileres | 39 | 10.5% |
| Prestamos | 22 | 5.9% |

## Pasos para Importar los Datos

### 1. Obtener tu User ID de Supabase

1. Ve al dashboard de Supabase: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
2. Navega a **Authentication** > **Users**
3. Copia tu **User ID** (UUID con formato: `xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx`)

### 2. Editar el Script SQL

Abre el archivo `supabase/migrations/005_import_ingresos_from_excel.sql` y reemplaza:

```sql
-- Cambia esto (aparece en cada INSERT):
'ad25f1b8-2247-45b4-9b12-e6991fb71899'

-- Por tu User ID real:
'tu-user-id-aqui'
```

**Tip**: Usa buscar y reemplazar en tu editor de texto para cambiar todas las ocurrencias (373 veces).

### 3. Ejecutar en Supabase

1. Ve al **SQL Editor** de Supabase
2. Copia y pega **todo el contenido** del archivo `005_import_ingresos_from_excel.sql`
3. Haz clic en **Run** o presiona `Ctrl/Cmd + Enter`
4. Verifica que se insertaron 373 registros

### 4. Verificar la Importación

Ejecuta esta consulta para verificar:

```sql
SELECT 
  COUNT(*) as total_registros,
  SUM(amount) as total_monto,
  MIN(date) as primera_fecha,
  MAX(date) as ultima_fecha
FROM public.transactions
WHERE type = 'income'
  AND user_id = 'tu-user-id-aqui';
```

## Estructura de los Datos Importados

Cada registro tiene:

| Campo | Valor |
|-------|-------|
| `id` | UUID generado automáticamente |
| `user_id` | Tu ID de usuario |
| `name` | "Registro YYYY-MM-DD" |
| `amount` | Monto del ingreso (2 decimales) |
| `type` | 'income' |
| `category` | Asignada desde Consolidado (Remuneraciones/Alquileres/TEC DATA/Prestamos/Aportes) |
| `date` | Fecha del registro |
| `frequency` | 'one-time' |
| `notes` | "Importado desde Excel - RegistroIngresosEgresos_2026.xls" |
| `created_at` | Timestamp actual |
| `updated_at` | Timestamp actual |

## Ejemplo de Datos

```sql
-- Registro de Remuneraciones (2023-08)
INSERT INTO public.transactions (...)
VALUES (..., 'Registro 2023-08-30', 368.00, 'income', 'Remuneraciones', '2023-08-30', ...);

-- Registro de Alquileres (2026-01)
INSERT INTO public.transactions (...)
VALUES (..., 'Registro 2026-01-07', 300.00, 'income', 'Alquileres', '2026-01-07', ...);

-- Registro de TEC DATA (2025-01)
INSERT INTO public.transactions (...)
VALUES (..., 'Registro 2025-01-20', 200.00, 'income', 'TEC DATA', '2025-01-20', ...);
```

## Solución de Problemas

### Error: "Invalid user ID"
- Verifica que el User ID sea un UUID válido (36 caracteres con guiones)
- Asegúrate de que el User ID exista en tu proyecto de Supabase

### Error: "permission denied"
- Verifica que estás autenticado en Supabase
- Confirma que las políticas RLS están configuradas correctamente

### Error: "duplicate key"
- Los registros ya existen en la base de datos
- Ejecuta primero un DELETE o usa TRUNCATE si necesitas limpiar

## Comandos Útiles

### Contar registros importados
```sql
SELECT COUNT(*) FROM public.transactions 
WHERE notes LIKE '%RegistroIngresosEgresos_2026%';
```

### Eliminar registros importados (si necesitas rehacer la importación)
```sql
DELETE FROM public.transactions 
WHERE notes LIKE '%RegistroIngresosEgresos_2026%';
```

### Ver resumen por categoría
```sql
SELECT 
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total,
  AVG(amount) as promedio
FROM public.transactions
WHERE type = 'income'
  AND notes LIKE '%RegistroIngresosEgresos_2026%'
GROUP BY category
ORDER BY total DESC;
```

### Ver resumen por mes
```sql
SELECT 
  TO_CHAR(date, 'YYYY-MM') as mes,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'income'
  AND notes LIKE '%RegistroIngresosEgresos_2026%'
GROUP BY TO_CHAR(date, 'YYYY-MM')
ORDER BY mes;
```

### Ver distribución de categorías por año
```sql
SELECT 
  EXTRACT(YEAR FROM date) as anio,
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'income'
  AND notes LIKE '%RegistroIngresosEgresos_2026%'
GROUP BY EXTRACT(YEAR FROM date), category
ORDER BY anio, total DESC;
```

## Notas Importantes

⚠️ **Backup**: Haz un backup de tu base de datos antes de importar

⚠️ **User ID**: No olvides reemplazar el User ID antes de ejecutar

⚠️ **RLS**: Las políticas de Row Level Security ya están configuradas en el schema inicial

⚠️ **Migraciones**: Este script es idempotente - puedes ejecutarlo múltiples veces (creará registros duplicados)

⚠️ **Categorización**: Las categorías se asignan automáticamente según los totales del Consolidado. Si necesitas ajustar alguna categoría específica, edita el SQL antes de ejecutar.

## Fuentes de Datos

- **Hoja "Ingresos"**: Contiene los 373 registros individuales de ingresos (fila 5 en adelante)
- **Hoja "Consolidado"**: Contiene los totales mensuales por categoría (rango A5:AI9, filas 5-9)

## Soporte

Si encuentras problemas, revisa:
1. La consola de Supabase para mensajes de error
2. El SQL Editor para verificar la sintaxis
3. Que tu conexión a internet sea estable durante la importación
4. Que el User ID sea correcto y pertenezca a tu cuenta
