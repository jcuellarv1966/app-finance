#!/usr/bin/env python3
"""
Test script to demonstrate category mapping functionality.
"""

from validate_income_categories import normalize_category, VALID_INCOME_CATEGORIES

# Test cases: (input_category, expected_output)
test_cases = [
    # Already valid categories
    ("Ingresos por Remuneraciones / Intereses Devengados", "Ingresos por Remuneraciones / Intereses Devengados"),
    ("Alquileres de Locales", "Alquileres de Locales"),
    ("TEC DATA - Ingresos x Matriculas y Pensiones", "TEC DATA - Ingresos x Matriculas y Pensiones"),
    ("Prestamos de Terceros", "Prestamos de Terceros"),
    ("Aportes de Terceros", "Aportes de Terceros"),
    
    # Common mappings
    ("Sueldo", "Ingresos por Remuneraciones / Intereses Devengados"),
    ("Salario", "Ingresos por Remuneraciones / Intereses Devengados"),
    ("Sueldos", "Ingresos por Remuneraciones / Intereses Devengados"),
    ("Remuneraciones", "Ingresos por Remuneraciones / Intereses Devengados"),
    ("Intereses", "Ingresos por Remuneraciones / Intereses Devengados"),
    
    ("Alquiler", "Alquileres de Locales"),
    ("Renta", "Alquileres de Locales"),
    ("Rentas", "Alquileres de Locales"),
    
    ("Matricula", "TEC DATA - Ingresos x Matriculas y Pensiones"),
    ("Matriculas", "TEC DATA - Ingresos x Matriculas y Pensiones"),
    ("Pensiones", "TEC DATA - Ingresos x Matriculas y Pensiones"),
    ("TEC DATA", "TEC DATA - Ingresos x Matriculas y Pensiones"),
    
    ("Prestamo", "Prestamos de Terceros"),
    ("Prestamos", "Prestamos de Terceros"),
    ("Credito", "Prestamos de Terceros"),
    
    ("Aporte", "Aportes de Terceros"),
    ("Aportes", "Aportes de Terceros"),
    ("Donacion", "Aportes de Terceros"),
    ("Inversion", "Aportes de Terceros"),
]

print("=" * 80)
print("CATEGORY MAPPING TEST RESULTS")
print("=" * 80)

passed = 0
failed = 0

for input_cat, expected in test_cases:
    result, was_mapped = normalize_category(input_cat)
    
    if result == expected:
        status = "✓ PASS"
        passed += 1
    else:
        status = "✗ FAIL"
        failed += 1
    
    mapped_indicator = " [MAPPED]" if was_mapped else " [VALID]"
    print(f"{status} | {mapped_indicator:10} | '{input_cat}' → '{result}'")

print("=" * 80)
print(f"\nTest Summary: {passed} passed, {failed} failed out of {len(test_cases)} tests")

if failed == 0:
    print("\n✓ All category mappings are working correctly!")
else:
    print(f"\n⚠ {failed} test(s) failed. Please review the mappings.")
