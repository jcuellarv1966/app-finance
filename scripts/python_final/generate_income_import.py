import xlrd
import os
from datetime import datetime, timedelta

# Configuración
EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
OUTPUT_DIR = './sql_imports_income'

if not os.path.exists(OUTPUT_DIR):
    os.makedirs(OUTPUT_DIR)

def excel_date_to_str(val, wb):
    try:
        dt = xlrd.xldate_as_datetime(float(val), wb.datemode)
        return dt.strftime('%Y-%m-%d')
    except:
        return None

def process_income():
    print(f"Abriendo {EXCEL_FILE}...")
    wb = xlrd.open_workbook(EXCEL_FILE)
    ws = wb.sheet_by_name('Ingresos')
    
    sql_statements = []
    current_date = None
    
    # El usuario mencionó anteriormente rango A4:B999
    # Column 0: Fecha, Column 1: Importe
    for i in range(4, ws.nrows): 
        raw_fecha = ws.cell_value(i, 0)
        raw_importe = ws.cell_value(i, 1)
        
        # Propagación de fecha
        if raw_fecha and raw_fecha != "" and raw_fecha != 0:
            if isinstance(raw_fecha, float):
                current_date = excel_date_to_str(raw_fecha, wb)
        
        if not raw_importe or raw_importe == "":
            continue
            
        try:
            if isinstance(raw_importe, str):
                amount = float(raw_importe.replace(',', ''))
            else:
                amount = float(raw_importe)
                
            if amount <= 0: continue
            
            # Categoría por defecto según Consolidado
            category = "Ingresos por Remuneraciones / Intereses Devengados"
            name = "Ingreso Percibido"
            
            if not current_date:
                continue

            stmt = f"INSERT INTO public.transactions (id, user_id, name, amount, type, category, date) VALUES (uuid_generate_v4(), '{USER_ID}', '{name}', {amount}, 'income', '{category}', '{current_date}');"
            sql_statements.append(stmt)
        except:
            continue

    output_file = f"{OUTPUT_DIR}/full_income_import.sql"
    with open(output_file, 'w', encoding='utf-8') as f:
        f.write('\n'.join(sql_statements))
    
    print(f"✅ Se generaron {len(sql_statements)} registros de ingresos en {output_file}")

if __name__ == "__main__":
    process_income()
