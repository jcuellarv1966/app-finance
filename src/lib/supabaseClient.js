import { createClient } from '@supabase/supabase-js'

// Supabase backend configuration
const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY

if (!supabaseUrl || !supabaseAnonKey) {
  console.error('[Supabase] Missing configuration. Check .env.local file.')
}

console.log('[Supabase] Initializing client with URL:', supabaseUrl)

export const supabase = createClient(supabaseUrl, supabaseAnonKey, {
  auth: {
    persistSession: true,
    autoRefreshToken: true,
  },
  realtime: {
    params: {
      eventsPerSecond: 10
    }
  }
})

// Test connection on module load
supabase.auth.getSession().then(({ error }) => {
  if (error) {
    console.log('[Supabase] Connection test - Auth error (expected if not logged in):', error.message)
  } else {
    console.log('[Supabase] Connection test - Successfully connected')
  }
}).catch(err => {
  console.error('[Supabase] Connection test - Failed to connect:', err.message)
})
