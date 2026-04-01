# Ejecutar Importación de Egresos (Archivo Dividido)

## Problema Solucionado

El archivo SQL original era demasiado grande (5,387 líneas) para ejecutarse en el SQL Editor de Supabase.

**Solución**: El archivo se dividió en **6 partes más pequeñas** que puedes ejecutar una por una.

---

## 📁 Archivos Generados

| Archivo | INSERTs | Tamaño Aproximado |
|---------|---------|-------------------|
| `015_import_egresos_desde_fila5_part1_of_6.sql` | 500 | ~1,000 líneas |
| `015_import_egresos_desde_fila5_part2_of_6.sql` | 500 | ~1,000 líneas |
| `015_import_egresos_desde_fila5_part3_of_6.sql` | 500 | ~1,000 líneas |
| `015_import_egresos_desde_fila5_part4_of_6.sql` | 500 | ~1,000 líneas |
| `015_import_egresos_desde_fila5_part5_of_6.sql` | 500 | ~1,000 líneas |
| `015_import_egresos_desde_fila5_part6_of_6.sql` | 137 | ~300 líneas |

**Total**: 2,637 INSERTs

---

## 🚀 Pasos para Ejecutar

### **Paso 1**: Reemplazar User ID en TODOS los archivos

Abre cada archivo y reemplaza:
```sql
'ad25f1b8-2247-45b4-9b12-e6991fb71899'
```

Por tu User ID real de Supabase.

**Atajo**: Usa buscar y reemplazar en tu editor de código para todos los archivos.

---

### **Paso 2**: Ejecutar Parte 1

1. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113

2. Abre el archivo: `015_import_egresos_desde_fila5_part1_of_6.sql`

3. Copia todo el contenido

4. Pega en el SQL Editor de Supabase

5. Ejecuta (`Ctrl/Cmd + Enter` o botón **Run**)

6. Espera a que termine exitosamente

---

### **Paso 3**: Ejecutar Parte 2

Repite el proceso con `part2_of_6.sql`

---

### **Paso 4-6**: Continuar con las Partes Restantes

Ejecuta en orden:
- `part3_of_6.sql`
- `part4_of_6.sql`
- `part5_of_6.sql`
- `part6_of_6.sql`

---

## ✅ Verificar Importación

Después de ejecutar las 6 partes, verifica:

```sql
-- Verificar cantidad total
SELECT 
  COUNT(*) as total_egresos,
  SUM(amount) as monto_total,
  MIN(date) as primer_registro,
  MAX(date) as ultimo_registro
FROM public.transactions
WHERE type = 'expense'
  AND notes LIKE '%Egresos desde fila 5%';
```

**Resultado esperado**:
- `total_egresos`: 2,637
- `monto_total`: ~188,966.86

---

## 📊 Progreso de Ejecución

Marca cada parte completada:

- [ ] Parte 1 de 6 (500 registros)
- [ ] Parte 2 de 6 (500 registros)
- [ ] Parte 3 de 6 (500 registros)
- [ ] Parte 4 de 6 (500 registros)
- [ ] Parte 5 de 6 (500 registros)
- [ ] Parte 6 de 6 (137 registros)

---

## ⚠️ Importante

1. **Orden**: Ejecuta las partes en orden (1, 2, 3, 4, 5, 6)
2. **Espera**: Espera a que cada parte termine antes de ejecutar la siguiente
3. **User ID**: Asegúrate de reemplazar el User ID en TODOS los archivos
4. **Errores**: Si una parte falla, no continúes hasta resolver el problema

---

## 🔧 Solución de Problemas

### Error: "Query is too large"
- Estás ejecutando el archivo completo en lugar de las partes
- Usa los archivos `part*_of_6.sql`, NO el archivo original

### Error: "Invalid user ID"
- Verifica que reemplazaste el User ID en el archivo que estás ejecutando
- Asegúrate de que el UUID sea correcto

### Error: "duplicate key"
- Ya existen registros con esos IDs
- Ejecuta primero: `013_delete_all_egresos.sql`

### Error en una parte específica
- Revisa el mensaje de error en la consola
- Verifica que el User ID esté correcto en esa parte
- Intenta ejecutar solo esa parte nuevamente

---

## 📞 URLs Importantes

| Recurso | URL |
|---------|-----|
| **SQL Editor** | https://app-finance-supabase.educadigital.cloud/project/default/sql/18113 |
| **Table Editor** | https://app-finance-supabase.educadigital.cloud/project/default/editor/18113?schema=public |

---

## 💡 Consejos

1. **Copia de seguridad**: Exporta los datos actuales antes de importar
2. **Paciencia**: Cada parte puede tomar varios segundos en ejecutarse
3. **Verificación**: Verifica después de cada 2 partes que los registros se estén insertando correctamente
4. **Tiempo**: La importación completa puede tomar 5-10 minutos

---

**Total de partes**: 6  
**Total de registros**: 2,637  
**Monto total**: S/ 188,966.86  
**Período**: 2023-08-30 hasta 2026-03-31
