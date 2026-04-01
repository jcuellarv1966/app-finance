# 🚀 Ejecutar Importación de TODOS los Egresos (Con Negativos)

## ✅ Archivo Dividido Exitosamente

El script SQL con **2,999 egresos** (incluyendo 362 negativos) se dividió en **8 partes** para facilitar la ejecución.

---

## 📁 Archivos Generados

| Parte | INSERTs | Contenido Aproximado |
|-------|---------|---------------------|
| **Parte 1** | 400 | 2023-08 a 2024-02 (Positivos) |
| **Parte 2** | 400 | 2024-03 a 2024-07 (Positivos) |
| **Parte 3** | 400 | 2024-08 a 2024-12 (Positivos) |
| **Parte 4** | 400 | 2025-01 a 2025-05 (Positivos) |
| **Parte 5** | 400 | 2025-06 a 2025-11 (Positivos) |
| **Parte 6** | 400 | 2025-12 a 2026-03 (Positivos + Negativos) |
| **Parte 7** | 400 | Negativos (Devoluciones, Ajustes) |
| **Parte 8** | 199 | Negativos restantes |

**Total**: 2,999 INSERTs (2,637 positivos + 362 negativos)

---

## 🎯 Pasos para Ejecutar

### **Paso 1**: Reemplazar User ID en TODOS los archivos

Los archivos generados son:
- `017_import_egresos_todos_con_negativos_part1_of_8.sql`
- `017_import_egresos_todos_con_negativos_part2_of_8.sql`
- `017_import_egresos_todos_con_negativos_part3_of_8.sql`
- `017_import_egresos_todos_con_negativos_part4_of_8.sql`
- `017_import_egresos_todos_con_negativos_part5_of_8.sql`
- `017_import_egresos_todos_con_negativos_part6_of_8.sql`
- `017_import_egresos_todos_con_negativos_part7_of_8.sql`
- `017_import_egresos_todos_con_negativos_part8_of_8.sql`

**En cada archivo**, reemplaza:
```sql
'ad25f1b8-2247-45b4-9b12-e6991fb71899'
```

Por tu **User ID real** de Supabase.

**Atajo**: Usa buscar y reemplazar (Ctrl/Cmd + H) en tu editor de código.

---

### **Paso 2**: Ejecutar Parte 1

1. Ve a: **https://app-finance-supabase.educadigital.cloud/project/default/sql/18113**

2. Abre el archivo: `017_import_egresos_todos_con_negativos_part1_of_8.sql`

3. Copia **todo** el contenido

4. Pega en el SQL Editor de Supabase

5. Ejecuta (`Ctrl/Cmd + Enter` o botón **Run**)

6. **Espera** a que termine exitosamente (puede tomar 15-45 segundos)

7. Verifica el mensaje de éxito

---

### **Paso 3**: Ejecutar Partes 2-8

Repite el proceso para cada parte **en orden**:

- [ ] **Parte 2**: `017_import_egresos_todos_con_negativos_part2_of_8.sql`
- [ ] **Parte 3**: `017_import_egresos_todos_con_negativos_part3_of_8.sql`
- [ ] **Parte 4**: `017_import_egresos_todos_con_negativos_part4_of_8.sql`
- [ ] **Parte 5**: `017_import_egresos_todos_con_negativos_part5_of_8.sql`
- [ ] **Parte 6**: `017_import_egresos_todos_con_negativos_part6_of_8.sql`
- [ ] **Parte 7**: `017_import_egresos_todos_con_negativos_part7_of_8.sql` (Negativos)
- [ ] **Parte 8**: `017_import_egresos_todos_con_negativos_part8_of_8.sql` (Negativos)

---

## ✅ Verificar Importación

Después de ejecutar las 8 partes, verifica:

```sql
-- 1. Verificar cantidad total
SELECT 
  COUNT(*) as total_egresos,
  SUM(amount) as monto_total,
  MIN(date) as primer_registro,
  MAX(date) as ultimo_registro
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%';

-- Resultado esperado: 2,999 registros, S/ 82,466.49

-- 2. Verificar positivos vs negativos
SELECT 
  CASE WHEN amount >= 0 THEN 'Positivos' ELSE 'Negativos' END as tipo,
  COUNT(*) as cantidad,
  SUM(ABS(amount)) as monto_total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%'
GROUP BY CASE WHEN amount >= 0 THEN 'Positivos' ELSE 'Negativos' END;

-- Resultado esperado:
-- Positivos: 2,637 registros, S/ 188,966.86
-- Negativos: 362 registros, S/ 106,500.37

-- 3. Verificar por categoría
SELECT 
  category,
  COUNT(*) as cantidad,
  SUM(amount) as total
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%'
GROUP BY category
ORDER BY total DESC
LIMIT 10;
```

---

## ⚠️ Importante

1. **Orden**: Ejecuta las partes **en orden** (1, 2, 3, 4, 5, 6, 7, 8)
2. **Espera**: Espera a que cada parte termine antes de ejecutar la siguiente
3. **User ID**: Reemplaza el User ID en **TODOS** los archivos
4. **Errores**: Si una parte falla, no continúes hasta resolver

---

## 🔧 Solución de Problemas

### Error: "Query is too large"
- Estás ejecutando el archivo completo en lugar de las partes
- Usa los archivos `part*_of_8.sql`

### Error: "Invalid user ID"
- Verifica que reemplazaste el User ID en el archivo
- Asegúrate de que el UUID sea correcto

### Error: "duplicate key"
- Ya existen registros con esos IDs
- Ejecuta primero: `013_delete_all_egresos.sql`

### Error en una parte específica
- Revisa el mensaje de error en la consola
- Verifica que el User ID esté correcto
- Intenta ejecutar solo esa parte nuevamente

---

## 📊 Progreso de Ejecución

Marca cada parte completada:

- [ ] Parte 1 de 8 (400 registros) - 2023-08 a 2024-02
- [ ] Parte 2 de 8 (400 registros) - 2024-03 a 2024-07
- [ ] Parte 3 de 8 (400 registros) - 2024-08 a 2024-12
- [ ] Parte 4 de 8 (400 registros) - 2025-01 a 2025-05
- [ ] Parte 5 de 8 (400 registros) - 2025-06 a 2025-11
- [ ] Parte 6 de 8 (400 registros) - 2025-12 a 2026-03
- [ ] Parte 7 de 8 (400 registros) - Negativos (Devoluciones)
- [ ] Parte 8 de 8 (199 registros) - Negativos restantes

---

## 💡 Consejos

1. **Paciencia**: Cada parte puede tomar 15-45 segundos en ejecutarse
2. **Verificación**: Verifica después de cada 2 partes
3. **Tiempo total**: La importación completa puede tomar 8-15 minutos
4. **Backup**: Si puedes, exporta los datos actuales antes de importar
5. **Negativos**: Las partes 7 y 8 contienen los egresos negativos (devoluciones)

---

## 📞 URLs Importantes

| Recurso | URL |
|---------|-----|
| **SQL Editor** | https://app-finance-supabase.educadigital.cloud/project/default/sql/18113 |
| **Table Editor** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113?schema=public |

---

## 📊 Resumen Final Esperado

Después de importar todo:

| Concepto | Valor |
|----------|-------|
| **Total Egresos** | 2,999 |
| **Egresos Positivos** | 2,637 (S/ 188,966.86) |
| **Egresos Negativos** | 362 (S/ -106,500.37) |
| **Total Neto** | **S/ 82,466.49** |
| **Período** | 2023-08-30 hasta 2026-03-31 |

---

**Total de partes**: 8  
**Total de registros**: 2,999  
**Monto total neto**: S/ 82,466.49  
**Período**: 2023-08-30 hasta 2026-03-31
