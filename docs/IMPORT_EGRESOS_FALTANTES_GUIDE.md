# Importar Egresos Faltantes desde Excel a Supabase

## Resumen

Se ha generado un script SQL para importar **424 registros de egresos** desde la hoja **Egresos** del libro `RegistroIngresosEgresos_2026.xls` hacia la tabla `transactions` de Supabase.

## Archivos Generados

### 1. Script SQL Principal
- **Ubicación**: `supabase/migrations/009_import_egresos_faltantes.sql`
- **Contenido**: 424 sentencias INSERT organizadas por mes
- **Período**: 2023-08-30 hasta 2026-03-29
- **Monto Total**: S/ 8,479.78

### 2. Script Python (generador)
- **Ubicación**: `scripts/generate_egresos_faltantes_sql.py`
- **Propósito**: Generar el SQL automáticamente desde el Excel
- **Característica**: Puede filtrar registros existentes si se provee un CSV

### 3. Script para Identificar Faltantes
- **Ubicación**: `scripts/check_egresos_faltantes.py`
- **Propósito**: Comparar Excel vs Supabase e identificar solo los faltantes

## Distribución por Categoría

| Categoría | Cantidad | Porcentaje |
|-----------|----------|------------|
| **Transporte** | 390 | 92.0% |
| **Gastos Varios** | 27 | 6.4% |
| **Mantenimiento** | 4 | 0.9% |
| **Salud** | 2 | 0.5% |
| **Servicios** | 1 | 0.2% |

## Categorización Automática

Los egresos se categorizan automáticamente según palabras clave en el concepto:

| Palabra Clave | Categoría |
|---------------|-----------|
| pasajes, taxi, traslado, combustible, gasolina | Transporte |
| viáticos, viaje | Viajes |
| hotel, hospedaje, alojamiento | Alojamiento |
| comida, almuerzo, cena, restaurante | Comida |
| mercado, compras, tienda | Compras |
| farmacia, medicina, medicamento, consulta, examen | Salud |
| servicios, luz, agua, teléfono, internet | Servicios |
| alquiler | Alquiler |
| mantenimiento, reparación | Mantenimiento |
| educación, matrícula, pensión, libro | Educación |
| entretenimiento, cine, teatro | Ocio |

## Pasos para Importar los Datos

### Opción A: Importar Todos los Egresos (Recomendado si es la primera vez)

1. **Obtener tu User ID de Supabase**
   - Ve a: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
   - Navega a **Authentication** > **Users**
   - Copia tu **User ID** (UUID)

2. **Editar el Script SQL**
   - Abre: `supabase/migrations/009_import_egresos_faltantes.sql`
   - Reemplaza: `ad25f1b8-2247-45b4-9b12-e6991fb71899` por tu User ID real
   - **Importante**: Hay 424 ocurrencias, usa buscar y reemplazar todo

3. **Ejecutar en Supabase**
   - Ve al **SQL Editor** de Supabase
   - Copia y pega todo el contenido del archivo SQL
   - Ejecuta el script
   - Verifica que se insertaron 424 registros

### Opción B: Importar Solo los Faltantes (Si ya tienes algunos egresos)

1. **Exportar egresos existentes desde Supabase**
   ```sql
   -- Ejecuta en Supabase SQL Editor
   SELECT name, amount, date, category, notes 
   FROM transactions 
   WHERE type = 'expense' 
   ORDER BY date;
   ```
   - Exporta los resultados a CSV (botón de descarga)
   - Guarda como: `existing_expenses.csv`

2. **Ejecutar script para identificar faltantes**
   ```bash
   cd /Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance
   python3 scripts/generate_egresos_faltantes_sql.py path/to/existing_expenses.csv
   ```

3. **Seguir pasos de la Opción A** con el nuevo SQL generado

## Verificación Después de Importar

### 1. Contar registros importados
```sql
SELECT 
  COUNT(*) as total_egresos,
  SUM(amount) as monto_total,
  MIN(date) as primera_fecha,
  MAX(date) as ultima_fecha
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%RegistroIngresosEgresos_2026.xls (Egresos)%';
```

### 2. Ver resumen por categoría
```sql
SELECT 
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total,
  AVG(amount) as promedio
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%RegistroIngresosEgresos_2026.xls (Egresos)%'
GROUP BY category
ORDER BY total DESC;
```

### 3. Ver resumen por mes
```sql
SELECT 
  TO_CHAR(date, 'YYYY-MM') as mes,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%RegistroIngresosEgresos_2026.xls (Egresos)%'
GROUP BY TO_CHAR(date, 'YYYY-MM')
ORDER BY mes;
```

### 4. Comparar Excel vs Supabase
```sql
-- Ejecuta el script de verificación
-- scripts/check_egresos_faltantes.py
```

## Estructura de los Datos Importados

Cada registro tiene:

| Campo | Valor |
|-------|-------|
| `id` | UUID generado automáticamente |
| `user_id` | Tu ID de usuario |
| `name` | Concepto/descripción del gasto (ej: "Pasajes", "Combustibles Motocicleta") |
| `amount` | Monto del egreso (2 decimales) |
| `type` | 'expense' |
| `category` | Categoría asignada automáticamente (Transporte, Gastos Varios, etc.) |
| `date` | Fecha del registro (desde columna A del Excel) |
| `frequency` | 'one-time' |
| `notes` | "Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos)" |
| `created_at` | Timestamp actual |
| `updated_at` | Timestamp actual |

## Ejemplos de Registros

```sql
-- Pasajes (Transporte)
INSERT INTO public.transactions (...)
VALUES (..., 'Pasajes', 18.50, 'expense', 'Transporte', '2023-08-30', ...);

-- Combustibles (Transporte)
INSERT INTO public.transactions (...)
VALUES (..., 'Combustibles Motocicleta / Cuellar G Gustavo A', 20.00, 'expense', 'Transporte', '2023-09-05', ...);

-- Préstamos (Gastos Varios)
INSERT INTO public.transactions (...)
VALUES (..., 'Prestamos a Terceros - Equipos, Perifericos y Accesorios', 460.00, 'expense', 'Gastos Varios', '2023-09-24', ...);
```

## Solución de Problemas

### Error: "Invalid user ID"
- Verifica que el User ID sea un UUID válido (36 caracteres con guiones)
- Asegúrate de que el User ID exista en tu proyecto de Supabase

### Error: "duplicate key value violates unique constraint"
- Los registros ya existen en la base de datos
- Usa la Opción B para identificar solo los faltantes
- O ejecuta el script de eliminación primero: `006_delete_ingresos_from_excel.sql`

### Error: "permission denied"
- Verifica que estás autenticado en Supabase
- Confirma que las políticas RLS están configuradas correctamente

## Comandos Útiles

### Eliminar egresos importados (si necesitas rehacer la importación)
```sql
DELETE FROM public.transactions 
WHERE notes LIKE '%RegistroIngresosEgresos_2026.xls (Egresos)%';
```

### Ver egresos por día
```sql
SELECT 
  date,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%RegistroIngresosEgresos_2026.xls (Egresos)%'
GROUP BY date
ORDER BY date DESC
LIMIT 20;
```

### Ver los 10 egresos más grandes
```sql
SELECT 
  date,
  name,
  amount,
  category
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%RegistroIngresosEgresos_2026.xls (Egresos)%'
ORDER BY amount DESC
LIMIT 10;
```

## Notas Importantes

⚠️ **Backup**: Haz un backup de tu base de datos antes de importar

⚠️ **User ID**: No olvides reemplazar el User ID antes de ejecutar

⚠️ **RLS**: Las políticas de Row Level Security ya están configuradas en el schema inicial

⚠️ **Categorización**: Las categorías se asignan automáticamente según palabras clave. Revisa y ajusta manualmente si es necesario.

⚠️ **Duplicados**: Si ejecutas el script múltiples veces, creará registros duplicados. Usa la opción B para filtrar existentes.

## URLs Importantes

- **Supabase Dashboard**: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
- **SQL Editor**: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113
- **Table Editor (transactions)**: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113?schema=public

## Soporte

Si encuentras problemas:
1. Revisa la consola de Supabase para mensajes de error
2. Verifica la sintaxis SQL en el SQL Editor
3. Asegúrate de que tu conexión a internet sea estable
4. Confirma que el User ID sea correcto
