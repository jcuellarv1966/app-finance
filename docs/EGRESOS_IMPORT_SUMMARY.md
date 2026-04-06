# Importación de Egresos a Tabla Transactions

## Resumen del Proceso

Se han procesado los registros de gastos desde la hoja **Egresos** del archivo `RegistroIngresosEgresos_2026.xls` (rango A4:C5134) para generar sentencias SQL INSERT para la tabla `transactions` en Supabase.

## Estadísticas

- **Total de registros válidos:** 2,999 gastos
- **Registros omitidos (importe vacío/cero):** 2,099
- **Registros omitidos (concepto vacío):** 0
- **Encabezados omitidos:** 33
- **Rango de fechas:** 2023-08-30 a 2026-03-31

## Reglas de Procesamiento

1. **Fecha (Columna A):**
   - Se convirtió el número serial de Excel a formato YYYY-MM-DD
   - Cuando la fecha estaba vacía, se usó la última fecha válida anterior

2. **Nombre (Columna B - Concepto):**
   - Se usó el contenido completo de Concepto para el campo `name`
   - Si Concepto contiene "-", se tomó solo la parte anterior al guion

3. **Categoría (Columna B - Concepto):**
   - Si Concepto contiene "-", se usó el texto antes del "-" (eliminando espacios finales)
   - Si Concepto NO contiene "-", se usó el valor completo de Concepto

4. **Importe (Columna C):**
   - Se omitieron registros con Importe vacío o igual a cero

## Archivo Generado

- **Nombre:** `import_egresos_transactions.sql`
- **Ubicación:** `/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/`
- **Total de sentencias INSERT:** 2,999

## Instrucciones para Importar en Supabase

### Opción 1: Usando SQL Editor en Supabase Dashboard

1. Abre tu proyecto en Supabase: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113
2. Ve al **SQL Editor**
3. Copia y pega el contenido del archivo `import_egresos_transactions.sql`
4. Ejecuta el script completo

### Opción 2: Usando psql (línea de comandos)

```bash
psql -h <host> -U postgres -d postgres -f import_egresos_transactions.sql
```

### Opción 3: Usando Supabase CLI

```bash
supabase db execute -f import_egresos_transactions.sql
```

## Ejemplos de Registros

```sql
INSERT INTO transactions (date, name, category, amount, type)
VALUES ('2023-08-30', 'Pasajes', 'Pasajes', 18.5, 'expense');

INSERT INTO transactions (date, name, category, amount, type)
VALUES ('2023-08-30', 'Transportes Interprovinciales', 'Transportes Interprovinciales', 165.0, 'expense');

INSERT INTO transactions (date, name, category, amount, type)
VALUES ('2023-09-04', 'Trámites', 'Trámites', 12.0, 'expense');
```

## Notas Importantes

- Todos los registros tienen `type='expense'` para identificarlos como gastos
- Los importes negativos se mantienen tal como están en el Excel original
- Las categorías pueden contener caracteres especiales como tildes (Trámites, Viáticos, etc.)
- Se recomienda hacer un backup antes de ejecutar la importación

## Fecha de Generación

2026-04-04
