import xlrd
import os
from datetime import datetime, timedelta

# Configuración
EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
OUTPUT_DIR = './sql_imports_full'

if not os.path.exists(OUTPUT_DIR):
    os.makedirs(OUTPUT_DIR)

def excel_date_to_str(val, wb):
    try:
        dt = xlrd.xldate_as_datetime(float(val), wb.datemode)
        return dt.strftime('%Y-%m-%d')
    except:
        return None

def clean_category(concepto):
    # Reemplaza separadores incorrectos por el guion estándar
    concepto = concepto.replace(' / ', ' - ').replace(' . ', ' - ')
    if '-' in concepto:
        return concepto.split('-', 1)[0].strip()
    return concepto.strip()

def process_full_excel():
    print(f"Abriendo {EXCEL_FILE}...")
    wb = xlrd.open_workbook(EXCEL_FILE)
    ws = wb.sheet_by_name('Egresos')
    
    total_rows = ws.nrows
    print(f"Procesando {total_rows} filas...")
    
    sql_statements = []
    current_date = None
    
    for i in range(4, total_rows): # Desde fila 5 (index 4)
        raw_fecha = ws.cell_value(i, 0)
        raw_concepto = str(ws.cell_value(i, 1)).strip()
        raw_importe = ws.cell_value(i, 2)
        
        # Propagación de fecha
        if raw_fecha and raw_fecha != "" and raw_fecha != 0:
            if isinstance(raw_fecha, float):
                current_date = excel_date_to_str(raw_fecha, wb)
        
        # Validar si hay datos
        if not raw_concepto or raw_concepto == "Concepto" or raw_importe == "":
            continue
            
        try:
            # Manejo de importe (puede ser string en el Excel)
            if isinstance(raw_importe, str):
                amount = float(raw_importe.replace(',', ''))
            else:
                amount = float(raw_importe)
                
            if amount == 0: continue # Ignorar ceros
            
            # Normalización
            category = clean_category(raw_concepto).replace("'", "''")
            name = raw_concepto.replace("'", "''")
            
            # Si no hay fecha aún (filas iniciales), usar una por defecto o saltar
            if not current_date:
                continue

            stmt = f"INSERT INTO public.transactions (id, user_id, name, amount, type, category, date) VALUES (uuid_generate_v4(), '{USER_ID}', '{name}', {amount}, 'expense', '{category}', '{current_date}');"
            sql_statements.append(stmt)
        except Exception as e:
            continue

    # Escribir en archivos de 1000 registros para evitar errores en Supabase
    chunk_size = 1000
    file_list = []
    for i in range(0, len(sql_statements), chunk_size):
        chunk = sql_statements[i:i + chunk_size]
        filename = f"{OUTPUT_DIR}/full_import_part_{i//chunk_size + 1}.sql"
        with open(filename, 'w', encoding='utf-8') as f:
            f.write('\n'.join(chunk))
        file_list.append(filename)
    
    print(f"✅ Proceso completado. Se generaron {len(sql_statements)} registros.")
    print(f"Carpeta creada en: {os.path.abspath(OUTPUT_DIR)}")

if __name__ == "__main__":
    process_full_excel()
