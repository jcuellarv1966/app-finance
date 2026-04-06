# 🔄 Actualización de Montos de Egresos

## Objetivo
Comparar los egresos del Excel (`RegistroIngresosEgresos_2026.xls`, hoja Egresos) con los registros en la tabla `transactions` de Supabase, y **actualizar el campo `amount`** con el valor correcto del Excel.

---

## 📋 Flujo de Trabajo

```
1. Exportar egresos desde Supabase (SQL)
   ↓
2. Guardar como CSV
   ↓
3. Ejecutar script de comparación (Python)
   ↓
4. Revisar reporte de diferencias
   ↓
5. Ejecutar SQL de actualización (si hay diferencias)
   ↓
6. Verificar actualización exitosa
```

---

## Paso 1: Exportar Egresos desde Supabase

### 1.1 Ve a Supabase SQL Editor

URL: **https://app-finance-supabase.educadigital.cloud/project/default/sql/18113**

### 1.2 Ejecuta este SQL

```sql
-- Exportar egresos completos con ID
SELECT 
  id,
  name,
  amount,
  date,
  category,
  notes,
  created_at,
  updated_at
FROM public.transactions
WHERE type = 'expense'
ORDER BY date ASC, name ASC;
```

### 1.3 Exporta a CSV

- Haz clic en el botón de **descarga** (⬇️) sobre la tabla de resultados
- Guarda el archivo como: `existing_expenses.csv`

**Formato esperado del CSV:**
```csv
id,name,amount,date,category,notes,created_at,updated_at
"uuid-1234","Pasajes",18.50,2023-08-30,"Transporte","...",2024-01-01,2024-01-01
"uuid-5678","Combustibles",20.00,2023-09-05,"Transporte","...",2024-01-01,2024-01-01
```

---

## Paso 2: Ejecutar Script de Comparación

### 2.1 Abre tu terminal

```bash
cd /Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance
```

### 2.2 Ejecuta el script

```bash
python3 scripts/update_egresos_amounts.py --csv existing_expenses.csv
```

---

## Paso 3: Revisar el Reporte

El script generará un reporte como este:

```
================================================================================
📊 REPORTE DE COMPARACIÓN DE MONTOS - EGRESOS
================================================================================

📈 RESUMEN
   • Egresos en Excel: 424
   • Egresos en Supabase: 424
   • Registros comparables (mismos fecha+concepto): 424
   • Solo en Excel (faltantes en Supabase): 0
   • Solo en Supabase (posibles duplicados): 0

❌ MONTOS INCORRECTOS (15 registros)
--------------------------------------------------------------------------------

   📅 2023-08: 1 registros, Corrección: S/ 5.50
      2023-08-30: S/ 13.00 → S/ 18.50 (Pasajes)

   📅 2023-09: 3 registros, Corrección: S/ 12.30
      2023-09-01: S/ 10.00 → S/ 14.00 (Pasajes)
      2023-09-02: S/ 12.00 → S/ 16.00 (Pasajes)
      2023-09-05: S/ 18.00 → S/ 20.00 (Combustibles Motocicleta)
      ... y 1 más

💰 CORRECCIÓN TOTAL DE MONTOS: S/ 125.80

🔝 TOP 10 MAYORES DIFERENCIAS:
   1. 2023-10-24: S/ 400.00 → S/ 460.00 (Dif: S/ 60.00)
      Prestamos a Terceros - Equipos, Perifericos
   2. 2023-09-24: S/ 8.00 → S/ 10.00 (Dif: S/ 2.00)
      Combustibles Motocicleta / Cuellar G Gustavo A
   ...

📄 SQL generado: supabase/migrations/011_update_egresos_amounts.sql

✅ ¡VERIFICACIÓN COMPLETADA!

📋 SIGUIENTES PASOS:
   1. Revisa el archivo SQL generado
   2. Verifica que los cambios sean correctos
   3. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113
   4. Copia y pega el contenido del archivo SQL
   5. Ejecuta el script
   6. Verifica con: SELECT * FROM transactions WHERE id IN (...IDs actualizados...);
```

---

## Paso 4: Ejecutar Actualización

### 4.1 Abre el SQL Generado

Archivo: `supabase/migrations/011_update_egresos_amounts.sql`

Verás algo como:

```sql
-- SQL Script to UPDATE incorrect expense amounts
-- Generated: 2026-04-01 10:30:00
-- Total records to update: 15

-- Updates for 2023-08
--------------------------------------------------
-- Excel: S/ 18.50 vs Supabase: S/ 13.00 (Diferencia: S/ 5.50)
UPDATE public.transactions
SET 
  amount = 18.50,
  updated_at = NOW()
WHERE 
  id = 'uuid-1234-...';

-- Updates for 2023-09
--------------------------------------------------
-- Excel: S/ 14.00 vs Supabase: S/ 10.00 (Diferencia: S/ 4.00)
UPDATE public.transactions
SET 
  amount = 14.00,
  updated_at = NOW()
WHERE 
  id = 'uuid-5678-...';
```

### 4.2 Revisa los Cambios

✅ Verifica que:
- Los IDs sean correctos
- Los nuevos montos coincidan con el Excel
- Las diferencias tengan sentido

### 4.3 Ejecuta en Supabase

1. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113
2. Copia y pega todo el contenido del archivo SQL
3. Haz clic en **Run** (o `Ctrl/Cmd + Enter`)

---

## Paso 5: Verificar Actualización

### SQL de Verificación

```sql
-- 1. Verificar registros actualizados
SELECT 
  id,
  name,
  amount,
  updated_at
FROM public.transactions
WHERE type = 'expense'
  AND updated_at >= NOW() - INTERVAL '5 minutes'
ORDER BY updated_at DESC;

-- 2. Verificar montos por fecha
SELECT 
  date,
  name,
  amount,
  category
FROM public.transactions
WHERE type = 'expense'
  AND date IN ('2023-08-30', '2023-09-01', '2023-09-02')
ORDER BY date, name;

-- 3. Verificar suma total
SELECT 
  COUNT(*) as total,
  SUM(amount) as monto_total
FROM public.transactions
WHERE type = 'expense';
```

---

## 📊 Escenarios Posibles

### Escenario A: Todos los montos son correctos

```
✅ ¡TODOS LOS MONTOS SON CORRECTOS!
   No se requiere actualización de amounts
```

**Acción**: No hagas nada, los datos ya están correctos

---

### Escenario B: Algunos montos son incorrectos

```
❌ MONTOS INCORRECTOS (15 registros)
💰 CORRECCIÓN TOTAL DE MONTOS: S/ 125.80
```

**Acción**: Ejecuta el SQL generado para corregir los 15 registros

---

### Escenario C: Muchos registros faltan

```
• Solo en Excel (faltantes en Supabase): 274
```

**Acción**: Primero importa los faltantes (ver `IMPORT_EGRESOS_FALTANTES_GUIDE.md`), luego ejecuta esta verificación nuevamente

---

## 🔎 Detalles Técnicos

### Cómo Funciona la Comparación

El script compara usando una **clave única** compuesta por:
- `fecha` (YYYY-MM-DD)
- `concepto` (primeros 50 caracteres del nombre)

**Ejemplo de clave**: `2023-08-30_Pasajes`

Si ambas fuentes tienen la misma clave pero diferente monto, se genera un UPDATE.

### Tolerancia de Comparación

- Diferencia mínima para considerar incorrecto: **S/ 0.01**
- Redondeo: 2 decimales (formato moneda)

---

## ⚠️ Precauciones

1. **Backup**: Exporta todos los egresos antes de actualizar
2. **Revisión**: Revisa manualmente el SQL antes de ejecutar
3. **Pruebas**: Si es posible, prueba en un entorno de desarrollo primero
4. **Horario**: Ejecuta en horario de baja actividad
5. **Transacción**: Los UPDATE se ejecutan en transacción, son atómicos

---

## 📁 Archivos Involucrados

| Archivo | Propósito |
|---------|-----------|
| `scripts/update_egresos_amounts.py` | Script principal de comparación |
| `supabase/migrations/012_export_egresos_for_comparison.sql` | SQL para exportar desde Supabase |
| `supabase/migrations/011_update_egresos_amounts.sql` | SQL de actualización (generado) |
| `existing_expenses.csv` | Exportación desde Supabase (tu la creas) |

---

## 🆘 Solución de Problemas

| Problema | Solución |
|----------|----------|
| Error "file not found" | Verifica la ruta al CSV |
| Error "no mismatches found" | Todos los montos ya son correctos |
| Error "permission denied" | Verifica que estás autenticado en Supabase |
| UPDATE no afecta filas | Verifica que los IDs existen en la tabla |
| Montos aún incorrectos | Revisa que el WHERE clause del UPDATE sea correcto |

---

## 📞 URLs Importantes

| Recurso | URL |
|---------|-----|
| **Supabase Dashboard** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113 |
| **SQL Editor** | https://app-finance-supabase.educadigital.cloud/project/default/sql/18113 |
| **Table Editor** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113?schema=public |

---

## 📝 Ejemplo de Comando Completo

```bash
# Navegar al directorio del proyecto
cd /Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance

# Ejecutar verificación
python3 scripts/update_egresos_amounts.py --csv /path/to/existing_expenses.csv

# Si hay actualizaciones, el script generará:
# supabase/migrations/011_update_egresos_amounts.sql
```

---

**Última actualización**: 2026-04-01  
**Total Egresos en Excel**: 424  
**Monto Total Excel**: S/ 8,479.78
