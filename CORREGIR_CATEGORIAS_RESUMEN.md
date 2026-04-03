# Corregir Categorías - Resumen de Cambios

**Fecha:** 2026-04-03  
**Problema:** Las categorías mostradas en la app no correspondían con las 47 categorías de gastos del archivo Categories.csv

## Problema Identificado

La aplicación tenía **solo 8 categorías de gasto por defecto** en el código, mientras que el archivo `Categories.csv` contiene **47 categorías únicas** (46 únicas después de eliminar duplicados).

### Categorías faltantes:
- DEFAULT_CATEGORIES en App.jsx solo tenía 8 expense categories
- Migration 003 solo tenía 35 expense categories  
- Faltaban 11+ categorías importantes como:
  - Compra de 01 Balon de Gas
  - Pago de Remuneraciones
  - Alquileres de Locales (income)
  - TEC DATA - Ingresos x Matriculas y Pensiones (income)
  - Prestamos de Terceros (income/expense)
  - Aportes de Terceros (income)

## Cambios Realizados

### 1. ✅ App.jsx - DEFAULT_CATEGORIES actualizado
**Archivo:** `src/App.jsx`

**Antes:** 8 expense categories, 5 income categories  
**Ahora:** 46 expense categories, 10 income categories

Todas las categorías del archivo Categories.csv ahora están incluidas como fallback por defecto.

### 2. ✅ Migration 004 - Script de categorías completo
**Archivo:** `supabase/migrations/004_populate_all_categories_from_csv.sql`

Nuevo script de migración que incluye:
- 46 expense categories (todos de Categories.csv)
- 10 income categories (6 estándar + 4 especiales del Consolidado Excel)
- Idempotente (seguro ejecutar múltiples veces)

### 3. ✅ Schema actualizado - Trigger para nuevos usuarios
**Archivo:** `supabase/migrations/001_initial_schema.sql`

Actualizada la función `insert_default_categories()` para que nuevos usuarios reciban automáticamente todas las 56 categorías (46 expense + 10 income).

### 4. ✅ Script para corregir transacciones existentes
**Archivo:** `supabase/migrations/005_fix_transaction_categories.sql`

Script que:
- Encuentra transacciones con categorías que no existen en la tabla categories
- Corrige variaciones comunes (Transporte/transport, Comida/food, etc.)
- Reporta categorías restantes que necesitan revisión manual

## Instrucciones de Implementación

### Paso 1: Ejecutar migración de categorías

1. Abre el archivo `supabase/migrations/004_populate_all_categories_from_csv.sql`
2. Reemplaza TODAS las ocurrencias de `'YOUR_USER_ID_HERE'` con tu UUID de usuario
3. Ejecuta el script en el SQL Editor de Supabase

**Para obtener tu User ID:**
- Ve a: https://app.supabase.com/project/default/editor
- Tabla `profiles` → copia tu ID

### Paso 2: Corregir categorías de transacciones existentes

1. Abre el archivo `supabase/migrations/005_fix_transaction_categories.sql`
2. Reemplaza `'YOUR_USER_ID_HERE'` con tu UUID
3. Ejecuta el script paso a paso:
   - Primero ejecuta STEP 1 para ver los mismatches
   - Luego ejecuta STEP 2 para aplicar las correcciones automáticas
   - Finalmente ejecuta STEP 4 para ver si quedan mismatches pendientes

### Paso 3: Verificar resultados

Ejecuta esta consulta para verificar:

```sql
SELECT type, COUNT(*) as count
FROM public.categories
WHERE user_id = 'YOUR_USER_ID_HERE'
GROUP BY type;
```

**Resultado esperado:**
- income: 10
- expense: 46
- Total: 56

### Paso 4: Reiniciar la aplicación (si es necesario)

Si la app está en producción, puede ser necesario reiniciar el contenedor:

```bash
docker-compose restart
```

O limpiar el caché del navegador para asegurar que se carguen las nuevas categorías.

## Verificación Final

1. ✅ Abre la app y navega a la página de Categorías
2. ✅ Deberías ver 46 categorías de gasto y 10 de ingreso
3. ✅ Al crear una nueva transacción, el dropdown debe mostrar todas las categorías
4. ✅ El Consolidado debe mostrar correctamente los datos agrupados

## Notas Importantes

- **Categories.csv** contiene 47 entradas, pero "Salud" aparece 2 veces → 46 únicas
- **ConsolidadoPage.jsx** tiene mapeos hardcoded que ya coinciden con las categorías actualizadas
- El trigger actualizado solo afecta a **nuevos usuarios**. Los existentes deben ejecutar la migración 004 manualmente.

## Archivos Modificados

1. `src/App.jsx` - DEFAULT_CATEGORIES expandido
2. `supabase/migrations/001_initial_schema.sql` - Trigger actualizado
3. `supabase/migrations/004_populate_all_categories_from_csv.sql` - NUEVO
4. `supabase/migrations/005_fix_transaction_categories.sql` - NUEVO

## Soporte

Si encuentras problemas:
1. Revisa que tu User ID sea correcto en los scripts
2. Verifica que los scripts se ejecutaron sin errores en Supabase
3. Limpia el caché del navegador
4. Revisa la consola del navegador por errores
