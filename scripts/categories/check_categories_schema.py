#!/usr/bin/env python3
"""Verificar estructura de categories"""

import requests
import sys

SUPABASE_URL = 'https://app-finance-supabase.educadigital.cloud'
SUPABASE_KEY = sys.argv[1]

HEADERS = {
    'apikey': SUPABASE_KEY,
    'Authorization': f'Bearer {SUPABASE_KEY}',
}

# Obtener un registro existente para ver estructura
url = f"{SUPABASE_URL}/rest/v1/categories?select=*&limit=1"
response = requests.get(url, headers=HEADERS)

if response.status_code == 200:
    data = response.json()
    if data:
        print("Estructura de categories:")
        print(f"Columnas: {list(data[0].keys())}")
        print(f"\nPrimer registro:")
        for k, v in data[0].items():
            print(f"  {k}: {v}")
else:
    print(f"Error: {response.text}")
