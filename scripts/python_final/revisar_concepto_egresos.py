#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
revisar_concepto_egresos.py
------------------------------------------------------------
Revisa la hoja "Egresos" del libro RegistroIngresosEgresos_2026.xls
e identifica los registros cuyo campo "Concepto" NO tiene
exactamente UN espacio antes del primer guión "-".

Casos detectados:
  (A) Cero espacios antes del primer "-"  →  "Categoria- Detalle"
  (B) Dos o más espacios antes del primer "-" → "Categoria  - Detalle"

Genera un reporte en consola y un archivo SQL de diagnóstico.
------------------------------------------------------------
"""

import xlrd
import datetime

EXCEL_FILE   = "RegistroIngresosEgresos_2026.xls"
SHEET_NAME   = "Egresos"
HEADER_ROW   = 3          # fila 4 (0-indexed = 3): Fecha | Concepto | Importe
FIRST_DATA   = 4          # fila 5 en adelante (0-indexed)
COL_FECHA    = 0
COL_CONCEPTO = 1
COL_IMPORTE  = 2
OUTPUT_SQL   = "revisar_concepto_egresos_report.sql"


def excel_date_to_str(value, wb):
    """Convierte un número de fecha Excel a string 'YYYY-MM-DD'."""
    try:
        dt = xlrd.xldate_as_datetime(float(value), wb.datemode)
        return dt.strftime("%Y-%m-%d")
    except Exception:
        return str(value)


def analizar_concepto(concepto: str):
    """
    Retorna el tipo de problema si el Concepto no cumple el formato,
    o None si está correcto (exactamente un espacio antes del primer '-').

    Returns:
        None         → correcto
        'SIN_ESPACIO'       → no hay espacio justo antes del '-'
        'MULTI_ESPACIO'     → hay 2 o más espacios antes del '-'
    """
    idx = concepto.find("-")
    if idx == -1:
        return None  # no tiene guion, no aplica

    prefijo = concepto[:idx]  # todo lo que está antes del primer '-'

    if not prefijo:
        return "SIN_ESPACIO"      # empieza con '-'

    ultimo_char = prefijo[-1]
    if ultimo_char != " ":
        return "SIN_ESPACIO"      # no hay espacio antes del '-'

    # Contar espacios al final del prefijo
    espacios = len(prefijo) - len(prefijo.rstrip(" "))
    if espacios >= 2:
        return "MULTI_ESPACIO"

    return None  # exactamente un espacio → correcto


def main():
    print(f"\n{'='*70}")
    print(f"  Revisión de campo CONCEPTO — Hoja: {SHEET_NAME}")
    print(f"  Archivo: {EXCEL_FILE}")
    print(f"{'='*70}\n")

    wb = xlrd.open_workbook(EXCEL_FILE)
    ws = wb.sheet_by_name(SHEET_NAME)

    problemas = []
    ultima_fecha = ""
    total_registros = 0
    total_con_guion = 0

    for i in range(FIRST_DATA, ws.nrows):
        raw_fecha   = ws.cell_value(i, COL_FECHA)
        raw_concepto = ws.cell_value(i, COL_CONCEPTO)
        raw_importe  = ws.cell_value(i, COL_IMPORTE)

        concepto = str(raw_concepto).strip()
        if not concepto:
            continue  # fila vacía en Concepto, saltar

        # Propagar fecha
        if raw_fecha and str(raw_fecha).strip() not in ("", "0.0", "0"):
            ultima_fecha = excel_date_to_str(raw_fecha, wb)

        importe_str = str(raw_importe).strip() if raw_importe else "0"

        total_registros += 1

        if "-" in concepto:
            total_con_guion += 1

        tipo = analizar_concepto(concepto)
        if tipo:
            idx_guion = concepto.find("-")
            prefijo   = concepto[:idx_guion]
            espacios  = len(prefijo) - len(prefijo.rstrip(" "))

            problemas.append({
                "fila_excel": i + 1,       # número de fila en Excel (1-indexed)
                "fecha":      ultima_fecha,
                "concepto":   concepto,
                "importe":    importe_str,
                "tipo":       tipo,
                "espacios_antes": espacios,
                "idx_guion":  idx_guion,
                "prefijo":    prefijo,
            })

    # ----------------------------------------------------------------
    # Mostrar resumen en consola
    # ----------------------------------------------------------------
    print(f"  Total filas con Concepto no vacío : {total_registros:>6}")
    print(f"  Total con guión '-' en Concepto   : {total_con_guion:>6}")
    print(f"  Registros PROBLEMÁTICOS            : {len(problemas):>6}")
    print()

    if not problemas:
        print("  ✅  No se encontraron registros con problemas en Concepto.\n")
    else:
        print(f"  {'#':<4} {'FilaXLS':<9} {'Fecha':<12} {'Tipo':<14} {'Espacios':<9} {'Concepto'}")
        print(f"  {'-'*4} {'-'*9} {'-'*12} {'-'*14} {'-'*9} {'-'*50}")
        for n, p in enumerate(problemas, 1):
            tipo_label = "Sin espacio" if p["tipo"] == "SIN_ESPACIO" else f"{p['espacios_antes']} espacios"
            print(f"  {n:<4} {p['fila_excel']:<9} {p['fecha']:<12} {p['tipo']:<14} {tipo_label:<9} [{p['concepto']}]")
        print()

    # ----------------------------------------------------------------
    # Generar reporte SQL (comentarios + SELECT de texto plano)
    # ----------------------------------------------------------------
    now = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")

    sql_lines = []
    sql_lines.append("-- ============================================================")
    sql_lines.append("-- REPORTE: Registros con CONCEPTO mal formateado")
    sql_lines.append(f"-- Fuente   : {EXCEL_FILE}  /  Hoja: {SHEET_NAME}")
    sql_lines.append(f"-- Generado : {now}")
    sql_lines.append("-- Regla    : El campo Concepto debe tener EXACTAMENTE UN")
    sql_lines.append("--            espacio antes del primer guión '-'.")
    sql_lines.append("-- Casos detectados:")
    sql_lines.append("--   (A) SIN_ESPACIO  : cero espacios antes del primer '-'")
    sql_lines.append("--   (B) MULTI_ESPACIO: dos o más espacios antes del primer '-'")
    sql_lines.append("-- ============================================================")
    sql_lines.append("")
    sql_lines.append(f"-- Total registros revisados  : {total_registros}")
    sql_lines.append(f"-- Total registros con guión  : {total_con_guion}")
    sql_lines.append(f"-- Total registros PROBLEMA   : {len(problemas)}")
    sql_lines.append("")

    if not problemas:
        sql_lines.append("-- ✅  No se encontraron problemas.")
    else:
        # Construir un SELECT con VALUES para visualizar en cualquier SQL editor
        sql_lines.append("-- Visualización de registros problemáticos:")
        sql_lines.append("-- (Ejecutar en Supabase SQL Editor o cualquier PostgreSQL)")
        sql_lines.append("")
        sql_lines.append("SELECT")
        sql_lines.append("    fila_excel,")
        sql_lines.append("    fecha,")
        sql_lines.append("    tipo_problema,")
        sql_lines.append("    espacios_antes_guion,")
        sql_lines.append("    concepto_original,")
        sql_lines.append("    concepto_sugerido")
        sql_lines.append("FROM (VALUES")

        rows_sql = []
        for p in problemas:
            # Concepto corregido sugerido: trim del prefijo + ' - ' + resto
            idx_g = p["idx_guion"]
            prefijo_limpio = p["prefijo"].rstrip()
            resto = p["concepto"][idx_g+1:].lstrip()
            sugerido = f"{prefijo_limpio} - {resto}"

            # Escapar comillas simples para SQL
            concepto_escaped  = p["concepto"].replace("'", "''")
            sugerido_escaped  = sugerido.replace("'", "''")
            fecha_val         = f"'{p['fecha']}'" if p["fecha"] else "NULL"

            rows_sql.append(
                f"    ({p['fila_excel']}, {fecha_val}, "
                f"'{p['tipo']}', {p['espacios_antes']}, "
                f"'{concepto_escaped}', "
                f"'{sugerido_escaped}')"
            )

        sql_lines.append(",\n".join(rows_sql))
        sql_lines.append(") AS t(fila_excel, fecha, tipo_problema, espacios_antes_guion, concepto_original, concepto_sugerido)")
        sql_lines.append("ORDER BY fila_excel;")
        sql_lines.append("")
        sql_lines.append("")

        # UPDATE sugeridos para cada registro en la tabla transactions
        sql_lines.append("-- ============================================================")
        sql_lines.append("-- UPDATE SUGERIDOS (aplicar sobre la tabla transactions)")
        sql_lines.append("-- Ajusta la condición WHERE según el identificador real")
        sql_lines.append("-- ============================================================")
        sql_lines.append("")

        for p in problemas:
            idx_g = p["idx_guion"]
            prefijo_limpio = p["prefijo"].rstrip()
            resto = p["concepto"][idx_g+1:].lstrip()
            sugerido = f"{prefijo_limpio} - {resto}"

            concepto_escaped  = p["concepto"].replace("'", "''")
            sugerido_escaped  = sugerido.replace("'", "''")
            fecha_val         = p["fecha"] if p["fecha"] else "NULL"

            sql_lines.append(f"-- Fila Excel: {p['fila_excel']}  |  Tipo: {p['tipo']}  |  Fecha: {fecha_val}")
            sql_lines.append(f"-- ORIGINAL : [{p['concepto']}]")
            sql_lines.append(f"-- SUGERIDO : [{sugerido}]")
            sql_lines.append(f"UPDATE transactions")
            sql_lines.append(f"SET    description = '{sugerido_escaped}'")
            sql_lines.append(f"WHERE  description = '{concepto_escaped}'")
            sql_lines.append(f"  AND  type        = 'expense'")
            sql_lines.append(f"  AND  date        = '{fecha_val}';")
            sql_lines.append("")

    sql_content = "\n".join(sql_lines)

    with open(OUTPUT_SQL, "w", encoding="utf-8") as f:
        f.write(sql_content)

    print(f"  📄  Reporte SQL generado: {OUTPUT_SQL}\n")
    print(f"{'='*70}\n")
    print(sql_content)


if __name__ == "__main__":
    main()
