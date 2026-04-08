#!/usr/bin/env python3
"""
Generar script SQL para actualizar el campo categoria en finance_transactions
Extrayendo la categoría desde el concepto cuando contiene " - "
Ejemplo: "Viaticos - 05 Panes" → categoria = "Viaticos"
"""
import os
from dotenv import load_dotenv

load_dotenv('.env.production')
SUPABASE_URL = os.getenv('VITE_SUPABASE_URL')
SUPABASE_KEY = os.getenv('VITE_SUPABASE_ANON_KEY')

print("="*100)
print("📊 GENERANDO SCRIPT SQL PARA ACTUALIZAR CATEGORÍAS")
print("="*100)

try:
    from supabase import create_client
    supabase = create_client(SUPABASE_URL, SUPABASE_KEY)
    
    # Obtener todos los registros de finance_transactions
    result = supabase.table('finance_transactions').select('id, concepto, categoria').execute()
    records = result.data
    
    print(f"\n📋 Total registros en finance_transactions: {len(records)}")
    
    updates = []
    sin_categoria_previa = 0
    con_categoria_previa = 0
    con_separador = 0
    sin_separador = 0
    
    for record in records:
        record_id = record['id']
        concepto = record.get('concepto', '') or ''
        categoria_actual = record.get('categoria', '') or ''
        
        # Verificar si el concepto contiene " - "
        if ' - ' in concepto:
            con_separador += 1
            
            # Extraer subcadena antes de " - "
            primer_guion = concepto.index(' - ')
            categoria_extraida = concepto[:primer_guion].strip()
            
            if categoria_extraida:
                # Limpiar para SQL
                categoria_sql = categoria_extraida.replace("'", "''")
                concepto_sql = concepto.replace("'", "''")
                
                updates.append({
                    'id': record_id,
                    'concepto': concepto,
                    'categoria_actual': categoria_actual if categoria_actual else '(vacío)',
                    'categoria_nueva': categoria_extraida
                })
                
                if not categoria_actual or categoria_actual.strip() == '':
                    sin_categoria_previa += 1
                else:
                    con_categoria_previa += 1
        else:
            sin_separador += 1
    
    print(f"\n📈 RESUMEN:")
    print(f"   Registros con ' - ' en concepto: {con_separador}")
    print(f"   Registros sin ' - ' en concepto: {sin_separador}")
    print(f"   Con categoría previa: {con_categoria_previa}")
    print(f"   Sin categoría previa: {sin_categoria_previa}")
    print(f"   Actualizaciones a generar: {len(updates)}")
    
    if not updates:
        print("\n✅ No hay registros que necesiten actualización.")
        exit(0)
    
    # Generar script SQL
    sql_lines = []
    sql_lines.append("-- ============================================")
    sql_lines.append("-- Script SQL para actualizar campo categoria")
    sql_lines.append("-- Extraído desde campo concepto (antes de ' - ')")
    sql_lines.append(f"-- Total actualizaciones: {len(updates)}")
    sql_lines.append("-- Generado automáticamente")
    sql_lines.append("-- ============================================")
    sql_lines.append("")
    sql_lines.append("BEGIN;")
    sql_lines.append("")
    
    for upd in updates:
        sql_lines.append(f"-- concepto: '{upd['concepto'][:60]}...'")
        sql_lines.append(f"-- categoria actual: {upd['categoria_actual']}")
        sql_lines.append(f"UPDATE public.finance_transactions")
        sql_lines.append(f"SET categoria = '{upd['categoria_nueva']}'")
        sql_lines.append(f"WHERE id = '{upd['id']}';")
        sql_lines.append("")
    
    sql_lines.append("COMMIT;")
    sql_lines.append("")
    sql_lines.append("-- ============================================")
    sql_lines.append("-- VERIFICACIÓN POST-ACTUALIZACIÓN")
    sql_lines.append("-- ============================================")
    sql_lines.append("")
    sql_lines.append("SELECT")
    sql_lines.append("    categoria,")
    sql_lines.append("    COUNT(*) as cantidad")
    sql_lines.append("FROM public.finance_transactions")
    sql_lines.append("WHERE categoria IS NOT NULL AND categoria != ''")
    sql_lines.append("GROUP BY categoria")
    sql_lines.append("ORDER BY cantidad DESC;")
    
    # Guardar archivo
    output_path = '/tmp/update_finance_categories.sql'
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(sql_lines))
    
    print(f"\n✅ Script SQL generado: {output_path}")
    print(f"📝 Total de sentencias UPDATE: {len(updates)}")
    
    # Mostrar ejemplos
    print(f"\n📋 PRIMEROS 15 EJEMPLOS:")
    print(f"{'Concepto':<65} | {'Categoría Actual':<20} | {'Categoría Nueva':<25}")
    print("-" * 115)
    for upd in updates[:15]:
        concepto_short = upd['concepto'][:60] + '...' if len(upd['concepto']) > 60 else upd['concepto']
        cat_actual = str(upd['categoria_actual'])[:18]
        cat_nueva = upd['categoria_nueva'][:23]
        print(f"{concepto_short:<65} | {cat_actual:<20} | {cat_nueva:<25}")
    
    if len(updates) > 15:
        print(f"\n   ... y {len(updates) - 15} actualizaciones más")
    
    print(f"\n📝 INSTRUCCIONES:")
    print(f"   1. Ve a: https://app-finance-supabase.educadigital.cloud/project/default/editor/45048?schema=public")
    print(f"   2. Abre el archivo: /tmp/update_finance_categories.sql")
    print(f"   3. Copia TODO el contenido")
    print(f"   4. Pega en el SQL Editor y ejecuta")
    print(f"   5. Verifica los resultados con la consulta al final del script")
    
except Exception as e:
    print(f"❌ Error: {e}")
    import traceback
    traceback.print_exc()
