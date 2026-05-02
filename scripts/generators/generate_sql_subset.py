import pandas as pd
import numpy as np
from itertools import combinations

# Read Consolidado to get the monthly category sums
df_cons = pd.read_excel('RegistroIngresosEgresos_2026.xls', sheet_name='Consolidado', header=None, nrows=10)

# Categories are in A4:A8 (rows 4 to 8, col 0)
col_dates = pd.to_datetime(df_cons.iloc[3, 1:15]).dt.strftime('%Y-%m').tolist()

monthly_cat_amounts = {}
for i, month in enumerate(col_dates):
    col_idx = i + 1
    monthly_cat_amounts[month] = {}
    for r_idx in range(4, 9):
        cat_name = df_cons.iloc[r_idx, 0]
        val = df_cons.iloc[r_idx, col_idx]
        if pd.notna(val) and val > 0:
            val_rounded = round(float(val), 4)
            monthly_cat_amounts[month][val_rounded] = cat_name

# Read Ingresos
df_ingresos = pd.read_excel('RegistroIngresosEgresos_2026.xls', sheet_name='Ingresos', header=None, skiprows=4, usecols=[0, 1])
df_ingresos.columns = ['Fecha', 'Importe']
df_ingresos = df_ingresos.dropna(subset=['Importe'])
df_ingresos = df_ingresos[df_ingresos['Importe'] > 0]
df_ingresos['Fecha'] = pd.to_datetime(df_ingresos['Fecha'])
df_ingresos['Month'] = df_ingresos['Fecha'].dt.strftime('%Y-%m')

sql_statements = []
sql_statements.append("-- SQL Script to Update Income Categories")
sql_statements.append("BEGIN;")

def find_partition(items, targets):
    # items is a list of (id, amount)
    # targets is a dict {amount: category}
    if not targets:
        return [] if not items else None
    
    if not items:
        return None
        
    target_amt, target_cat = list(targets.items())[0]
    remaining_targets = dict(list(targets.items())[1:])
    
    # Need to find a subset of items that sums to target_amt
    # Since N is small (< 20), we can just try combinations
    n = len(items)
    for r in range(1, n + 1):
        for combo in combinations(items, r):
            if abs(sum(c[1] for c in combo) - target_amt) < 0.001:
                # Found a subset!
                remaining_items = [item for item in items if item not in combo]
                
                if not remaining_targets:
                    # If this was the last target, all items should ideally be consumed
                    # But if there are leftover items, it's not a perfect partition
                    # We might just assign the leftover to the last category or "Otros"
                    # But let's try to find a perfect partition first
                    if not remaining_items:
                        return [(c[0], target_cat) for c in combo]
                else:
                    # Try to partition the rest
                    res = find_partition(remaining_items, remaining_targets)
                    if res is not None:
                        return [(c[0], target_cat) for c in combo] + res
    return None

for month, group in df_ingresos.groupby('Month'):
    targets = monthly_cat_amounts.get(month, {})
    items = [(i, round(float(row['Importe']), 4), row['Fecha'].strftime('%Y-%m-%d')) for i, row in group.iterrows()]
    
    # Try to partition
    # Extract just (id, amount) for the partitioner
    partition_items = [(x[0], x[1]) for x in items]
    partition = find_partition(partition_items, targets)
    
    if partition:
        # We found a exact partition!
        for item_id, cat in partition:
            # find date and amount
            orig_item = next(x for x in items if x[0] == item_id)
            date_str = orig_item[2]
            amount = orig_item[1]
            sql = f"UPDATE transactions SET category = '{cat}' WHERE type = 'income' AND date = '{date_str}' AND amount = {amount};"
            sql_statements.append(sql)
    else:
        print(f"Could not find exact partition for {month}. Assigning largest target to remaining.")
        # Greedy fallback
        remaining_items = list(items)
        for target_amt, target_cat in sorted(targets.items(), reverse=True):
            # assign largest item to this target? No, just assign to the target_cat
            # If we just assign all remaining to the largest category
            pass
        # Just assign all to the first category if no partition found
        cat = list(targets.values())[0] if targets else 'Otros'
        for item in remaining_items:
            date_str = item[2]
            amount = item[1]
            sql = f"UPDATE transactions SET category = '{cat}' WHERE type = 'income' AND date = '{date_str}' AND amount = {amount};"
            sql_statements.append(sql)

sql_statements.append("COMMIT;")

with open('update_income_categories.sql', 'w') as f:
    f.write('\n'.join(sql_statements))

print("Done. Wrote to update_income_categories.sql")
