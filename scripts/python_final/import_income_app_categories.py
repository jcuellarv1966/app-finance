import pandas as pd
import os

# Configuración
EXCEL_FILE = './RegistroIngresosEgresos_2026.xls'
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
CHUNK_SIZE = 500
OUTPUT_DIR = './sql_imports'

if not os.path.exists(OUTPUT_DIR):
    os.makedirs(OUTPUT_DIR)

# ── 1. MAPEO DE CATEGORIAS DEL EXCEL A CATEGORIAS DE APP.JSX ──
# Categorías de la app (tabla categories): 'Sueldo', 'Venta', 'Inversión', 'Regalo', 'Ingresos Extra', 'Otros'
CATEGORY_MAPPING = {
    'Ingresos por Remuneraciones / Intereses Devengados': 'Sueldo',
    'Alquileres de Locales': 'Ingresos Extra',
    'TEC DATA - Ingresos x Matriculas y Pensiones': 'Venta',
    'Prestamos de Terceros': 'Otros',
    'Aportes de Terceros': 'Otros'
}
DEFAULT_APP_CATEGORY = 'Otros'

# ── 2. Leer las categorías originales del Consolidado (A5:A9) ──
df_cons = pd.read_excel(EXCEL_FILE, sheet_name='Consolidado', skiprows=3, nrows=5)
income_categories = [c for c in df_cons.iloc[:, 0].tolist() if pd.notna(c)]

# ── 3. Leer los montos mensuales de cada categoría del Consolidado ──
date_cols = df_cons.columns[1:]
monthly_cat_amounts = {}

for col in date_cols:
    if pd.isna(col):
        continue
    try:
        dt = pd.to_datetime(col)
    except Exception:
        continue
    period_key = dt.strftime('%Y-%m')
    cat_amounts = {}
    for i, cat in enumerate(income_categories):
        val = df_cons.iloc[i, df_cons.columns.get_loc(col)]
        if pd.notna(val) and val != 0:
            cat_amounts[cat] = float(val)
    if cat_amounts:
        monthly_cat_amounts[period_key] = cat_amounts

# ── 4. Leer ingresos de la hoja Ingresos (A4:B992) ──
df_ing = pd.read_excel(EXCEL_FILE, sheet_name='Ingresos', usecols='A:B', skiprows=3, nrows=989)
df_ing.columns = ['Fecha', 'Importe']

# Filtrar: no vacío, no cero
df_ing = df_ing[df_ing['Importe'].notna() & (df_ing['Importe'] != 0)].copy()
df_ing = df_ing[pd.to_numeric(df_ing['Importe'], errors='coerce').notna()].copy()
df_ing['Importe'] = pd.to_numeric(df_ing['Importe'])

print(f"Total registros de ingresos válidos: {len(df_ing)}")

# ── 5. Para cada ingreso, determinar la categoría y mapearla ──
DEFAULT_ORIG_CATEGORY = 'Ingresos por Remuneraciones / Intereses Devengados'

sql_statements = []
for _, row in df_ing.iterrows():
    try:
        if pd.isna(row['Fecha']):
            continue
        
        date_val = pd.to_datetime(row['Fecha']).strftime('%Y-%m-%d')
        amount = round(float(row['Importe']), 2)
        period = pd.to_datetime(row['Fecha']).strftime('%Y-%m')
        
        # Buscar categoría original apropiada en Consolidado
        cat_amounts = monthly_cat_amounts.get(period, {})
        
        if len(cat_amounts) == 1:
            orig_category = list(cat_amounts.keys())[0]
        elif len(cat_amounts) > 1:
            matched = False
            for cat, cat_total in cat_amounts.items():
                if abs(amount - cat_total) < 0.01:
                    orig_category = cat
                    matched = True
                    break
            if not matched:
                orig_category = DEFAULT_ORIG_CATEGORY
        else:
            orig_category = DEFAULT_ORIG_CATEGORY
        
        # Mapear a la categoría de la app (tabla categories)
        app_category = CATEGORY_MAPPING.get(orig_category, DEFAULT_APP_CATEGORY)
        
        name = orig_category  # Como 'name' podemos guardar el concepto original
        cat_escaped = app_category.replace("'", "''")
        name_escaped = name.replace("'", "''")
        
        stmt = f"INSERT INTO public.transactions (id, user_id, name, amount, type, category, date) VALUES (uuid_generate_v4(), '{USER_ID}', '{name_escaped}', {amount}, 'income', '{cat_escaped}', '{date_val}');"
        sql_statements.append(stmt)
    except Exception as e:
        pass

print(f"Total SQL generados: {len(sql_statements)}")

# ── 6. Escribir en chunks ──
for i in range(0, len(sql_statements), CHUNK_SIZE):
    chunk = sql_statements[i:i + CHUNK_SIZE]
    chunk_num = i // CHUNK_SIZE + 1
    filename = f"{OUTPUT_DIR}/import_income_app_categories_part_{chunk_num}.sql"
    with open(filename, 'w') as f:
        f.write('\n'.join(chunk))
    print(f"Creado {filename} con {len(chunk)} registros.")
