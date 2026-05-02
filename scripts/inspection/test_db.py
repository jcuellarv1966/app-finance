import os
from supabase import create_client

url = os.environ.get("VITE_SUPABASE_URL")
key = os.environ.get("VITE_SUPABASE_ANON_KEY")

from dotenv import load_dotenv
load_dotenv('.env.local')
url = os.environ.get("VITE_SUPABASE_URL")
key = os.environ.get("VITE_SUPABASE_ANON_KEY")

supabase = create_client(url, key)

res = supabase.table('transactions').select('*').eq('type', 'income').execute()
import pandas as pd
df = pd.DataFrame(res.data)
if not df.empty:
    print(df[['id', 'date', 'amount', 'category', 'name']].head(20).to_string())
else:
    print("No data")
