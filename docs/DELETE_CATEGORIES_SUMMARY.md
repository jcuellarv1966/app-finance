# Eliminar Categorías de Ingresos - Resumen

## 📋 Script Generado

**Archivo:** `delete_ingresos_categories.sql`

## 🎯 Objetivo

Eliminar las **5 categorías de ingresos** de la tabla `categories` en Supabase.

## 📊 Categorías a Eliminar

| # | Categoría | Tipo |
|---|-----------|------|
| 1 | Ingresos por Remuneraciones / Intereses Devengados | income |
| 2 | Alquileres de Locales | income |
| 3 | TEC DATA - Ingresos x Matriculas y Pensiones | income |
| 4 | Prestamos de Terceros | income |
| 5 | Aportes de Terceros | income |

## 🚀 Cómo Ejecutar

### Paso 1: Abrir Supabase
Ve a: https://app-finance-supabase.educadigital.cloud/project/default/editor/18096?schema=public

### Paso 2: Verificar User ID
El script usa: `ad25f1b8-2247-45b4-9b12-e6991fb71899`

Si necesitas cambiarlo, busca y reemplaza en el archivo `delete_ingresos_categories.sql`.

### Paso 3: Ejecutar el Script
1. Abre el SQL Editor en Supabase
2. Copia todo el contenido de `delete_ingresos_categories.sql`
3. Pega y ejecuta

### Paso 4: Verificar
Descomenta y ejecuta las consultas de verificación al final del script:

```sql
-- Ver categorías restantes de tipo income
SELECT 
  name,
  type,
  created_at
FROM public.categories 
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
  AND type = 'income'
ORDER BY name;
```

## ⚠️ Importante

- ✅ **Transaccional:** El script usa `BEGIN;` y `COMMIT;` para seguridad
- ✅ **Específico:** Solo elimina categorías con `type = 'income'`
- ✅ **Filtrado por usuario:** Solo afecta a tu `user_id`
- ⚠️ **Backup recomendado:** Haz un backup antes de ejecutar

## 📝 Notas

- Este script NO elimina transacciones, solo las categorías
- Las transacciones existentes que usen estas categorías quedarán con una referencia a una categoría inexistente
- Si necesitas restaurar las categorías, puedes volver a ejecutar el script de importación

## 🔗 Archivos Relacionados

- **Importar ingresos:** `import_ingresos_2026.sql`
- **Script Python:** `scripts/generate_ingresos_2026_from_excel.py`
- **Resumen de importación:** `INGRESOS_IMPORT_SUMMARY.md`

---

**Fecha de generación:** 2026-04-05  
**User ID:** ad25f1b8-2247-45b4-9b12-e6991fb71899
