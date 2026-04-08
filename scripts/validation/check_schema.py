#!/usr/bin/env python3
"""Script para verificar la estructura de la tabla finance_transactions"""

import requests
import sys

SUPABASE_URL = 'https://app-finance-supabase.educadigital.cloud'
SUPABASE_KEY = sys.argv[1] if len(sys.argv) > 1 else input('Service role key: ')

HEADERS = {
    'apikey': SUPABASE_KEY,
    'Authorization': f'Bearer {SUPABASE_KEY}',
}

# Consultar estructura de la tabla
url = f"{SUPABASE_URL}/rest/v1/rpc/get_table_schema"

# Intentar con información de columnas directas
url_columns = f"{SUPABASE_URL}/rest/v1/finance_transactions?select=*&limit=1"

response = requests.get(url_columns, headers=HEADERS)
print(f"Status: {response.status_code}")
if response.status_code == 200:
    data = response.json()
    if data:
        print(f"\nEstructura del primer registro:")
        print(f"Columnas disponibles: {list(data[0].keys())}")
    else:
        print("La tabla está vacía")
else:
    print(f"Error: {response.text}")
