#!/usr/bin/env python3
"""
Script para importar ingresos del Excel a la tabla transactions de Supabase.
Usa las categorías de la tabla 'categories' (Sueldo, Venta, Inversión, Regalo, Ingresos Extra, Otros).
"""

import pandas as pd
import os

EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
CHUNK_SIZE = 500
OUTPUT_DIR = './sql_imports'

if not os.path.exists(OUTPUT_DIR):
    os.makedirs(OUTPUT_DIR)

CATEGORY_MAPPING = {
    'Ingresos por Remuneraciones / Intereses Devengados': 'Sueldo',
    'Alquileres de Locales': 'Ingresos Extra',
    'TEC DATA - Ingresos x Matriculas y Pensiones': 'Venta',
    'Prestamos de Terceros': 'Otros',
    'Aportes de Terceros': 'Otros'
}
DEFAULT_APP_CATEGORY = 'Otros'
DEFAULT_ORIG_CATEGORY = 'Ingresos por Remuneraciones / Intereses Devengados'

print("=" * 80)
print("GENERACIÓN DE SQL INSERT PARA INGRESOS")
print("=" * 80)

print("\n1. Leyendo categorías del Consolidado...")
df_cons = pd.read_excel(EXCEL_FILE, sheet_name='Consolidado', skiprows=3, nrows=5)
income_categories = [c for c in df_cons.iloc[:, 0].tolist() if pd.notna(c)]
print(f"   Categorías originales encontradas: {income_categories}")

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

print(f"   Períodos con datos: {len(monthly_cat_amounts)}")

print("\n2. Leyendo ingresos de hoja Ingresos (A4:B992)...")
df_ing = pd.read_excel(EXCEL_FILE, sheet_name='Ingresos', usecols='A:B', skiprows=3, nrows=989)
df_ing.columns = ['Fecha', 'Importe']

df_ing = df_ing[df_ing['Importe'].notna() & (df_ing['Importe'] != 0)].copy()
df_ing = df_ing[pd.to_numeric(df_ing['Importe'], errors='coerce').notna()].copy()
df_ing['Importe'] = pd.to_numeric(df_ing['Importe'])

df_ing = df_ing[~df_ing['Fecha'].astype(str).str.contains('Fecha', case=False, na=False)]

print(f"   Total registros de ingresos válidos: {len(df_ing)}")

print("\n3. Generando SQL INSERTs...")
sql_statements = []
processed = 0
skipped = 0

for _, row in df_ing.iterrows():
    try:
        if pd.isna(row['Fecha']):
            skipped += 1
            continue

        date_val = pd.to_datetime(row['Fecha']).strftime('%Y-%m-%d')
        amount = round(float(row['Importe']), 2)
        period = pd.to_datetime(row['Fecha']).strftime('%Y-%m')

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

        app_category = CATEGORY_MAPPING.get(orig_category, DEFAULT_APP_CATEGORY)

        name_escaped = orig_category.replace("'", "''")
        cat_escaped = app_category.replace("'", "''")

        stmt = f"INSERT INTO public.transactions (id, user_id, name, amount, type, category, date) VALUES (uuid_generate_v4(), '{USER_ID}', '{name_escaped}', {amount}, 'income', '{cat_escaped}', '{date_val}');"
        sql_statements.append(stmt)
        processed += 1
    except Exception as e:
        skipped += 1

print(f"   SQL statements generados: {processed}")
print(f"   Omitidos: {skipped}")

print("\n4. Guardando SQL en archivos...")
existing_files = [f for f in os.listdir(OUTPUT_DIR) if f.startswith('import_ingresos_') and f.endswith('.sql')]
for f in existing_files:
    os.remove(os.path.join(OUTPUT_DIR, f))
    print(f"   Eliminado archivo existente: {f}")

for i in range(0, len(sql_statements), CHUNK_SIZE):
    chunk = sql_statements[i:i + CHUNK_SIZE]
    chunk_num = i // CHUNK_SIZE + 1
    filename = f"{OUTPUT_DIR}/import_ingresos_part_{chunk_num}.sql"
    with open(filename, 'w') as f:
        f.write('\n'.join(chunk))
    print(f"   Creado {filename} con {len(chunk)} registros.")

print("\n" + "=" * 80)
print("RESUMEN")
print("=" * 80)
print(f"   Total SQL statements: {len(sql_statements)}")
print(f"   Archivos SQL generados: {len(range(0, len(sql_statements), CHUNK_SIZE))}")
print("=" * 80)
