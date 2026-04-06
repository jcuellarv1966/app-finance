# Importar TODOS los Egresos (Incluyendo Negativos) desde Excel

## Resumen

Se ha generado un script SQL para importar **2,999 registros de egresos** desde la **fila 5** de la hoja **Egresos** del libro `RegistroIngresosEgresos_2026.xls` hacia la tabla `transactions` de Supabase.

**¡INCLUYE EGRESOS CON IMPORTES NEGATIVOS!** (devoluciones, ajustes, reembolsos, etc.)

---

## 📊 Características Principales

### ✅ Todos los Egresos
- **Origen**: Hoja "Egresos", desde fila 5
- **Columna de Importe**: **C** (Importe)
- **Incluye negativos**: SÍ (362 registros negativos)

### ✅ Fechas Vacías
- Las celdas de fecha vacías se **rellenan automáticamente** con la fecha anterior

### ✅ Categorización Automática
Las categorías se asignan según palabras clave en el concepto:

| Categoría | Cantidad | % | Descripción |
|-----------|----------|---|-------------|
| **Gastos Varios** | 818 | 27.3% | Gastos generales |
| **Viajes** | 758 | 25.3% | Viáticos, hospedajes |
| **Devoluciones** | 338 | 11.3% | **Importes negativos** |
| **Transporte** | 287 | 9.6% | Pasajes, combustibles |
| **Compras** | 217 | 7.2% | Ropa, accesorios, productos |
| **Depósitos** | 167 | 5.6% | Depósitos bancarios, Yape |
| **Servicios** | 140 | 4.7% | Luz, agua, teléfono |
| **Préstamos** | 118 | 3.9% | Préstamos a terceros |
| **Trámites** | 39 | 1.3% | Trámites administrativos |
| **Comunicaciones** | 36 | 1.2% | Llamadas, chip |
| **Ajustes** | 33 | 1.1% | **Ajustes por diferencia** |
| **Salud** | 29 | 1.0% | Farmacia, medicinas |
| **Educación** | 10 | 0.3% | Educación, libros |
| **Equipos** | 5 | 0.2% | Equipos, periféricos |
| **Comida** | 3 | 0.1% | Comida, almuerzos |

---

## 📈 Resumen Financiero

| Concepto | Monto |
|----------|-------|
| **Total Egresos Positivos** | S/ 188,966.86 |
| **Total Egresos Negativos** | S/ -106,500.37 |
| **Total Neto** | **S/ 82,466.49** |

**Nota**: Los egresos negativos representan devoluciones, reembolsos, ajustes y depósitos que reducen el total de gastos.

---

## 📁 Archivos Generados

### 1. Script SQL Principal
- **Ubicación**: `supabase/migrations/017_import_egresos_todos_con_negativos.sql`
- **Contenido**: 6,556 líneas, 2,999 INSERTs
- **Período**: 2023-08-30 hasta 2026-03-31

### 2. Script Python (generador)
- **Ubicación**: `scripts/generate_egresos_con_negativos.py`
- **Propósito**: Generar el SQL automáticamente

---

## 📋 Estructura del Script SQL

El archivo SQL está organizado en **dos secciones principales**:

### Sección 1: Egresos Positivos (Gastos Normales)
```sql
============================================================
-- POSITIVE EXPENSES (Gastos Normales)
============================================================

-- Expenses for 2023-08
INSERT INTO public.transactions (...)
VALUES (..., 'Pasajes', 18.50, 'expense', 'Transporte', '2023-08-30', ...);

-- Expenses for 2023-09
INSERT INTO public.transactions (...)
VALUES (..., 'Viaticos', 24.50, 'expense', 'Viajes', '2023-09-01', ...);
```

### Sección 2: Egresos Negativos (Devoluciones, Ajustes)
```sql
============================================================
-- NEGATIVE EXPENSES (Devoluciones, Ajustes, Reembolsos)
============================================================

-- Negative Expenses for 2024-05
-- NOTE: Negative amount (devolucion/ajuste)
INSERT INTO public.transactions (...)
VALUES (..., 'Devolucion de Prestamos - Yape', -50.00, 'expense', 'Devoluciones', '2024-05-15', ...);

-- Negative Expenses for 2024-08
-- NOTE: Negative amount (ajuste)
INSERT INTO public.transactions (...)
VALUES (..., 'Ajuste por Diferencia', -0.40, 'expense', 'Ajustes', '2024-08-20', ...);
```

---

## 🚀 Pasos para Importar

### 1. Obtener tu User ID de Supabase

1. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
2. Navega a **Authentication** > **Users**
3. Copia tu **User ID** (UUID con formato: `xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx`)

### 2. Editar el Script SQL

Abre: `supabase/migrations/017_import_egresos_todos_con_negativos.sql`

Reemplaza (2,999 veces):
```sql
'ad25f1b8-2247-45b4-9b12-e6991fb71899'
```

Por tu User ID real:
```sql
'tu-user-id-aqui'
```

**Tip**: Usa buscar y reemplazar en tu editor (Ctrl/Cmd + H)

### 3. Dividir en Partes (Recomendado)

El archivo es muy grande (6,556 líneas). Divídelo en partes de 400 INSERTs:

```bash
cd /Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance

# Editar script para usar el archivo correcto
# Luego ejecutar:
python3 scripts/split_sql_file.py
```

Esto creará 8 partes (~400 INSERTs cada una).

### 4. Ejecutar en Supabase

1. Ve al **SQL Editor**: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113
2. Copia y pega **cada parte** en orden
3. Ejecuta una parte a la vez
4. Espera a que termine antes de continuar con la siguiente

### 5. Verificar Importación

```sql
-- Verificar cantidad total
SELECT 
  COUNT(*) as total_egresos,
  SUM(amount) as monto_total,
  MIN(date) as primer_registro,
  MAX(date) as ultimo_registro
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%';

-- Verificar positivos y negativos
SELECT 
  CASE WHEN amount >= 0 THEN 'Positivos' ELSE 'Negativos' END as tipo,
  COUNT(*) as cantidad,
  SUM(ABS(amount)) as monto_total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%'
GROUP BY CASE WHEN amount >= 0 THEN 'Positivos' ELSE 'Negativos' END;

-- Verificar por categoría
SELECT 
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%'
GROUP BY category
ORDER BY total DESC;
```

---

## 💡 Ejemplos de Egresos Negativos

### Devoluciones de Préstamos
```sql
-- Devolución de préstamo (reduce el gasto total)
INSERT INTO public.transactions (...)
VALUES (..., 'Devolucion de Prestamos - Yape', -50.00, 'expense', 'Devoluciones', '2024-05-15', ...);
```

### Ajustes por Diferencia
```sql
-- Ajuste contable
INSERT INTO public.transactions (...)
VALUES (..., 'Ajuste por Diferencia', -0.40, 'expense', 'Ajustes', '2024-08-20', ...);
```

### Depósitos Bancarios
```sql
-- Depósito en cuenta (no es un gasto real)
INSERT INTO public.transactions (...)
VALUES (..., 'Depositos Bancarios - Deposito en Cta Ahorros M/N', -100.00, 'expense', 'Depósitos', '2024-06-15', ...);
```

### Reembolsos
```sql
-- Reembolso recibido
INSERT INTO public.transactions (...)
VALUES (..., 'Reembolso de Gastos', -200.00, 'expense', 'Devoluciones', '2024-07-10', ...);
```

---

## ⚠️ Notas Importantes

### Sobre los Egresos Negativos

1. **Representan reducciones de gasto**: Devoluciones, reembolsos, ajustes
2. **Se registran como 'expense' con monto negativo**: Esto es correcto
3. **Reducen el total de gastos**: En el resumen financiero
4. **Tienen categorías especiales**: Devoluciones, Ajustes, Depósitos

### Precauciones

⚠️ **Backup**: Haz un backup de tu base de datos antes de importar

⚠️ **User ID**: No olvides reemplazar el User ID antes de ejecutar

⚠️ **RLS**: Las políticas de Row Level Security ya están configuradas

⚠️ **Categorías**: Asegúrate de que las categorías existan en tu tabla `categories`

⚠️ **Orden**: Si divides el archivo, ejecuta las partes en orden

---

## 🔧 Solución de Problemas

### Error: "Invalid user ID"
- Verifica que el User ID sea un UUID válido
- Asegúrate de que el User ID exista en tu proyecto

### Error: "Query is too large"
- El archivo es demasiado grande
- Divídelo en partes más pequeñas (400 INSERTs por parte)

### Error: "duplicate key"
- Los registros ya existen en la base de datos
- Ejecuta primero: `013_delete_all_egresos.sql`

### Error: "category does not exist"
- La categoría no existe en tu tabla `categories`
- Agrega las categorías faltantes o ajusta el mapeo

---

## 📞 URLs Importantes

| Recurso | URL |
|---------|-----|
| **Supabase Dashboard** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113 |
| **SQL Editor** | https://app-finance-supabase.educadigital.cloud/project/default/sql/18113 |
| **Table Editor (transactions)** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113?schema=public |
| **Table Editor (categories)** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18096?schema=public |

---

## 📊 Consulta de Verificación Avanzada

```sql
-- Resumen completo de la importación
SELECT 
  'Total General' as concepto,
  COUNT(*) as cantidad,
  SUM(amount) as monto
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%'

UNION ALL

SELECT 
  'Egresos Positivos',
  COUNT(*),
  SUM(amount)
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%'
  AND amount > 0

UNION ALL

SELECT 
  'Egresos Negativos',
  COUNT(*),
  SUM(amount)
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%'
  AND amount < 0

UNION ALL

SELECT 
  'Valor Absoluto Total',
  COUNT(*),
  SUM(ABS(amount))
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%';
```

---

**Generado**: 2026-04-01  
**Total Egresos**: 2,999  
**Egresos Positivos**: 2,637 (S/ 188,966.86)  
**Egresos Negativos**: 362 (S/ -106,500.37)  
**Total Neto**: S/ 82,466.49  
**Período**: 2023-08-30 hasta 2026-03-31
