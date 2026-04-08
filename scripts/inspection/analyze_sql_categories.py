#!/usr/bin/env python3
"""Analyze category names in the SQL import file"""
import re

sql_file = "/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/supabase/migrations/018_import_egresos_all_from_excel.sql"

with open(sql_file, 'r') as f:
    content = f.read()

# Find all category values in expense transactions
pattern = r"'expense',\s*'([^']+)'"
matches = re.findall(pattern, content)

from collections import Counter
counts = Counter(matches)

print("=== UNIQUE EXPENSE CATEGORIES IN SQL IMPORT ===")
print(f"Total transactions: {len(matches)}")
print(f"Unique categories: {len(counts)}")
print()

APP_CATEGORIES = set([
    'Ajuste por Diferencia', 'Alquiler', 'Alquileres de Inmuebles',
    'Articulos Personales', 'Articulos Personales para Terceros',
    'Cambio de Divisas', 'Combustibles', 'Comida', 'Compra de 01 Balon de Gas',
    'Compra de US$', 'Compras', 'Corte de Pelo', 'Costos por Envios de Dinero',
    'Depositos Bancarios', 'Devolucion de Prestamos', 'Envios de Dinero',
    'Equipos, Perifericos y Accesorios', 'Esparcimiento', 'Fotocopias',
    'Gastos Medicos', 'Gastos Varios', 'Habilitacion de Infraestructura',
    'Internet', 'Llamadas Telefonicas', 'Mascotas', 'Materiales de Limpieza',
    'Materiales de Oficina', 'Materiales Educativos', 'Ocio', 'Otros',
    'Pago de Remuneraciones', 'Pago de Servicios Publicos', 'Pasajes',
    'Prestamos a Terceros', 'Propaganda y Publicidad', 'Resarcimiento para Terceros',
    'Retiros Bancarios', 'Ropa y Accesorios', 'Salud', 'Servicios',
    'Servicios de Lavanderia', 'Trámites', 'Transporte',
    'Transportes Interprovinciales', 'Tributos por Pagar', 'Viaticos'
])

print("Categories that DON'T match app DEFAULT_CATEGORIES:")
mismatched = {}
for cat, count in counts.most_common():
    if cat not in APP_CATEGORIES:
        mismatched[cat] = count
        print(f"  '{cat}': {count} transactions")

print(f"\nTotal mismatched categories: {len(mismatched)}")
print(f"Total mismatched transactions: {sum(mismatched.values())}")

print("\n\nCategories that DO match:")
matched_count = 0
for cat, count in counts.most_common():
    if cat in APP_CATEGORIES:
        matched_count += count
        print(f"  '{cat}': {count} transactions")

print(f"\nTotal matched transactions: {matched_count}")
print(f"Total mismatched transactions: {sum(mismatched.values())}")
