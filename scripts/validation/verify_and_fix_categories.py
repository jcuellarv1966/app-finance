#!/usr/bin/env python3
"""
Verify and fix category extraction from Concept field.
The text before " - " must exactly match an official expense category.
"""

import xlrd
import re

EXCEL_FILE = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'Egresos'
START_ROW = 4
END_ROW = 5134

# Official expense categories from Categories.csv
OFFICIAL_CATEGORIES = {
    'Ajuste por Diferencia',
    'Alquiler',
    'Alquileres de Inmuebles',
    'Articulos Personales',
    'Articulos Personales para Terceros',
    'Cambio de Divisas',
    'Combustibles',
    'Comida',
    'Compra de 01 Balon de Gas',
    'Compra de US$',
    'Compras',
    'Corte de Pelo',
    'Costos por Envios de Dinero',
    'Depositos Bancarios',
    'Devolucion de Prestamos',
    'Envios de Dinero',
    'Equipos, Perifericos y Accesorios',
    'Esparcimiento',
    'Fotocopias',
    'Gastos Medicos',
    'Gastos Varios',
    'Habilitacion de Infraestructura',
    'Internet',
    'Llamadas Telefonicas',
    'Mascotas',
    'Materiales de Limpieza',
    'Materiales de Oficina',
    'Materiales Educativos',
    'Ocio',
    'Otros',
    'Pago de Remuneraciones',
    'Pago de Servicios Publicos',
    'Pasajes',
    'Prestamos a Terceros',
    'Propaganda y Publicidad',
    'Resarcimiento para Terceros',
    'Retiros Bancarios',
    'Ropa y Accesorios',
    'Salud',
    'Servicios',
    'Servicios de Lavanderia',
    'Trámites',
    'Transporte',
    'Transportes Interprovinciales',
    'Tributos por Pagar',
    'Viaticos',
}

def fix_dash_spacing(text):
    """Fix spacing around "-" in text"""
    if not text or not isinstance(text, str):
        return text
    pattern = r'(\S+)\s*-\s*(\S+)'
    def replacer(match):
        before = match.group(1).strip()
        after = match.group(2).strip()
        return f"{before} - {after}"
    return re.sub(pattern, replacer, text)

def extract_category_from_concept(concept):
    """
    Extract category from concept text.
    If contains " - ", text before it is the category.
    Otherwise, entire concept is the category.
    """
    if not concept or not isinstance(concept, str):
        return None
    
    concept = concept.strip()
    if not concept:
        return None
    
    # Fix spacing first
    concept = fix_dash_spacing(concept)
    
    if ' - ' in concept:
        # Extract text before first " - "
        dash_pos = concept.find(' - ')
        extracted = concept[:dash_pos].strip()
    else:
        extracted = concept.strip()
    
    return extracted

def find_best_match(extracted_category, official_categories):
    """
    Find the best matching official category for an extracted category.
    Returns the matched category or None if no match found.
    """
    if not extracted_category:
        return None
    
    # Exact match
    if extracted_category in official_categories:
        return extracted_category
    
    # Try case-insensitive match
    extracted_lower = extracted_category.lower()
    for official in official_categories:
        if official.lower() == extracted_lower:
            return official
    
    # Try prefix match (extracted starts with official or vice versa)
    for official in official_categories:
        official_lower = official.lower()
        if extracted_lower.startswith(official_lower) or official_lower.startswith(extracted_lower):
            return official
    
    # Try removing trailing spaces/punctuation
    cleaned = extracted_category.strip(' .,;:')
    if cleaned in official_categories:
        return cleaned
    
    # Try matching first word
    first_word = extracted_category.split()[0].lower() if extracted_category.split() else ''
    for official in official_categories:
        if official.lower().startswith(first_word) and len(first_word) > 3:
            return official
    
    return None

def main():
    print(f"Opening Excel file: {EXCEL_FILE}")
    workbook = xlrd.open_workbook(EXCEL_FILE)
    
    print(f"Looking for sheet: {SHEET_NAME}")
    if SHEET_NAME not in [s.name for s in workbook.sheets()]:
        print(f"ERROR: Sheet '{SHEET_NAME}' not found!")
        return
    
    sheet = workbook.sheet_by_name(SHEET_NAME)
    print(f"Sheet found: {sheet.name} ({sheet.nrows} rows, {sheet.ncols} cols)\n")
    
    # Track statistics
    total_rows = 0
    rows_with_dash = 0
    rows_without_dash = 0
    exact_matches = 0
    corrections_needed = 0
    corrections = []
    
    print("=" * 120)
    print(f"{'Row #':<10} {'Extracted Category':<45} {'Official Category':<45} {'Status':<15}")
    print("=" * 120)
    
    # Read rows from START_ROW-1 to END_ROW-1 (0-indexed)
    for row_idx in range(START_ROW - 1, min(END_ROW, sheet.nrows)):
        total_rows += 1
        
        # Column B = index 1 (Concept)
        concept = sheet.cell_value(row_idx, 1) if sheet.ncols > 1 else None
        amount = sheet.cell_value(row_idx, 2) if sheet.ncols > 2 else None
        
        if not concept or not isinstance(concept, str):
            continue
        
        # Skip empty/zero amounts
        try:
            amt = float(str(amount).replace(',', '')) if amount else 0
            if amt == 0:
                continue
        except (ValueError, TypeError):
            continue
        
        # Fix spacing
        concept = fix_dash_spacing(concept)
        
        # Extract category
        extracted = extract_category_from_concept(concept)
        if not extracted:
            continue
        
        if ' - ' in concept:
            rows_with_dash += 1
        else:
            rows_without_dash += 1
        
        # Check if matches official category
        if extracted in OFFICIAL_CATEGORIES:
            exact_matches += 1
            continue
        
        # Try to find best match
        best_match = find_best_match(extracted, OFFICIAL_CATEGORIES)
        
        if best_match and best_match != extracted:
            corrections_needed += 1
            row_num = row_idx + 1
            
            # Only show first 30 corrections in detail
            if corrections_needed <= 30:
                extracted_display = extracted if len(extracted) <= 43 else extracted[:40] + "..."
                match_display = best_match if len(best_match) <= 43 else best_match[:40] + "..."
                print(f"{row_num:<10} {extracted_display:<45} {match_display:<45} {'CORRECTED':<15}")
            
            corrections.append({
                'row': row_num,
                'concept_original': concept,
                'extracted_wrong': extracted,
                'category_correct': best_match
            })
    
    print("=" * 120)
    
    # Summary
    print(f"\n📊 SUMMARY:")
    print(f"  Total rows with non-zero amount: {total_rows}")
    print(f"  Rows with ' - ' in Concept: {rows_with_dash}")
    print(f"  Rows without ' - ' in Concept: {rows_without_dash}")
    print(f"  Rows with correct category extraction: {exact_matches}")
    print(f"  Rows needing correction: {corrections_needed}")
    
    if corrections_needed > 0:
        print(f"\n✅ Corrections needed:")
        for correction in corrections[:20]:  # Show first 20
            print(f"  Row {correction['row']}:")
            print(f"    Extracted (wrong): '{correction['extracted_wrong']}'")
            print(f"    Correct category:  '{correction['category_correct']}'")
            print(f"    Concept: '{correction['concept_original'][:80]}...'")
            print()
        
        if len(corrections) > 20:
            print(f"  ... and {len(corrections) - 20} more corrections")
    
    # Save detailed report
    report_file = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/EGRESOS_CATEGORY_CORRECTIONS.md'
    
    with open(report_file, 'w') as f:
        f.write("# Category Corrections Report\n\n")
        f.write(f"## Summary\n")
        f.write(f"- **Total rows processed**: {total_rows}\n")
        f.write(f"- **Rows with ' - ' in Concept**: {rows_with_dash}\n")
        f.write(f"- **Rows with correct extraction**: {exact_matches}\n")
        f.write(f"- **Rows needing correction**: {corrections_needed}\n\n")
        
        f.write("## Corrections Needed\n\n")
        f.write("| Row | Extracted (Wrong) | Correct Category | Concept Preview |\n")
        f.write("|-----|-------------------|------------------|----------------|\n")
        for correction in corrections:
            row = correction['row']
            extracted = correction['extracted_wrong'][:40]
            correct = correction['category_correct']
            concept_preview = correction['concept_original'][:60]
            f.write(f"| {row} | {extracted} | {correct} | {concept_preview} |\n")
        
        f.write("\n## Official Categories Used\n\n")
        for cat in sorted(OFFICIAL_CATEGORIES):
            f.write(f"- {cat}\n")
    
    print(f"\n📄 Report saved to: {report_file}")
    
    return corrections

if __name__ == '__main__':
    corrections = main()
