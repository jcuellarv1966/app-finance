# 🚀 Ejecutar Importación de Egresos Faltantes

## ✅ Verificación Completada

El script de verificación identificó **2,379 egresos faltantes** que necesitan ser importados a Supabase.

---

## 📊 Resumen de la Verificación

| Concepto | Cantidad |
|----------|----------|
| **Egresos en Excel** | 2,473 |
| **Egresos en Supabase** | 94 |
| **Egresos FALTANTES** | **2,379** |
| **Monto Total Faltante** | **S/ 173,822.40** |

---

## 📁 Archivos Generados (Divididos en 6 Partes)

El archivo SQL se dividió en **6 partes** para facilitar la ejecución en Supabase:

| Parte | INSERTs | Período Aproximado |
|-------|---------|-------------------|
| **Parte 1** | 400 | 2023-10 a 2024-02 |
| **Parte 2** | 400 | 2024-03 a 2024-07 |
| **Parte 3** | 400 | 2024-08 a 2024-12 |
| **Parte 4** | 400 | 2025-01 a 2025-05 |
| **Parte 5** | 400 | 2025-06 a 2025-11 |
| **Parte 6** | 379 | 2025-12 a 2026-03 |

**Total**: 2,379 INSERTs

---

## 🎯 Pasos para Ejecutar

### **Paso 1**: Reemplazar User ID en TODOS los archivos

Los archivos generados son:
- `016_import_egresos_faltantes_part1_of_6.sql`
- `016_import_egresos_faltantes_part2_of_6.sql`
- `016_import_egresos_faltantes_part3_of_6.sql`
- `016_import_egresos_faltantes_part4_of_6.sql`
- `016_import_egresos_faltantes_part5_of_6.sql`
- `016_import_egresos_faltantes_part6_of_6.sql`

**En cada archivo**, reemplaza:
```sql
'ad25f1b8-2247-45b4-9b12-e6991fb71899'
```

Por tu **User ID real** de Supabase.

**Atajo**: Usa buscar y reemplazar (Ctrl/Cmd + H) en tu editor de código.

---

### **Paso 2**: Ejecutar Parte 1

1. Ve a: **https://app-finance-supabase.educadigital.cloud/project/default/sql/18113**

2. Abre el archivo: `016_import_egresos_faltantes_part1_of_6.sql`

3. Copia **todo** el contenido

4. Pega en el SQL Editor de Supabase

5. Ejecuta (`Ctrl/Cmd + Enter` o botón **Run**)

6. **Espera** a que termine exitosamente (puede tomar 10-30 segundos)

7. Verifica el mensaje de éxito

---

### **Paso 3**: Ejecutar Partes 2-6

Repite el proceso para cada parte **en orden**:

- [ ] **Parte 2**: `016_import_egresos_faltantes_part2_of_6.sql`
- [ ] **Parte 3**: `016_import_egresos_faltantes_part3_of_6.sql`
- [ ] **Parte 4**: `016_import_egresos_faltantes_part4_of_6.sql`
- [ ] **Parte 5**: `016_import_egresos_faltantes_part5_of_6.sql`
- [ ] **Parte 6**: `016_import_egresos_faltantes_part6_of_6.sql`

---

## ✅ Verificar Importación

Después de ejecutar las 6 partes, verifica:

```sql
-- 1. Verificar cantidad de faltantes importados
SELECT 
  COUNT(*) as total_faltantes,
  SUM(amount) as monto_total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Faltantes%';

-- Resultado esperado: 2,379 registros, S/ 173,822.40

-- 2. Verificar total general de egresos
SELECT 
  COUNT(*) as total_egresos,
  SUM(amount) as monto_total
FROM public.transactions
WHERE type = 'expense';

-- Resultado esperado: 2,473 registros (94 existentes + 2,379 nuevos)

-- 3. Verificar por mes
SELECT 
  TO_CHAR(date, 'YYYY-MM') as mes,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Faltantes%'
GROUP BY TO_CHAR(date, 'YYYY-MM')
ORDER BY mes;
```

---

## ⚠️ Importante

1. **Orden**: Ejecuta las partes **en orden** (1, 2, 3, 4, 5, 6)
2. **Espera**: Espera a que cada parte termine antes de ejecutar la siguiente
3. **User ID**: Reemplaza el User ID en **TODOS** los archivos
4. **Errores**: Si una parte falla, no continúes hasta resolver

---

## 🔧 Solución de Problemas

### Error: "Query is too large"
- Estás ejecutando el archivo completo en lugar de las partes
- Usa los archivos `part*_of_6.sql`

### Error: "Invalid user ID"
- Verifica que reemplazaste el User ID en el archivo
- Asegúrate de que el UUID sea correcto

### Error: "duplicate key"
- Ya existen registros con esos IDs
- Esto no debería pasar si la verificación fue correcta

### Error en una parte específica
- Revisa el mensaje de error en la consola
- Verifica que el User ID esté correcto
- Intenta ejecutar solo esa parte nuevamente

---

## 📊 Progreso de Ejecución

Marca cada parte completada:

- [ ] Parte 1 de 6 (400 registros) - 2023-10 a 2024-02
- [ ] Parte 2 de 6 (400 registros) - 2024-03 a 2024-07
- [ ] Parte 3 de 6 (400 registros) - 2024-08 a 2024-12
- [ ] Parte 4 de 6 (400 registros) - 2025-01 a 2025-05
- [ ] Parte 5 de 6 (400 registros) - 2025-06 a 2025-11
- [ ] Parte 6 de 6 (379 registros) - 2025-12 a 2026-03

---

## 📞 URLs Importantes

| Recurso | URL |
|---------|-----|
| **SQL Editor** | https://app-finance-supabase.educadigital.cloud/project/default/sql/18113 |
| **Table Editor** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113?schema=public |

---

## 💡 Consejos

1. **Paciencia**: Cada parte puede tomar 10-30 segundos en ejecutarse
2. **Verificación**: Verifica después de cada 2 partes
3. **Tiempo total**: La importación completa puede tomar 5-10 minutos
4. **Backup**: Si puedes, exporta los datos actuales antes de importar

---

**Total de partes**: 6  
**Total de registros**: 2,379  
**Monto total**: S/ 173,822.40  
**Período**: 2023-10-18 hasta 2026-03-31
