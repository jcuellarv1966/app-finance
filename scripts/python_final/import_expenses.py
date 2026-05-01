import pandas as pd
import uuid
import os

# Configuration
EXCEL_FILE = './RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'Egresos'
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
CHUNK_SIZE = 500
OUTPUT_DIR = './sql_imports'

if not os.path.exists(OUTPUT_DIR):
    os.makedirs(OUTPUT_DIR)

def get_category(concepto):
    if not isinstance(concepto, str) or pd.isna(concepto):
        return 'Sin Categoría'
    if '-' in concepto:
        # User rule: "desde primer carácter hasta antes del primer espacio previo al caracter “-”"
        parts = concepto.split('-', 1)
        before_hyphen = parts[0].rstrip()
        return before_hyphen
    return concepto

def generate_sql():
    print(f"Reading {EXCEL_FILE}...")
    # Read range A4:C5181
    # skiprows=3 (A4 is row 4, index 3), nrows=5178
    try:
        df = pd.read_excel(EXCEL_FILE, sheet_name=SHEET_NAME, usecols='A:C', skiprows=3, nrows=5178)
    except Exception as e:
        print(f"Error reading excel: {e}")
        return

    # Rename columns for easier handling
    df.columns = ['Fecha', 'Concepto', 'Importe']

    # 1. Forward fill dates
    df['Fecha'] = df['Fecha'].ffill()

    # 2. Filter out empty or zero Importe
    df = df[df['Importe'].notna() & (df['Importe'] != 0)].copy()

    print(f"Processing {len(df)} records...")

    sql_statements = []
    for _, row in df.iterrows():
        try:
            # Date handling
            # If the date is a timestamp, format it. Otherwise, use as string if valid.
            if pd.isna(row['Fecha']):
                continue
            date_val = str(row['Fecha']).split(' ')[0] # Extract yyyy-mm-dd

            name = str(row['Concepto']).replace("'", "''")
            category = get_category(str(row['Concepto'])).replace("'", "''")
            
            # Amount keeps its original sign from the Excel file
            amount = float(row['Importe'])
            
            # SQL statement using string for ID generation if the user wants literal uuid_generate_v4()
            # but usually it's better to provide a template or actual IDs. 
            # The user specifically asked for "uuid_generate_v4()".
            stmt = f"INSERT INTO public.transactions (id, user_id, name, amount, type, category, date) VALUES (uuid_generate_v4(), '{USER_ID}', '{name}', {amount}, 'expense', '{category}', '{date_val}');"
            sql_statements.append(stmt)
        except Exception as e:
            print(f"Error processing row: {e}")

    # 3. Write in chunks
    for i in range(0, len(sql_statements), CHUNK_SIZE):
        chunk = sql_statements[i:i + CHUNK_SIZE]
        chunk_num = i // CHUNK_SIZE + 1
        filename = f"{OUTPUT_DIR}/import_expenses_part_{chunk_num}.sql"
        with open(filename, 'w') as f:
            f.write('\n'.join(chunk))
        print(f"Created {filename} with {len(chunk)} records.")

if __name__ == "__main__":
    generate_sql()
