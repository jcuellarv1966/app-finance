import xlrd
from datetime import datetime, timedelta
import os

# Configuración
EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'BCP_CtaAhorros_MN'
USER_ID = 'ad25f1b8-2247-45b4-9b12-e6991fb71899'
OUTPUT_FILE = 'sql_imports/import_bcp_v2.sql'
CHUNK_SIZE = 500

# Asegurar directorio de salida
if not os.path.exists('sql_imports'):
    os.makedirs('sql_imports')

# Lista de categorías oficiales (según migración 004)
CATEGORIES = [
    "Ajuste por Diferencia", "Alquiler", "Alquileres de Inmuebles", "Articulos Personales",
    "Articulos Personales para Terceros", "Cambio de Divisas", "Combustibles", "Comida",
    "Compra de 01 Balon de Gas", "Compra de US$", "Compras", "Corte de Pelo",
    "Costos por Envios de Dinero", "Depositos Bancarios", "Devolucion de Prestamos",
    "Envios de Dinero", "Equipos, Perifericos y Accesorios", "Esparcimiento", "Fotocopias",
    "Gastos Medicos", "Gastos Varios", "Habilitacion de Infraestructura", "Internet",
    "Llamadas Telefonicas", "Mascotas", "Materiales de Limpieza", "Materiales de Oficina",
    "Materiales Educativos", "Ocio", "Otros", "Pago de Remuneraciones", "Pago de Servicios Publicos",
    "Pasajes", "Prestamos a Terceros", "Propaganda y Publicidad", "Resarcimiento para Terceros",
    "Retiros Bancarios", "Ropa y Accesorios", "Salud", "Servicios", "Servicios de Lavanderia",
    "Trámites", "Transporte", "Transportes Interprovinciales", "Tributos por Pagar", "Viaticos",
    "Sueldo", "Venta", "Inversión", "Regalo", "Ingresos Extra", "Alquileres de Locales",
    "TEC DATA - Ingresos x Matriculas y Pensiones", "Prestamos de Terceros", "Aportes de Terceros"
]

def find_matching_category(concepto):
    """
    Busca si el texto antes del primer guion coincide con una categoría oficial.
    """
    if " - " not in concepto:
        return None
    
    prefix = concepto.split(" - ")[0].strip()
    
    # Búsqueda exacta (case insensitive para mayor seguridad)
    for cat in CATEGORIES:
        if cat.lower() == prefix.lower():
            return cat
            
    return None

def main():
    print(f"Abriendo {EXCEL_FILE}...")
    wb = xlrd.open_workbook(EXCEL_FILE)
    sh = wb.sheet_by_name(SHEET_NAME)
    
    sql_lines = []
    sql_lines.append("-- Script generado para importación de movimientos BCP")
    sql_lines.append(f"-- Rango: A5:E2055")
    sql_lines.append("")
    sql_lines.append("BEGIN;")
    sql_lines.append("")
    # 1. Asegurar que existe la entidad financiera BCP
    sql_lines.append(f"DO $$")
    sql_lines.append(f"BEGIN")
    sql_lines.append(f"    IF NOT EXISTS (SELECT 1 FROM public.entidades_financieras WHERE user_id = '{USER_ID}' AND entidad ILIKE '%BCP%') THEN")
    sql_lines.append(f"        INSERT INTO public.entidades_financieras (id, user_id, entidad, tipo_cuenta, numero_cuenta, monto_inicial, tipo_moneda, fecha_apertura)")
    sql_lines.append(f"        VALUES (uuid_generate_v4(), '{USER_ID}', 'BCP', 'Ahorros', '002-XXXXXXX', 0, 'PEN', '2023-11-03');")
    sql_lines.append(f"    END IF;")
    sql_lines.append(f"END $$;")
    sql_lines.append("")
    # 2. Crear tabla temporal para cachear el entidad_id
    sql_lines.append(f"CREATE TEMP TABLE IF NOT EXISTS _bcp_config AS ")
    sql_lines.append(f"SELECT id FROM public.entidades_financieras WHERE user_id = '{USER_ID}' AND entidad ILIKE '%BCP%' LIMIT 1;")
    sql_lines.append("")

    processed = 0
    errors = 0
    
    # Rango A5:E2055 -> La fila 5 (índice 4) es la cabecera ("Fecha", etc.)
    # Los datos empiezan en la fila 6 (índice 5)
    for i in range(5, 2055):
        try:
            # Col A (0): Fecha
            fecha_val = sh.cell_value(i, 0)
            # Col B (1): Concepto
            concepto = str(sh.cell_value(i, 1)).strip()
            # Col C (2): Abonos (Ingresos según usuario)
            abono = sh.cell_value(i, 2) if sh.cell_value(i, 2) != '' else 0
            # Col D (3): Cargos (Egresos según usuario)
            cargo = sh.cell_value(i, 3) if sh.cell_value(i, 3) != '' else 0
            # Col E (4): Saldo
            saldo = sh.cell_value(i, 4) if sh.cell_value(i, 4) != '' else 0
            
            if not fecha_val and not concepto:
                continue

            # Procesar Fecha
            if isinstance(fecha_val, (int, float)):
                dt = datetime(1899, 12, 30) + timedelta(days=fecha_val)
                fecha_str = dt.strftime('%Y-%m-%d')
            else:
                # Intentar parsear dd/mm/yyyy si es string
                try:
                    dt = datetime.strptime(str(fecha_val), '%d/%m/%Y')
                    fecha_str = dt.strftime('%Y-%m-%d')
                except:
                    # Si falla, usar una fecha por defecto o saltar
                    fecha_str = '2026-01-01'
            
            # Determinar tipo y monto
            # El usuario dice: Col C = Abonos, Col D = Cargos
            try:
                abono_val = float(abono) if abono != '' else 0
                cargo_val = float(cargo) if cargo != '' else 0
            except ValueError:
                continue # Probablemente es un encabezado

            if cargo_val > 0:
                tipo = 'Cargo'
                monto = cargo_val
                # Lógica de categoría para Cargos
                categoria = find_matching_category(concepto)
                categoria_sql = f"'{categoria}'" if categoria else "NULL"
            elif abono_val > 0:
                tipo = 'Abono'
                monto = abono_val
                # Para abonos, el usuario no especificó. Por seguridad, buscaremos también el guion.
                categoria = find_matching_category(concepto)
                categoria_sql = f"'{categoria}'" if categoria else "NULL"
            else:
                continue

            concepto_esc = concepto.replace("'", "''")
            
            # Para asegurar el orden estricto en la visualización, usamos un offset en created_at
            created_at_sql = f"now() + interval '{processed} milliseconds'"
            
            stmt = f"INSERT INTO public.finance_transactions (id, user_id, entidad_id, fecha, concepto, tipo_transaccion, monto, saldo_contable, categoria, created_at) VALUES (" \
                   f"uuid_generate_v4(), '{USER_ID}', (SELECT id FROM _bcp_config), " \
                   f"'{fecha_str}', '{concepto_esc}', '{tipo}', {monto}, {saldo}, {categoria_sql}, {created_at_sql});"
            
            sql_lines.append(stmt)
            processed += 1
            
        except Exception as e:
            print(f"Error procesando fila {i+1}: {e}")
            errors += 1

    sql_lines.append("")
    sql_lines.append("DROP TABLE IF EXISTS _bcp_config;")
    sql_lines.append("COMMIT;")
    
    with open(OUTPUT_FILE, 'w') as f:
        f.write('\n'.join(sql_lines))
        
    print(f"Hecho. Registros procesados: {processed}. Errores: {errors}. Archivo: {OUTPUT_FILE}")

if __name__ == "__main__":
    main()
