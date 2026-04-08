#!/usr/bin/env python3
"""
Split large SQL file into smaller parts for Supabase SQL Editor.
Each part will have approximately 500 INSERT statements.
"""

import os

INPUT_FILE = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/017_import_egresos_todos_con_negativos.sql'
OUTPUT_DIR = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/'
INSERTS_PER_FILE = 400

def split_sql_file():
    """Split SQL file into smaller parts."""
    
    print(f"📄 Reading SQL file: {INPUT_FILE}")
    with open(INPUT_FILE, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Extract header (comments at the beginning)
    lines = content.split('\n')
    header_lines = []
    insert_lines = []
    
    in_header = True
    for line in lines:
        if in_header and (line.startswith('--') or line.strip() == ''):
            header_lines.append(line)
        elif line.strip().startswith('INSERT'):
            in_header = False
            insert_lines.append(line)
        elif in_header:
            header_lines.append(line)
        else:
            # This is part of an INSERT statement (continuation)
            insert_lines[-1] += '\n' + line if insert_lines else line
    
    # Group INSERTs (each INSERT can span multiple lines)
    inserts = []
    current_insert = []
    in_insert = False
    
    for line in lines:
        if line.strip().startswith('INSERT'):
            if current_insert:
                inserts.append('\n'.join(current_insert))
            current_insert = [line]
            in_insert = True
        elif in_insert:
            current_insert.append(line)
            if line.strip().endswith(');'):
                inserts.append('\n'.join(current_insert))
                current_insert = []
                in_insert = False
    
    if current_insert:
        inserts.append('\n'.join(current_insert))
    
    print(f"✅ Found {len(inserts)} INSERT statements")
    
    # Split into parts
    num_parts = (len(inserts) + INSERTS_PER_FILE - 1) // INSERTS_PER_FILE
    print(f"📋 Splitting into {num_parts} parts ({INSERTS_PER_FILE} INSERTs each)")
    
    header_content = '\n'.join(header_lines)
    
    for i in range(num_parts):
        start_idx = i * INSERTS_PER_FILE
        end_idx = min((i + 1) * INSERTS_PER_FILE, len(inserts))
        part_inserts = inserts[start_idx:end_idx]
        
        # Create part content
        part_content = header_content + "\n\n"
        part_content += f"-- PART {i+1} OF {num_parts}\n"
        part_content += f"-- INSERTs {start_idx+1} to {end_idx}\n\n"
        part_content += '\n'.join(part_inserts)
        
        # Write part file
        part_filename = f"017_import_egresos_todos_con_negativos_part{i+1}_of_{num_parts}.sql"
        part_path = os.path.join(OUTPUT_DIR, part_filename)
        
        with open(part_path, 'w', encoding='utf-8') as f:
            f.write(part_content)
        
        print(f"  ✓ Created: {part_filename} ({len(part_inserts)} INSERTs)")
    
    # Create master script
    master_content = f"""-- ============================================
-- MASTER SCRIPT: Import all Egresos parts
-- ============================================
-- Generated: {__import__('datetime').datetime.now().strftime('%Y-%m-%d %H:%M:%S')}
--
-- IMPORTANT: This script references the split parts.
-- Execute each part in order:
--
-- 1. 015_import_egresos_desde_fila5_part1_of_{num_parts}.sql
-- 2. 015_import_egresos_desde_fila5_part2_of_{num_parts}.sql
-- 3. ... (continue in order)
-- {num_parts}. 015_import_egresos_desde_fila5_part{num_parts}_of_{num_parts}.sql
--
-- URL: https://app-finance-supabase.educadigital.cloud/project/default/sql/18113
-- ============================================

-- Run each part separately in the SQL Editor
-- Copy and paste each part file content one by one

"""
    
    master_path = os.path.join(OUTPUT_DIR, '017_import_egresos_todos_con_negativos_MASTER.sql')
    with open(master_path, 'w', encoding='utf-8') as f:
        f.write(master_content)
    
    print(f"\n✅ Created master script: 017_import_egresos_todos_con_negativos_MASTER.sql")
    print(f"\n📋 EXECUTION ORDER:")
    for i in range(1, num_parts + 1):
        print(f"   {i}. 017_import_egresos_todos_con_negativos_part{i}_of_{num_parts}.sql")
    
    print(f"\n⚠️  IMPORTANT:")
    print(f"   1. Replace 'ad25f1b8-2247-45b4-9b12-e6991fb71899' with your User ID in ALL parts")
    print(f"   2. Execute parts in order (1, 2, 3, ..., {num_parts})")
    print(f"   3. Wait for each part to complete before running the next")


if __name__ == '__main__':
    split_sql_file()
