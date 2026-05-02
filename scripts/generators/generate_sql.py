import pandas as pd
import numpy as np

# Read Consolidado to get the monthly category sums
df_cons = pd.read_excel('RegistroIngresosEgresos_2026.xls', sheet_name='Consolidado', header=None, nrows=10)

# Categories are in A4:A8 (rows 4 to 8, col 0)
categories = df_cons.iloc[4:9, 0].dropna().tolist()
# Dates are in row 3, cols 1:15
col_dates = pd.to_datetime(df_cons.iloc[3, 1:15]).dt.strftime('%Y-%m').tolist()

# Build a dictionary: { 'YYYY-MM': { amount: 'Category' } }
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

print("Monthly Category Targets from Consolidado:")
for m, targets in monthly_cat_amounts.items():
    if targets:
        print(f"  {m}: {targets}")

# Read Ingresos to get individual transactions
df_ingresos = pd.read_excel('RegistroIngresosEgresos_2026.xls', sheet_name='Ingresos', header=None, skiprows=4, usecols=[0, 1])
df_ingresos.columns = ['Fecha', 'Importe']
df_ingresos = df_ingresos.dropna(subset=['Importe'])
df_ingresos = df_ingresos[df_ingresos['Importe'] > 0]
df_ingresos['Fecha'] = pd.to_datetime(df_ingresos['Fecha'])
df_ingresos['Month'] = df_ingresos['Fecha'].dt.strftime('%Y-%m')

print(f"\nTotal income transactions found in Ingresos: {len(df_ingresos)}")

# Group Ingresos by Month to see if sums match
monthly_ingresos = df_ingresos.groupby('Month')['Importe'].sum().to_dict()

# We will generate SQL updates
sql_statements = []
sql_statements.append("-- SQL Script to Update Income Categories")
sql_statements.append("BEGIN;")

for month, group in df_ingresos.groupby('Month'):
    targets = monthly_cat_amounts.get(month, {})
    
    # Try exact match for individual transactions
    unmatched_transactions = []
    unmatched_targets = targets.copy()
    
    for _, row in group.iterrows():
        date_str = row['Fecha'].strftime('%Y-%m-%d')
        amount = round(float(row['Importe']), 4)
        
        # If this exact amount is a target, assign it
        if amount in unmatched_targets:
            cat = unmatched_targets.pop(amount)
            sql = f"UPDATE transactions SET category = '{cat}' WHERE type = 'income' AND date = '{date_str}' AND amount = {amount};"
            sql_statements.append(sql)
        else:
            unmatched_transactions.append((date_str, amount))
            
    # If there are unmatched transactions, check if their sum matches an unmatched target
    if unmatched_transactions and unmatched_targets:
        total_unmatched = round(sum(amt for _, amt in unmatched_transactions), 4)
        if total_unmatched in unmatched_targets:
            cat = unmatched_targets[total_unmatched]
            for date_str, amount in unmatched_transactions:
                sql = f"UPDATE transactions SET category = '{cat}' WHERE type = 'income' AND date = '{date_str}' AND amount = {amount};"
                sql_statements.append(sql)
        else:
            print(f"WARNING: Month {month} has unmatched transactions that don't sum to any target!")
            print(f"  Unmatched tx: {unmatched_transactions}")
            print(f"  Unmatched targets: {unmatched_targets}")
            
sql_statements.append("COMMIT;")

with open('update_income_categories.sql', 'w') as f:
    f.write('\n'.join(sql_statements))

print("\nGenerated update_income_categories.sql")
