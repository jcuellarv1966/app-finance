#!/usr/bin/env python3
"""
Script SIMPLIFICADO para importar datos de Excel a finance_transactions.

INSTRUCCIONES DE USO:
1. Obtén tu service_role key desde:
   https://app-finance-supabase.educadigital.cloud/project/default/settings/api

2. Ejecuta: python3 import_excel_simple.py TU_SERVICE_ROLE_KEY
"""

import pandas as pd
import requests
import json
import sys
import re
from datetime import datetime

# ═══════════════════════════════════════════════════════════
# CONFIGURACIÓN
# ═══════════════════════════════════════════════════════════

EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'BCP_CtaAhorros_MN'
SUPABASE_URL = 'https://app-finance-supabase.educadigital.cloud'
USER_EMAIL = 'jcuellarv1966@gmail.com'

# Verificar que se proporcionó la clave
if len(sys.argv) < 2:
    print("=" * 80)
    print("ERROR: Se requiere la service_role key de Supabase")
    print("=" * 80)
    print("\nUso: python3 import_excel_simple.py TU_SERVICE_ROLE_KEY")
    print("\nObtén la clave desde:")
    print("https://app-finance-supabase.educadigital.cloud/project/default/settings/api")
    print("\nBusca: 'service_role key' (NO la 'anon key')")
    sys.exit(1)

SUPABASE_KEY = sys.argv[1]

# Headers para las peticiones
HEADERS = {
    'apikey': SUPABASE_KEY,
    'Authorization': f'Bearer {SUPABASE_KEY}',
    'Content-Type': 'application/json',
    'Prefer': 'return=representation'
}

# ═══════════════════════════════════════════════════════════
# MAPEO DE CONCEPTOS A CATEGORÍAS
# ═══════════════════════════════════════════════════════════

CATEGORY_MAPPING = {
    'deposito inicial': 'Aportes de Capital',
    'deposito en efectivo': 'Depositos en Efectivo',
    'deposito en cta ahorros': 'Depositos de Terceros',
    'deposito.*cuota mensual': 'Deposito Plazo Fijo',
    'deposito.*plazo fijo': 'Deposito Plazo Fijo',
    'itf': 'ITF',
    'emision de tarjeta': 'Comisiones Bancarias',
    'token fisico': 'Comisiones Bancarias',
    'comision por operaciones': 'Comisiones Bancarias',
    'retiro en efectivo': 'Retiros Bancarios',
    'viveres': 'Articulos Personales',
    'materiales de limpieza': 'Materiales de Limpieza',
    'seguro de tarjeta': 'Seguros',
    'red global de cajeros': 'Comisiones Bancarias',
    'pago de servicios': 'Pago de Servicios Publicos',
    'recibo de luz': 'Pago de Servicios Publicos',
    'recibo de agua': 'Pago de Servicios Publicos',
    'recibo de telefono': 'Llamadas Telefonicas',
    'recibo de internet': 'Internet',
    'alquiler': 'Alquileres de Inmuebles',
    'combustible': 'Combustibles',
    'gasolina': 'Combustibles',
    'pasaje': 'Pasajes',
    'transporte': 'Pasajes',
    'taxi': 'Pasajes',
    'uber': 'Pasajes',
    'viatico': 'Viaticos',
    'alimentacion': 'Alimentacion',
    'restaurante': 'Alimentacion',
    'supermercado': 'Articulos Personales',
    'farmacia': 'Gastos Medicos',
    'medicamento': 'Gastos Medicos',
    'salud': 'Gastos Medicos',
    'ropa': 'Ropa y Accesorios',
    'mascota': 'Mascotas',
    'veterinaria': 'Mascotas',
    'entretenimiento': 'Esparcimiento',
    'cine': 'Esparcimiento',
    'esparcimiento': 'Esparcimiento',
    'educacion': 'Materiales Educativos',
    'matricula': 'Educacion',
    'pension': 'Educacion',
    'propaganda': 'Propaganda y Publicidad',
    'publicidad': 'Propaganda y Publicidad',
    'tramite': 'Trámites',
    'equipo': 'Equipos, Perifericos y Accesorios',
    'computadora': 'Equipos, Perifericos y Accesorios',
    'transferencia': 'Envios de Dinero',
    'deposito bancario': 'Depositos Bancarios',
    'prestamo': 'Prestamos a Terceros',
    'devolucion de prestamo': 'Devolucion de Prestamos',
    'tributo': 'Tributos por Pagar',
    'impuesto': 'Tributos por Pagar',
    'fotocopia': 'Fotocopias',
    'corte de pelo': 'Corte de Pelo',
    'lavanderia': 'Servicios de Lavanderia',
    'habilitacion': 'Habilitacion de Infraestructura',
    'mantenimiento': 'Habilitacion de Infraestructura',
    'reparacion': 'Habilitacion de Infraestructura',
    'ajuste': 'Ajuste por Diferencia',
    'compra de usd': 'Compra de US$',
    'divisa': 'Cambio de Divisas',
    'resarcimiento': 'Resarcimiento para Terceros',
    'remuneracion': 'Pago de Remuneraciones',
    'sueldo': 'Pago de Remuneraciones',
    'salario': 'Pago de Remuneraciones',
}

# ═══════════════════════════════════════════════════════════
# FUNCIONES
# ═══════════════════════════════════════════════════════════

def api_get(endpoint, params=None):
    """GET request a la API de Supabase"""
    url = f"{SUPABASE_URL}/rest/v1/{endpoint}"
    response = requests.get(url, headers=HEADERS, params=params)
    response.raise_for_status()
    return response.json()

def api_insert(endpoint, data):
    """POST request a la API de Supabase"""
    url = f"{SUPABASE_URL}/rest/v1/{endpoint}"
    response = requests.post(url, headers=HEADERS, json=data)
    try:
        response.raise_for_status()
        return response.json()
    except:
        print(f"   ✗ Error en respuesta: {response.text}")
        return None

def parse_date(date_value):
    """Convertir valor de fecha a string YYYY-MM-DD"""
    if pd.isna(date_value):
        return None
    if isinstance(date_value, datetime):
        return date_value.strftime('%Y-%m-%d')
    try:
        dt = pd.to_datetime(date_value)
        return dt.strftime('%Y-%m-%d')
    except:
        return None

def parse_amount(value):
    """Convertir valor a float"""
    if pd.isna(value) or value == '' or value == 'NaN':
        return None
    try:
        return float(str(value).replace(',', ''))
    except:
        return None

def find_category(concepto, available_categories):
    """Buscar categoría para un concepto"""
    concepto_lower = concepto.lower().strip()
    
    # Búsqueda con expresiones regulares
    for keyword, category in CATEGORY_MAPPING.items():
        # Si el keyword tiene regex (.* o +), usar regex
        if '.*' in keyword or '+' in keyword:
            if re.search(keyword, concepto_lower) and category.lower() in available_categories:
                return category
        # Búsqueda normal por substring
        elif keyword in concepto_lower and category.lower() in available_categories:
            return category
    
    # Búsqueda directa
    if concepto_lower in available_categories:
        return available_categories[concepto_lower]
    
    # Búsqueda parcial
    for cat_lower, cat_name in available_categories.items():
        if cat_lower in concepto_lower or concepto_lower in cat_lower:
            return cat_name
    
    return None

# ═══════════════════════════════════════════════════════════
# MAIN
# ═══════════════════════════════════════════════════════════

def main():
    print("=" * 80)
    print("IMPORTACIÓN DE EXCEL A FINANCE_TRANSACTIONS")
    print("=" * 80)
    
    # 1. Obtener user_id
    print("\n1. Obteniendo user_id...")
    try:
        profiles = api_get('profiles', params={'email': f'eq.{USER_EMAIL}'})
        if not profiles:
            print(f"✗ No se encontró usuario: {USER_EMAIL}")
            sys.exit(1)
        user_id = profiles[0]['id']
        print(f"   ✓ User ID: {user_id}")
    except Exception as e:
        print(f"✗ Error obteniendo user_id: {e}")
        sys.exit(1)
    
    # 2. Obtener entidad_id (BCP)
    print("\n2. Obteniendo entidad_id de BCP...")
    try:
        entidades = api_get('entidades_financieras', 
                           params={'user_id': f'eq.{user_id}', 'entidad': f'ilike.%BCP%'})
        if not entidades:
            print("   ⚠ No se encontró BCP, usando primera entidad...")
            entidades = api_get('entidades_financieras', 
                               params={'user_id': f'eq.{user_id}'})
        
        if not entidades:
            print("✗ No hay entidades financieras")
            sys.exit(1)
        
        entidad_id = entidades[0]['id']
        print(f"   ✓ Entidad: {entidades[0]['entidad']} (ID: {entidad_id})")
    except Exception as e:
        print(f"✗ Error obteniendo entidad_id: {e}")
        sys.exit(1)
    
    # 3. Obtener categorías
    print("\n3. Obteniendo categorías...")
    try:
        cats = api_get('categories', params={'user_id': f'eq.{user_id}'})
        categories = {c['name'].lower().strip(): c['name'] for c in cats}
        print(f"   ✓ Categorías cargadas: {len(categories)}")
    except Exception as e:
        print(f"✗ Error obteniendo categorías: {e}")
        sys.exit(1)
    
    # 4. Leer Excel
    print(f"\n4. Leyendo Excel: {EXCEL_FILE}")
    df = pd.read_excel(EXCEL_FILE, sheet_name=SHEET_NAME, header=None)
    rango = df.iloc[4:2039, 0:5]
    rango.columns = ['fecha', 'concepto', 'cargos', 'abonos', 'saldos']
    print(f"   ✓ Registros leídos: {len(rango)}")
    
    # 5. Procesar
    print("\n5. Procesando registros...")
    transactions = []
    skipped = []
    
    for idx, row in rango.iterrows():
        fecha = parse_date(row['fecha'])
        concepto = str(row['concepto']).strip() if pd.notna(row['concepto']) else ''
        abonos = parse_amount(row['cargos'])  # Columna C = Abonos (ingresos)
        cargos = parse_amount(row['abonos'])  # Columna D = Cargos (egresos)
        saldo = parse_amount(row['saldos'])
        
        if not fecha:
            continue
        
        if cargos and cargos > 0:
            # REGLA: Si el concepto contiene " - ", debe tener categoría válida
            # Si NO contiene " - ", se guarda con categoría vacía
            if ' - ' in concepto:
                categoria = find_category(concepto, categories)
                if not categoria:
                    skipped.append((idx+1, concepto, cargos, 'Cargo (sin categoría)'))
                    continue
            else:
                categoria = ''  # Sin " - " → categoría vacía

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
        
        elif abonos and abonos > 0:
            categoria = find_category(concepto, categories)
            transactions.append({
                'user_id': user_id,
                'entidad_id': entidad_id,
                'fecha': fecha,
                'concepto': concepto,
                'tipo_transaccion': 'Abono',
                'monto': abonos,
                'saldo_contable': saldo or 0,
                'categoria': categoria or 'Deposito Inicial'
            })
    
    print(f"   ✓ Válidos: {len(transactions)}")
    print(f"   ✗ Omitidos (sin categoría): {len(skipped)}")
    
    # 6. Mostrar omitidos
    if skipped:
        print("\n" + "=" * 80)
        print("REGISTROS OMITIDOS (sin categoría):")
        print("=" * 80)
        for fila, concepto, monto, tipo in skipped[:30]:
            print(f"   Fila {fila}: [{tipo}] '{concepto[:60]}' - S/ {monto:.2f}")
        if len(skipped) > 30:
            print(f"   ... y {len(skipped) - 30} más")
        print()
        print("SUGERENCIA: Agrega estos conceptos al CATEGORY_MAPPING en el script")
        print("o crea las categorías faltantes en Supabase.")
        print()
        
        resp = input("¿Deseas continuar con la importación? (s/n): ")
        if resp.lower() != 's':
            print("Importación cancelada.")
            sys.exit(0)
    
    # 7. Insertar
    print(f"\n6. Insertando {len(transactions)} registros...")
    inserted = 0
    errors = 0
    
    batch_size = 50
    for i in range(0, len(transactions), batch_size):
        batch = transactions[i:i+batch_size]
        result = api_insert('finance_transactions', batch)
        
        if result:
            inserted += len(batch)
        else:
            errors += len(batch)
        
        print(f"   Progreso: {min(i+batch_size, len(transactions))}/{len(transactions)}")
    
    # 8. Resumen
    print("\n" + "=" * 80)
    print("RESUMEN FINAL")
    print("=" * 80)
    print(f"   Total procesados: {len(rango)}")
    print(f"   ✓ Insertados: {inserted}")
    print(f"   ✗ Omitidos (sin categoría): {len(skipped)}")
    print(f"   ✗ Errores: {errors}")
    print("=" * 80)

if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        print("\n\n⚠ Cancelado por el usuario")
        sys.exit(1)
    except Exception as e:
        print(f"\n✗ Error: {e}")
        import traceback
        traceback.print_exc()
        sys.exit(1)
