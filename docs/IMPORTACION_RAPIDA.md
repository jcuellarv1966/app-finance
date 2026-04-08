# 🚀 Guía Rápida: Importación Manual BCP

## 📍 URL del SQL Editor
```
https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public
```

---

## ✅ PASO 1: Crear Entidad Financiera BCP

### Archivo: `supabase/migrations/010_create_bcp_entidad_financiera.sql`

**Instrucciones:**
1. Abre el archivo en tu computadora
2. Copia TODO el contenido (`Ctrl+A`, `Ctrl+C`)
3. Ve al SQL Editor de Supabase
4. Crea una nueva query (`+ New query`)
5. Pega el contenido (`Ctrl+V`)
6. Haz clic en **▶ Run** (o `Ctrl+Enter`)

**Resultado esperado:**
```
✅ Entidad financiera BCP ID: xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
```

---

## ✅ PASO 2: Importar 2,028 Transacciones

### Archivo: `/tmp/import_bcp_complete.sql`

**Instrucciones:**
1. Abre el archivo `/tmp/import_bcp_complete.sql`
   - Usa VS Code, Sublime Text, o cualquier editor
   - O ejecuta en terminal: `open -e /tmp/import_bcp_complete.sql`
2. Copia TODO el contenido (son 28,444 líneas)
3. En el SQL Editor de Supabase, crea una nueva query
4. Pega el contenido
5. Haz clic en **▶ Run**

> ⏱️ **Tiempo estimado:** 1-2 minutos

**Resultado esperado:**
```
Success. No rows returned
```

---

## ✅ PASO 3: Verificar Importación

### Ejecuta esta consulta:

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
| Abono | 1,453 | 110076.30 | 0.30 | 6570.00 |
| Cargo | 575 | 110077.64 | 1.00 | 6570.00 |

---

## ✅ PASO 4: Ver Último Saldo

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

**Resultado esperado:**
```
fecha       | concepto           | monto  | saldo_contable
2026-04-06  | [último concepto]  | X.XX   | 1.34
```

---

## ⚠️ Si el Archivo es Muy Grande

Si el SQL Editor de Supabase no puede manejar 28,444 líneas:

### Opción A: Dividir en partes

```bash
# Divide el archivo en partes de 5000 líneas
split -l 5000 /tmp/import_bcp_complete.sql /tmp/import_bcp_part_

# Esto creará:
# /tmp/import_bcp_part_aa (primeras 5000 líneas)
# /tmp/import_bcp_part_ab (siguientes 5000 líneas)
# etc.
```

Ejecuta cada parte por separado en el SQL Editor.

### Opción B: Ejecutar desde terminal (si tienes psql)

```bash
psql -h db.app-finance-supabase.educadigital.cloud -p 5432 -U postgres -d postgres -f /tmp/import_bcp_complete.sql
```

---

## 🎯 Resultado Final

Después de completar los 3 pasos:

✅ **Excel Cargos:** S/. 110,077.64 = **BD Cargos:** S/. 110,077.64  
✅ **Excel Abonos:** S/. 110,076.30 = **BD Abonos:** S/. 110,076.30  
✅ **Discrepancias:** **0** 🎉

---

## 📁 Archivos Necesarios

| Paso | Archivo | Contenido |
|------|---------|-----------|
| 1 | `supabase/migrations/010_create_bcp_entidad_financiera.sql` | Crear entidad BCP |
| 2 | `/tmp/import_bcp_complete.sql` | 2,028 INSERTs |
| 3 | Consulta SQL (arriba) | Verificar resultados |

---

**¿Problemas?** Revisa `docs/BCP_DISCREPANCIES_ANALYSIS.md` para más detalles.
