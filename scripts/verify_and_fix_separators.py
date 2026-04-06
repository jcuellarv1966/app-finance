#!/usr/bin/env python3
"""
Verify and fix Concept field to ensure it contains:
"Category Name - Additional details"

If Concept contains an official category name but is missing " - ",
add the " - " separator between category and remaining text.
"""

import xlrd
import re

EXCEL_FILE = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'Egresos'
START_ROW = 4
END_ROW = 5134

# Official expense categories from Categories.csv (sorted by length descending for matching)
OFFICIAL_CATEGORIES = [
    'Articulos Personales para Terceros',
    'Transportes Interprovinciales',
    'Equipos, Perifericos y Accesorios',
    'Habilitacion de Infraestructura',
    'Devolucion de Prestamos',
    'Costos por Envios de Dinero',
    'Pago de Servicios Publicos',
    'Materiales de Limpieza',
    'Materiales de Oficina',
    'Materiales Educativos',
    'Prestamos a Terceros',
    'Propaganda y Publicidad',
    'Resarcimiento para Terceros',
    'Servicios de Lavanderia',
    'Ajuste por Diferencia',
    'Alquileres de Inmuebles',
    'Compra de 01 Balon de Gas',
    'Articulos Personales',
    'Cambio de Divisas',
    'Combustibles',
    'Comida',
    'Compras',
    'Corte de Pelo',
    'Depositos Bancarios',
    'Envios de Dinero',
    'Esparcimiento',
    'Fotocopias',
    'Gastos Medicos',
    'Gastos Varios',
    'Internet',
    'Llamadas Telefonicas',
    'Mascotas',
    'Ocio',
    'Otros',
    'Pago de Remuneraciones',
    'Pasajes',
    'Retiros Bancarios',
    'Ropa y Accesorios',
    'Salud',
    'Servicios',
    'Trámites',
    'Transporte',
    'Tributos por Pagar',
    'Viaticos',
    'Compra de US$',
    'Alquiler',
]

def find_category_in_concept(concept):
    """
    Find if an official category name is at the START of concept text.
    Returns (category_name, has_separator)
    """
    if not concept or not isinstance(concept, str):
        return None, False
    
    concept_stripped = concept.strip()
    concept_lower = concept_stripped.lower()
    
    for category in OFFICIAL_CATEGORIES:
        category_lower = category.lower()
        
        # Check if concept STARTS with category (case-insensitive)
        if concept_lower.startswith(category_lower):
            # Check if " - " exists after the category
            after_category = concept_stripped[len(category):].strip()
            has_separator = after_category.startswith('-') or after_category.startswith(' - ')
            
            return category, has_separator
    
    return None, False

def fix_concept_separator(concept, category):
    """
    Fix Concept to include " - " separator between category and remaining text.
    """
    if not concept or not category:
        return concept, False
    
    # Get text after category
    after_category = concept[len(category):].strip()
    
    # Remove leading dash if present
    if after_category.startswith('-'):
        after_category = after_category[1:].strip()
    
    # Rebuild with proper separator
    if after_category:
        fixed = f"{category} - {after_category}"
        return fixed, True
    else:
        # No additional text, just use category
        return category, False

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
    rows_with_category = 0
    rows_with_separator = 0
    rows_needing_fix = 0
    corrections = []
    
    print("=" * 140)
    print(f"{'Row #':<10} {'Category Found':<40} {'Original Concept':<55} {'Corrected Concept':<55}")
    print("=" * 140)
    
    # Read rows from START_ROW-1 to END_ROW-1 (0-indexed)
    for row_idx in range(START_ROW - 1, min(END_ROW, sheet.nrows)):
        total_rows += 1
        
        # Column B = index 1 (Concept), Column C = index 2 (Amount)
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
        
        concept = concept.strip()
        if not concept:
            continue
        
        # Find category in concept (must be at start)
        category, has_separator = find_category_in_concept(concept)
        
        if not category:
            continue
        
        rows_with_category += 1
        
        if has_separator:
            rows_with_separator += 1
            continue
        
        # Needs fixing
        rows_needing_fix += 1
        fixed_concept, was_fixed = fix_concept_separator(concept, category)
        
        if was_fixed:
            row_num = row_idx + 1
            
            # Display the correction
            cat_display = category if len(category) <= 38 else category[:35] + "..."
            orig_display = concept if len(concept) <= 53 else concept[:50] + "..."
            fixed_display = fixed_concept if len(fixed_concept) <= 53 else fixed_concept[:50] + "..."
            
            print(f"{row_num:<10} {cat_display:<40} {orig_display:<55} {fixed_display:<55}")
            
            corrections.append({
                'row': row_num,
                'category': category,
                'original': concept,
                'corrected': fixed_concept
            })
    
    print("=" * 140)
    
    # Summary
    print(f"\n📊 SUMMARY:")
    print(f"  Total rows processed: {total_rows}")
    print(f"  Rows containing official category: {rows_with_category}")
    print(f"  Rows with ' - ' separator: {rows_with_separator}")
    print(f"  Rows needing fix (missing ' - '): {rows_needing_fix}")
    
    if rows_needing_fix > 0:
        print(f"\n✅ Corrections needed:")
        for correction in corrections[:30]:  # Show first 30
            print(f"  Row {correction['row']}:")
            print(f"    Category: '{correction['category']}'")
            print(f"    Original:  '{correction['original']}'")
            print(f"    Corrected: '{correction['corrected']}'")
            print()
        
        if len(corrections) > 30:
            print(f"  ... and {len(corrections) - 30} more corrections")
    
    # Save detailed report
    report_file = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/EGRESOS_SEPARATOR_CORRECTIONS.md'
    
    with open(report_file, 'w') as f:
        f.write("# Separator Corrections Report\n\n")
        f.write(f"## Summary\n")
        f.write(f"- **Total rows processed**: {total_rows}\n")
        f.write(f"- **Rows containing official category**: {rows_with_category}\n")
        f.write(f"- **Rows with ' - ' separator**: {rows_with_separator}\n")
        f.write(f"- **Rows needing fix (missing ' - ')**: {rows_needing_fix}\n\n")
        
        f.write("## Corrections Needed\n\n")
        f.write("| Row | Category | Original Concept | Corrected Concept |\n")
        f.write("|-----|----------|------------------|-------------------|\n")
        for correction in corrections:
            row = correction['row']
            cat = correction['category'][:30]
            orig = correction['original'][:50]
            corr = correction['corrected'][:50]
            f.write(f"| {row} | {cat} | {orig} | {corr} |\n")
    
    print(f"\n📄 Report saved to: {report_file}")
    
    return corrections

if __name__ == '__main__':
    corrections = main()
