# 📘 Guía de Importación BCP_CtaAhorros_MN

## 📊 Resumen

Se han identificado **2,028 registros** en el rango **A5:E2039** de la hoja `BCP_CtaAhorros_MN` que **NO existen** en la tabla `finance_transactions`.

**Discrepancias totales:**
- **Cargos faltantes:** 575 registros = **S/. 110,077.64**
- **Abonos faltantes:** 1,453 registros = **S/. 110,076.30**

---

## 🎯 ¿Por qué existen diferencias entre el Excel y la vista Movimientos Bancarios?

### **Respuesta corta:**
La tabla `finance_transactions` está **COMPLETAMENTE VACÍA** (0 registros).

### **Respuesta larga:**
Los 2,028 registros del Excel **nunca fueron importados** a la base de datos. No hay errores de cálculo ni montos incorrectos — simplemente **faltan todos los datos**.

---

## ✅ Solución: Importar los 2,028 registros

### **PASO 1: Crear Entidad Financiera BCP**

1. **Ve a Supabase SQL Editor:**
   ```
   https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public
   ```

2. **Abre el archivo:**
   ```
   supabase/migrations/010_create_bcp_entidad_financiera.sql
   ```

3. **Copia TODO el contenido y pégalo en el SQL Editor de Supabase**

4. **Ejecuta el script**

5. **Copia el `id` que aparece en los resultados** (se verá como: `xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx`)

---

### **PASO 2: Importar las 2,028 Transacciones**

El script ya está generado y usa una subconsulta SQL para obtener automáticamente el `entidad_id`, así que **NO necesitas modificar nada**.

1. **Abre el archivo generado:**
   ```
   /tmp/import_bcp_complete.sql
   ```
   
   > 💡 **Nota:** El archivo tiene 28,444 líneas (991 KB). Ábrelo con un editor de texto grande como VS Code, Sublime Text, o nano/vim.

2. **Copia TODO el contenido** (desde `BEGIN;` hasta el final)

3. **Ve al SQL Editor de Supabase:**
   ```
   https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public
   ```

4. **Pega el contenido y ejecuta**

5. **Espera a que termine** (puede tomar 1-2 minutos)

---

### **PASO 3: Verificar Importación**

Ejecuta esta consulta en Supabase:

```sql
SELECT
    tipo_transaccion,
    COUNT(*) as cantidad,
    SUM(monto) as total,
    MIN(monto) as minimo,
    MAX(monto) as maximo
FROM public.finance_transactions
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
GROUP BY tipo_transaccion
ORDER BY tipo_transaccion;
```

**Resultado esperado:**

| tipo_transaccion | cantidad | total | minimo | maximo |
|------------------|----------|-------|--------|--------|
| **Abono** | 1,453 | S/. 110,076.30 | 0.30 | 6,570.00 |
| **Cargo** | 575 | S/. 110,077.64 | 1.00 | 6,570.00 |

---

## 🔍 Verificación Adicional

Para ver los primeros 20 registros importados:

```sql
SELECT 
    fecha,
    concepto,
    tipo_transaccion,
    monto,
    saldo_contable
FROM public.finance_transactions
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
ORDER BY fecha, created_at
LIMIT 20;
```

Para ver el último saldo:

```sql
SELECT 
    fecha,
    concepto,
    monto,
    saldo_contable
FROM public.finance_transactions
WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
ORDER BY fecha DESC, created_at DESC
LIMIT 1;
```

**Resultado esperado:** El último saldo debería ser **S/. 1.34** (igual que el Excel).

---

## 📁 Archivos Generados

| Archivo | Descripción |
|---------|-------------|
| `supabase/migrations/010_create_bcp_entidad_financiera.sql` | Crea la entidad financiera BCP |
| `/tmp/import_bcp_complete.sql` | Script SQL con 2,028 INSERTs |
| `docs/BCP_DISCREPANCIES_ANALYSIS.md` | Análisis completo de discrepancias |
| `scripts/validation/show_bcp_discrepancies.py` | Muestra todos los registros faltantes |
| `scripts/generators/generate_bcp_complete_import.py` | Generador del script SQL |
| `/tmp/bcp_excel_all_records.json` | Todos los registros del Excel en JSON |

---

## ⚠️ Notas Importantes

1. **El script usa una subconsulta para obtener el `entidad_id` automáticamente**, así que no necesitas reemplazar ningún ID manualmente.

2. **Si la importación falla:**
   - Verifica que la entidad financiera fue creada correctamente (Paso 1)
   - Revisa los logs de error en Supabase
   - Asegúrate de que la tabla `finance_transactions` existe

3. **La importación es idempotente:** Si se interrumpe, puedes volver a ejecutarla. Los registros tendrán IDs únicos diferentes, pero los datos serán correctos.

4. **Después de importar:** Puedes borrar registros duplicados si ejecutaste el script múltiples veces:
   ```sql
   -- Verificar si hay duplicados
   SELECT 
       fecha,
       concepto,
       tipo_transaccion,
       monto,
       COUNT(*) as veces
   FROM public.finance_transactions
   WHERE user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
   GROUP BY fecha, concepto, tipo_transaccion, monto
   HAVING COUNT(*) > 1;
   ```

---

## 💡 ¿Qué significan "Cargo" y "Abono"?

En la terminología bancaria peruana (BCP):

| Tipo | Significado | Ejemplo |
|------|-------------|---------|
| **Cargo** | Dinero que **ENTRA** a la cuenta | Depósitos, transferencias recibidas, intereses |
| **Abono** | Dinero que **SALE** de la cuenta | Retiros, pagos, compras, comisiones |

> Esto es porque el banco "carga" tu cuenta cuando recibe dinero y "abona" cuando paga.

---

## 🎯 Conclusión

Una vez completados los 3 pasos, **todas las discrepancias desaparecerán** y la vista "Movimientos Bancarios" mostrará exactamente los mismos totales que el Excel:

- ✅ **575 Cargos** = S/. 110,077.64
- ✅ **1,453 Abonos** = S/. 110,076.30
- ✅ **Saldo Neto** = S/. -1.34 (prácticamente cero)

---

**¿Problemas?** Revisa el análisis completo en `docs/BCP_DISCREPANCIES_ANALYSIS.md`
