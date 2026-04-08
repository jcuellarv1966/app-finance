#!/usr/bin/env python3
"""
Process Excel Egresos sheet and generate SQL INSERT statements for transactions table.

Rules:
- Range: A4:C5134 from Egresos sheet
- Skip rows with empty or zero Importe
- When Fecha is empty, use the last valid previous date
- Use full Concepto value for name field
- If Concepto contains "-", extract text before "-" for category
- If Concepto doesn't contain "-", use full Concepto for category
- Generate uuid_generate_v4() for id field
"""

import pandas as pd
from datetime import datetime
import sys

def process_egresos_to_sql(excel_file, output_file=None):
    # Read the Egresos sheet
    df = pd.read_excel(excel_file, sheet_name='Egresos', header=None)
    
    # Extract range A4:C5134 (row 4 is index 3, column A=0, C=2)
    # Row 4 (index 3) contains headers, data starts from row 5 (index 4)
    data = df.iloc[4:5134, 0:3]
    data.columns = ['Fecha', 'Concepto', 'Importe']
    
    # Debug: show first few rows
    print("\nFirst 10 rows:")
    print(data.head(10))
    print("\nColumn types:")
    print(data.dtypes)
    
    print(f"\nTotal rows read: {len(data)}")
    
    last_valid_date = None
    sql_statements = []
    skipped_empty_importe = 0
    skipped_concepto_empty = 0
    valid_records = 0
    
    # Begin transaction
    sql_statements.append("BEGIN;")
    sql_statements.append("")
    
    for idx, row in data.iterrows():
        fecha = row['Fecha']
        concepto = row['Concepto']
        importe = row['Importe']
        
        # Handle date
        if pd.notna(fecha):
            if isinstance(fecha, (int, float)):
                # Excel serial date
                from openpyxl.utils import get_column_letter
                from openpyxl import load_workbook
                # Convert Excel serial to datetime
                from datetime import datetime, timedelta
                base_date = datetime(1899, 12, 30)
                last_valid_date = base_date + timedelta(days=fecha)
            else:
                last_valid_date = pd.to_datetime(fecha)
        
        current_date = last_valid_date
        
        # Skip if no valid date found
        if current_date is None:
            print(f"Warning: Row {idx} has no valid date, skipping")
            continue
        
        # Handle concept
        if pd.isna(concepto) or str(concepto).strip() == '':
            skipped_concepto_empty += 1
            continue
        
        concepto_str = str(concepto).strip()
        
        # Handle importe
        if pd.isna(importe):
            skipped_empty_importe += 1
            continue
        
        try:
            importe_float = float(importe)
        except (ValueError, TypeError):
            skipped_empty_importe += 1
            continue
        
        if importe_float == 0:
            skipped_empty_importe += 1
            continue
        
        # Determine category
        if '-' in concepto_str:
            # Extract text before "-"
            category = concepto_str.split('-')[0].strip()
        else:
            # Use full concept
            category = concepto_str
        
        # Format date
        date_str = current_date.strftime('%Y-%m-%d')
        
        # Generate INSERT statement
        insert_sql = f"""INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)
VALUES (uuid_generate_v4(), 'ad25f1b8-2247-45b4-9b12-e6991fb71899', '{concepto_str.replace("'", "''")}', {importe_float}, 'expense', '{category.replace("'", "''")}', '{date_str}', 'one-time', 'Imported from RegistroIngresosEgresos_2026.xls - Egresos row {idx+4}', NOW(), NOW());"""
        
        sql_statements.append(insert_sql)
        sql_statements.append("")
        valid_records += 1
    
    # Commit transaction
    sql_statements.append("COMMIT;")
    sql_statements.append("")
    
    # Write to file
    if output_file:
        with open(output_file, 'w', encoding='utf-8') as f:
            f.write('\n'.join(sql_statements))
        print(f"\nSQL file written to: {output_file}")
    
    # Print summary
    print("\n" + "="*60)
    print("PROCESSING SUMMARY")
    print("="*60)
    print(f"Total rows processed: {len(data)}")
    print(f"Valid records: {valid_records}")
    print(f"Skipped (empty/zero Importe): {skipped_empty_importe}")
    print(f"Skipped (empty Concepto): {skipped_concepto_empty}")
    print("="*60)
    
    return valid_records

if __name__ == '__main__':
    excel_file = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls'
    output_file = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/egresos_import_final.sql'
    
    try:
        records = process_egresos_to_sql(excel_file, output_file)
        print(f"\n✓ Successfully processed {records} expense records")
    except Exception as e:
        print(f"\n✗ Error processing Excel file: {e}")
        import traceback
        traceback.print_exc()
        sys.exit(1)
