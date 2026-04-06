# 🔍 Verificación de Egresos Existentes en Supabase

## Objetivo
Identificar qué egresos del Excel ya existen en Supabase para evitar duplicados al importar.

---

## 📋 Método 1: Verificación Manual con SQL (Recomendado)

### Paso 1: Ejecutar SQL en Supabase

1. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113

2. Copia y ejecuta este script:

```sql
-- Verificar egresos existentes
SELECT 
  COUNT(*) as total_egresos,
  SUM(amount) as monto_total,
  MIN(date) as primer_registro,
  MAX(date) as ultimo_registro
FROM public.transactions
WHERE type = 'expense';

-- Lista completa para exportar
SELECT 
  name,
  amount,
  date,
  category,
  notes
FROM public.transactions
WHERE type = 'expense'
ORDER BY date ASC;
```

3. Haz clic en el botón de **descarga** (⬇️) para exportar a CSV

4. Guarda el archivo como: `existing_expenses.csv`

### Paso 2: Ejecutar Script de Verificación

```bash
cd /Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance

python3 scripts/verify_egresos_supabase.py --csv existing_expenses.csv
```

### Resultado
El script:
- ✅ Compara Excel vs Supabase
- ✅ Identifica solo los egresos faltantes
- ✅ Genera SQL solo para los faltantes

---

## 📋 Método 2: Verificación Automática (Requiere API Key)

### Requisitos
- Instalar librería supabase: `pip install supabase`
- Tu Supabase URL
- Tu Supabase API Key (anon key)

### Ejecución

```bash
python3 scripts/verify_egresos_supabase.py \
  --supabase-url "https://xxxxx.supabase.co" \
  --supabase-key "your-anon-key"
```

### Obtener Credenciales

1. **URL**: https://app-finance-supabase.educadigital.cloud/project/default/settings/api
2. **API Key**: https://app-finance-supabase.educadigital.cloud/project/default/settings/api

---

## 📋 Método 3: Verificación Interactiva

Si no tienes CSV ni API key:

```bash
python3 scripts/verify_egresos_supabase.py
```

El script te guiará paso a paso para:
1. Exportar desde Supabase
2. Proporcionar el CSV
3. O conectar directamente

---

## 📊 Interpretación de Resultados

### Escenario A: No hay egresos en Supabase

```
📈 RESUMEN
   • Egresos en Excel: 424
   • Egresos en Supabase: 0
   • Egresos FALTANTES: 424

⚠️  ADVERTENCIA: No hay egresos en Supabase
   Todos los 424 egresos del Excel están faltantes
```

**Acción**: Ejecuta el SQL generado directamente

---

### Escenario B: Algunos egresos ya existen

```
📈 RESUMEN
   • Egresos en Excel: 424
   • Egresos en Supabase: 150
   • Egresos FALTANTES: 274

❌ EGRESOS FALTANTES (274 registros)
```

**Acción**: Ejecuta solo el SQL generado (contiene solo los 274 faltantes)

---

### Escenario C: Todos los egresos ya están

```
📈 RESUMEN
   • Egresos en Excel: 424
   • Egresos en Supabase: 424
   • Egresos FALTANTES: 0

✅ ¡NO HAY EGRESOS FALTANTES!
```

**Acción**: No se requiere hacer nada

---

## 🔎 Consultas SQL de Verificación

### 1. Resumen rápido

```sql
SELECT 
  COUNT(*) as total,
  SUM(amount) as monto_total,
  MIN(date) as desde,
  MAX(date) as hasta
FROM public.transactions
WHERE type = 'expense';
```

### 2. Egresos por mes

```sql
SELECT 
  TO_CHAR(date, 'YYYY-MM') as mes,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
GROUP BY TO_CHAR(date, 'YYYY-MM')
ORDER BY mes DESC;
```

### 3. Egresos por categoría

```sql
SELECT 
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
GROUP BY category
ORDER BY total DESC;
```

### 4. Verificar si hay duplicados

```sql
SELECT 
  date,
  amount,
  name,
  COUNT(*) as cantidad
FROM public.transactions
WHERE type = 'expense'
GROUP BY date, amount, name
HAVING COUNT(*) > 1
ORDER BY date DESC;
```

### 5. Egresos importados desde Excel

```sql
SELECT 
  COUNT(*) as total,
  SUM(amount) as monto,
  notes
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%RegistroIngresosEgresos_2026%'
GROUP BY notes;
```

---

## 📁 Archivos Generados

| Archivo | Propósito |
|---------|-----------|
| `scripts/verify_egresos_supabase.py` | Script principal de verificación |
| `supabase/migrations/010_check_existing_egresos.sql` | SQL para exportar desde Supabase |
| `supabase/migrations/009_import_egresos_faltantes.sql` | SQL para importar faltantes (generado) |

---

## ✅ Flujo Recomendado

```
1. Ejecutar SQL en Supabase
   ↓
2. Exportar resultados a CSV
   ↓
3. Ejecutar script de verificación con CSV
   ↓
4. Revisar reporte de faltantes
   ↓
5. Editar SQL generado (cambiar USER_ID)
   ↓
6. Ejecutar SQL en Supabase
   ↓
7. Verificar importación exitosa
```

---

## ⚠️ Precauciones

1. **Backup**: Siempre haz backup antes de importar
2. **User ID**: Reemplaza `ad25f1b8-2247-45b4-9b12-e6991fb71899` por tu User ID real
3. **Duplicados**: Usa siempre la verificación para evitar duplicados
4. **RLS**: Confirma que las políticas de Row Level Security están activas

---

## 🆘 Solución de Problemas

| Problema | Solución |
|----------|----------|
| Error "file not found" | Verifica la ruta al CSV |
| Error "invalid CSV" | Asegúrate de exportar desde Supabase con headers |
| Error "permission denied" | Verifica que estás autenticado en Supabase |
| Script no encuentra Python | Usa `python3` en lugar de `python` |

---

## 📞 URLs Importantes

| Recurso | URL |
|---------|-----|
| **Supabase Dashboard** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113 |
| **SQL Editor** | https://app-finance-supabase.educadigital.cloud/project/default/sql/18113 |
| **API Settings** | https://app-finance-supabase.educadigital.cloud/project/default/settings/api |
| **Table Editor** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113?schema=public |

---

**Última actualización**: 2026-04-01  
**Total Egresos en Excel**: 424  
**Monto Total**: S/ 8,479.78
