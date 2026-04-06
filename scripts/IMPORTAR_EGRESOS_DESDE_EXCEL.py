# ============================================
# SCRIPT DE IMPORTACIÓN DE EGRESOS DESDE EXCEL
# ============================================
# Este script lee el archivo Excel y genera un archivo SQL
# para importar los datos a Supabase
# ============================================

import pandas as pd
from datetime import datetime
import re

# ============================================
# CONFIGURACIÓN
# ============================================
EXCEL_FILE = 'RegistroIngresosEgresos_2026.xls'
SHEET_NAME = 'Egresos'
OUTPUT_SQL = 'IMPORTAR_EGRESOS_DESDE_EXCEL.sql'
USER_ID = 'TU_USER_ID_AQUI'  # Reemplazar con tu user_id de Supabase

# ============================================
# LEER EXCEL
# ============================================
print(f"Leyendo archivo {EXCEL_FILE}...")
df = pd.read_excel(EXCEL_FILE, sheet_name=SHEET_NAME, header=None, skiprows=3)

# Renombrar columnas principales
df.columns = ['fecha', 'concepto', 'importe'] + [f'col_{i}' for i in range(3, len(df.columns))]

print(f"Filas leídas: {len(df)}")

# ============================================
# FILTRAR SOLO FILAS CON CONCEPTO VÁLIDO
# ============================================
df = df[df['concepto'].notna() & (df['concepto'] != 'Concepto')]
df = df[df['concepto'].astype(str).str.strip() != '']

print(f"Filas con concepto válido: {len(df)}")

# ============================================
# COMPLETAR FECHAS VACÍAS CON LA ANTERIOR
# ============================================
# Forward fill para fechas vacías
df['fecha'] = df['fecha'].fillna(method='ffill')

# Eliminar filas sin fecha
df = df[df['fecha'].notna()]

print(f"Filas con fecha válida: {len(df)}")

# ============================================
# EXTRAER CATEGORÍA DEL CONCEPTO
# ============================================
# Regla: Primer caracter hasta 2 caracteres antes del primer "-"
def extraer_categoria(concepto):
    if not concepto or pd.isna(concepto):
        return 'Gastos Varios'
    
    concepto_str = str(concepto).strip()
    
    # Buscar primer guión
    dash_pos = concepto_str.find('-')
    
    if dash_pos >= 2:
        # Extraer hasta 2 caracteres antes del guión
        categoria = concepto_str[:dash_pos-2].strip()
        return categoria if categoria else 'Gastos Varios'
    else:
        # Sin guión, usar primeras palabras o 'Gastos Varios'
        return 'Gastos Varios'

df['category'] = df['concepto'].apply(extraer_categoria)

# ============================================
# MAPEO DE CATEGORÍAS A VALORES EXACTOS
# ============================================
# Mapear categorías extraídas a nombres exactos en categories.expense
CATEGORY_MAPPING = {
    'Pasajes': 'Pasajes',
    'Viaticos': 'Viaticos',
    'Transportes Interprovinciales': 'Transportes Interprovinciales',
    'Combustibles': 'Combustibles',
    'Llamadas Telefonicas': 'Llamadas Telefonicas',
    'Internet': 'Internet',
    'Alquileres de Inmuebles': 'Alquileres de Inmuebles',
    'Pago de Servicios Publicos': 'Pago de Servicios Publicos',
    'Compra de 01 Balon de Gas': 'Compra de 01 Balon de Gas',
    'Corte de Pelo': 'Corte de Pelo',
    'Articulos Personales': 'Articulos Personales',
    'Articulos Personales para Terceros': 'Articulos Personales para Terceros',
    'Ropa y Accesorios': 'Ropa y Accesorios',
    'Materiales de Limpieza': 'Materiales de Limpieza',
    'Servicios de Lavanderia': 'Servicios de Lavanderia',
    'Gastos Medicos': 'Gastos Medicos',
    'Mascotas': 'Mascotas',
    'Materiales Educativos': 'Materiales Educativos',
    'Materiales de Oficina': 'Materiales de Oficina',
    'Propaganda y Publicidad': 'Propaganda y Publicidad',
    'Fotocopias': 'Fotocopias',
    'Trámites': 'Trámites',
    'Pago de Remuneraciones': 'Pago de Remuneraciones',
    'Esparcimiento': 'Esparcimiento',
    'Equipos, Perifericos y Accesorios': 'Equipos, Perifericos y Accesorios',
    'Compra de US$': 'Compra de US$',
    'Cambio de Divisas': 'Cambio de Divisas',
    'Envios de Dinero': 'Envios de Dinero',
    'Costos por Envios de Dinero': 'Costos por Envios de Dinero',
    'Depositos Bancarios': 'Depositos Bancarios',
    'Retiros Bancarios': 'Retiros Bancarios',
    'Tributos por Pagar': 'Tributos por Pagar',
    'Ajuste por Diferencia': 'Ajuste por Diferencia',
    'Habilitacion de Infraestructura': 'Habilitacion de Infraestructura',
    'Resarcimiento para Terceros': 'Resarcimiento para Terceros',
    'Prestamos a Terceros': 'Prestamos a Terceros',
    'Devolucion de Prestamos': 'Devolucion de Prestamos',
}

def mapear_categoria(categoria):
    """Mapear categoría extraída a categoría exacta de la tabla categories"""
    # Buscar coincidencia exacta
    if categoria in CATEGORY_MAPPING:
        return CATEGORY_MAPPING[categoria]
    
    # Buscar coincidencia parcial (case-insensitive)
    categoria_lower = categoria.lower()
    for key, value in CATEGORY_MAPPING.items():
        if key.lower() in categoria_lower or categoria_lower in key.lower():
            return value
    
    # Default a Gastos Varios
    return 'Gastos Varios'

df['category_mapped'] = df['category'].apply(mapear_categoria)

# ============================================
# PREPARAR DATOS PARA INSERT
# ============================================
# Filtrar solo filas con importe válido
df = df[df['importe'].notna()]

# Convertir importe a float
df['importe'] = pd.to_numeric(df['importe'], errors='coerce').fillna(0)

# Formatear fecha
def format_date(fecha):
    if pd.isna(fecha):
        return None
    if isinstance(fecha, datetime):
        return fecha.strftime('%Y-%m-%d')
    try:
        return pd.to_datetime(fecha).strftime('%Y-%m-%d')
    except:
        return None

df['fecha_formatted'] = df['fecha'].apply(format_date)
df = df[df['fecha_formatted'].notna()]

# ============================================
# GENERAR SQL
# ============================================
print(f"Generando archivo SQL {OUTPUT_SQL}...")

with open(OUTPUT_SQL, 'w', encoding='utf-8') as f:
    f.write("-- ============================================\n")
    f.write("-- IMPORTACIÓN DE EGRESOS DESDE EXCEL\n")
    f.write("-- ============================================\n")
    f.write("-- Archivo origen: RegistroIngresosEgresos_2026.xls\n")
    f.write("-- Hoja: Egresos\n")
    f.write("-- Rango: A4:C5121\n")
    f.write("-- ============================================\n\n")
    
    f.write(f"-- Total de egresos a importar: {len(df)}\n\n")
    
    f.write("-- ============================================\n")
    f.write("-- INSERTAR EGRESOS\n")
    f.write("-- ============================================\n\n")
    
    # Escribir INSERTs
    for idx, row in df.iterrows():
        fecha = row['fecha_formatted']
        category = row['category_mapped'].replace("'", "''")
        name = str(row['concepto']).replace("'", "''")
        amount = row['importe']
        
        f.write(f"INSERT INTO transactions (user_id, date, category, amount, name, type, frequency, notes)\n")
        f.write(f"VALUES ('{USER_ID}', '{fecha}', '{category}', {amount}, '{name}', 'expense', 'one-time', '');\n\n")
    
    f.write("\n-- ============================================\n")
    f.write("-- FIN DE LA IMPORTACIÓN\n")
    f.write(f"-- Total de registros: {len(df)}\n")
    f.write("-- ============================================\n")

print(f"\n✅ Archivo {OUTPUT_SQL} generado exitosamente!")
print(f"   Total de egresos: {len(df)}")

# ============================================
# RESUMEN
# ============================================
print("\n" + "=" * 80)
print("RESUMEN DE LA IMPORTACIÓN")
print("=" * 80)

print(f"\nTotal de egresos: {len(df)}")

print("\nDistribución por año:")
df['year'] = pd.to_datetime(df['fecha_formatted']).dt.year
print(df.groupby('year').size().to_string())

print("\nTop 10 categorías:")
print(df.groupby('category_mapped').size().sort_values(ascending=False).head(10).to_string())

print("\nTop 10 importes:")
print(df.nlargest(10, 'importe')[['fecha_formatted', 'category_mapped', 'importe', 'concepto']].to_string())

print("\n" + "=" * 80)
print("INSTRUCCIONES:")
print("=" * 80)
print(f"""
1. Abre el archivo {OUTPUT_SQL} en un editor de texto
2. Reemplaza 'TU_USER_ID_AQUI' con tu user_id de Supabase
3. Abre https://app-finance-supabase.educadigital.cloud/project/default/sql
4. Copia y pega el contenido del archivo {OUTPUT_SQL}
5. Ejecuta el script

NOTA: La importación puede tomar varios minutos dependiendo de la cantidad de datos.
""")
