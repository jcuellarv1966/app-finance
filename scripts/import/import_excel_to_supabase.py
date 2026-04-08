#!/usr/bin/env python3
"""
Script para importar datos de Excel a finance_transactions en Supabase.

Lee el rango A5:E2039 de la hoja BCP_CtaAhorros_MN y carga los registros
validando que cada cargo tenga una categoría válida.
"""

import pandas as pd
import requests
import json
import sys
from datetime import datetime
from supabase import create_client, Client

# ═══════════════════════════════════════════════════════════
# CONFIGURACIÓN
# ═══════════════════════════════════════════════════════════

# Archivo Excel
EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'BCP_CtaAhorros_MN'
RANGE_START_ROW = 4  # Fila 5 (0-indexed)
RANGE_END_ROW = 2039  # Fila 2039 (exclusive en slicing)

# Supabase
SUPABASE_URL = 'https://app-finance-supabase.educadigital.cloud'
SUPABASE_KEY = input('Ingrese tu clave de servicio de Supabase (service_role key): ').strip()

# Usuario (necesario para user_id y entidad_id)
USER_EMAIL = 'jcuellarv1966@gmail.com'

# Entidad financiera ID (BCP) - se puede ajustar
ENTIDAD_BCP_ID = None  # Se buscará automáticamente

# ═══════════════════════════════════════════════════════════
# MAPEO DE CONCEPTOS A CATEGORÍAS
# ═══════════════════════════════════════════════════════════
# Mapeo manual de conceptos del Excel a categorías de la BD
CATEGORY_MAPPING = {
    'deposito inicial': 'Deposito Inicial',
    'itf': 'ITF',
    'emision de tarjeta fisica': 'Compra de Token Físico',
    'compra de token fisico': 'Compra de Token Físico',
    'comision por operaciones': 'Comisiones Bancarias',
    'retiro en efectivo': 'Retiros Bancarios',
    'compra de viveres': 'Articulos Personales',
    'materiales de limpieza': 'Materiales de Limpieza',
    'seguro de tarjeta': 'Seguros',
    'red global de cajeros': 'Comisiones Bancarias',
    'pago de servicios': 'Pago de Servicios Publicos',
    'recibo de luz': 'Pago de Servicios Publicos',
    'recibo de agua': 'Pago de Servicios Publicos',
    'recibo de telefono': 'Llamadas Telefonicas',
    'recibo de internet': 'Internet',
    'recibo de cable': 'Servicios de Cable',
    'alquiler': 'Alquileres de Inmuebles',
    'alquiler de local': 'Alquileres de Inmuebles',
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
    'vestimenta': 'Ropa y Accesorios',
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
    'gestoria': 'Trámites',
    'equipo': 'Equipos, Perifericos y Accesorios',
    'computadora': 'Equipos, Perifericos y Accesorios',
    'celular': 'Equipos, Perifericos y Accesorios',
    'transferencia': 'Envios de Dinero',
    'deposito bancario': 'Depositos Bancarios',
    'prestamo': 'Prestamos a Terceros',
    'devolucion de prestamo': 'Devolucion de Prestamos',
    'tributo': 'Tributos por Pagar',
    'impuesto': 'Tributos por Pagar',
    'fotocopia': 'Fotocopias',
    'corte de pelo': 'Corte de Pelo',
    'peluqueria': 'Corte de Pelo',
    'lavanderia': 'Servicios de Lavanderia',
    'habilitacion de infraestructura': 'Habilitacion de Infraestructura',
    'mantenimiento': 'Habilitacion de Infraestructura',
    'reparacion': 'Habilitacion de Infraestructura',
    'ajuste por diferencia': 'Ajuste por Diferencia',
    'diferencia de cambio': 'Ajuste por Diferencia',
    'compra de usd': 'Compra de US$',
    'cambio de divisas': 'Cambio de Divisas',
    'resarcimiento': 'Resarcimiento para Terceros',
    'indemnizacion': 'Resarcimiento para Terceros',
    'remuneracion': 'Pago de Remuneraciones',
    'sueldo': 'Pago de Remuneraciones',
    'salario': 'Pago de Remuneraciones',
}

# ═══════════════════════════════════════════════════════════
# FUNCIONES AUXILIARES
# ═══════════════════════════════════════════════════════════

def get_supabase_client():
    """Crear cliente de Supabase"""
    return create_client(SUPABASE_URL, SUPABASE_KEY)

def get_user_id(supabase, email):
    """Obtener user_id desde la tabla profiles"""
    response = supabase.from_('profiles') \
        .select('id') \
        .eq('email', email) \
        .maybe_single()
    
    if response.data:
        return response.data['id']
    else:
        print(f"✗ No se encontró usuario con email: {email}")
        sys.exit(1)

def get_entidad_id(supabase, user_id):
    """Obtener entidad_id de BCP para el usuario"""
    response = supabase.from_('entidades_financieras') \
        .select('id, entidad') \
        .eq('user_id', user_id) \
        .ilike('entidad', '%BCP%') \
        .limit(1)
    
    if response.data and len(response.data) > 0:
        return response.data[0]['id']
    else:
        print("⚠ No se encontró entidad BCP. Buscando cualquier entidad...")
        response = supabase.from_('entidades_financieras') \
            .select('id, entidad') \
            .eq('user_id', user_id) \
            .limit(1)
        
        if response.data and len(response.data) > 0:
            return response.data[0]['id']
        else:
            print("✗ No se encontró ninguna entidad financiera para el usuario")
            sys.exit(1)

def get_categories(supabase, user_id):
    """Obtener todas las categorías del usuario"""
    response = supabase.from_('categories') \
        .select('name, type') \
        .eq('user_id', user_id)
    
    if response.data:
        return {cat['name'].lower().strip(): cat for cat in response.data}
    return {}

def find_category(concepto, available_categories):
    """
    Buscar la categoría más probable para un concepto.
    Retorna el nombre exacto de la categoría o None.
    """
    concepto_lower = concepto.lower().strip()
    
    # 1. Búsqueda exacta en el mapeo manual
    for keyword, category in CATEGORY_MAPPING.items():
        if keyword in concepto_lower:
            # Verificar que la categoría existe en la BD
            if category.lower() in available_categories:
                return category
    
    # 2. Búsqueda directa por nombre exacto
    if concepto_lower in available_categories:
        return available_categories[concepto_lower]['name']
    
    # 3. Búsqueda parcial en categorías disponibles
    for cat_lower, cat_info in available_categories.items():
        if cat_lower in concepto_lower or concepto_lower in cat_lower:
            return cat_info['name']
    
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
    """Convertir valor a float, retorna None si es NaN"""
    if pd.isna(value) or value == '' or value == 'NaN':
        return None
    try:
        return float(value)
    except:
        return None

# ═══════════════════════════════════════════════════════════
# FUNCION PRINCIPAL
# ═══════════════════════════════════════════════════════════

def main():
    print("=" * 80)
    print("IMPORTACIÓN DE EXCEL A FINANCE_TRANSACTIONS")
    print("=" * 80)
    
    # 1. Conectar a Supabase
    print("\n1. Conectando a Supabase...")
    supabase = get_supabase_client()
    print("   ✓ Conexión exitosa")
    
    # 2. Obtener user_id
    print(f"\n2. Obteniendo user_id para {USER_EMAIL}...")
    user_id = get_user_id(supabase, USER_EMAIL)
    print(f"   ✓ User ID: {user_id}")
    
    # 3. Obtener entidad_id (BCP)
    print("\n3. Obteniendo entidad_id de BCP...")
    entidad_id = get_entidad_id(supabase, user_id)
    print(f"   ✓ Entidad ID: {entidad_id}")
    
    # 4. Obtener categorías disponibles
    print("\n4. Obteniendo categorías disponibles...")
    categories = get_categories(supabase, user_id)
    print(f"   ✓ Categorías cargadas: {len(categories)}")
    print(f"   - Expense: {sum(1 for c in categories.values() if c['type'] == 'expense')}")
    print(f"   - Income: {sum(1 for c in categories.values() if c['type'] == 'income')}")
    
    # 5. Leer archivo Excel
    print(f"\n5. Leyendo archivo Excel: {EXCEL_FILE}")
    print(f"   Hoja: {SHEET_NAME}")
    print(f"   Rango: A5:E2039")
    
    df = pd.read_excel(EXCEL_FILE, sheet_name=SHEET_NAME, header=None)
    rango = df.iloc[RANGE_START_ROW:RANGE_END_ROW, 0:5]
    rango.columns = ['fecha', 'concepto', 'cargos', 'abonos', 'saldos']
    
    print(f"   ✓ Registros leídos: {len(rango)}")
    
    # 6. Procesar registros
    print("\n6. Procesando registros...")
    transactions_to_insert = []
    skipped_no_category = []
    skipped_no_date = []
    
    for idx, row in rango.iterrows():
        fecha = parse_date(row['fecha'])
        concepto = str(row['concepto']).strip() if pd.notna(row['concepto']) else ''
        cargos = parse_amount(row['cargos'])
        abonos = parse_amount(row['abonos'])
        saldo = parse_amount(row['saldos'])
        
        # Validar fecha
        if not fecha:
            skipped_no_date.append((idx, concepto))
            continue
        
        # Determinar tipo de transacción y categoría
        if cargos and cargos > 0:
            # Es un CARGO (egreso) - REQUIERE categoría
            categoria = find_category(concepto, categories)
            
            if not categoria:
                skipped_no_category.append((idx, concepto, cargos))
                continue
            
            transactions_to_insert.append({
                'user_id': user_id,
                'entidad_id': entidad_id,
                'date': fecha,
                'concept': concepto,
                'type': 'expense',
                'tipo_transaccion': 'Cargo',
                'amount': cargos,
                'saldo_contable': saldo if saldo else 0,
                'category': categoria
            })
        
        elif abonos and abonos > 0:
            # Es un ABONO (ingreso)
            categoria = find_category(concepto, categories)
            
            transactions_to_insert.append({
                'user_id': user_id,
                'entidad_id': entidad_id,
                'date': fecha,
                'concept': concepto,
                'type': 'income',
                'tipo_transaccion': 'Abono',
                'amount': abonos,
                'saldo_contable': saldo if saldo else 0,
                'category': categoria if categoria else 'Deposito Inicial'
            })
    
    print(f"   ✓ Procesados: {len(rango)} registros")
    print(f"   ✓ Listos para insertar: {len(transactions_to_insert)}")
    print(f"   ✗ Omitidos (sin categoría): {len(skipped_no_category)}")
    print(f"   ✗ Omitidos (sin fecha): {len(skipped_no_date)}")
    
    # 7. Mostrar registros omitidos
    if skipped_no_category:
        print("\n" + "=" * 80)
        print("REGISTROS OMITIDOS (sin categoría válida):")
        print("=" * 80)
        for idx, concepto, monto in skipped_no_category[:20]:  # Mostrar solo primeros 20
            print(f"   Fila {idx+1}: '{concepto}' - Cargo: S/ {monto:.2f}")
        
        if len(skipped_no_category) > 20:
            print(f"   ... y {len(skipped_no_category) - 20} más")
    
    # 8. Insertar en Supabase
    if not transactions_to_insert:
        print("\n⚠ No hay registros válidos para insertar.")
        sys.exit(0)
    
    print(f"\n7. Insertando {len(transactions_to_insert)} registros en finance_transactions...")
    
    # Insertar en lotes de 100
    batch_size = 100
    inserted_count = 0
    error_count = 0
    
    for i in range(0, len(transactions_to_insert), batch_size):
        batch = transactions_to_insert[i:i+batch_size]
        
        response = supabase.from_('finance_transactions') \
            .insert(batch) \
            .execute()
        
        if hasattr(response, 'data') and response.data:
            inserted_count += len(batch)
        else:
            error_count += len(batch)
            print(f"   ✗ Error en lote {i//batch_size + 1}: {response}")
        
        # Progreso
        print(f"   Progreso: {min(i+batch_size, len(transactions_to_insert))}/{len(transactions_to_insert)}")
    
    print(f"\n   ✓ Insertados: {inserted_count}")
    if error_count > 0:
        print(f"   ✗ Errores: {error_count}")
    
    # 9. Resumen final
    print("\n" + "=" * 80)
    print("RESUMEN FINAL")
    print("=" * 80)
    print(f"   Total procesados: {len(rango)}")
    print(f"   Insertados: {inserted_count}")
    print(f"   Omitidos (sin categoría): {len(skipped_no_category)}")
    print(f"   Omitidos (sin fecha): {len(skipped_no_date)}")
    print(f"   Errores: {error_count}")
    print("=" * 80)

if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        print("\n\n⚠ Proceso cancelado por el usuario")
        sys.exit(1)
    except Exception as e:
        print(f"\n✗ Error inesperado: {e}")
        import traceback
        traceback.print_exc()
        sys.exit(1)
