# Verificar e Importar Egresos Faltantes

## Objetivo
Identificar qué egresos del Excel (hoja Egresos, desde fila 5, columna C) **no están registrados** en la tabla `transactions` de Supabase, y generar un script SQL **solo para los faltantes**.

---

## 📋 Flujo de Trabajo

```
1. Exportar egresos existentes desde Supabase (SQL)
   ↓
2. Guardar como CSV
   ↓
3. Ejecutar script de verificación (Python)
   ↓
4. Revisar reporte de faltantes
   ↓
5. Ejecutar SQL generado (solo faltantes)
   ↓
6. Verificar importación exitosa
```

---

## Paso 1: Exportar Egresos desde Supabase

### 1.1 Ve a Supabase SQL Editor

URL: **https://app-finance-supabase.educadigital.cloud/project/default/sql/18113**

### 1.2 Ejecuta este SQL

```sql
-- Exportar egresos completos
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
ORDER BY date ASC, amount ASC;
```

### 1.3 Exporta a CSV

- Haz clic en el botón de **descarga** (⬇️) sobre la tabla de resultados
- Guarda el archivo como: `existing_expenses.csv`

**Formato esperado del CSV:**
```csv
id,name,amount,date,category,notes,created_at,updated_at
"uuid-1234","Pasajes",18.50,2023-08-30,"Transporte","...",2024-01-01,2024-01-01
"uuid-5678","Viaticos",24.50,2023-08-31,"Viajes","...",2024-01-01,2024-01-01
```

---

## Paso 2: Ejecutar Script de Verificación

### 2.1 Abre tu terminal

```bash
cd /Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance
```

### 2.2 Ejecuta el script

```bash
python3 scripts/check_egresos_faltantes_supabase.py --csv existing_expenses.csv
```

---

## Paso 3: Revisar el Reporte

El script generará un reporte como este:

```
================================================================================
📊 REPORTE DE EGRESOS FALTANTES - EXCEL vs SUPABASE
================================================================================

📈 RESUMEN
   • Egresos en Excel: 2,637
   • Egresos en Supabase: 2,500
   • Egresos FALTANTES: 137

❌ EGRESOS FALTANTES (137 registros)
--------------------------------------------------------------------------------

   📅 2023-08: 5 registros faltantes, S/ 238.00
      2023-08-30: S/ 18.50 - Pasajes
      2023-08-30: S/ 165.00 - Transportes Interprovinciales
      2023-08-30: S/ 30.00 - Ropa y Accesorios
      ... y 2 más

   📅 2023-09: 10 registros faltantes, S/ 567.80
      2023-09-01: S/ 18.00 - Viaticos
      2023-09-02: S/ 16.00 - Pasajes
      ... y 8 más

💰 MONTO TOTAL FALTANTE: S/ 12,345.67

📋 DISTRIBUCIÓN POR CATEGORÍA:
   • Transporte: 45 registros
   • Viajes: 38 registros
   • Compras: 22 registros
   • Trámites: 15 registros
   • Otros: 17 registros

📄 SQL generado: supabase/migrations/016_import_egresos_faltantes.sql

✅ ¡VERIFICACIÓN COMPLETADA!

📋 SIGUIENTES PASOS:
   1. Abre el archivo SQL generado
   2. Reemplaza 'ad25f1b8-2247-45b4-9b12-e6991fb71899' por tu User ID real
   3. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113
   4. Copia y pega el contenido del archivo SQL
   5. Ejecuta el script
   6. Verifica con: SELECT COUNT(*) FROM transactions WHERE type = 'expense' AND notes LIKE '%Faltantes%';
```

---

## Paso 4: Ejecutar Actualización

### 4.1 Abre el SQL Generado

Archivo: `supabase/migrations/016_import_egresos_faltantes.sql`

Verás algo como:

```sql
-- SQL Script to import MISSING expense records from Excel
-- Generated: 2026-04-01 12:30:00
-- Missing records: 137

-- Missing Expenses for 2023-08
--------------------------------------------------
INSERT INTO public.transactions (...)
VALUES (uuid_generate_v4(), 'USER_ID', 'Pasajes', 18.50, 'expense', 'Transporte', '2023-08-30', ...);

INSERT INTO public.transactions (...)
VALUES (uuid_generate_v4(), 'USER_ID', 'Transportes Interprovinciales...', 165.00, 'expense', 'Transporte', '2023-08-30', ...);

-- Missing Expenses for 2023-09
--------------------------------------------------
...
```

### 4.2 Reemplaza tu User ID

Reemplaza en todo el archivo:
```sql
'ad25f1b8-2247-45b4-9b12-e6991fb71899' → 'TU_USER_ID'
```

### 4.3 Ejecuta en Supabase

1. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113
2. Copia y pega todo el contenido del archivo SQL
3. Haz clic en **Run** (o `Ctrl/Cmd + Enter`)

---

## Paso 5: Verificar Importación

### SQL de Verificación

```sql
-- 1. Verificar registros importados
SELECT 
  COUNT(*) as total_faltantes_importados,
  SUM(amount) as monto_total_importado
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos Faltantes%';

-- 2. Verificar total general
SELECT 
  COUNT(*) as total_egresos,
  SUM(amount) as monto_total
FROM public.transactions
WHERE type = 'expense';

-- 3. Verificar por categoría
SELECT 
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Faltantes%'
GROUP BY category
ORDER BY total DESC;
```

---

## 📊 Escenarios Posibles

### Escenario A: No hay egresos faltantes

```
✅ ¡NO HAY EGRESOS FALTANTES!
   Todos los 2,637 egresos del Excel ya están en Supabase.
```

**Acción**: No hagas nada, los datos ya están completos

---

### Escenario B: Algunos egresos faltan

```
❌ EGRESOS FALTANTES (137 registros)
💰 MONTO TOTAL FALTANTE: S/ 12,345.67
```

**Acción**: Ejecuta el SQL generado para importar solo los 137 faltantes

---

### Escenario C: Muchos egresos faltan

```
❌ EGRESOS FALTANTES (1,500 registros)
💰 MONTO TOTAL FALTANTE: S/ 95,678.90
```

**Acción**: Ejecuta el SQL generado. Si es muy grande, se dividirá en partes automáticamente.

---

## 🔎 Detalles Técnicos

### Cómo Funciona la Comparación

El script compara usando una **clave única** compuesta por:
- `fecha` (YYYY-MM-DD)
- `importe` (monto con 2 decimales)

**Ejemplo de clave**: `2023-08-30_18.50`

Si Excel tiene la clave pero Supabase no, el registro está **faltante**.

### Categorización Automática

Las categorías se asignan según palabras clave en el concepto:

| Palabra Clave | Categoría |
|---------------|-----------|
| pasajes, taxi, transporte | Transporte |
| viaticos, viaje, hotel | Viajes |
| trámites, partida, certificado | Trámites |
| ropa, accesorios, tienda | Compras |
| farmacia, medicina | Salud |
| etc. | ... |

---

## ⚠️ Precauciones

1. **Backup**: Exporta todos los egresos antes de importar
2. **Revisión**: Revisa manualmente el SQL antes de ejecutar
3. **User ID**: No olvides reemplazar el User ID
4. **Orden**: Si hay muchos faltantes, ejecuta en orden si se divide en partes

---

## 📁 Archivos Involucrados

| Archivo | Propósito |
|---------|-----------|
| `scripts/check_egresos_faltantes_supabase.py` | Script principal de verificación |
| `supabase/migrations/016_export_for_comparison.sql` | SQL para exportar desde Supabase |
| `supabase/migrations/016_import_egresos_faltantes.sql` | SQL de importación (generado) |
| `existing_expenses.csv` | Exportación desde Supabase (tú la creas) |

---

## 🆘 Solución de Problemas

| Problema | Solución |
|----------|----------|
| Error "file not found" | Verifica la ruta al CSV |
| Error "no missing expenses" | Todos los egresos ya están en Supabase |
| Error "invalid CSV format" | Asegúrate de exportar desde Supabase con headers |
| Error "permission denied" | Verifica que estás autenticado en Supabase |
| SQL muy grande | El script puede dividirlo automáticamente en partes |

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
python3 scripts/check_egresos_faltantes_supabase.py --csv /path/to/existing_expenses.csv

# Si hay faltantes, el script generará:
# supabase/migrations/016_import_egresos_faltantes.sql
```

---

## ✅ Checklist de Ejecución

- [ ] Exportar egresos desde Supabase (SQL)
- [ ] Guardar como `existing_expenses.csv`
- [ ] Ejecutar script de verificación
- [ ] Revisar reporte de faltantes
- [ ] Abrir SQL generado
- [ ] Reemplazar User ID
- [ ] Ejecutar en Supabase
- [ ] Verificar importación exitosa

---

**Última actualización**: 2026-04-01  
**Total Egresos en Excel**: 2,637  
**Monto Total Excel**: S/ 188,966.86
