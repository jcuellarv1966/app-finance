# Importación de Ingresos 2026 - Resumen

## 📊 Resumen de la Importación

**Archivo generado:** `import_ingresos_2026.sql`  
**Origen de datos:** `RegistroIngresosEgresos_2026.xls`  
- Hoja: `Ingresos` (rango A4:B978)  
- Categorías: Hoja `Consolidado` (filas A5:A9)

## 📈 Estadísticas

- **Total de transacciones:** 373 registros de ingresos
- **Monto total:** S/ 82,461.89
- **Filas omitidas:** 602 (importe vacío o cero)
- **Rango de fechas:** Agosto 2023 - Marzo 2026

## 📂 Distribución por Categoría

| Categoría | Registros |
|-----------|-----------|
| TEC DATA - Ingresos x Matriculas y Pensiones | 82 |
| Prestamos de Terceros | 77 |
| Ingresos por Remuneraciones / Intereses Devengados | 75 |
| Aportes de Terceros | 72 |
| Alquileres de Locales | 67 |

## 🗓️ Distribución por Mes (Principales)

| Mes | Registros |
|-----|-----------|
| 2025-03 | 31 |
| 2025-01 | 30 |
| 2025-05 | 29 |
| 2025-02 | 27 |
| 2025-04 | 26 |

## ⚙️ Características del Script

✅ **ID UUID:** Usa `uuid_generate_v4()` para cada registro  
✅ **Filtrado:** Excluye filas con Importe vacío o cero  
✅ **Categorías:** Usa las 5 categorías de la hoja Consolidado (A5:A9):
   - Ingresos por Remuneraciones / Intereses Devengados
   - Alquileres de Locales
   - TEC DATA - Ingresos x Matriculas y Pensiones
   - Prestamos de Terceros
   - Aportes de Terceros

✅ **Tipo:** Todas las transacciones son tipo `'income'`  
✅ **Frecuencia:** Todas configuradas como `'one-time'`  

## 🚀 Cómo Usar en Supabase

### Paso 1: Abrir el archivo SQL
```bash
open import_ingresos_2026.sql
```

### Paso 2: Verificar User ID
El script usa este User ID: `ad25f1b8-2247-45b4-9b12-e6991fb71899`

Si necesitas cambiarlo, busca y reemplaza en el archivo SQL.

### Paso 3: Ejecutar en Supabase
1. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
2. Abre el SQL Editor
3. Copia todo el contenido de `import_ingresos_2026.sql`
4. Pega y ejecuta el script

### Paso 4: Verificar la importación
```sql
SELECT 
  COUNT(*) as total_registros,
  SUM(amount) as monto_total,
  category
FROM public.transactions 
WHERE type = 'income'
GROUP BY category
ORDER BY monto_total DESC;
```

## 📝 Notas Importantes

- ⚠️ **Revisa antes de ejecutar:** Verifica que el User ID sea correcto
- 🔄 **Transaccional:** El script usa `BEGIN;` y `COMMIT;` para asegurar integridad
- 📌 **Trazabilidad:** Cada registro incluye la fila original del Excel en el campo `notes`
- 🎯 **Categorización:** Las categorías se asignan basándose en las 5 categorías principales del Consolidado

## 🛠️ Script de Generación

El script Python que generó este archivo está en:
```
scripts/generate_ingresos_2026_from_excel.py
```

Puedes volver a ejecutarlo si necesitas regenerar el SQL:
```bash
python3 scripts/generate_ingresos_2026_from_excel.py
```

---

**Fecha de generación:** 2026-04-05 21:45:40  
**Usuario:** ad25f1b8-2247-45b4-9b12-e6991fb71899
