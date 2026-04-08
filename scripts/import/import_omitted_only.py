#!/usr/bin/env python3
"""
Script para importar SÓLO los 68 registros omitidos anteriormente.
Usa las nuevas categorías de depósitos.
"""

import pandas as pd
import requests
import re
import sys
from datetime import datetime

EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'BCP_CtaAhorros_MN'
SUPABASE_URL = 'https://app-finance-supabase.educadigital.cloud'
SUPABASE_KEY = sys.argv[1] if len(sys.argv) > 1 else None
USER_EMAIL = 'jcuellarv1966@gmail.com'

if not SUPABASE_KEY:
    print("Uso: python3 import_omitted_only.py TU_SERVICE_ROLE_KEY")
    sys.exit(1)

HEADERS = {
    'apikey': SUPABASE_KEY,
    'Authorization': f'Bearer {SUPABASE_KEY}',
    'Content-Type': 'application/json',
    'Prefer': 'return=representation'
}

# Mapeo actualizado
CATEGORY_MAPPING = {
    'deposito inicial': 'Aportes de Capital',
    'deposito en efectivo': 'Depositos en Efectivo',
    'deposito en cta ahorros': 'Depositos de Terceros',
    r'deposito.*\d+a.*cuota.*plazo fijo': 'Deposito Plazo Fijo',
    r'deposito.*plazo fijo': 'Deposito Plazo Fijo',
}

def find_category(concepto, available_categories):
    concepto_lower = concepto.lower().strip()
    
    for keyword, category in CATEGORY_MAPPING.items():
        if re.search(keyword, concepto_lower) and category.lower() in available_categories:
            return category
    
    if concepto_lower in available_categories:
        return available_categories[concepto_lower]
    
    for cat_lower, cat_name in available_categories.items():
        if cat_lower in concepto_lower or concepto_lower in cat_lower:
            return cat_name
    
    return None

def parse_date(date_value):
    if pd.isna(date_value):
        return None
    if isinstance(date_value, datetime):
        return date_value.strftime('%Y-%m-%d')
    try:
        return pd.to_datetime(date_value).strftime('%Y-%m-%d')
    except:
        return None

def parse_amount(value):
    if pd.isna(value) or value == '' or value == 'NaN':
        return None
    try:
        return float(str(value).replace(',', ''))
    except:
        return None

def main():
    print("=" * 80)
    print("IMPORTACIÓN DE 68 REGISTROS OMITIDOS")
    print("=" * 80)
    
    # 1. Obtener datos básicos
    print("\n1. Obteniendo información del usuario...")
    url = f"{SUPABASE_URL}/rest/v1/profiles?email=eq.{USER_EMAIL}"
    resp = requests.get(url, headers=HEADERS)
    user_id = resp.json()[0]['id']
    print(f"   ✓ User ID: {user_id}")
    
    # 2. Entidad
    url = f"{SUPABASE_URL}/rest/v1/entidades_financieras?user_id=eq.{user_id}"
    resp = requests.get(url, headers=HEADERS)
    entidad_id = resp.json()[0]['id']
    print(f"   ✓ Entidad ID: {entidad_id}")
    
    # 3. Categorías
    url = f"{SUPABASE_URL}/rest/v1/categories?user_id=eq.{user_id}"
    resp = requests.get(url, headers=HEADERS)
    categories = {c['name'].lower().strip(): c['name'] for c in resp.json()}
    print(f"   ✓ Categorías: {len(categories)}")
    
    # 4. Leer Excel
    print(f"\n2. Leyendo Excel...")
    df = pd.read_excel(EXCEL_FILE, sheet_name=SHEET_NAME, header=None)
    rango = df.iloc[4:2039, 0:5]
    rango.columns = ['fecha', 'concepto', 'cargos', 'abonos', 'saldos']
    
    # 5. Procesar SÓLO los que antes fueron omitidos (cargos sin categoría)
    print("\n3. Procesando registros omitidos...")
    transactions = []
    
    for idx, row in rango.iterrows():
        fecha = parse_date(row['fecha'])
        concepto = str(row['concepto']).strip() if pd.notna(row['concepto']) else ''
        cargos = parse_amount(row['cargos'])
        abonos = parse_amount(row['abonos'])
        saldo = parse_amount(row['saldos'])
        
        if not fecha:
            continue
        
        # Solo procesar cargos (los que antes fueron omitidos)
        if cargos and cargos > 0:
            categoria = find_category(concepto, categories)
            if categoria:  # ¡Ahora sí tiene categoría!
                transactions.append({
                    'user_id': user_id,
                    'entidad_id': entidad_id,
                    'fecha': fecha,
                    'concepto': concepto,
                    'tipo_transaccion': 'Cargo',
                    'monto': cargos,
                    'saldo_contable': saldo or 0,
                    'categoria': categoria
                })
    
    print(f"   ✓ Registros listos para insertar: {len(transactions)}")
    
    if not transactions:
        print("   ⚠ No hay nuevos registros válidos")
        sys.exit(0)
    
    # 6. Insertar
    print(f"\n4. Insertando {len(transactions)} registros...")
    inserted = 0
    batch_size = 50
    
    for i in range(0, len(transactions), batch_size):
        batch = transactions[i:i+batch_size]
        url = f"{SUPABASE_URL}/rest/v1/finance_transactions"
        resp = requests.post(url, headers=HEADERS, json=batch)
        
        if resp.status_code == 201:
            inserted += len(batch)
            print(f"   ✓ Lote {i//batch_size + 1}: {len(batch)} insertados")
        else:
            print(f"   ✗ Error en lote {i//batch_size + 1}: {resp.text}")
    
    # 7. Resumen
    print("\n" + "=" * 80)
    print("RESUMEN FINAL")
    print("=" * 80)
    print(f"   ✓ Insertados: {inserted}")
    print(f"   ✗ Errores: {len(transactions) - inserted}")
    print("=" * 80)

if __name__ == '__main__':
    try:
        main()
    except Exception as e:
        print(f"✗ Error: {e}")
        import traceback
        traceback.print_exc()
        sys.exit(1)
