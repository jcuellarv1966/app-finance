# Importar Egresos desde Excel (Rango A4:C521) a Supabase

## Resumen

Se ha generado un script SQL para importar **387 registros de egresos** desde el rango **A4:C521** de la hoja **Egresos** del libro `RegistroIngresosEgresos_2026.xls` hacia la tabla `transactions` de Supabase.

## Características Especiales

### ✅ Rango Específico
- **Origen**: Hoja "Egresos", celdas A4:C521
- **Total filas procesadas**: 517 (índice 4 a 520)
- **Filas con importe**: 387 registros

### ✅ Fechas Vacías
- Las celdas de fecha vacías se **rellenan automáticamente** con la fecha anterior
- Ejemplo: Si la fila 92 tiene fecha `2023-08-30` y la fila 93 está vacía, se usa `2023-08-30`

### ✅ Categorización Automática
Las categorías se asignan según palabras clave en el concepto:

| Categoría | Palabras Clave | Cantidad |
|-----------|---------------|----------|
| **Gastos Varios** | (default) | 153 |
| **Transporte** | pasajes, taxi, transporte, combustibles | 89 |
| **Viajes** | viaticos, viaje, hospedaje | 77 |
| **Compras** | ropa, accesorios, tienda | 18 |
| **Trámites** | trámites, partida, certificado, reniec | 18 |
| **Servicios** | servicios, luz, agua, teléfono | 10 |
| **Préstamos** | préstamos, adelanto | 9 |
| **Comunicaciones** | llamadas, chip | 6 |
| **Salud** | farmacia, medicina, consulta | 4 |
| **Educación** | educación, matrícula, libros | 3 |

## Archivos Generados

### 1. Script SQL Principal
- **Ubicación**: `supabase/migrations/014_import_egresos_excel_A4-C521.sql`
- **Contenido**: 802 líneas, 387 INSERTs
- **Período**: 2023-08-30 hasta 2023-11-28
- **Monto Total**: S/ 61,718.62

### 2. Script Python (generador)
- **Ubicación**: `scripts/generate_egresos_A4-C521_sql.py`
- **Propósito**: Generar el SQL automáticamente

## Datos Importados

### Resumen
| Concepto | Valor |
|----------|-------|
| **Total registros** | 387 egresos |
| **Período** | 2023-08-30 hasta 2023-11-28 |
| **Monto Total** | S/ 61,718.62 |
| **Meses** | 3 meses (Agosto, Septiembre, Octubre, Noviembre 2023) |

### Distribución por Mes
| Mes | Cantidad | Monto Total |
|-----|----------|-------------|
| 2023-08 | 7 | S/ 536.00 |
| 2023-09 | 124 | S/ 2,926.70 |
| 2023-10 | 179 | S/ 57,083.92 |
| 2023-11 | 77 | S/ 1,172.00 |

### Ejemplos de Registros

```sql
-- 2023-08-30 (fecha se repite para filas sin fecha)
INSERT INTO public.transactions (...)
VALUES (..., 'Pasajes', 18.50, 'expense', 'Transporte', '2023-08-30', ...);

INSERT INTO public.transactions (...)
VALUES (..., 'Transportes Interprovinciales -Trasnporte de 03 Cajas + 02 Maletas de Lima a Chimbote', 165.00, 'expense', 'Transporte', '2023-08-30', ...);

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
3. Copia tu **User ID** (UUID)

### 2. Editar el Script SQL

Abre: `supabase/migrations/014_import_egresos_excel_A4-C521.sql`

Reemplaza (387 veces):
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
4. Verifica que se insertaron 387 registros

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
  AND notes LIKE '%Egresos A4:C521%';

-- Ver por categoría
SELECT 
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos A4:C521%'
GROUP BY category
ORDER BY total DESC;

-- Ver por mes
SELECT 
  TO_CHAR(date, 'YYYY-MM') as mes,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos A4:C521%'
GROUP BY TO_CHAR(date, 'YYYY-MM')
ORDER BY mes;
```

## Estructura de los Datos Importados

Cada registro tiene:

| Campo | Valor |
|-------|-------|
| `id` | UUID generado automáticamente |
| `user_id` | Tu ID de usuario |
| `name` | Concepto/descripción del gasto (desde columna B) |
| `amount` | Monto del egreso (desde columnas C en adelante) |
| `type` | 'expense' |
| `category` | Categoría asignada automáticamente |
| `date` | Fecha (desde columna A, vacías se llenan con anterior) |
| `frequency` | 'one-time' |
| `notes` | "Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos A4:C521)" |
| `created_at` | Timestamp actual |
| `updated_at` | Timestamp actual |

## Lógica de Procesamiento

### Fechas Vacías
```python
# Si la celda de fecha está vacía, usa la fecha anterior
if fecha_val is empty:
    fecha_procesada = fecha_anterior
else:
    fecha_procesada = fecha_val
    fecha_anterior = fecha_procesada
```

**Ejemplo**:
- Fila 92: `2023-08-30` → Se usa `2023-08-30`
- Fila 93: `(vacío)` → Se usa `2023-08-30` (anterior)
- Fila 95: `(vacío)` → Se usa `2023-08-30` (anterior)
- Fila 98: `(vacío)` → Se usa `2023-08-30` (anterior)
- Fila 102: `2023-09-01` → Se usa `2023-09-01` (nueva fecha)

### Búsqueda de Importe
```python
# Busca el importe en columnas C, D, E, etc. (primer valor > 0)
for col in columns C to J:
    if value > 0:
        importe = value
        break
```

### Asignación de Categoría
```python
# Busca palabras clave en el concepto
concepto_lower = concepto.lower()
for keyword, category in CATEGORY_MAPPING.items():
    if keyword in concepto_lower:
        return category
return 'Gastos Varios'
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

### Categorías incorrectas
- Revisa el mapeo de palabras clave en el script Python
- Ajusta las categorías según tu tabla `categories` de Supabase

## Notas Importantes

⚠️ **Backup**: Haz un backup de tu base de datos antes de importar

⚠️ **User ID**: No olvides reemplazar el User ID antes de ejecutar

⚠️ **RLS**: Las políticas de Row Level Security ya están configuradas en el schema inicial

⚠️ **Categorías**: Asegúrate de que las categorías generadas existan en tu tabla `categories` de Supabase

⚠️ **Rango**: Este script solo importa el rango A4:C521. Para importar más datos, genera otro script.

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
WHERE notes LIKE '%Egresos A4:C521%';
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
  AND notes LIKE '%Egresos A4:C521%'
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
  AND notes LIKE '%Egresos A4:C521%'
GROUP BY date
ORDER BY date DESC;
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
**Total Egresos**: 387  
**Monto Total**: S/ 61,718.62  
**Período**: 2023-08-30 hasta 2023-11-28
