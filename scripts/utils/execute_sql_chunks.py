#!/usr/bin/env python3
"""
Simple script to read existing SQL chunk files and execute them against Supabase.
"""

import subprocess
import os

# Get all SQL chunk files
sql_dir = '/Users/jorgeeduardocuellarvelasquez/Library/CloudStorage/OneDrive-Personal/_SistemasPersonales/app-finance/sql_chunks'
sql_files = sorted([f for f in os.listdir(sql_dir) if f.endswith('.sql')])

print(f"Found {len(sql_files)} SQL chunk files:")
for f in sql_files:
    print(f"  - {f}")

print("\nTo execute these files, you need to:")
print("1. Have psql installed")
print("2. Provide your Supabase database connection string")
print("\nConnection string format: postgresql://postgres:PASSWORD@db.PROJECTREF.supabase.co:5432/postgres")
print("\nOnce you provide the connection string, I can execute all files automatically.")
