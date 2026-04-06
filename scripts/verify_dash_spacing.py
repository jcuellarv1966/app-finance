#!/usr/bin/env python3
"""
Verify and fix spacing around "-" character in Concept field (column B)
from Egresos sheet of RegistroIngresosEgresos_2026.xls
"""

import xlrd
import re

EXCEL_FILE = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'Egresos'
START_ROW = 4  # A4 (0-indexed: row 3)
END_ROW = 5134  # C5134 (0-indexed: row 5133)

def fix_dash_spacing(text):
    """
    Fix spacing around "-" in text:
    - Ensure exactly ONE space before "-"
    - Ensure exactly ONE space after "-"
    Returns (fixed_text, was_modified)
    """
    if not text or not isinstance(text, str):
        return text, False
    
    original = text
    
    # Find all occurrences of "-" and fix spacing
    # Pattern: look for "-" with any spacing around it
    # We need to handle cases like:
    # "word  -  word" -> "word - word"
    # "word -word" -> "word - word"
    # "word- word" -> "word - word"
    # "word-word" -> "word - word"
    
    # Strategy: split by "-", trim each part, rejoin with " - "
    # But only if "-" is used as a separator (not part of a word)
    
    # First, let's identify if "-" is used as separator
    # by checking if there are spaces around it or if it connects two words
    
    # Use regex to find "-" that acts as separator
    # Pattern: word characters, optional spaces, dash, optional spaces, word characters
    pattern = r'(\S+)\s*-\s*(\S+)'
    
    def replacer(match):
        before = match.group(1).strip()
        after = match.group(2).strip()
        return f"{before} - {after}"
    
    # Apply the fix
    fixed = re.sub(pattern, replacer, text)
    
    # Check if it was modified
    was_modified = (fixed != original)
    
    return fixed, was_modified

def main():
    print(f"Opening Excel file: {EXCEL_FILE}")
    workbook = xlrd.open_workbook(EXCEL_FILE)
    
    print(f"Looking for sheet: {SHEET_NAME}")
    if SHEET_NAME not in [s.name for s in workbook.sheets()]:
        print(f"ERROR: Sheet '{SHEET_NAME}' not found!")
        print(f"Available sheets: {[s.name for s in workbook.sheets()]}")
        return
    
    sheet = workbook.sheet_by_name(SHEET_NAME)
    print(f"Sheet found: {sheet.name} ({sheet.nrows} rows, {sheet.ncols} cols)\n")
    
    # Track statistics
    total_rows = 0
    rows_with_dash = 0
    rows_corrected = []
    corrections_needed = 0
    
    print("=" * 100)
    print(f"{'Row #':<10} {'Original Concept':<60} {'Corrected Concept':<60}")
    print("=" * 100)
    
    # Read rows from START_ROW-1 to END_ROW-1 (0-indexed)
    for row_idx in range(START_ROW - 1, min(END_ROW, sheet.nrows)):
        total_rows += 1
        
        # Column B = index 1 (Concept)
        concept = sheet.cell_value(row_idx, 1) if sheet.ncols > 1 else None
        
        if not concept or not isinstance(concept, str):
            continue
        
        # Check if contains "-"
        if '-' not in concept:
            continue
        
        rows_with_dash += 1
        
        # Fix the spacing
        fixed_concept, was_modified = fix_dash_spacing(concept)
        
        if was_modified:
            corrections_needed += 1
            row_num = row_idx + 1
            
            # Display the correction
            original_display = concept if len(concept) <= 58 else concept[:55] + "..."
            fixed_display = fixed_concept if len(fixed_concept) <= 58 else fixed_concept[:55] + "..."
            
            print(f"{row_num:<10} {original_display:<60} {fixed_display:<60}")
            
            rows_corrected.append({
                'row': row_num,
                'original': concept,
                'corrected': fixed_concept
            })
    
    print("=" * 100)
    
    # Summary
    print(f"\n📊 SUMMARY:")
    print(f"  Total rows processed: {total_rows}")
    print(f"  Rows with '-' in Concept: {rows_with_dash}")
    print(f"  Rows that needed correction: {corrections_needed}")
    print(f"  Rows with correct spacing: {rows_with_dash - corrections_needed}")
    
    if corrections_needed > 0:
        print(f"\n✅ Corrections needed:")
        for correction in rows_corrected:
            print(f"  Row {correction['row']}:")
            print(f"    Original:  '{correction['original']}'")
            print(f"    Corrected: '{correction['corrected']}'")
            print()
    else:
        print(f"\n✅ All rows have correct spacing around '-'")
    
    # Generate corrected CSV or report
    report_file = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-freports/EGRESOS_DASH_CORRECTIONS.md'
    
    import os
    os.makedirs('/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance', exist_ok=True)
    report_file = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/EGRESOS_DASH_CORRECTIONS.md'
    
    with open(report_file, 'w') as f:
        f.write("# Corrections Report: Dash Spacing in Egresos\n\n")
        f.write(f"## Summary\n")
        f.write(f"- **Total rows processed**: {total_rows}\n")
        f.write(f"- **Rows with '-' in Concept**: {rows_with_dash}\n")
        f.write(f"- **Rows corrected**: {corrections_needed}\n")
        f.write(f"- **Rows already correct**: {rows_with_dash - corrections_needed}\n\n")
        
        if corrections_needed > 0:
            f.write("## Corrected Rows\n\n")
            f.write("| Row | Original | Corrected |\n")
            f.write("|-----|----------|-----------|\n")
            for correction in rows_corrected:
                orig = correction['original'].replace('|', '\\|')
                corr = correction['corrected'].replace('|', '\\|')
                f.write(f"| {correction['row']} | {orig} | {corr} |\n")
        
        f.write("\n## Correction Rules Applied\n\n")
        f.write("1. If Concept contains '-': ensure exactly ONE space before '-'\n")
        f.write("2. If Concept contains '-': ensure exactly ONE space after '-'\n")
        f.write("3. Examples:\n")
        f.write("   - 'word  -  word' → 'word - word'\n")
        f.write("   - 'word -word' → 'word - word'\n")
        f.write("   - 'word- word' → 'word - word'\n")
        f.write("   - 'word-word' → 'word - word'\n")
    
    print(f"\n📄 Report saved to: {report_file}")

if __name__ == '__main__':
    main()
