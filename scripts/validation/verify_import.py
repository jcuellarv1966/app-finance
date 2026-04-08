#!/usr/bin/env python3
"""Verificar registros en finance_transactions"""

import requests
import sys

SUPABASE_URL = 'https://app-finance-supabase.educadigital.cloud'
SUPABASE_KEY = sys.argv[1]
USER_EMAIL = 'jcuellarv1966@gmail.com'

HEADERS = {
    'apikey': SUPABASE_KEY,
    'Authorization': f'Bearer {SUPABASE_KEY}',
}

# Obtener user_id
url = f"{SUPABASE_URL}/rest/v1/profiles?email=eq.{USER_EMAIL}"
resp = requests.get(url, headers=HEADERS)
user_id = resp.json()[0]['id']

# Contar total
url = f"{SUPABASE_URL}/rest/v1/finance_transactions?user_id=eq.{user_id}&select=id"
resp = requests.get(url, headers=HEADERS)
total = len(resp.json()) if resp.status_code == 200 else 0

# Contar por tipo
url = f"{SUPABASE_URL}/rest/v1/finance_transactions?user_id=eq.{user_id}&select=tipo_transaccion"
resp = requests.get(url, headers=HEADERS)
data = resp.json()
cargos = sum(1 for r in data if r.get('tipo_transaccion') == 'Cargo')
abonos = sum(1 for r in data if r.get('tipo_transaccion') == 'Abono')

# Contar por categoría
url = f"{SUPABASE_URL}/rest/v1/finance_transactions?user_id=eq.{user_id}&select=categoria"
resp = requests.get(url, headers=HEADERS)
data = resp.json()
categorias = {}
for r in data:
    cat = r.get('categoria', 'Sin categoría')
    categorias[cat] = categorias.get(cat, 0) + 1

print("=" * 60)
print("RESUMEN DE finance_transactions")
print("=" * 60)
print(f"Total registros: {total}")
print(f"  Cargos: {cargos}")
print(f"  Abonos: {abonos}")
print(f"\nCategorías ({len(categorias)}):")
for cat, count in sorted(categorias.items(), key=lambda x: x[1], reverse=True):
    print(f"  {cat}: {count}")
print("=" * 60)
