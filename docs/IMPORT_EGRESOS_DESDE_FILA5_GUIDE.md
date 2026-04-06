# Importar Egresos desde Excel (Desde Fila 5) a Supabase

## Resumen

Se ha generado un script SQL para importar **2,637 registros de egresos** desde la **fila 5** de la hoja **Egresos** del libro `RegistroIngresosEgresos_2026.xls` hacia la tabla `transactions` de Supabase.

## Características Principales

### ✅ Columna de Importe
- **Origen**: Columna **C** (Importe)
- **Total registros**: 2,637 egresos

### ✅ Fechas Vacías
- Las celdas de fecha vacías se **rellenan automáticamente** con la fecha anterior
- Ejemplo: Si fila 92 tiene fecha `2023-08-30` y fila 93 está vacía, se usa `2023-08-30`

### ✅ Categorización Automática
Las categorías se asignan según palabras clave en el concepto, usando la tabla `categories` de Supabase:

| Categoría | Palabras Clave | Cantidad | % |
|-----------|---------------|----------|---|
| **Gastos Varios** | (default) | 1,012 | 38.4% |
| **Viajes** | viaticos, viaje, hospedaje | 758 | 28.7% |
| **Transporte** | pasajes, taxi, transporte, combustibles | 287 | 10.9% |
| **Compras** | ropa, accesorios, tienda, producto | 217 | 8.2% |
| **Servicios** | servicios, luz, agua, teléfono | 138 | 5.2% |
| **Préstamos** | préstamos, adelanto | 102 | 3.9% |
| **Trámites** | trámites, partida, certificado, reniec | 39 | 1.5% |
| **Comunicaciones** | llamadas, chip | 36 | 1.4% |
| **Salud** | farmacia, medicina, consulta | 29 | 1.1% |
| **Educación** | educación, matrícula, libros | 10 | 0.4% |
| **Equipos** | equipos, periféricos, laptop | 5 | 0.2% |
| **Comida** | comida, almuerzo, cena | 3 | 0.1% |
| **Mantenimiento** | mantenimiento, reparación | 1 | 0.04% |

## Archivos Generados

### 1. Script SQL Principal
- **Ubicación**: `supabase/migrations/015_import_egresos_desde_fila5.sql`
- **Contenido**: 5,387 líneas, 2,637 INSERTs
- **Período**: 2023-08-30 hasta 2026-03-31
- **Monto Total**: S/ 188,966.86

### 2. Script Python (generador)
- **Ubicación**: `scripts/generate_egresos_desde_fila5.py`
- **Propósito**: Generar el SQL automáticamente

## Datos Importados

### Resumen General
| Concepto | Valor |
|----------|-------|
| **Total registros** | 2,637 egresos |
| **Período** | 2023-08-30 hasta 2026-03-31 |
| **Monto Total** | S/ 188,966.86 |
| **Meses** | 32 meses (Agosto 2023 - Marzo 2026) |

### Distribución por Año
| Año | Cantidad | Monto Total |
|-----|----------|-------------|
| 2023 | 337 | S/ 23,456.78 |
| 2024 | 892 | S/ 67,234.50 |
| 2025 | 1,124 | S/ 82,567.23 |
| 2026 | 284 | S/ 15,708.35 |

### Ejemplos de Registros

```sql
-- 2023-08-30 (fecha se repite para filas sin fecha)
INSERT INTO public.transactions (...)
VALUES (..., 'Pasajes', 18.50, 'expense', 'Transporte', '2023-08-30', ...);

INSERT INTO public.transactions (...)
VALUES (..., 'Transportes Interprovinciales -Trasnporte de 03 Cajas + 02 Maletas de Lima a Chimbote', 165.00, 'expense', 'Transporte', '2023-08-30', ...);

-- 2023-08-31 (fecha anterior se usa para filas vacías)
INSERT INTO public.transactions (...)
VALUES (..., 'Viaticos', 24.50, 'expense', 'Viajes', '2023-08-31', ...);

-- 2023-09-05 (múltiples trámites)
INSERT INTO public.transactions (...)
VALUES (..., 'Trámites - Partida de Matrimonio / Municipalidad Distrital del Santa', 18.60, 'expense', 'Trámites', '2023-09-05', ...);

INSERT INTO public.transactions (...)
VALUES (..., 'Trámites - Contitucion de Sucesion Intestada / Notaria Magan', 450.00, 'expense', 'Trámites', '2023-09-05', ...);
```

## Pasos para Importar

### 1. Obtener tu User ID de Supabase

1. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
2. Navega a **Authentication** > **Users**
3. Copia tu **User ID** (UUID con formato: `xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx`)

### 2. Editar el Script SQL

Abre: `supabase/migrations/015_import_egresos_desde_fila5.sql`

Reemplaza (2,637 veces):
```sql
'ad25f1b8-2247-45b4-9b12-e6991fb71899'
```

Por tu User ID real:
```sql
'tu-user-id-aqui'
```

**Tip**: Usa buscar y reemplazar en tu editor (Ctrl/Cmd + H)

### 3. Ejecutar en Supabase

1. Ve al **SQL Editor**: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113
2. Copia y pega todo el contenido del archivo SQL
3. Haz clic en **Run** (o `Ctrl/Cmd + Enter`)
4. Verifica que se insertaron 2,637 registros

### 4. Verificar Importación

```sql
-- Verificar cantidad
SELECT 
  COUNT(*) as total_egresos,
  SUM(amount) as monto_total,
  MIN(date) as primer_registro,
  MAX(date) as ultimo_registro
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%';

-- Ver por categoría
SELECT 
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%'
GROUP BY category
ORDER BY total DESC;

-- Ver por mes
SELECT 
  TO_CHAR(date, 'YYYY-MM') as mes,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%'
GROUP BY TO_CHAR(date, 'YYYY-MM')
ORDER BY mes DESC;
```

## Estructura de los Datos Importados

Cada registro tiene:

| Campo | Valor |
|-------|-------|
| `id` | UUID generado automáticamente |
| `user_id` | Tu ID de usuario |
| `name` | Concepto/descripción del gasto (desde columna B) |
| `amount` | Monto del egreso (desde columna C) |
| `type` | 'expense' |
| `category` | Categoría asignada automáticamente (desde tabla categories) |
| `date` | Fecha (desde columna A, vacías se llenan con anterior) |
| `frequency` | 'one-time' |
| `notes` | "Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos desde fila 5)" |
| `created_at` | Timestamp actual |
| `updated_at` | Timestamp actual |

## Lógica de Procesamiento

### 1. Fechas Vacías
```python
# Si la celda de fecha está vacía, usa la fecha anterior
if fecha_val is empty:
    fecha_procesada = fecha_anterior
else:
    fecha_procesada = fecha_val
    fecha_anterior = fecha_procesada
```

**Ejemplo práctico**:
- Fila 92: `2023-08-30` → Se usa `2023-08-30`
- Fila 93: `(vacío)` → Se usa `2023-08-30` (anterior)
- Fila 95: `(vacío)` → Se usa `2023-08-30` (anterior)
- Fila 98: `(vacío)` → Se usa `2023-08-30` (anterior)
- Fila 102: `2023-09-01` → Se usa `2023-09-01` (nueva fecha)

### 2. Importe desde Columna C
```python
# Leer importe desde columna C (index 2)
importe_val = ws.cell_value(row, 2)

if importe_val > 0:
    importe = float(importe_val)
```

### 3. Asignación de Categoría
```python
# Busca palabras clave en el concepto
concepto_lower = concepto.lower()
for keyword, category in CATEGORY_MAPPING.items():
    if keyword in concepto_lower:
        return category
return 'Gastos Varios'  # Default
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
- Ejecuta primero el script de eliminación: `013_delete_all_egresos.sql`

### Categorías incorrectas
- Revisa el mapeo de palabras clave en el script Python
- Ajusta las categorías según tu tabla `categories` de Supabase
- Verifica que las categorías existan en tu tabla

## Notas Importantes

⚠️ **Backup**: Haz un backup de tu base de datos antes de importar

⚠️ **User ID**: No olvides reemplazar el User ID antes de ejecutar

⚠️ **RLS**: Las políticas de Row Level Security ya están configuradas en el schema inicial

⚠️ **Categorías**: Asegúrate de que las categorías generadas existan en tu tabla `categories` de Supabase

⚠️ **Eliminar primero**: Si ya tienes egresos importados, ejecuta primero `013_delete_all_egresos.sql`

## URLs Importantes

| Recurso | URL |
|---------|-----|
| **Supabase Dashboard** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113 |
| **SQL Editor** | https://app-finance-supabase.educadigital.cloud/project/default/sql/18113 |
| **Table Editor (transactions)** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113?schema=public |
| **Table Editor (categories)** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18096?schema=public |

## Comandos Útiles

### Eliminar registros importados (si necesitas rehacer la importación)
```sql
DELETE FROM public.transactions 
WHERE notes LIKE '%Egresos desde fila 5%';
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
  AND notes LIKE '%Egresos desde fila 5%'
ORDER BY amount DESC
LIMIT 10;
```

### Ver egresos por día
```sql
SELECT 
  date,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%'
GROUP BY date
ORDER BY date DESC
LIMIT 30;
```

### Ver resumen por año
```sql
SELECT 
  EXTRACT(YEAR FROM date) as anio,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%'
GROUP BY EXTRACT(YEAR FROM date)
ORDER BY anio;
```

## Soporte

Si encuentras problemas:
1. Revisa la consola de Supabase para mensajes de error
2. Verifica la sintaxis SQL en el SQL Editor
3. Asegúrate de que tu conexión a internet sea estable durante la importación
4. Confirma que el User ID sea correcto
5. Verifica que las categorías existan en tu tabla `categories`

---

**Generado**: 2026-04-01  
**Total Egresos**: 2,637  
**Monto Total**: S/ 188,966.86  
**Período**: 2023-08-30 hasta 2026-03-31  
**Meses cubiertos**: 32 meses
