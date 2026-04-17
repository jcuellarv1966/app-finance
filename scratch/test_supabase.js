import { createClient } from '@supabase/supabase-js'
import dotenv from 'dotenv'
dotenv.config({ path: '.env.local' })

const supabaseUrl = process.env.VITE_SUPABASE_URL
const supabaseAnonKey = process.env.VITE_SUPABASE_ANON_KEY

console.log('Testing connection to:', supabaseUrl)

const supabase = createClient(supabaseUrl, supabaseAnonKey)

async function test() {
  console.log('Fetching categories...')
  const { data: catData, error: catError } = await supabase
    .from('categories')
    .select('*')
    .limit(1)
  
  if (catError) {
    console.error('Categories error:', catError)
  } else {
    console.log('Categories success:', catData)
  }

  console.log('Fetching transactions...')
  const { data: transData, error: transError } = await supabase
    .from('transactions')
    .select('*')
    .limit(1)
  
  if (transError) {
    console.error('Transactions error:', transError)
  } else {
    console.log('Transactions success:', transData)
  }
}

test()
