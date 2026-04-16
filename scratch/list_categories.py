import pandas as pd
import re

# We will define the list of categories based on what we found in the migration file
# This is safer than trying to query a DB we don't have direct access to.
# From 004_populate_all_categories_from_csv.sql:

categories = [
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

print(f"Total categories: {len(categories)}")
for cat in sorted(categories):
    print(cat)
