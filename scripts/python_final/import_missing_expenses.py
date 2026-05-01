import xlrd
import os
import re
from datetime import datetime, timedelta

# Configuración
EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
SQL_FOLDER = './sql_imports_full'

def excel_date_to_str(val, wb):
    try:
        dt = xlrd.xldate_as_datetime(float(val), wb.datemode)
        return dt.strftime('%Y-%m-%d')
    except: return None

def get_existing_keys():
    existing = set()
    # VALUES (uuid_generate_v4(), 'user_id', 'name', amount, 'type', 'category', 'date');
    pattern = re.compile(r"VALUES \(uuid_generate_v4\(\), '[^']+', '([^']+)', ([-\d.]+), 'expense', '([^']+)', '([^']+)'\);")
    
    if os.path.exists(SQL_FOLDER):
        for f in os.listdir(SQL_FOLDER):
            if f.endswith('.sql'):
                with open(os.path.join(SQL_FOLDER, f), 'r', encoding='utf-8') as file:
                    for line in file:
                        match = pattern.search(line)
                        if match:
                            # Llave: (nombre, monto, fecha)
                            existing.add((match.group(1), float(match.group(2)), match.group(4)))
    return existing

def clean_category(concepto):
    concepto = concepto.replace(' / ', ' - ').replace(' . ', ' - ')
    if '-' in concepto:
        return concepto.split('-', 1)[0].strip()
    return concepto.strip()

def process_missing():
    existing_keys = get_existing_keys()
    print(f"Leídos {len(existing_keys)} registros previos.")
    
    wb = xlrd.open_workbook(EXCEL_FILE)
    ws = wb.sheet_by_name('Egresos')
    
    new_statements = []
    current_date = None
    
    for i in range(4, ws.nrows):
        raw_fecha = ws.cell_value(i, 0)
        raw_concepto = str(ws.cell_value(i, 1)).strip()
        raw_importe = ws.cell_value(i, 2)
        
        if raw_fecha and raw_fecha != "" and raw_fecha != 0:
            if isinstance(raw_fecha, float):
                current_date = excel_date_to_str(raw_fecha, wb)
        
        if not raw_concepto or raw_concepto == "Concepto" or raw_importe == "" or not current_date:
            continue
            
        try:
            amount = float(raw_importe)
            if amount == 0: continue
            
            # Crear llave para comparar (escapar comillas simples para que coincida con el SQL previo)
            name_esc = raw_concepto.replace("'", "''")
            key = (name_esc, amount, current_date)
            
            if key not in existing_keys:
                category = clean_category(raw_concepto).replace("'", "''")
                stmt = f"INSERT INTO public.transactions (id, user_id, name, amount, type, category, date) VALUES (uuid_generate_v4(), '{USER_ID}', '{name_esc}', {amount}, 'expense', '{category}', '{current_date}');"
                new_statements.append(stmt)
                existing_keys.add(key)
        except: continue

    if new_statements:
        with open('egresos_faltantes.sql', 'w', encoding='utf-8') as f:
            f.write('\n'.join(new_statements))
        print(f"✅ Se encontraron {len(new_statements)} registros nuevos.")
    else:
        print("No se encontraron registros nuevos.")

if __name__ == "__main__":
    process_missing()
