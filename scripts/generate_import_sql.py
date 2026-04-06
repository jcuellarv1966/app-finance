#!/usr/bin/env python3
"""
Script to import expense transactions from Excel file to SQL INSERT statements.
Reads from: RegistroIngresosEgresos_2026.xls (Egresos sheet)
Outputs: SQL INSERT statements for transactions table

Rules:
- Empty dates are filled with previous valid date
- Full Concepto is used for name field
- Category is extracted from Concepto (text before "-" or full text if no "-")
- Rows with empty or zero Importe are filtered out
- id is generated with uuid_generate_v4()
- user_id is set to ad25f1b8-2247-45b4-9b12-e6991fb71899
"""

import pandas as pd
import sys

def import_egresos_to_sql():
    excel_file = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls'

    try:
        # Read the Egresos sheet
        # Row 4 (index 3) has headers: Fecha, Concepto, Importe
        # Data from row 5 onwards
        df = pd.read_excel(
            excel_file,
            sheet_name='Egresos',
            header=3,  # Row 4 contains headers
            usecols=[0, 1, 2],  # A, B, C
        )

        print(f"Read {len(df)} rows from Excel file", file=sys.stderr)
        print(f"Columns: {df.columns.tolist()}", file=sys.stderr)

        # Rename columns to ensure consistency
        df.columns = ['Fecha', 'Concepto', 'Importe']

        # Convert Importe to numeric, coerce errors to NaN
        df['Importe'] = pd.to_numeric(df['Importe'], errors='coerce')

        # Remove rows where Importe is empty, NaN, or zero
        df = df.dropna(subset=['Importe'])
        df = df[df['Importe'] != 0]

        print(f"After filtering empty/zero Importe: {len(df)} rows", file=sys.stderr)

        # Convert Fecha to datetime (handle potential NaT/empty values)
        df['Fecha'] = pd.to_datetime(df['Fecha'], errors='coerce')

        # Forward fill dates: replace NaT dates with the last valid date
        last_valid_date = None
        valid_dates = []
        for date in df['Fecha']:
            if pd.notna(date):
                last_valid_date = date
            valid_dates.append(last_valid_date)

        df['Fecha'] = valid_dates

        # Remove any rows that still have NaT dates (if no previous valid date exists)
        initial_count = len(df)
        df = df[df['Fecha'].notna()]
        print(f"Removed {initial_count - len(df)} rows with invalid dates", file=sys.stderr)

        print(f"After date filtering: {len(df)} rows", file=sys.stderr)

        # Process Concepto to extract Category
        # Rule: Use content before "-" if it exists, otherwise use full Concepto
        def extract_category(concepto):
            if pd.isna(concepto):
                return None
            concepto_str = str(concepto).strip()
            if '-' in concepto_str:
                # Get everything before "-" and strip whitespace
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

        # Generate SQL INSERT statements
        output_file = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/018_import_egresos_all_from_excel.sql'

        with open(output_file, 'w') as f:
            f.write("-- SQL Script to import ALL expenses from Excel (Egresos sheet)\n")
            f.write("-- Generated from RegistroIngresosEgresos_2026.xls\n")
            f.write(f"-- Total records: {len(df)}\n")
            f.write("-- Date: 2026-04-05\n")
            f.write(f"-- User ID: {user_id}\n")
            f.write("--\n")
            f.write("-- IMPORTANT: Before running this script:\n")
            f.write("-- 1. Make sure you are authenticated in Supabase\n")
            f.write("-- 2. Ensure uuid_generate_v4() extension is enabled\n")
            f.write("--\n")
            f.write("-- Rules applied:\n")
            f.write("-- - Empty dates filled with previous valid date\n")
            f.write("-- - Full Concepto used for name field\n")
            f.write("-- - Category extracted from Concepto (before '-' or full text)\n")
            f.write("-- - Rows with empty/zero Importe filtered out\n")
            f.write("-- - id generated with uuid_generate_v4()\n\n")

            count = 0
            for idx, row in df.iterrows():
                date_str = row['Fecha'].strftime('%Y-%m-%d')
                name = str(row['Concepto']).replace("'", "''")  # Escape single quotes
                category = str(row['Category']).replace("'", "''")  # Escape single quotes
                amount = float(row['Importe'])

                f.write(
                    f"INSERT INTO public.transactions (id, user_id, name, amount, type, category, date, frequency, notes, created_at, updated_at)\n"
                    f"VALUES (uuid_generate_v4(), '{user_id}', '{name}', {amount:.2f}, 'expense', '{category}', '{date_str}', 'one-time', 'Importado desde Excel - RegistroIngresosEgresos_2026.xls (Egresos)', NOW(), NOW());\n"
                )
                count += 1

        print(f"\n✅ Successfully generated SQL file: {output_file}", file=sys.stderr)
        print(f"📊 Total records inserted: {count}", file=sys.stderr)

    except Exception as e:
        print(f"❌ Error: {e}", file=sys.stderr)
        import traceback
        traceback.print_exc(file=sys.stderr)
        sys.exit(1)

if __name__ == '__main__':
    import_egresos_to_sql()
