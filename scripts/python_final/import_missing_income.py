import xlrd
import os
import re
from datetime import datetime, timedelta

# Configuración
EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
SQL_INCOME_FILE = './sql_imports_income/full_income_import.sql'

def excel_date_to_str(val, wb):
    try:
        dt = xlrd.xldate_as_datetime(float(val), wb.datemode)
        return dt.strftime('%Y-%m-%d')
    except: return None

def get_existing_income_keys():
    existing = set()
    # VALUES (uuid_generate_v4(), 'user_id', 'name', amount, 'type', 'category', 'date');
    pattern = re.compile(r"VALUES \(uuid_generate_v4\(\), '[^']+', '[^']+', ([-\d.]+), 'income', '[^']+', '([^']+)'\);")
    
    if os.path.exists(SQL_INCOME_FILE):
        with open(SQL_INCOME_FILE, 'r', encoding='utf-8') as file:
            for line in file:
                match = pattern.search(line)
                if match:
                    # Llave: (monto, fecha)
                    existing.add((float(match.group(1)), match.group(2)))
    return existing

def process_missing_income():
    existing_keys = get_existing_income_keys()
    print(f"Leídos {len(existing_keys)} ingresos previos.")
    
    wb = xlrd.open_workbook(EXCEL_FILE)
    ws = wb.sheet_by_name('Ingresos')
    
    new_statements = []
    current_date = None
    
    for i in range(4, ws.nrows):
        raw_fecha = ws.cell_value(i, 0)
        raw_importe = ws.cell_value(i, 1)
        
        if raw_fecha and raw_fecha != "" and raw_fecha != 0:
            if isinstance(raw_fecha, float):
                current_date = excel_date_to_str(raw_fecha, wb)
        
        if not raw_importe or raw_importe == "" or not current_date:
            continue
            
        try:
            amount = float(raw_importe)
            if amount <= 0: continue
            
            key = (amount, current_date)
            
            if key not in existing_keys:
                category = "Ingresos por Remuneraciones / Intereses Devengados"
                name = "Ingreso Percibido"
                stmt = f"INSERT INTO public.transactions (id, user_id, name, amount, type, category, date) VALUES (uuid_generate_v4(), '{USER_ID}', '{name}', {amount}, 'income', '{category}', '{current_date}');"
                new_statements.append(stmt)
                existing_keys.add(key)
        except: continue

    if new_statements:
        with open('ingresos_faltantes.sql', 'w', encoding='utf-8') as f:
            f.write('\n'.join(new_statements))
        print(f"✅ Se encontraron {len(new_statements)} ingresos nuevos.")
    else:
        print("No se encontraron ingresos nuevos.")

if __name__ == "__main__":
    process_missing_income()
