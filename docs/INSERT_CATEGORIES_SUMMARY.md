# Insertar Categorías de Ingresos - Resumen

## 📋 Script Generado

**Archivo:** `insert_ingresos_categories.sql`

## 🎯 Objetivo

Insertar **5 categorías de ingresos** en la tabla `categories` desde la hoja `Consolidado` (rango A5:A9) del archivo `RegistroIngresosEgresos_2026.xls`.

## 📊 Categorías a Insertar

| Celda | Categoría | Tipo |
|-------|-----------|------|
| A5 | Ingresos por Remuneraciones / Intereses Devengados | income |
| A6 | Alquileres de Locales | income |
| A7 | TEC DATA - Ingresos x Matriculas y Pensiones | income |
| A8 | Prestamos de Terceros | income |
| A9 | Aportes de Terceros | income |

## 🚀 Cómo Ejecutar

### Paso 1: Abrir Supabase
Ve a: https://app-finance-supabase.educadigital.cloud/project/default/editor/18096?schema=public

### Paso 2: Verificar User ID
El script usa: `ad25f1b8-2247-45b4-9b12-e6991fb71899`

Si necesitas cambiarlo, busca y reemplaza en el archivo `insert_ingresos_categories.sql`.

### Paso 3: Ejecutar el Script
1. Abre el SQL Editor en Supabase
2. Copia todo el contenido de `insert_ingresos_categories.sql`
3. Pega y ejecuta

### Paso 4: Verificar
Descomenta y ejecuta las consultas de verificación al final del script:

```sql
-- Ver todas las categorías de tipo income
SELECT 
  name,
  type,
  created_at
FROM public.categories 
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899' 
  AND type = 'income'
ORDER BY name;
```

## ⚙️ Características del Script

✅ **Idempotente:** Usa `WHERE NOT EXISTS` para evitar duplicados  
✅ **UUID automático:** Usa `uuid_generate_v4()` para cada ID  
✅ **Transaccional:** Usa `BEGIN;` y `COMMIT;` para seguridad  
✅ **Filtrado por usuario:** Solo afecta a tu `user_id`  
✅ **Tipo correcto:** Todas las categorías son `type = 'income'`  

## ⚠️ Importante

- ✅ **Seguro de ejecutar múltiples veces:** Gracias a `WHERE NOT EXISTS`, no creará duplicados
- ✅ **Solo inserta si no existe:** Verifica antes de insertar cada categoría
- ⚠️ **Verifica el user_id:** Asegúrate de que sea tu ID correcto

## 📝 Flujo de Trabajo Sugerido

1. **Primero:** Ejecuta `insert_ingresos_categories.sql` para crear las categorías
2. **Después:** Ejecuta `import_ingresos_2026.sql` para importar las transacciones

## 🔗 Archivos Relacionados

- **Importar transacciones:** `import_ingresos_2026.sql` (373 registros)
- **Script Python:** `scripts/generate_ingresos_2026_from_excel.py`
- **Eliminar categorías:** `delete_ingresos_categories.sql`
- **Resumen de importación:** `INGRESOS_IMPORT_SUMMARY.md`

---

**Fecha de generación:** 2026-04-05  
**Fuente:** RegistroIngresosEgresos_2026.xls - Consolidado A5:A9  
**User ID:** ad25f1b8-2247-45b4-9b12-e6991fb71899
