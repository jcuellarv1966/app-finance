#!/usr/bin/env python3
import xlrd
import os
from datetime import datetime

# Configuration
EXCEL_FILE = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'Egresos'
START_ROW = 4  # A4 (1-indexed)
END_ROW = 5134 # C5134 (1-indexed)
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
OUTPUT_PREFIX = 'import_egresos_2026_part'
BATCH_SIZE = 500 # Records per file

def parse_date(value, last_valid_date):
    """Parse date from Excel cell, use last valid date if empty"""
    if not value or (isinstance(value, str) and value.strip() == ''):
        return last_valid_date
    
    if isinstance(value, float):
        try:
            dt = xlrd.xldate_as_datetime(value, 0)
            return dt.strftime('%Y-%m-%d')
        except:
            return last_valid_date
            
    if isinstance(value, datetime):
        return value.strftime('%Y-%m-%d')
        
    if isinstance(value, str):
        val = value.strip()
        if not val:
            return last_valid_date
        # Common formats
        for fmt in ['%Y-%m-%d', '%d/%m/%Y', '%m/%d/%Y', '%d-%m-%Y']:
            try:
                dt = datetime.strptime(val, fmt)
                return dt.strftime('%Y-%m-%d')
            except ValueError:
                continue
    
    return last_valid_date

def main():
    if not os.path.exists(EXCEL_FILE):
        print(f"Error: File not found at {EXCEL_FILE}")
        return

    print(f"Opening workbook: {EXCEL_FILE}")
    workbook = xlrd.open_workbook(EXCEL_FILE)
    
    if SHEET_NAME not in workbook.sheet_names():
        print(f"Error: Sheet '{SHEET_NAME}' not found.")
        print(f"Available sheets: {workbook.sheet_names()}")
        return
        
    sheet = workbook.sheet_by_name(SHEET_NAME)
    print(f"Processing sheet '{SHEET_NAME}' from row {START_ROW} to {END_ROW}")

    last_valid_date = None
    rows_data = []
    skipped_count = 0

    # xlrd rows are 0-indexed
    # START_ROW 4 -> index 3
    # END_ROW 5134 -> index 5133 (inclusive)
    for row_idx in range(START_ROW - 1, min(END_ROW, sheet.nrows)):
        raw_date = sheet.cell_value(row_idx, 0) if sheet.ncols > 0 else None
        raw_concept = sheet.cell_value(row_idx, 1) if sheet.ncols > 1 else None
        raw_amount = sheet.cell_value(row_idx, 2) if sheet.ncols > 2 else None
        
        # 1. Date propagation
        current_date = parse_date(raw_date, last_valid_date)
        if current_date:
            last_valid_date = current_date
        
        if not last_valid_date:
            continue

        # 2. Amount filtering
        try:
            if not raw_amount or float(raw_amount) == 0:
                skipped_count += 1
                continue
            amount = float(raw_amount)
        except (ValueError, TypeError):
            skipped_count += 1
            continue

        # 3. Concept parsing
        name = str(raw_concept).strip() if raw_concept else ""
        if not name:
            skipped_count += 1
            continue
            
        category = name
        if '-' in name:
            parts = name.split('-', 1)
            category = parts[0].strip()
        
        rows_data.append({
            'date': last_valid_date,
            'name': name,
            'amount': amount,
            'category': category,
            'row_num': row_idx + 1
        })
        
    print(f"Total processed: {len(rows_data)}")
    print(f"Total skipped: {skipped_count}")

    # 4. Generate SQL Parts
    num_parts = (len(rows_data) + BATCH_SIZE - 1) // BATCH_SIZE
    project_root = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance'
    
    generated_files = []

    for part_idx in range(num_parts):
        start_idx = part_idx * BATCH_SIZE
        end_idx = min((part_idx + 1) * BATCH_SIZE, len(rows_data))
        batch = rows_data[start_idx:end_idx]
        
        filename = f"{OUTPUT_PREFIX}{part_idx + 1}_of_{num_parts}.sql"
        filepath = os.path.join(project_root, filename)
        
        with open(filepath, 'w') as f:
            f.write(f"-- Import Part {part_idx + 1} of {num_parts}\n")
            f.write(f"-- Records: {start_idx + 1} to {end_idx}\n")
            f.write(f"-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n\n")
            f.write("BEGIN;\n\n")
            
            # Using multi-row INSERT with smaller internal batching if needed
            # Here we just use one large multi-row insert PER FILE (500 records)
            sql = "INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)\nVALUES "
            values_list = []
            for row in batch:
                name_esc = row['name'].replace("'", "''")
                cat_esc = row['category'].replace("'", "''")
                values_list.append(
                    f"(uuid_generate_v4(), '{USER_ID}', '{name_esc}', {row['amount']}, 'expense', '{cat_esc}', '{row['date']}', 'one-time', "
                    f"'Imported from RegistroIngresosEgresos_2026.xls - Egresos row {row['row_num']}', NOW(), NOW())"
                )
            sql += ",\n".join(values_list) + ";"
            f.write(sql + "\n\n")
            f.write("COMMIT;\n")
        
        generated_files.append(filename)
        print(f"  ✓ Created: {filename}")

    # Create MASTER script with instructions
    master_file = os.path.join(project_root, 'import_egresos_2026_MASTER.sql')
    with open(master_file, 'w') as f:
        f.write("-- MASTER SCRIPT: Procedimiento de Importación Egresos 2026\n")
        f.write("-- Por favor ejecute los siguientes archivos uno por uno en el Editor de Supabase:\n\n")
        for i, fname in enumerate(generated_files, 1):
            f.write(f"-- {i}. {fname}\n")
        f.write("\n-- URL: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113\n")
    
    print(f"\n✅ All files generated. Master script at: {master_file}")

if __name__ == '__main__':
    main()
