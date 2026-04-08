#!/usr/bin/env python3
"""
Split the large import_egresos.sql file into smaller chunks
that can be executed in Supabase SQL Editor
"""

INPUT_FILE = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/import_egresos.sql'
OUTPUT_DIR = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/sql_chunks'
MAX_RECORDS_PER_CHUNK = 200  # ~600 lines per chunk (3 lines per INSERT)

import os

def split_sql_file():
    os.makedirs(OUTPUT_DIR, exist_ok=True)
    
    with open(INPUT_FILE, 'r') as f:
        lines = f.readlines()
    
    # Extract header and INSERT statements
    header_lines = []
    insert_lines = []
    
    in_header = True
    for line in lines:
        if line.strip().startswith('INSERT INTO'):
            in_header = False
            insert_lines.append(line)
        elif not in_header:
            # Skip everything after INSERTs (COMMIT, verification queries, etc.)
            pass
        else:
            header_lines.append(line)
    
    print(f"Total INSERT statements: {len(insert_lines)}")
    print(f"Header lines: {len(header_lines)}")
    
    # Split into chunks
    chunk_num = 1
    for i in range(0, len(insert_lines), MAX_RECORDS_PER_CHUNK):
        chunk_inserts = insert_lines[i:i + MAX_RECORDS_PER_CHUNK]
        
        chunk_file = os.path.join(OUTPUT_DIR, f'import_egresos_part_{chunk_num:03d}.sql')
        
        with open(chunk_file, 'w') as f:
            # Write header with modified comment
            f.write(f"-- Part {chunk_num}: Records {i+1} to {i+len(chunk_inserts)}\n")
            f.write("BEGIN;\n\n")
            
            # Write INSERT statements
            for insert in chunk_inserts:
                f.write(insert)
            
            # Write footer
            f.write("\nCOMMIT;\n")
        
        print(f"Created {chunk_file} with {len(chunk_inserts)} records")
        chunk_num += 1
    
    # Create a master script
    master_file = os.path.join(OUTPUT_DIR, 'README_execute.md')
    with open(master_file, 'w') as f:
        f.write("# Execute SQL Chunks in Order\n\n")
        f.write("Execute these files in Supabase SQL Editor in order:\n\n")
        for i in range(1, chunk_num):
            f.write(f"{i}. `import_egresos_part_{i:03d}.sql`\n")
        f.write(f"\nTotal files: {chunk_num - 1}\n")
        f.write(f"Total records: {len(insert_lines)}\n")
    
    print(f"\nCreated {chunk_num - 1} chunk files")
    print(f"See {master_file} for execution order")

if __name__ == '__main__':
    split_sql_file()
