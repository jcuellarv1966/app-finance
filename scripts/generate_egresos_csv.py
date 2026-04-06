#!/usr/bin/env python3
"""
Script to export expense transactions from Excel file to CSV format.
Reads from: RegistroIngresosEgresos_2026.xls (Egresos sheet)
Outputs: CSV file for Supabase import

Rules:
- Empty dates are filled with previous valid date
- Full Concepto is used for name field
- Category is extracted from Concepto (text before "-" or full text if no "-")
- Rows with empty or zero Importe are filtered out
- user_id is set to ad25f1b8-2247-45b4-9b12-e6991fb71899
"""

import pandas as pd
import sys
from datetime import datetime

def export_egresos_to_csv():
    excel_file = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls'

    try:
        # Read the Egresos sheet
        df = pd.read_excel(
            excel_file,
            sheet_name='Egresos',
            header=3,  # Row 4 contains headers
            usecols=[0, 1, 2],  # A, B, C
        )

        print(f"Read {len(df)} rows from Excel file", file=sys.stderr)
        print(f"Columns: {df.columns.tolist()}", file=sys.stderr)

        # Rename columns
        df.columns = ['Fecha', 'Concepto', 'Importe']

        # Convert Importe to numeric, coerce errors to NaN
        df['Importe'] = pd.to_numeric(df['Importe'], errors='coerce')

        # Remove rows where Importe is empty, NaN, or zero
        df = df.dropna(subset=['Importe'])
        df = df[df['Importe'] != 0]

        print(f"After filtering empty/zero Importe: {len(df)} rows", file=sys.stderr)

        # Convert Fecha to datetime
        df['Fecha'] = pd.to_datetime(df['Fecha'], errors='coerce')

        # Forward fill dates
        last_valid_date = None
        valid_dates = []
        for date in df['Fecha']:
            if pd.notna(date):
                last_valid_date = date
            valid_dates.append(last_valid_date)

        df['Fecha'] = valid_dates

        # Remove rows with NaT dates
        initial_count = len(df)
        df = df[df['Fecha'].notna()]
        print(f"Removed {initial_count - len(df)} rows with invalid dates", file=sys.stderr)

        print(f"After date filtering: {len(df)} rows", file=sys.stderr)

        # Extract Category from Concepto
        def extract_category(concepto):
            if pd.isna(concepto):
                return None
            concepto_str = str(concepto).strip()
            if '-' in concepto_str:
                before_dash = concepto_str.split('-')[0].strip()
                return before_dash
            else:
                return concepto_str

        df['Category'] = df['Concepto'].apply(extract_category)

        # Remove rows with empty Category or Name
        df = df.dropna(subset=['Concepto', 'Category'])
        df = df[df['Concepto'] != '']
        df = df[df['Category'] != '']

        print(f"After category extraction: {len(df)} rows", file=sys.stderr)

        # User ID
        user_id = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'

        # Prepare CSV data
        output_file = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/egresos_import.csv'

        # Create CSV with Supabase-compatible format
        # Supabase Table Editor CSV columns should match the table structure
        with open(output_file, 'w', encoding='utf-8') as f:
            # Header - match transactions table columns
            f.write('user_id,name,amount,type,category,date,frequency,notes\n')
            
            count = 0
            for idx, row in df.iterrows():
                date_str = row['Fecha'].strftime('%Y-%m-%d')
                name = str(row['Concepto']).replace('"', '""')  # Escape quotes for CSV
                category = str(row['Category']).replace('"', '""')  # Escape quotes for CSV
                amount = float(row['Importe'])
                
                # Format: user_id,name,amount,type,category,date,frequency,notes
                f.write(f'{user_id},"{name}",{amount:.2f},expense,"{category}",{date_str},one-time,"Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos)"\n')
                count += 1

        print(f"\n✅ Successfully generated CSV file: {output_file}", file=sys.stderr)
        print(f"📊 Total records: {count}", file=sys.stderr)
        print(f"\n📋 Import Instructions:", file=sys.stderr)
        print(f"1. Go to: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113", file=sys.stderr)
        print(f"2. Click on 'transactions' table", file=sys.stderr)
        print(f"3. Click 'Insert' > 'Import CSV'", file=sys.stderr)
        print(f"4. Upload: {output_file}", file=sys.stderr)
        print(f"5. Map columns: user_id, name, amount, type, category, date, frequency, notes", file=sys.stderr)
        print(f"6. The 'id' column will auto-generate UUIDs", file=sys.stderr)
        print(f"7. The 'created_at' and 'updated_at' will use default values", file=sys.stderr)

    except Exception as e:
        print(f"❌ Error: {e}", file=sys.stderr)
        import traceback
        traceback.print_exc(file=sys.stderr)
        sys.exit(1)

if __name__ == '__main__':
    export_egresos_to_csv()
