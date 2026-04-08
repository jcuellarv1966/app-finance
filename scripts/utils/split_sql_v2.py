#!/usr/bin/env python3
"""
Split the large import_egresos.sql file into smaller chunks
that can be executed in Supabase SQL Editor
"""

INPUT_FILE = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/import_egresos.sql'
OUTPUT_DIR = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/sql_chunks'
MAX_RECORDS_PER_CHUNK = 200

import os
import re

def split_sql_file():
    os.makedirs(OUTPUT_DIR, exist_ok=True)
    
    with open(INPUT_FILE, 'r') as f:
        content = f.read()
    
    # Extract header (everything before first INSERT)
    first_insert_match = re.search(r'^(\s*INSERT\s+INTO)', content, re.MULTILINE | re.IGNORECASE)
    if not first_insert_match:
        print("ERROR: No INSERT statements found")
        return
    
    header = content[:first_insert_match.start()]
    inserts_text = content[first_insert_match.start():]
    
    # Split by INSERT statements and reconstruct
    # Each INSERT statement ends with a semicolon
    insert_pattern = r'(INSERT\s+INTO\s+public\.transactions\s+\(.*?\)\s*VALUES\s*\(.*?\);)'
    inserts = re.findall(insert_pattern, inserts_text, re.DOTALL | re.IGNORECASE)
    
    print(f"Total INSERT statements: {len(inserts)}")
    
    # Split into chunks
    chunk_num = 1
    for i in range(0, len(inserts), MAX_RECORDS_PER_CHUNK):
        chunk_inserts = inserts[i:i + MAX_RECORDS_PER_CHUNK]
        
        chunk_file = os.path.join(OUTPUT_DIR, f'import_egresos_part_{chunk_num:03d}.sql')
        
        with open(chunk_file, 'w') as f:
            # Write header
            f.write(f"-- Part {chunk_num}: Records {i+1} to {i+len(chunk_inserts)}\n")
            f.write("BEGIN;\n\n")
            
            # Write INSERT statements separated by newlines
            for idx, insert in enumerate(chunk_inserts):
                f.write(insert)
                if idx < len(chunk_inserts) - 1:
                    f.write("\n\n")
            
            f.write("\n\nCOMMIT;\n")
        
        print(f"✓ {chunk_file}: {len(chunk_inserts)} records")
        chunk_num += 1
    
    total_chunks = chunk_num - 1
    print(f"\n✅ Created {total_chunks} chunk files")
    
    # Create README
    readme_file = os.path.join(OUTPUT_DIR, 'README_execute.md')
    with open(readme_file, 'w') as f:
        f.write("# Import Expenses from Excel - Step by Step Guide\n\n")
        f.write("## Summary\n")
        f.write(f"- **Total records to import**: {len(inserts)} expenses\n")
        f.write("- **Source**: RegistroIngresosEgresos_2026.xls (Sheet: Egresos, Range: A4:C5134)\n")
        f.write(f"- **Files**: {total_chunks} SQL chunk files (~{MAX_RECORDS_PER_CHUNK} records each)\n\n")
        f.write("## Instructions\n\n")
        f.write("### Step 1: Go to Supabase SQL Editor\n")
        f.write("Open: https://app-finance-supabase.educadigital.cloud/project/default/editor/18113\n\n")
        f.write("### Step 2: Execute SQL Chunks in Order\n")
        f.write("Copy and paste each file's content into the SQL Editor **in sequential order**:\n\n")
        for i in range(1, total_chunks + 1):
            f.write(f"{i}. Open `import_egresos_part_{i:03d}.sql` → Copy → Paste in SQL Editor → Run\n")
        f.write("\n**Important**: Execute them in order (001, 002, 003, ...)\n\n")
        f.write("### Step 3: Verify Import\n")
        f.write("After executing all files, run this verification query:\n\n")
        f.write("```sql\n")
        f.write("SELECT \n  COUNT(*) as total_imported,\n  SUM(amount) as total_amount,\n  MIN(date) as earliest_date,\n  MAX(date) as latest_date\n")
        f.write("FROM public.transactions\n")
        f.write("WHERE type = 'expense'\n  AND notes LIKE '%RegistroIngresosEgresos_2026.xls%';\n")
        f.write("```\n\n")
        f.write("## Notes\n")
        f.write("- Each file is wrapped in `BEGIN;` and `COMMIT;` for safe execution\n")
        f.write("- If any chunk fails, you can re-run it without affecting previously imported data\n")
        f.write("- All records have `notes` field containing the source reference for tracking\n")
    
    print(f"📄 See {readme_file} for detailed instructions")

if __name__ == '__main__':
    split_sql_file()
