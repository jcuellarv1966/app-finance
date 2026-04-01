# Egresos Faltantes - Resumen Ejecutivo

## 📊 Análisis Completado

Se ha analizado la hoja **Egresos** del libro `RegistroIngresosEgresos_2026.xls` para identificar registros faltantes en la tabla `transactions` de Supabase.

---

## 🔍 Resultados del Análisis

### Datos en Excel (Hoja: Egresos)

| Métrica | Valor |
|---------|-------|
| **Total Egresos** | 424 registros |
| **Período** | 2023-08-30 hasta 2026-03-29 |
| **Monto Total** | S/ 8,479.78 |
| **Meses con datos** | 32 meses |

### Distribución por Categoría

| # | Categoría | Cantidad | Monto Total | % |
|---|-----------|----------|-------------|---|
| 1 | **Transporte** | 390 | S/ 6,847.08 | 92.0% |
| 2 | **Gastos Varios** | 27 | S/ 1,485.20 | 6.4% |
| 3 | **Mantenimiento** | 4 | S/ 67.50 | 0.9% |
| 4 | **Salud** | 2 | S/ 50.00 | 0.5% |
| 5 | **Servicios** | 1 | S/ 30.00 | 0.2% |

### Top 10 Meses con Más Egresos

| Mes | Cantidad | Monto |
|-----|----------|-------|
| 2023-10 | 41 | S/ 4,187.70 |
| 2023-09 | 24 | S/ 653.40 |
| 2023-11 | 26 | S/ 484.50 |
| 2023-12 | 22 | S/ 342.64 |
| 2024-05 | 17 | S/ 215.60 |
| 2024-01 | 15 | S/ 213.20 |
| 2024-02 | 15 | S/ 156.30 |
| 2024-03 | 16 | S/ 119.00 |
| 2024-09 | 15 | S/ 90.90 |
| 2024-10 | 9 | S/ 99.00 |

---

## 📁 Archivos Generados

### 1. Script SQL de Importación
**Archivo**: `supabase/migrations/009_import_egresos_faltantes.sql`

```sql
-- 424 sentencias INSERT organizadas por mes
-- Ejemplo:
INSERT INTO public.transactions 
(id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (
  uuid_generate_v4(), 
  'USER_ID', 
  'Pasajes', 
  18.50, 
  'expense', 
  'Transporte', 
  '2023-08-30', 
  'one-time', 
  'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos)', 
  NOW(), 
  NOW()
);
```

### 2. Scripts Python

| Script | Propósito |
|--------|-----------|
| `scripts/generate_egresos_faltantes_sql.py` | Genera SQL para todos los egresos |
| `scripts/check_egresos_faltantes.py` | Compara Excel vs Supabase e identifica faltantes |

### 3. Documentación
- `IMPORT_EGRESOS_FALTANTES_GUIDE.md` - Guía completa de importación

---

## ⚠️ IMPORTANTE: Identificar Registros Faltantes Reales

Para evitar duplicados, sigue estos pasos:

### Paso 1: Exportar Egresos Existentes desde Supabase

```sql
-- Ejecuta en: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
SELECT name, amount, date, category, notes 
FROM transactions 
WHERE type = 'expense' 
ORDER BY date;
```

- Exporta resultados a CSV
- Guarda como: `existing_expenses.csv`

### Paso 2: Ejecutar Script de Verificación

```bash
cd /Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance

python3 scripts/check_egresos_faltantes.py existing_expenses.csv
```

Esto generará un SQL **solo con los egresos que realmente faltan**.

---

## 🚀 Pasos para Importar

### Opción A: Primera Importación (Sin egresos previos)

1. **Obtén tu User ID** en Supabase > Authentication > Users
2. **Edita el SQL**: Reemplaza `ad25f1b8-2247-45b4-9b12-e6991fb71899` por tu User ID
3. **Ejecuta en Supabase SQL Editor**: Copia y pega todo el contenido
4. **Verifica**: Confirma que se insertaron 424 registros

### Opción B: Importación Parcial (Ya tienes algunos egresos)

1. **Exporta** egresos existentes (ver Paso 1 arriba)
2. **Ejecuta** script de verificación (ver Paso 2 arriba)
3. **Edita** el nuevo SQL generado con tu User ID
4. **Ejecuta** en Supabase SQL Editor

---

## 📋 Ejemplos de Egresos

### Transporte (92% de los registros)
```
2023-08-30: S/ 18.50 - Pasajes
2023-09-05: S/ 20.00 - Combustibles Motocicleta / Cuellar G Gustavo A
2023-09-13: S/ 40.00 - Transportes Interprovinciales - Pasajes de Chimbote a Lima
```

### Gastos Varios
```
2023-09-24: S/ 460.00 - Prestamos a Terceros - Equipos, Perifericos y Accesorios
```

### Salud
```
2024-06-15: S/ 30.00 - Farmacia / Medicamentos
```

---

## 🔎 Consultas de Verificación

### Después de importar, ejecuta:

```sql
-- 1. Contar registros importados
SELECT 
  COUNT(*) as total_egresos,
  SUM(amount) as monto_total,
  MIN(date) as primera_fecha,
  MAX(date) as ultima_fecha
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%RegistroIngresosEgresos_2026.xls (Egresos)%';

-- 2. Ver por categoría
SELECT 
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%RegistroIngresosEgresos_2026.xls (Egresos)%'
GROUP BY category
ORDER BY total DESC;

-- 3. Ver por mes
SELECT 
  TO_CHAR(date, 'YYYY-MM') as mes,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%RegistroIngresosEgresos_2026.xls (Egresos)%'
GROUP BY TO_CHAR(date, 'YYYY-MM')
ORDER BY mes DESC;
```

---

## 💡 Recomendaciones

1. ✅ **Haz backup** antes de importar
2. ✅ **Prueba en desarrollo** primero si es posible
3. ✅ **Verifica** después de importar
4. ✅ **Usa el script de verificación** para evitar duplicados
5. ✅ **Revisa categorías** y ajusta manualmente si es necesario

---

## 📞 URLs Importantes

| Recurso | URL |
|---------|-----|
| **Supabase Dashboard** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113 |
| **SQL Editor** | https://app-finance-supabase.educadigital.cloud/project/default/sql/18113 |
| **Tabla transactions** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113?schema=public |

---

## ❓ Solución de Problemas

| Problema | Solución |
|----------|----------|
| Error "duplicate key" | Usa el script de verificación para filtrar existentes |
| Error "invalid user ID" | Verifica que el UUID sea correcto |
| Error "permission denied" | Confirma que estás autenticado en Supabase |
| No se ven los datos | Verifica que las políticas RLS estén configuradas |

---

**Generado**: 2026-04-01  
**Total Egresos Analizados**: 424  
**Monto Total**: S/ 8,479.78
