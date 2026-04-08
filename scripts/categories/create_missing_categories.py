#!/usr/bin/env python3
"""
Script para crear categorías faltantes en Supabase
para los 68 registros omitidos de depósitos.
"""

import requests
import sys

SUPABASE_URL = 'https://app-finance-supabase.educadigital.cloud'
SUPABASE_KEY = sys.argv[1] if len(sys.argv) > 1 else input('Service role key: ')
USER_EMAIL = 'jcuellarv1966@gmail.com'

HEADERS = {
    'apikey': SUPABASE_KEY,
    'Authorization': f'Bearer {SUPABASE_KEY}',
    'Content-Type': 'application/json',
    'Prefer': 'return=representation'
}

# Categorías a crear para los depósitos omitidos
CATEGORIAS_NUEVAS = [
    {
        'name': 'Depositos de Terceros',
        'type': 'income',
        'description': 'Depósitos en cuenta realizados por terceros'
    },
    {
        'name': 'Aportes de Capital',
        'type': 'income',
        'description': 'Depósitos de capital propio o aportes iniciales'
    },
    {
        'name': 'Deposito Plazo Fijo',
        'type': 'expense',
        'description': 'Cuotas para depósito a plazo fijo'
    },
    {
        'name': 'Depositos en Efectivo',
        'type': 'income',
        'description': 'Depósitos en efectivo en cuenta'
    },
]

def get_user_id():
    """Obtener user_id"""
    url = f"{SUPABASE_URL}/rest/v1/profiles?email=eq.{USER_EMAIL}"
    response = requests.get(url, headers=HEADERS)
    if response.status_code == 200:
        data = response.json()
        if data:
            return data[0]['id']
    return None

def get_existing_categories(user_id):
    """Obtener categorías existentes"""
    url = f"{SUPABASE_URL}/rest/v1/categories?user_id=eq.{user_id}"
    response = requests.get(url, headers=HEADERS)
    if response.status_code == 200:
        return [c['name'].lower() for c in response.json()]
    return []

def create_category(user_id, cat_data):
    """Crear una categoría"""
    payload = {
        'user_id': user_id,
        'name': cat_data['name'],
        'type': cat_data['type']
    }
    
    url = f"{SUPABASE_URL}/rest/v1/categories"
    response = requests.post(url, headers=HEADERS, json=payload)
    
    if response.status_code == 201:
        return True
    else:
        print(f"      Detalle: {response.text}")
        return False

def main():
    print("=" * 80)
    print("CREACIÓN DE CATEGORÍAS FALTANTES")
    print("=" * 80)
    
    # 1. Obtener user_id
    print("\n1. Obteniendo user_id...")
    user_id = get_user_id()
    if not user_id:
        print("✗ No se encontró usuario")
        sys.exit(1)
    print(f"   ✓ User ID: {user_id}")
    
    # 2. Obtener categorías existentes
    print("\n2. Verificando categorías existentes...")
    existing = get_existing_categories(user_id)
    print(f"   ✓ Categorías actuales: {len(existing)}")
    
    # 3. Crear categorías nuevas
    print("\n3. Creando categorías nuevas...")
    created = 0
    skipped = 0
    
    for cat in CATEGORIAS_NUEVAS:
        cat_lower = cat['name'].lower()
        if cat_lower in existing:
            print(f"   ⊘ Ya existe: {cat['name']}")
            skipped += 1
        else:
            if create_category(user_id, cat):
                print(f"   ✓ Creada: {cat['name']} ({cat['type']})")
                created += 1
            else:
                print(f"   ✗ Error creando: {cat['name']}")
    
    print("\n" + "=" * 80)
    print("RESUMEN")
    print("=" * 80)
    print(f"   ✓ Creadas: {created}")
    print(f"   ⊘ Ya existían: {skipped}")
    print(f"   Total procesadas: {len(CATEGORIAS_NUEVAS)}")
    print("=" * 80)

if __name__ == '__main__':
    try:
        main()
    except Exception as e:
        print(f"✗ Error: {e}")
        import traceback
        traceback.print_exc()
        sys.exit(1)
