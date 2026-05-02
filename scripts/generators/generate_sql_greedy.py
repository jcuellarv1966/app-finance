import pandas as pd
import numpy as np

# Read Consolidado
df_cons = pd.read_excel('RegistroIngresosEgresos_2026.xls', sheet_name='Consolidado', header=None, nrows=10)

# The months go from column 1 to 35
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
            # If multiple columns map to same month (e.g. error in dates?), just add it or overwrite
            # It's better to add the targets just in case
            monthly_cat_amounts[month][val_rounded] = cat_name

# Read Ingresos
df_ingresos = pd.read_excel('RegistroIngresosEgresos_2026.xls', sheet_name='Ingresos', header=None, skiprows=4, usecols=[0, 1])
df_ingresos.columns = ['Fecha', 'Importe']
df_ingresos = df_ingresos.dropna(subset=['Importe'])
df_ingresos = df_ingresos[df_ingresos['Importe'] > 0]
df_ingresos['Fecha'] = pd.to_datetime(df_ingresos['Fecha'])
df_ingresos['Month'] = df_ingresos['Fecha'].dt.strftime('%Y-%m')

sql_statements = []
sql_statements.append("-- SQL Script to Update Income Categories (Fixed for all years)")
sql_statements.append("BEGIN;")

for month, group in df_ingresos.groupby('Month'):
    targets = monthly_cat_amounts.get(month, {})
    items = [(i, round(float(row['Importe']), 4), row['Fecha'].strftime('%Y-%m-%d')) for i, row in group.iterrows()]
    
    sorted_targets = sorted(targets.items(), key=lambda x: x[0], reverse=True)
    items.sort(key=lambda x: x[1], reverse=True)
    
    assignments = []
    
    for target_amt, cat in sorted_targets:
        current_sum = 0
        assigned_to_this = []
        for item in list(items):
            if current_sum + item[1] <= target_amt + 0.001:
                current_sum += item[1]
                assigned_to_this.append(item)
                items.remove(item)
        for item in assigned_to_this:
            assignments.append((item, cat))
            
    if items:
        default_cat = sorted_targets[0][1] if sorted_targets else 'Otros'
        for item in items:
            assignments.append((item, default_cat))
            
    for item, cat in assignments:
        date_str = item[2]
        amount = item[1]
        sql = f"UPDATE transactions SET category = '{cat}' WHERE type = 'income' AND date = '{date_str}' AND amount = {amount};"
        sql_statements.append(sql)

sql_statements.append("COMMIT;")

with open('update_income_categories.sql', 'w') as f:
    f.write('\n'.join(sql_statements))

print("Fixed greedy allocation complete. Wrote to update_income_categories.sql")
