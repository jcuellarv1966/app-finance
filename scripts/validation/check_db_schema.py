import os
from supabase import create_client

def get_supabase_client():
    url = "https://app-finance-supabase.educadigital.cloud"
    key = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3NzQ3NTE5NDcsImV4cCI6MTg5MzQ1NjAwMCwicm9sZSI6ImFub24iLCJpc3MiOiJzdXBhYmFzZSJ9.BJ2e2_ImPM-UmQ1-4ZFNQbFqwnPKUp0_Cf5ov6QXz0o"
    return create_client(url, key)

supabase = get_supabase_client()
response = supabase.table('transactions').select('*').limit(10).execute()
print(f"Total found: {len(response.data)}")
for txn in response.data:
    print(f"ID: {txn.get('id')}, Date: {txn.get('date')}, Type: {txn.get('type')}, Category: {txn.get('category')}")
