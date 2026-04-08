#!/usr/bin/env python3
"""
Script to validate and map income transaction categories to valid Excel categories.
Maps any non-standard category names to the closest valid category from the Excel file.
"""

import os
import sys
from supabase import create_client, Client
from dotenv import load_dotenv

# Valid income categories from Excel (Consolidado sheet, A4:A9)
VALID_INCOME_CATEGORIES = [
    "Ingresos por Remuneraciones / Intereses Devengados",
    "Alquileres de Locales",
    "TEC DATA - Ingresos x Matriculas y Pensiones",
    "Prestamos de Terceros",
    "Aportes de Terceros"
]

# Common mappings for non-standard categories to valid ones
CATEGORY_MAPPINGS = {
    # Salary/Remuneraciones
    "Sueldo": "Ingresos por Remuneraciones / Intereses Devengados",
    "Salario": "Ingresos por Remuneraciones / Intereses Devengados",
    "Sueldos": "Ingresos por Remuneraciones / Intereses Devengados",
    "Remuneraciones": "Ingresos por Remuneraciones / Intereses Devengados",
    "Remuneracion": "Ingresos por Remuneraciones / Intereses Devengados",
    "Sueldo Neto": "Ingresos por Remuneraciones / Intereses Devengados",
    "Ingresos por Salarios": "Ingresos por Remuneraciones / Intereses Devengados",
    "Ingresos por Sueldos": "Ingresos por Remuneraciones / Intereses Devengados",
    "Intereses Devengados": "Ingresos por Remuneraciones / Intereses Devengados",
    "Intereses": "Ingresos por Remuneraciones / Intereses Devengados",
    
    # Alquileres
    "Alquiler": "Alquileres de Locales",
    "Rentas": "Alquileres de Locales",
    "Renta": "Alquileres de Locales",
    "Alquiler de Local": "Alquileres de Locales",
    "Renta de Local": "Alquileres de Locales",
    
    # TEC DATA
    "Matricula": "TEC DATA - Ingresos x Matriculas y Pensiones",
    "Matriculas": "TEC DATA - Ingresos x Matriculas y Pensiones",
    "Pensiones": "TEC DATA - Ingresos x Matriculas y Pensiones",
    "Pension": "TEC DATA - Ingresos x Matriculas y Pensiones",
    "Ingresos por Matriculas": "TEC DATA - Ingresos x Matriculas y Pensiones",
    "Ingresos por Pensiones": "TEC DATA - Ingresos x Matriculas y Pensiones",
    "TEC DATA": "TEC DATA - Ingresos x Matriculas y Pensiones",
    "Matricula y Pensiones": "TEC DATA - Ingresos x Matriculas y Pensiones",
    
    # Prestamos
    "Prestamo": "Prestamos de Terceros",
    "Prestamos": "Prestamos de Terceros",
    "Prestamo de Tercero": "Prestamos de Terceros",
    "Prestamos Bancarios": "Prestamos de Terceros",
    "Credito": "Prestamos de Terceros",
    "Creditos": "Prestamos de Terceros",
    
    # Aportes
    "Aporte": "Aportes de Terceros",
    "Aportes": "Aportes de Terceros",
    "Aporte de Tercero": "Aportes de Terceros",
    "Donacion": "Aportes de Terceros",
    "Donaciones": "Aportes de Terceros",
    "Capital": "Aportes de Terceros",
    "Inversion": "Aportes de Terceros",
}


def get_supabase_client():
    """Initialize Supabase client."""
    load_dotenv()
    
    url = "https://app-finance-supabase.educadigital.cloud"
    key = os.getenv("SUPABASE_KEY")
    
    if not key:
        # Fallback to hardcoded key for production
        key = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3NzQ3NTE5NDcsImV4cCI6MTg5MzQ1NjAwMCwicm9sZSI6ImFub24iLCJpc3MiOiJzdXBhYmFzZSJ9.BJ2e2_ImPM-UmQ1-4ZFNQbFqwnPKUp0_Cf5ov6QXz0o"
    
    return create_client(url, key)


def normalize_category(category):
    """
    Map a non-standard category to a valid one.
    Returns (valid_category, was_mapped) tuple.
    """
    if not category or category == 'NULL':
        return None, False
    
    # Check if already valid
    if category in VALID_INCOME_CATEGORIES:
        return category, False
    
    # Check exact match in mappings
    if category in CATEGORY_MAPPINGS:
        return CATEGORY_MAPPINGS[category], True
    
    # Check case-insensitive match
    category_lower = category.lower()
    for key, value in CATEGORY_MAPPINGS.items():
        if key.lower() == category_lower:
            return value, True
    
    # Check if any valid category contains keywords from the input
    keywords = category_lower.split()
    for valid_cat in VALID_INCOME_CATEGORIES:
        valid_lower = valid_cat.lower()
        for keyword in keywords:
            if len(keyword) > 3 and keyword in valid_lower:
                return valid_cat, True
    
    # No match found
    return None, False


def validate_and_map_categories(transactions, dry_run=True):
    """
    Validate and map categories for a list of transactions.
    Returns a list of updates needed.
    """
    updates = []
    
    for txn in transactions:
        old_category = txn.get('category', 'NULL')
        new_category, was_mapped = normalize_category(old_category)
        
        if new_category and new_category != old_category:
            updates.append({
                'id': txn['id'],
                'old_category': old_category,
                'new_category': new_category,
                'description': txn.get('description', ''),
                'date': txn.get('date', ''),
                'amount': txn.get('amount', 0)
            })
        elif not new_category and old_category and old_category != 'NULL':
            updates.append({
                'id': txn['id'],
                'old_category': old_category,
                'new_category': None,
                'description': txn.get('description', ''),
                'date': txn.get('date', ''),
                'amount': txn.get('amount', 0),
                'warning': 'No valid mapping found'
            })
    
    return updates


def update_transaction_category(supabase, transaction_id, new_category):
    """Update a single transaction's category in the database."""
    response = supabase.table('transactions').update({
        'category': new_category
    }).eq('id', transaction_id).execute()
    return response.data


def main():
    """Main function to validate and update income transaction categories."""
    import argparse
    
    parser = argparse.ArgumentParser(description='Validate and map income transaction categories')
    parser.add_argument('--dry-run', action='store_true', help='Show what would be updated without making changes')
    parser.add_argument('--date-from', type=str, help='Filter transactions from this date (YYYY-MM-DD)')
    parser.add_argument('--all', action='store_true', help='Process all income transactions regardless of date')
    args = parser.parse_args()
    
    supabase = get_supabase_client()
    
    # Build query
    query = supabase.table('transactions').select('*').eq('type', 'income')
    
    if args.date_from:
        query = query.gte('date', args.date_from)
    elif not args.all:
        # Default: from April 2026
        query = query.gte('date', '2026-04-01')
    
    response = query.execute()
    
    if not response.data:
        print("No income transactions found matching the criteria.")
        return
    
    transactions = response.data
    print(f"Found {len(transactions)} income transactions to validate.\n")
    
    # Validate categories
    updates = validate_and_map_categories(transactions, dry_run=args.dry_run)
    
    if not updates:
        print("All categories are already valid. No updates needed.")
        return
    
    # Print summary
    print("=" * 80)
    print("CATEGORY MAPPING REPORT")
    print("=" * 80)
    
    valid_updates = [u for u in updates if u.get('new_category')]
    warnings = [u for u in updates if u.get('warning')]
    
    if valid_updates:
        print(f"\n✓ {len(valid_updates)} transactions will be updated with mapped categories:")
        print("-" * 80)
        for update in valid_updates:
            print(f"  ID: {update['id']}")
            print(f"  Date: {update['date']}")
            print(f"  Description: {update['description']}")
            print(f"  Old Category: {update['old_category']}")
            print(f"  New Category: {update['new_category']}")
            print(f"  Amount: S/ {update['amount']}")
            print("-" * 80)
    
    if warnings:
        print(f"\n⚠ {len(warnings)} transactions have no valid mapping:")
        print("-" * 80)
        for warning in warnings:
            print(f"  ID: {warning['id']}")
            print(f"  Date: {warning['date']}")
            print(f"  Description: {warning['description']}")
            print(f"  Category: {warning['old_category']}")
            print(f"  ⚠ Warning: {warning['warning']}")
            print("-" * 80)
    
    # Perform updates if not dry run
    if not args.dry_run:
        print(f"\n{'=' * 80}")
        print("UPDATING TRANSACTIONS...")
        print("=" * 80)
        
        success_count = 0
        for update in valid_updates:
            try:
                result = update_transaction_category(
                    supabase,
                    update['id'],
                    update['new_category']
                )
                if result:
                    success_count += 1
                    print(f"✓ Updated transaction {update['id']}: {update['old_category']} → {update['new_category']}")
                else:
                    print(f"✗ Failed to update transaction {update['id']}")
            except Exception as e:
                print(f"✗ Error updating transaction {update['id']}: {str(e)}")
        
        print(f"\n{'=' * 80}")
        print(f"Update complete: {success_count}/{len(valid_updates)} transactions updated successfully")
        
        if warnings:
            print(f"\n⚠ {len(warnings)} transactions still need manual review (no valid mapping found)")
    else:
        print(f"\n{'=' * 80}")
        print("DRY RUN - No changes were made to the database.")
        print("Remove --dry-run flag to apply these changes.")


if __name__ == "__main__":
    main()
