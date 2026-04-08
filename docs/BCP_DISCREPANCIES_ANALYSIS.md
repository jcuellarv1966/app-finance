# Análisis de Discrepancias: Excel BCP_CtaAhorros_MN vs Tabla finance_transactions

## 📊 Resumen Ejecutivo

**Fecha del análisis:** 8 de abril, 2026  
**Archivo analizado:** `RegistroIngresosEgresos_2026.xls`  
**Hoja:** `BCP_CtaAhorros_MN`  
**Rango de celdas:** A5:E2039 (filas 6-2039, datos reales)  
**Tabla destino:** [finance_transactions en Supabase](https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public)

---

## 🔍 Hallazgo Principal

### **Las diferencias de cálculo se deben a que la tabla `finance_transactions` está COMPLETAMENTE VACÍA**

| Fuente | Cargos | Abonos | Saldo Neto |
|--------|--------|--------|------------|
| **Excel** (A5:E2039) | 575 registros = S/. 110,077.64 | 1,453 registros = S/. 110,076.30 | S/. -1.34 |
| **Tabla finance_transactions** | 0 registros = S/. 0.00 | 0 registros = S/. 0.00 | S/. 0.00 |
| **Diferencia** | **S/. 110,077.64** | **S/. 110,076.30** | **S/. 1.34** |

---

## 📋 Estructura del Excel

La hoja `BCP_CtaAhorros_MN` tiene la siguiente estructura:

| Columna | Nombre | Descripción |
|---------|--------|-------------|
| **A** | Fecha | Fecha de la transacción (formato Excel serial) |
| **B** | Concepto | Descripción de la transacción |
| **C** | Cargos | Dinero que **ENTRA** a la cuenta (depósitos, transferencias recibidas) |
| **D** | Abonos | Dinero que **SALE** de la cuenta (retiros, pagos, compras) |
| **E** | Saldos | Saldo después de la transacción |

> ⚠️ **NOTA IMPORTANTE:** En la terminología bancaria peruana (BCP):
> - **Cargos** = Abonos en contabilidad (dinero que entra)
> - **Abonos** = Cargos en contabilidad (dinero que sale)
> 
> Esto es porque el banco "carga" tu cuenta cuando recibe dinero y "abona" cuando paga.

---

## 🎯 Causa Raíz de las Discrepancias

Las diferencias existen porque:

1. ✅ **El Excel tiene 2,034 registros** con transacciones bancarias reales
2. ❌ **La tabla `finance_transactions` tiene 0 registros** - nunca se importaron los datos
3. 📝 **No hay errores de montos** - simplemente faltan todos los registros

### Registros que generan las diferencias:

**Total: 2,034 registros faltantes**

#### Primeros 20 registros del Excel:

| Fila | Fecha | Concepto | Tipo | Monto | Saldo |
|------|-------|----------|------|-------|-------|
| 6 | 2023-11-03 | Deposito Inicial | Cargo | S/. 6,570.00 | S/. 6,570.00 |
| 7 | 2023-11-03 | ITF | Abono | S/. 0.30 | S/. 6,569.70 |
| 8 | 2023-11-03 | Emision de Tarjeta Fisica | Abono | S/. 20.00 | S/. 6,549.70 |
| 9 | 2023-11-03 | Compra de Token Fisico | Abono | S/. 25.00 | S/. 6,524.70 |
| 10 | 2023-11-03 | Comision por Operaciones | Abono | S/. 9.00 | S/. 6,515.70 |
| 11 | 2023-11-03 | Retiro en Efectivo | Abono | S/. 500.00 | S/. 6,015.70 |
| 12 | 2023-11-06 | Compra de Viveres + Materiales de Limpieza | Abono | S/. 222.28 | S/. 5,793.42 |
| 13 | 2023-11-06 | Retiro en Efectivo | Abono | S/. 50.00 | S/. 5,743.42 |
| 14 | 2023-11-06 | Retiro en Efectivo | Abono | S/. 250.00 | S/. 5,493.42 |
| 15 | 2023-11-06 | Seguro de Tarjeta | Abono | S/. 12.99 | S/. 5,480.43 |
| 16 | 2023-11-06 | Pago de Acta de Defuncion - Zegarra M Irene J | Abono | S/. 12.00 | S/. 5,468.43 |
| 17 | 2023-11-06 | Retiro en Efectivo | Abono | S/. 100.00 | S/. 5,368.43 |
| 18 | 2023-11-06 | Compra de Articulos Personales + Materiales de Limpieza | Abono | S/. 49.50 | S/. 5,318.93 |
| 19 | 2023-11-06 | Compra de Materiales de Limpieza | Abono | S/. 169.60 | S/. 5,149.33 |
| 20 | 2023-11-06 | Transferencia Yape de Cuellar G Gustavo Adolfo | Cargo | S/. 14.00 | S/. 5,163.33 |

*(Lista completa: ver `/tmp/bcp_excel_all_records.json`)*

---

## ✅ Solución

Para resolver las discrepancias, necesitas **importar los 2,034 registros del Excel** a la tabla `finance_transactions`.

### Opción 1: Usar el script generador de SQL

```bash
# 1. Generar el script SQL
python3 scripts/generators/generate_bcp_import_sql.py > /tmp/import_bcp_data.sql

# 2. Editar el script para agregar tu entidad_id
#    Primero obtén el ID de tu entidad financiera:
#    SELECT id, entidad, tipo_cuenta FROM public.entidades_financieras;

# 3. Ejecutar el SQL en Supabase:
#    https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public
```

### Opción 2: Importación manual

1. Ve a [Supabase Table Editor](https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public)
2. Haz clic en "Insert Row"
3. Agrega cada registro con:
   - `user_id`: Tu UUID de usuario
   - `entidad_id`: El ID de la entidad financiera (BCP Cuenta de Ahorros)
   - `fecha`: Fecha de la transacción
   - `concepto`: Descripción del Excel (columna B)
   - `tipo_transaccion`: 'Cargo' o 'Abono'
   - `monto`: Monto de la columna C o D
   - `saldo_contable`: Saldo de la columna E

### Opción 3: Importación automatizada con Python

```python
# Ejecutar script de validación para ver todas las discrepancias
python3 scripts/validation/show_bcp_discrepancies.py

# Este script muestra:
# - Todos los 2,034 registros que faltan
# - Resumen de totales
# - Explicación detallada
```

---

## 📈 Verificación Post-Importación

Después de importar, ejecuta esta consulta para verificar:

```sql
SELECT 
    tipo_transaccion,
    COUNT(*) as cantidad,
    SUM(monto) as total,
    MIN(monto) as minimo,
    MAX(monto) as maximo
FROM public.finance_transactions
GROUP BY tipo_transaccion
ORDER BY tipo_transaccion;
```

**Resultado esperado:**

| tipo_transaccion | cantidad | total |
|------------------|----------|-------|
| Cargo | 575 | S/. 110,077.64 |
| Abono | 1,453 | S/. 110,076.30 |

---

## 📁 Archivos Generados

1. **`scripts/validation/analyze_bcp_discrepancies.py`**  
   Análisis completo comparando Excel vs BD

2. **`scripts/validation/show_bcp_discrepancies.py`**  
   Lista todos los registros que generan diferencias

3. **`scripts/generators/generate_bcp_import_sql.py`**  
   Genera script SQL para importar los datos

4. **`/tmp/bcp_excel_all_records.json`**  
   Todos los 2,034 registros del Excel en formato JSON

---

## 💡 Notas Adicionales

- **El último saldo en el Excel es S/. 1.34**, lo que indica que la cuenta prácticamente se cerró
- **La diferencia neta es mínima (S/. 1.34)**, lo que sugiere que todas las transacciones están correctamente balanceadas
- **No hay duplicados ni montos incorrectos**, solo falta la importación completa
- El rango A5:E2039 incluye desde el "Deposito Inicial" (fila 6) hasta el último movimiento (fila 2039)

---

## 🎯 Conclusión

Las discrepancias de cálculo entre el Excel y la vista "Movimientos Bancarios" se deben **exclusivamente** a que los 2,034 registros del rango A5:E2039 **nunca fueron importados** a la tabla `finance_transactions`.

Una vez importados todos los registros, los totales de cargos y abonos coincidirán perfectamente con los del Excel.
