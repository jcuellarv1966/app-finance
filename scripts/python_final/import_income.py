import pandas as pd
import os

# Configuración
EXCEL_FILE = './RegistroIngresosEgresos_2026.xls'
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
CHUNK_SIZE = 500
OUTPUT_DIR = './sql_imports'

if not os.path.exists(OUTPUT_DIR):
    os.makedirs(OUTPUT_DIR)

# ── 1. Leer las 5 categorías de ingresos del Consolidado (A5:A9) ──
# A4 = fila 3 con skiprows=3 => índice 0
# A5:A8 = filas 4 a 8 => índices 1 a 4
df_cons = pd.read_excel(EXCEL_FILE, sheet_name='Consolidado', skiprows=3, nrows=5)
income_categories = [c for c in df_cons.iloc[:, 0].tolist() if pd.notna(c)]
print(f"Categorías de ingresos del Consolidado: {income_categories}")

# ── 2. Leer los montos mensuales de cada categoría del Consolidado ──
# Construir un diccionario: {período_mes: {categoría: monto}}
date_cols = df_cons.columns[1:]
monthly_cat_amounts = {}

for col in date_cols:
    if pd.isna(col):
        continue
    try:
        dt = pd.to_datetime(col)
    except Exception:
        continue  # Columna sin fecha válida (ej: 'Unnamed: 36')
    period_key = dt.strftime('%Y-%m')  # Solo usaremos año-mes
    cat_amounts = {}
    for i, cat in enumerate(income_categories):
        val = df_cons.iloc[i, df_cons.columns.get_loc(col)]
        if pd.notna(val) and val != 0:
            cat_amounts[cat] = float(val)
    if cat_amounts:
        monthly_cat_amounts[period_key] = cat_amounts

# ── 3. Leer ingresos de la hoja Ingresos (A4:B992) ──
df_ing = pd.read_excel(EXCEL_FILE, sheet_name='Ingresos', usecols='A:B', skiprows=3, nrows=989)
df_ing.columns = ['Fecha', 'Importe']

# Filtrar: no vacío, no cero
df_ing = df_ing[df_ing['Importe'].notna() & (df_ing['Importe'] != 0)].copy()
# Filtrar filas con Importe no numérico (encabezados repetidos)
df_ing = df_ing[pd.to_numeric(df_ing['Importe'], errors='coerce').notna()].copy()
df_ing['Importe'] = pd.to_numeric(df_ing['Importe'])

print(f"Total registros de ingresos válidos: {len(df_ing)}")

# ── 4. Para cada ingreso, determinar la categoría ──
# Estrategia: Como no hay concepto en la hoja Ingresos, para cada mes
# vemos qué categorías tienen montos en el Consolidado.
# - Si solo hay UNA categoría con monto en ese mes → asignar esa
# - Si hay VARIAS → asignar "Ingresos por Remuneraciones / Intereses Devengados"
#   (es la más frecuente, presente en casi todos los meses)
# Esto es una aproximación razonable dado la falta de detalle por fila.

DEFAULT_CATEGORY = 'Ingresos por Remuneraciones / Intereses Devengados'

sql_statements = []
for _, row in df_ing.iterrows():
    try:
        if pd.isna(row['Fecha']):
            continue
        
        date_val = pd.to_datetime(row['Fecha']).strftime('%Y-%m-%d')
        amount = round(float(row['Importe']), 2)
        period = pd.to_datetime(row['Fecha']).strftime('%Y-%m')
        
        # Buscar categoría apropiada
        cat_amounts = monthly_cat_amounts.get(period, {})
        
        if len(cat_amounts) == 1:
            # Solo una categoría tiene monto en ese período
            category = list(cat_amounts.keys())[0]
        elif len(cat_amounts) > 1:
            # Múltiples categorías → usar la por defecto
            # Pero intentar matching por monto exacto
            matched = False
            for cat, cat_total in cat_amounts.items():
                if abs(amount - cat_total) < 0.01:
                    category = cat
                    matched = True
                    break
            if not matched:
                category = DEFAULT_CATEGORY
        else:
            category = DEFAULT_CATEGORY
        
        name = category  # Usar categoría como nombre del registro
        cat_escaped = category.replace("'", "''")
        name_escaped = name.replace("'", "''")
        
        stmt = f"INSERT INTO public.transactions (id, user_id, name, amount, type, category, date) VALUES (uuid_generate_v4(), '{USER_ID}', '{name_escaped}', {amount}, 'income', '{cat_escaped}', '{date_val}');"
        sql_statements.append(stmt)
    except Exception as e:
        print(f"Error procesando fila: {e} - row: {row.to_dict()}")

print(f"Total SQL generados: {len(sql_statements)}")

# ── 5. Escribir en chunks ──
for i in range(0, len(sql_statements), CHUNK_SIZE):
    chunk = sql_statements[i:i + CHUNK_SIZE]
    chunk_num = i // CHUNK_SIZE + 1
    filename = f"{OUTPUT_DIR}/import_income_part_{chunk_num}.sql"
    with open(filename, 'w') as f:
        f.write('\n'.join(chunk))
    print(f"Creado {filename} con {len(chunk)} registros.")

# ── 6. Mostrar resumen de categorías asignadas ──
print("\n=== RESUMEN DE CATEGORÍAS ASIGNADAS ===")
from collections import Counter
cats_used = []
for stmt in sql_statements:
    # Extraer categoría del SQL
    parts = stmt.split("'income', '")
    if len(parts) > 1:
        cat = parts[1].split("'")[0]
        cats_used.append(cat)

for cat, count in Counter(cats_used).most_common():
    print(f"  {cat}: {count} registros")
