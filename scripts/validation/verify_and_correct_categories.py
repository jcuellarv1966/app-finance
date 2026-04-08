#!/usr/bin/env python3
"""
Verify and correct expense transaction categories in Supabase.
This script connects to Supabase REST API and:
1. Fetches all expense transactions
2. Fetches all expense categories
3. Identifies mismatches
4. Auto-corrects case-insensitive mismatches
5. Reports transactions needing manual intervention
"""

import os
import requests
from dotenv import load_dotenv
from collections import defaultdict

# Load environment variables
load_dotenv('.env.production')

SUPABASE_URL = os.getenv('VITE_SUPABASE_URL')
SUPABASE_KEY = os.getenv('VITE_SUPABASE_ANON_KEY')

if not SUPABASE_URL or not SUPABASE_KEY:
    print("❌ Missing Supabase configuration in .env.production")
    exit(1)

HEADERS = {
    'apikey': SUPABASE_KEY,
    'Authorization': f'Bearer {SUPABASE_KEY}',
    'Content-Type': 'application/json',
    'Prefer': 'return=representation'
}

def fetch_expense_transactions():
    """Fetch all expense transactions"""
    print("📊 Fetching all expense transactions...")
    url = f"{SUPABASE_URL}/rest/v1/transactions"
    params = {
        'type': 'eq.expense',
        'order': 'date.desc'
    }
    
    response = requests.get(url, headers=HEADERS, params=params)
    response.raise_for_status()
    transactions = response.json()
    
    print(f"✅ Found {len(transactions)} expense transactions\n")
    return transactions

def fetch_categories_by_user():
    """Fetch all expense categories grouped by user"""
    print("📂 Fetching expense categories...")
    url = f"{SUPABASE_URL}/rest/v1/categories"
    params = {
        'type': 'eq.expense'
    }
    
    response = requests.get(url, headers=HEADERS, params=params)
    response.raise_for_status()
    categories = response.json()
    
    # Group by user_id
    categories_by_user = defaultdict(list)
    for cat in categories:
        categories_by_user[cat['user_id']].append(cat['name'])
    
    print(f"✅ Found {len(categories)} expense categories across {len(categories_by_user)} users\n")
    return categories_by_user

def verify_categories(transactions, categories_by_user):
    """Verify transaction categories and identify mismatches"""
    print("=" * 80)
    print("🔍 VERIFYING CATEGORIES")
    print("=" * 80 + "\n")
    
    mismatched = []
    matched_count = 0
    
    for trans in transactions:
        user_id = trans['user_id']
        category = trans['category']
        user_cats = categories_by_user.get(user_id, [])
        
        # Check exact match
        if category in user_cats:
            matched_count += 1
            continue
        
        # Check case-insensitive match
        matched_cat = None
        for cat in user_cats:
            if cat.lower().strip() == category.lower().strip():
                matched_cat = cat
                break
        
        mismatched.append({
            'id': trans['id'],
            'name': trans['name'],
            'user_id': user_id,
            'current_category': category,
            'suggested_category': matched_cat,
            'date': trans['date'],
            'amount': trans['amount']
        })
        
        print(f"❌ MISMATCH: \"{trans['name']}\"")
        print(f"   Date: {trans['date']}")
        print(f"   Current category: \"{category}\"")
        print(f"   Has case-insensitive match: {'YES' if matched_cat else 'NO'}")
        if matched_cat:
            print(f"   Suggested category: \"{matched_cat}\"")
        print()
    
    print("=" * 80)
    print(f"📊 VERIFICATION SUMMARY:")
    print(f"   Total expense transactions: {len(transactions)}")
    print(f"   Correct categories: {matched_count}")
    print(f"   Mismatched categories: {len(mismatched)}")
    print("=" * 80 + "\n")
    
    return mismatched

def correct_categories(mismatched_transactions):
    """Auto-correct mismatched categories"""
    if not mismatched_transactions:
        print("✅ All expense transactions have correct categories! No corrections needed.")
        return
    
    correctable = [t for t in mismatched_transactions if t['suggested_category']]
    not_correctable = [t for t in mismatched_transactions if not t['suggested_category']]
    
    print("=" * 80)
    print("🔧 CORRECTING CATEGORIES")
    print("=" * 80 + "\n")
    
    corrected_count = 0
    error_count = 0
    
    for trans in correctable:
        url = f"{SUPABASE_URL}/rest/v1/transactions?id=eq.{trans['id']}"
        payload = {'category': trans['suggested_category']}
        
        response = requests.patch(url, headers=HEADERS, json=payload)
        
        if response.status_code == 200 or response.status_code == 204:
            print(f"✅ CORRECTED: \"{trans['name']}\"")
            print(f"   From: \"{trans['current_category']}\" → To: \"{trans['suggested_category']}\"\n")
            corrected_count += 1
        else:
            print(f"❌ ERROR updating \"{trans['name']}\": {response.text}\n")
            error_count += 1
    
    print("=" * 80)
    print(f"✅ CORRECTION SUMMARY:")
    print(f"   Successfully corrected: {corrected_count}")
    print(f"   Errors: {error_count}")
    print(f"   Requires manual intervention: {len(not_correctable)}")
    print("=" * 80 + "\n")
    
    if not_correctable:
        print("⚠️  TRANSACTIONS REQUIRING MANUAL INTERVENTION:")
        for trans in not_correctable:
            print(f"   - \"{trans['name']}\" (Date: {trans['date']}, Category: \"{trans['current_category']}\")")
        print()

def main():
    print("🔍 Starting category verification and correction...\n")
    
    try:
        # Fetch data
        transactions = fetch_expense_transactions()
        if not transactions:
            print("ℹ️  No expense transactions found. Exiting.")
            return
        
        categories_by_user = fetch_categories_by_user()
        
        # Verify
        mismatched = verify_categories(transactions, categories_by_user)
        
        # Correct
        correct_categories(mismatched)
        
        print("=" * 80)
        print("✅ Category verification and correction completed!")
        print("=" * 80)
        
    except requests.exceptions.RequestException as e:
        print(f"❌ Network error: {e}")
        exit(1)
    except Exception as e:
        print(f"❌ Unexpected error: {e}")
        exit(1)

if __name__ == '__main__':
    main()
