# Import Summary - Egresos Transactions

## Source Data
- **File**: `RegistroIngresosEgresos_2026.xls`
- **Sheet**: Egresos
- **Range**: A4:C5134 (rows 4-5134)
- **Columns**: Fecha (A), Concepto (B), Importe (C)

## Processing Rules Applied

### 1. Filtering
- ✅ Excluded rows with empty or zero `Importe` values
- ✅ Total valid records: **2,999** (from 5,130 total rows)

### 2. Date Handling
- ✅ Empty dates filled with the last valid previous date
- ✅ All 2,999 records have valid dates after forward-fill

### 3. Field Mapping
- **id**: `uuid_generate_v4()` - Auto-generated UUID for each record
- **user_id**: `ad25f1b8-2247-45b4-9b12-e6991fb71899` - Fixed user ID
- **date**: Formatted as YYYY-MM-DD from Excel Fecha column
- **name**: Full content of Concepto column (complete description)
- **category**: Content of Concepto before "-" character (trimmed)
  - If Concepto contains "-": extract text before "-" and trim
  - If Concepto doesn't contain "-": use full Concepto value
- **amount**: Numeric value from Importe column
- **type**: Fixed value `'expense'`

### 4. Category Extraction Examples
```
Concepto: "Transportes Interprovinciales -Trasnporte de 03 Cajas"
  → name: "Transportes Interprovinciales -Trasnporte de 03 Cajas"
  → category: "Transportes Interprovinciales"

Concepto: "Ropa y Accesorios  - Compra de 01 Buzo"
  → name: "Ropa y Accesorios  - Compra de 01 Buzo"
  → category: "Ropa y Accesorios"

Concepto: "Viaticos"
  → name: "Viaticos"
  → category: "Viaticos"
```

## Output File
- **File**: `import_egresos_transactions.sql`
- **Total INSERT statements**: 2,999
- **Total lines**: 6,004 (includes header comments)
- **All IDs use**: `uuid_generate_v4()`

## Sample Records
```sql
INSERT INTO transactions (id, user_id, date, name, category, amount, type)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', '2023-08-30', 'Pasajes', 'Pasajes', 18.5, 'expense');

INSERT INTO transactions (id, user_id, date, name, category, amount, type)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', '2023-08-30', 'Transportes Interprovinciales -Trasnporte de 03 Cajas + 02 Maletas de Lima a Chimbote', 'Transportes Interprovinciales', 165.0, 'expense');

INSERT INTO transactions (id, user_id, date, name, category, amount, type)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', '2026-03-28', 'Viaticos - 05 Panes', 'Viaticos', 1.0, 'expense');
```

## Deployment
The SQL file is ready to be executed in Supabase SQL Editor at:
https://app-finance-supabase.educadigital.cloud/project/default/editor/18113

## Generator Script
- **Script**: `generate_import_sql.py`
- **Purpose**: Automates the extraction and conversion of Excel data to SQL
- **Reusable**: Can be re-run if source data changes

## Date Range
- **First transaction**: 2023-08-30
- **Last transaction**: 2026-03-28
