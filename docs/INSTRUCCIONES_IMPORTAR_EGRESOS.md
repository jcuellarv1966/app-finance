# 📋 INSTRUCCIONES PARA IMPORTAR EGRESOS (4,300 REGISTROS)

## ⚠️ PROBLEMA: ARCHIVO DEMASIADO GRANDE

El archivo `IMPORTAR_EGRESOS_5121.sql` (1MB, 8,617 líneas) es demasiado grande para el SQL Editor de Supabase.

---

## ✅ SOLUCIÓN: IMPORTAR EN PARTES

El archivo ha sido dividido en **5 partes más pequeñas**:

| Parte | Archivo | Tamaño | Registros Aprox. |
|-------|---------|--------|------------------|
| 1 | `IMPORTAR_EGRESOS_PARTE_00` | 229 KB | ~1,000 |
| 2 | `IMPORTAR_EGRESOS_PARTE_01` | 238 KB | ~1,000 |
| 3 | `IMPORTAR_EGRESOS_PARTE_02` | 270 KB | ~1,000 |
| 4 | `IMPORTAR_EGRESOS_PARTE_03` | 263 KB | ~1,000 |
| 5 | `IMPORTAR_EGRESOS_PARTE_04` | 67 KB | ~300 |

---

## 📝 PASOS A SEGUIR

### **PARTE 1: Ejecutar cada archivo en orden**

1. **Abre** https://app-finance-supabase.educadigital.cloud/project/default/sql

2. **Ejecuta en orden:**

   **PRIMERO:** `IMPORTAR_EGRESOS_PARTE_00`
   - Abre el archivo
   - Copia TODO el contenido
   - Pega en el SQL Editor
   - Ejecuta (Cmd/Ctrl + Enter)
   - Espera a que termine (~30 segundos)

   **SEGUNDO:** `IMPORTAR_EGRESOS_PARTE_01`
   - Repite el proceso

   **TERCERO:** `IMPORTAR_EGRESOS_PARTE_02`
   - Repite el proceso

   **CUARTO:** `IMPORTAR_EGRESOS_PARTE_03`
   - Repite el proceso

   **QUINTO:** `IMPORTAR_EGRESOS_PARTE_04`
   - Repite el proceso

---

### **PARTE 2: Verificar la importación**

Después de ejecutar las 5 partes, verifica:

```sql
-- 1. Contar total de egresos (debe dar 4,300)
SELECT COUNT(*) as total_egresos
FROM transactions
WHERE type = 'expense';

-- 2. Ver totales por año (debe coincidir con Excel)
SELECT 
  EXTRACT(YEAR FROM date::date)::int as ano,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM transactions
WHERE type = 'expense'
GROUP BY EXTRACT(YEAR FROM date::date)::int
ORDER BY ano;

-- Resultado esperado:
-- 2023 | 492  | 23,294.12
-- 2024 | 991  | 34,074.07
-- 2025 | 2175 | 14,863.49
-- 2026 | 642  | 10,234.80
```

---

### **PARTE 3: Recargar la aplicación**

1. **Recarga** la página (F5 o Ctrl+R)
2. **Ve a la vista Resumen**
3. **Selecciona el año 2026** (o cualquier año)
4. **Verifica** que se muestran:
   - ✅ Todas las categorías de gastos
   - ✅ Totales mensuales por categoría
   - ✅ Acumulados por año
   - ✅ Fila TOTAL al final

---

## 🎯 RESULTADO ESPERADO

Después de importar, la vista **Resumen** mostrará:

- **15-20 categorías** de gastos
- **3-6 meses** con datos (dependiendo del año seleccionado)
- **Totales anuales:**
  - 2023: S/ 23,294.12
  - 2024: S/ 34,074.07
  - 2025: S/ 14,863.49
  - 2026: S/ 10,234.80

---

## ⚠️ POSIBLES ERRORES Y SOLUCIONES

### Error: "Duplicate key value violates unique constraint"

**Causa:** Ya importaste esa parte antes

**Solución:** Salta esa parte y continúa con la siguiente

---

### Error: "Query timeout"

**Causa:** La consulta tardó demasiado

**Solución:** 
1. Ejecuta partes más pequeñas (divide el archivo en 10 partes en lugar de 5)
2. O ejecuta durante horas de menor tráfico

---

### Error: "Invalid user_id"

**Causa:** El user_id en el archivo SQL no es el tuyo

**Solución:**
1. Abre cada archivo `IMPORTAR_EGRESOS_PARTE_XX`
2. Reemplaza `ad25f1b8-2247-45b4-9b12-e6991fb71899` con tu user_id real
3. Vuelve a ejecutar

Para encontrar tu user_id:
```sql
SELECT id, email FROM auth.users WHERE email = 'jcuellarv1966@gmail.com';
```

---

## 📞 SOPORTE

Si tienes problemas:

1. **Verifica** que cada parte se ejecutó completamente
2. **Revisa** los mensajes de error en la consola de Supabase
3. **Confirma** que el user_id es correcto
4. **Ejecuta** las consultas de verificación después de importar

---

**¡ÉXITO CON LA IMPORTACIÓN! 🚀**
