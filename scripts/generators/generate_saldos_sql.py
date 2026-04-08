#!/usr/bin/env python3
"""
Generate SQL INSERT script for Saldos (Balances) data from Excel file.
Reads from: RegistroIngresosEgresos_2026.xls (Saldos sheet)
Outputs to: supabase/migrations/008_import_saldos_from_excel.sql

Note: This script imports the daily balance records as a reference/historical data.
The saldos_view automatically calculates balances from transactions.
"""

import xlrd
from datetime import datetime
import os

# Configuration
EXCEL_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_Wks_CuellarVJorgeEduardo_Esenciales/_ContabilidadPersonal/RegistroIngresosEgresos_2026.xls'
OUTPUT_PATH = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/008_import_saldos_from_excel.sql'

# IMPORTANT: Replace with your actual Supabase user ID
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'


def escape_string(s):
    """Escape single quotes for SQL."""
    if s is None:
        return ''
    return str(s).replace("'", "''")


def generate_sql():
    """Generate the SQL INSERT script for Saldos."""
    
    # Open Excel workbook
    wb = xlrd.open_workbook(EXCEL_PATH)
    ws = wb.sheet_by_name('Saldos')
    
    # Collect all balance records
    saldos_records = []
    
    # Data starts from row 5 (index 4)
    # Columns: Fecha(0), Ingresos(1), Semanal(2), Acumulado(3), Egresos(4), Semanal(5), Acumulado(6), Saldos(7)
    for row_idx in range(4, ws.nrows):
        fecha_val = ws.cell_value(row_idx, 0)
        ingresos_val = ws.cell_value(row_idx, 1)
        egresos_val = ws.cell_value(row_idx, 4)
        saldo_val = ws.cell_value(row_idx, 7)
        
        # Skip rows without saldo
        if saldo_val in [None, '', 0]:
            continue
        
        # Convert date
        if isinstance(fecha_val, float) and fecha_val > 10000:
            try:
                fecha = xlrd.xldate_as_datetime(fecha_val, wb.datemode)
                fecha_str = fecha.strftime('%Y-%m-%d')
            except:
                continue
        else:
            continue
        
        # Convert amounts (handle floating point precision)
        try:
            ingresos = round(float(ingresos_val), 2) if ingresos_val not in [None, '', 0] else 0.0
            egresos = round(float(egresos_val), 2) if egresos_val not in [None, '', 0] else 0.0
            saldo = round(float(saldo_val), 2)
        except:
            continue
        
        saldos_records.append({
            'date': fecha_str,
            'ingresos': ingresos,
            'egresos': egresos,
            'saldo': saldo
        })
    
    # Generate SQL file
    os.makedirs(os.path.dirname(OUTPUT_PATH), exist_ok=True)
    
    with open(OUTPUT_PATH, 'w', encoding='utf-8') as f:
        f.write("-- SQL Script to import SALDOS (Balances) data from RegistroIngresosEgresos_2026.xls\n")
        f.write(f"-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write("--\n")
        f.write("-- IMPORTANT: Before running this script:\n")
        f.write(f"-- 1. Replace '{USER_ID}' with your actual Supabase user ID (UUID)\n")
        f.write("-- 2. Make sure you are authenticated in Supabase\n")
        f.write("--\n")
        f.write("-- NOTE: This imports historical balance data as reference.\n")
        f.write("-- The saldos_view automatically calculates balances from transactions.\n")
        f.write("--\n")
        f.write("-- Table structure from Saldos sheet:\n")
        f.write("-- Columns: Fecha | Ingresos | Egresos | Saldo\n")
        f.write("\n")
        
        # Create temporary table for imported saldos (optional reference table)
        f.write("-- Optional: Create a table to store imported historical balances\n")
        f.write("-- Uncomment if you want to store this as historical reference\n")
        f.write("\n")
        f.write("-- CREATE TABLE IF NOT EXISTS public.saldos_historical (\n")
        f.write("--   id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,\n")
        f.write("--   user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE NOT NULL,\n")
        f.write("--   fecha DATE NOT NULL,\n")
        f.write("--   ingresos DECIMAL(12, 2) DEFAULT 0,\n")
        f.write("--   egresos DECIMAL(12, 2) DEFAULT 0,\n")
        f.write("--   saldo DECIMAL(12, 2) DEFAULT 0,\n")
        f.write("--   created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()),\n")
        f.write("--   UNIQUE(user_id, fecha)\n")
        f.write("-- );\n")
        f.write("\n")
        
        # Group by month for better organization
        current_month = None
        
        for record in saldos_records:
            month_year = record['date'][:7]  # YYYY-MM
            
            if month_year != current_month:
                current_month = month_year
                f.write(f"\n-- Balances for {current_month}\n")
                f.write("-" * 50 + "\n")
            
            # Insert as historical record (commented out by default)
            f.write("-- INSERT INTO public.saldos_historical (id, user_id, fecha, ingresos, egresos, saldo, created_at)\n")
            f.write("-- VALUES (")
            f.write("uuid_generate_v4(), ")
            f.write(f"'{USER_ID}', ")
            f.write(f"'{record['date']}', ")
            f.write(f"{record['ingresos']:.2f}, ")
            f.write(f"{record['egresos']:.2f}, ")
            f.write(f"{record['saldo']:.2f}, ")
            f.write("NOW()")
            f.write(");\n")
    
    # Print summary
    print(f"✓ SQL script generated successfully!")
    print(f"  Output file: {OUTPUT_PATH}")
    print(f"  Total balance records: {len(saldos_records)}")
    
    if saldos_records:
        print(f"\n  Date range:")
        print(f"    First: {saldos_records[0]['date']} - Saldo: {saldos_records[0]['saldo']}")
        print(f"    Last: {saldos_records[-1]['date']} - Saldo: {saldos_records[-1]['saldo']}")
    
    print(f"\n⚠️  IMPORTANT:")
    print(f"   The SaldosPage component calculates balances automatically from transactions.")
    print(f"   This SQL script creates an OPTIONAL historical reference table.")
    print(f"   You don't need to run this script unless you want to store historical balances.")
    print(f"\n⚠️  To use the historical table:")
    print(f"   1. Uncomment the CREATE TABLE statement in the SQL file")
    print(f"   2. Replace '{USER_ID}' with your actual user ID")
    print(f"   3. Uncomment the INSERT statements")
    print(f"   4. Execute in Supabase SQL Editor")


if __name__ == '__main__':
    generate_sql()
