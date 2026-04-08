#!/usr/bin/env python3
"""
Import expenses from Excel file (Egresos sheet) to Supabase transactions table.
Reads range A4:C5134 from sheet "Egresos"
"""

import xlrd
import sys
import re
from datetime import datetime, date

EXCEL_FILE = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'Egresos'
START_ROW = 4  # A4 (0-indexed: row 3)
END_ROW = 5134  # C5134 (0-indexed: row 5133)

# Official expense categories from Categories.csv
OFFICIAL_CATEGORIES = {
    'Ajuste por Diferencia', 'Alquiler', 'Alquileres de Inmuebles',
    'Articulos Personales', 'Articulos Personales para Terceros',
    'Cambio de Divisas', 'Combustibles', 'Comida', 'Compra de 01 Balon de Gas',
    'Compra de US$', 'Compras', 'Corte de Pelo', 'Costos por Envios de Dinero',
    'Depositos Bancarios', 'Devolucion de Prestamos', 'Envios de Dinero',
    'Equipos, Perifericos y Accesorios', 'Esparcimiento', 'Fotocopias',
    'Gastos Medicos', 'Gastos Varios', 'Habilitacion de Infraestructura',
    'Internet', 'Llamadas Telefonicas', 'Mascotas', 'Materiales de Limpieza',
    'Materiales de Oficina', 'Materiales Educativos', 'Ocio', 'Otros',
    'Pago de Remuneraciones', 'Pago de Servicios Publicos', 'Pasajes',
    'Prestamos a Terceros', 'Propaganda y Publicidad', 'Resarcimiento para Terceros',
    'Retiros Bancarios', 'Ropa y Accesorios', 'Salud', 'Servicios',
    'Servicios de Lavanderia', 'Trámites', 'Transporte', 'Transportes Interprovinciales',
    'Tributos por Pagar', 'Viaticos',
}

def fix_dash_spacing(text):
    """
    Fix spacing around "-" in text:
    - Ensure exactly ONE space before "-"
    - Ensure exactly ONE space after "-"
    """
    if not text or not isinstance(text, str):
        return text
    
    # Pattern: word characters, optional spaces, dash, optional spaces, word characters
    pattern = r'(\S+)\s*-\s*(\S+)'
    
    def replacer(match):
        before = match.group(1).strip()
        after = match.group(2).strip()
        return f"{before} - {after}"
    
    return re.sub(pattern, replacer, text)

def find_best_category_match(extracted_category):
    """
    Find the best matching official category for an extracted category.
    Returns the matched category or the original if no match found.
    """
    if not extracted_category:
        return extracted_category
    
    # Exact match
    if extracted_category in OFFICIAL_CATEGORIES:
        return extracted_category
    
    # Try case-insensitive match
    extracted_lower = extracted_category.lower()
    for official in OFFICIAL_CATEGORIES:
        if official.lower() == extracted_lower:
            return official
    
    # Try prefix match (extracted starts with official or vice versa)
    for official in OFFICIAL_CATEGORIES:
        official_lower = official.lower()
        if extracted_lower.startswith(official_lower) or official_lower.startswith(extracted_lower):
            return official
    
    # Try removing trailing spaces/punctuation
    cleaned = extracted_category.strip(' .,;:')
    if cleaned in OFFICIAL_CATEGORIES:
        return cleaned
    
    # Try matching first word
    words = extracted_category.split()
    if words:
        first_word = words[0].lower()
        if len(first_word) > 3:
            for official in OFFICIAL_CATEGORIES:
                if official.lower().startswith(first_word):
                    return official
    
    # No match found, return original
    return extracted_category

def parse_date(value, last_valid_date):
    """Parse date from Excel, use last valid date if empty/invalid"""
    if not value or (isinstance(value, str) and value.strip() == ''):
        return last_valid_date
    
    # If it's already a datetime object from xlrd
    if isinstance(value, datetime):
        return value.strftime('%Y-%m-%d')
    
    # If it's a float (Excel date serial number)
    if isinstance(value, float):
        try:
            dt = xlrd.xldate_as_datetime(value, 0)
            return dt.strftime('%Y-%m-%d')
        except:
            return last_valid_date
    
    # If it's a string, try to parse it
    if isinstance(value, str):
        value = value.strip()
        if not value:
            return last_valid_date
        
        # Try common date formats
        for fmt in ['%Y-%m-%d', '%d/%m/%Y', '%m/%d/%Y', '%Y/%m/%d', '%d-%m-%Y']:
            try:
                dt = datetime.strptime(value, fmt)
                return dt.strftime('%Y-%m-%d')
            except ValueError:
                continue
        
        return last_valid_date
    
    return last_valid_date

def parse_concept(concept_value):
    """
    Parse concept field:
    - Fix spacing around "-"
    - Ensure concept starts with official category name
    - Add " - " separator if missing between category and details
    - Extract category from text before " - "
    """
    if not concept_value or not isinstance(concept_value, str):
        return None, None
    
    concept_value = concept_value.strip()
    if not concept_value:
        return None, None
    
    # FIX 1: Correct spacing around "-" before processing
    concept_value = fix_dash_spacing(concept_value)
    
    # FIX 2: Check if concept starts with an official category
    concept_stripped = concept_value.strip()
    concept_lower = concept_stripped.lower()
    
    found_category = None
    for category in OFFICIAL_CATEGORIES:
        category_lower = category.lower()
        if concept_lower.startswith(category_lower):
            found_category = category
            break
    
    # If found a category at the start, ensure " - " separator exists
    if found_category:
        after_category = concept_stripped[len(found_category):].strip()
        
        # Check if there's additional text after category
        if after_category:
            # Remove leading dash if present
            if after_category.startswith('-'):
                after_category = after_category[1:].strip()
            
            # Rebuild with proper separator
            if after_category:
                concept_value = f"{found_category} - {after_category}"
            else:
                concept_value = found_category
        else:
            concept_value = found_category
    
    # Check if contains " - "
    if ' - ' in concept_value:
        # Find the position of " - "
        dash_pos = concept_value.find(' - ')
        # Extract text before " - "
        if dash_pos >= 2:
            category = concept_value[:dash_pos].strip()
        else:
            category = concept_value[:dash_pos].strip()
        
        # VERIFY/FIX: Ensure category matches official category
        category = find_best_category_match(category)
        
        # Full concept for name
        name = concept_value
    else:
        # No " - ", use entire concept for both
        name = concept_value
        category = concept_value
        
        # VERIFY/FIX: Ensure category matches official category
        category = find_best_category_match(category)
    
    return name, category

def parse_amount(value):
    """Parse amount, return None if empty or zero"""
    if not value or value == '' or value == 0:
        return None
    
    try:
        amount = float(str(value).replace(',', ''))
        if amount == 0:
            return None
        return round(amount, 2)
    except (ValueError, TypeError):
        return None

def main():
    print(f"Opening Excel file: {EXCEL_FILE}")
    workbook = xlrd.open_workbook(EXCEL_FILE)
    
    print(f"Looking for sheet: {SHEET_NAME}")
    if SHEET_NAME not in [s.name for s in workbook.sheets()]:
        print(f"ERROR: Sheet '{SHEET_NAME}' not found!")
        print(f"Available sheets: {[s.name for s in workbook.sheets()]}")
        sys.exit(1)
    
    sheet = workbook.sheet_by_name(SHEET_NAME)
    print(f"Sheet found: {sheet.name} ({sheet.nrows} rows, {sheet.ncols} cols)")
    
    # Track statistics
    total_rows = 0
    imported_rows = 0
    skipped_empty_amount = 0
    last_valid_date = None
    
    sql_statements = []
    
    # Read rows from START_ROW-1 to END_ROW-1 (0-indexed)
    for row_idx in range(START_ROW - 1, min(END_ROW, sheet.nrows)):
        total_rows += 1
        
        # Columns: A=0, B=1, C=2
        # Assuming: A=Date, B=Concept, C=Amount (adjust if needed)
        col_a = sheet.cell_value(row_idx, 0) if sheet.ncols > 0 else None
        col_b = sheet.cell_value(row_idx, 1) if sheet.ncols > 1 else None
        col_c = sheet.cell_value(row_idx, 2) if sheet.ncols > 2 else None
        
        # Parse date
        date_value = parse_date(col_a, last_valid_date)
        if date_value and date_value != last_valid_date:
            last_valid_date = date_value
        
        if not last_valid_date:
            print(f"WARNING: No valid date yet at row {row_idx + 1}, skipping")
            continue
        
        # Parse concept
        concept = str(col_b) if col_b else None
        name, category = parse_concept(concept)
        
        if not name:
            print(f"WARNING: Empty concept at row {row_idx + 1}, skipping")
            continue
        
        # Parse amount
        amount = parse_amount(col_c)
        
        if not amount:
            skipped_empty_amount += 1
            continue
        
        # Escape single quotes for SQL
        name_escaped = name.replace("'", "''")
        category_escaped = category.replace("'", "''") if category else ''
        
        # Generate SQL INSERT with user_id and all required fields
        sql = f"""INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', '{name_escaped}', {amount}, 'expense', '{category_escaped}', '{last_valid_date}', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Egresos row {row_idx + 1}', NOW(), NOW());"""
        
        sql_statements.append(sql)
        imported_rows += 1
    
    print(f"\nStatistics:")
    print(f"  Total rows processed: {total_rows}")
    print(f"  Imported: {imported_rows}")
    print(f"  Skipped (empty/zero amount): {skipped_empty_amount}")
    
    # Write SQL file
    output_file = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/import_egresos.sql'
    with open(output_file, 'w') as f:
        f.write("-- Import expenses from RegistroIngresosEgresos_2026.xls\n")
        f.write(f"-- Sheet: {SHEET_NAME}, Range: A{START_ROW}:C{END_ROW}\n")
        f.write(f"-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write(f"-- Total records: {imported_rows}\n\n")
        f.write("BEGIN;\n\n")
        
        for sql in sql_statements:
            f.write(sql + "\n\n")
        
        f.write("COMMIT;\n\n")
        f.write("-- Verification query\n")
        f.write("SELECT COUNT(*) as total_imported, SUM(amount) as total_amount\n")
        f.write("FROM public.transactions\n")
        f.write("WHERE type = 'expense'\n")
        f.write("AND notes LIKE '%RegistroIngresosEgresos_2026.xls%';\n")
    
    print(f"\nSQL file written to: {output_file}")
    print(f"Total SQL statements: {len(sql_statements)}")

if __name__ == '__main__':
    main()
