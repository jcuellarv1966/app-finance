import os
from supabase import create_client

def get_supabase_client():
    url = "https://app-finance-supabase.educadigital.cloud"
    key = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3NzQ3NTE5NDcsImV4cCI6MTg5MzQ1NjAwMCwicm9sZSI6ImFub24iLCJpc3MiOiJzdXBhYmFzZSJ9.BJ2e2_ImPM-UmQ1-4ZFNQbFqwnPKUp0_Cf5ov6QXz0o"
    return create_client(url, key)

supabase = get_supabase_client()
# Fetch all unique categories for expense transactions from April 2026
response = supabase.table('transactions').select('category').eq('type', 'expense').gte('date', '2026-04-01').execute()
categories = set(item['category'] for item in response.data)

print("UNIQUE EXPENSE CATEGORIES FOUND IN DB (>= 2026-04-01):")
for cat in sorted(categories):
    print(f"- {cat}")
