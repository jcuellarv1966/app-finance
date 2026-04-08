#!/usr/bin/env python3
"""
Script para eliminar TODOS los registros de la tabla finance_transactions.

USO:
    python3 delete_all_transactions.py TU_SERVICE_ROLE_KEY

OBTENER LA CLAVE:
    https://app-finance-supabase.educadigital.cloud/project/default/settings/api
    (Busca 'service_role key', NO la 'anon key')
"""

import requests
import sys

# ═══════════════════════════════════════════════════════════
# CONFIGURACIÓN
# ═══════════════════════════════════════════════════════════

SUPABASE_URL = 'https://app-finance-supabase.educadigital.cloud'
USER_EMAIL = 'jcuellarv1966@gmail.com'

# Verificar que se proporcionó la clave
if len(sys.argv) < 2:
    print("=" * 80)
    print("ERROR: Se requiere la service_role key de Supabase")
    print("=" * 80)
    print("\nUso: python3 delete_all_transactions.py TU_SERVICE_ROLE_KEY")
    sys.exit(1)

SUPABASE_KEY = sys.argv[1]

HEADERS = {
    'apikey': SUPABASE_KEY,
    'Authorization': f'Bearer {SUPABASE_KEY}',
    'Content-Type': 'application/json',
}

# ═══════════════════════════════════════════════════════════
# FUNCIONES
# ═══════════════════════════════════════════════════════════

def get_user_id():
    """Obtener user_id desde la tabla profiles"""
    url = f"{SUPABASE_URL}/rest/v1/profiles?email=eq.{USER_EMAIL}"
    response = requests.get(url, headers=HEADERS)
    
    if response.status_code == 200:
        data = response.json()
        if data:
            return data[0]['id']
    
    print(f"✗ No se encontró usuario con email: {USER_EMAIL}")
    return None

def count_transactions(user_id):
    """Contar registros actuales"""
    url = f"{SUPABASE_URL}/rest/v1/finance_transactions?user_id=eq.{user_id}&select=id"
    response = requests.get(url, headers=HEADERS)
    
    if response.status_code == 200:
        return len(response.json())
    return 0

def delete_all_transactions(user_id):
    """Eliminar todos los registros del usuario"""
    url = f"{SUPABASE_URL}/rest/v1/finance_transactions?user_id=eq.{user_id}"
    response = requests.delete(url, headers=HEADERS)
    
    return response.status_code == 204

# ═══════════════════════════════════════════════════════════
# MAIN
# ═══════════════════════════════════════════════════════════

def main():
    print("=" * 80)
    print("ELIMINAR TODOS LOS REGISTROS DE finance_transactions")
    print("=" * 80)
    
    # 1. Obtener user_id
    print("\n1. Obteniendo información del usuario...")
    user_id = get_user_id()
    if not user_id:
        sys.exit(1)
    print(f"   ✓ User ID: {user_id}")
    
    # 2. Contar registros antes de eliminar
    print("\n2. Contando registros actuales...")
    total_antes = count_transactions(user_id)
    print(f"   📊 Registros actuales: {total_antes}")
    
    if total_antes == 0:
        print("   ⚠ No hay registros para eliminar")
        return
    
    # 3. Confirmar eliminación
    print("\n⚠ ATENCIÓN: Se eliminarán TODOS los registros")
    confirm = input("¿Estás seguro? (escribe 'ELIMINAR' para confirmar): ")
    
    if confirm != 'ELIMINAR':
        print("❌ Operación cancelada")
        return
    
    # 4. Eliminar registros
    print(f"\n3. Eliminando {total_antes} registros...")
    if delete_all_transactions(user_id):
        print(f"   ✓ {total_antes} registros eliminados exitosamente")
    else:
        print("   ✗ Error al eliminar registros")
        sys.exit(1)
    
    # 5. Verificar
    print("\n4. Verificando eliminación...")
    total_despues = count_transactions(user_id)
    print(f"   📊 Registros restantes: {total_despues}")
    
    if total_despues == 0:
        print("   ✓ Todos los registros fueron eliminados correctamente")
    else:
        print(f"   ⚠ Quedan {total_despues} registros sin eliminar")
    
    # 6. Resumen
    print("\n" + "=" * 80)
    print("RESUMEN")
    print("=" * 80)
    print(f"   Registros antes: {total_antes}")
    print(f"   Registros después: {total_despues}")
    print(f"   Registros eliminados: {total_antes - total_despues}")
    print("=" * 80)

if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        print("\n\n⚠ Operación cancelada por el usuario")
        sys.exit(1)
    except Exception as e:
        print(f"\n✗ Error inesperado: {e}")
        import traceback
        traceback.print_exc()
        sys.exit(1)
