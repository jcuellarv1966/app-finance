# Importación de Ingresos 2026 - Versión 2

## 📊 Resumen de la Importación

**Archivo generado:** `import_ingresos_2026_v2.sql`  
**Origen de datos:** `RegistroIngresosEgresos_2026.xls`  
- Hoja: `Ingresos` (rango A4:B978)  
- Categorización: Basada en totales mensuales de hoja `Consolidado`

## 📈 Estadísticas

- **Total de transacciones:** 373 registros de ingresos
- **Monto total:** S/ 82,461.89
- **Filas omitidas:** 602 (importe vacío o cero)
- **Rango de fechas:** Agosto 2023 - Marzo 2026

## 📂 Distribución por Categoría

| Categoría | Registros | Monto | % |
|-----------|-----------|-------|------|
| Aportes de Terceros | 194 | S/ 29,086.66 | 52.0% |
| Ingresos por Remuneraciones / Intereses Devengados | 54 | S/ 27,817.38 | 14.5% |
| TEC DATA - Ingresos x Matriculas y Pensiones | 66 | S/ 7,148.00 | 17.7% |
| Prestamos de Terceros | 21 | S/ 5,999.35 | 5.6% |
| Alquileres de Locales | 38 | S/ 12,410.50 | 10.2% |

## 🗓️ Top 10 Meses

| Mes | Registros |
|-----|-----------|
| 2025-03 | 31 |
| 2025-01 | 30 |
| 2025-05 | 29 |
| 2025-02 | 27 |
| 2025-04 | 26 |
| 2024-12 | 21 |
| 2023-11 | 18 |
| 2023-10 | 16 |
| 2024-08 | 15 |
| 2024-06 | 14 |

## ⚙️ Características del Script

✅ **ID UUID:** Usa `uuid_generate_v4()` para cada registro  
✅ **Filtrado:** Excluye filas con Importe vacío o cero  
✅ **Categorización inteligente:** Usa los totales mensuales del Consolidado para asignar categorías  
✅ **Categorías de Supabase:** Usa las categorías exactas de la tabla `categories` (type='income')  
✅ **Tipo:** Todas las transacciones son tipo `'income'`  
✅ **Frecuencia:** Todas configuradas como `'one-time'`  
✅ **Trazabilidad:** Cada registro incluye la fila original del Excel en el campo `notes`  

## 🔄 Mejoras vs Versión 1

La versión 2 (`import_ingresos_2026_v2.sql`) mejora la categorización:

- **Versión 1:** Distribución simple basada en posición de fila
- **Versión 2:** Categorización inteligente basada en:
  - Totales mensuales de cada categoría en el Consolidado
  - Monto de cada transacción
  - Asignación optimizada para no sobrecargar una categoría

## 🚀 Cómo Usar en Supabase

### Pre-requisitos

1. **Asegurar que existen las categorías:**
   ```bash
   # Ejecutar primero si aún no existen
   insert_ingresos_categories.sql
   ```

### Paso 1: Abrir el archivo SQL
```bash
open import_ingresos_2026_v2.sql
```

### Paso 2: Verificar User ID
El script usa este User ID: `ad25f1b8-2247-45b4-9b12-e6991fb71899`

Si necesitas cambiarlo, busca y reemplaza en el archivo SQL.

### Paso 3: Ejecutar en Supabase
1. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
2. Abre el SQL Editor
3. Copia todo el contenido de `import_ingresos_2026_v2.sql`
4. Pega y ejecuta el script

### Paso 4: Verificar la importación
```sql
SELECT 
  COUNT(*) as total_registros,
  SUM(amount) as monto_total,
  category
FROM public.transactions 
WHERE type = 'income'
  AND notes LIKE '%RegistroIngresosEgresos_2026%'
GROUP BY category
ORDER BY monto_total DESC;
```

## 📝 Notas Importantes

- ⚠️ **Revisa antes de ejecutar:** Verifica que el User ID sea correcto
- 🔄 **Transaccional:** El script usa `BEGIN;` y `COMMIT;` para asegurar integridad
- 📌 **Trazabilidad:** Cada registro incluye la fila original del Excel en el campo `notes`
- 🎯 **Categorización optimizada:** Las categorías se asignan según los totales mensuales del Consolidado
- ✅ **Idempotente con verificación:** Puedes verificar categorías existentes antes de importar

## 🛠️ Script de Generación

El script Python que generó este archivo está en:
```
scripts/generate_ingresos_2026_v2.py
```

Puedes volver a ejecutarlo si necesitas regenerar el SQL:
```bash
python3 scripts/generate_ingresos_2026_v2.py
```

## 🔗 Archivos Relacionados

- **Categorías de ingresos:** `insert_ingresos_categories.sql`
- **Eliminar categorías:** `delete_ingresos_categories.sql`
- **Script Python:** `scripts/generate_ingresos_2026_v2.py`
- **Versión anterior:** `import_ingresos_2026.sql`

---

**Fecha de generación:** 2026-04-05 22:33:47  
**Usuario:** ad25f1b8-2247-45b4-9b12-e6991fb71899  
**Versión:** 2.0 (con categorización inteligente)
