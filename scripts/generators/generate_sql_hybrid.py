import pandas as pd
import numpy as np
from itertools import combinations

df_cons = pd.read_excel('RegistroIngresosEgresos_2026.xls', sheet_name='Consolidado', header=None, nrows=10)
monthly_cat_amounts = {}
for col_idx in range(1, 36):
    date_val = df_cons.iloc[3, col_idx]
    if pd.isna(date_val):
        continue
    month = pd.to_datetime(date_val).strftime('%Y-%m')
    if month not in monthly_cat_amounts:
        monthly_cat_amounts[month] = {}
    for r_idx in range(4, 9):
        cat_name = df_cons.iloc[r_idx, 0]
        val = df_cons.iloc[r_idx, col_idx]
        if pd.notna(val) and val > 0:
            val_rounded = round(float(val), 4)
            monthly_cat_amounts[month][val_rounded] = cat_name

# EXPLICIT OVERRIDE for the user request
# Jan 2024: add target 200 for TEC DATA
# Jan 2025: target 200 already exists for TEC DATA in Consolidado, but let's make sure it gets EXACTLY 200
monthly_cat_amounts.setdefault('2024-01', {})
monthly_cat_amounts['2024-01'][200.0] = 'TEC DATA - Ingresos x Matriculas y Pensiones'

df_ingresos = pd.read_excel('RegistroIngresosEgresos_2026.xls', sheet_name='Ingresos', header=None, skiprows=4, usecols=[0, 1])
df_ingresos.columns = ['Fecha', 'Importe']
df_ingresos = df_ingresos.dropna(subset=['Importe'])
df_ingresos = df_ingresos[df_ingresos['Importe'] > 0]
df_ingresos['Fecha'] = pd.to_datetime(df_ingresos['Fecha'])
df_ingresos['Month'] = df_ingresos['Fecha'].dt.strftime('%Y-%m')

sql_statements = []
sql_statements.append("-- SQL Script to Update Income Categories (Hybrid Exact + Greedy)")
sql_statements.append("BEGIN;")

def find_exact_subset(items, target):
    # items is list of tuples (item, amount)
    # find subset that exactly matches target
    for r in range(1, min(len(items) + 1, 6)):  # limit to max 5 items for performance
        for combo in combinations(items, r):
            if abs(sum(c[1] for c in combo) - target) < 0.001:
                return combo
    return None

for month, group in df_ingresos.groupby('Month'):
    targets = monthly_cat_amounts.get(month, {})
    items = [(i, round(float(row['Importe']), 4), row['Fecha'].strftime('%Y-%m-%d')) for i, row in group.iterrows()]
    
    assignments = []
    
    # 1. For each target, try to find an exact match subset
    # Sort targets to process TEC DATA first if month is Jan 2024/Jan 2025
    sorted_targets = sorted(targets.items(), key=lambda x: (x[1] != 'TEC DATA - Ingresos x Matriculas y Pensiones', -x[0]))
    
    remaining_items = list(items)
    
    for target_amt, cat in sorted_targets:
        # Check if there is an exact single match
        single_match = next((item for item in remaining_items if abs(item[1] - target_amt) < 0.001), None)
        if single_match:
            assignments.append((single_match, cat))
            remaining_items.remove(single_match)
        else:
            # Try to find a combination that matches exactly
            combo = find_exact_subset(remaining_items, target_amt)
            if combo:
                for item in combo:
                    assignments.append((item, cat))
                    remaining_items.remove(item)
            else:
                # If exact fails, we will fall back to greedy later
                pass
                
    # 2. For remaining targets, apply greedy
    # First, recalculate what targets still need filling
    # This is a bit tricky, so let's just do greedy for remaining items to remaining targets
    # (The simplest way is to just distribute remaining to the largest categories)
    # Actually, let's recalculate remaining target amounts
    for target_amt, cat in sorted_targets:
        assigned_to_this_cat = sum(item[1] for item, c in assignments if c == cat)
        remaining_target = target_amt - assigned_to_this_cat
        if remaining_target > 0.001:
            # Greedy fill
            remaining_items.sort(key=lambda x: x[1], reverse=True)
            to_assign = []
            for item in list(remaining_items):
                if item[1] <= remaining_target + 0.001:
                    remaining_target -= item[1]
                    to_assign.append(item)
                    remaining_items.remove(item)
            for item in to_assign:
                assignments.append((item, cat))

    # 3. Any leftover items go to the largest category
    if remaining_items:
        default_cat = sorted_targets[0][1] if sorted_targets else 'Otros'
        for item in remaining_items:
            assignments.append((item, default_cat))

    for item, cat in assignments:
        date_str = item[2]
        amount = item[1]
        sql = f"UPDATE transactions SET category = '{cat}' WHERE type = 'income' AND date = '{date_str}' AND amount = {amount};"
        sql_statements.append(sql)

sql_statements.append("COMMIT;")

with open('update_income_categories.sql', 'w') as f:
    f.write('\n'.join(sql_statements))

print("Hybrid allocation complete. Wrote to update_income_categories.sql")
