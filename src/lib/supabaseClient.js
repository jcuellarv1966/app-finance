import { createClient } from '@supabase/supabase-js'

// Supabase backend configuration
// Primary: http://appfinance-supabase-557108-62-72-8-25.traefik.me (verified working - returns 401 which is OK)
const supabaseUrl = import.meta.env.VITE_SUPABASE_URL || 'http://appfinance-supabase-557108-62-72-8-25.traefik.me'
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY || 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3NzQ3NTE5NDcsImV4cCI6MTg5MzQ1NjAwMCwicm9sZSI6ImFub24iLCJpc3MiOiJzdXBhYmFzZSJ9.BJ2e2_ImPM-UmQ1-4ZFNQbFqwnPKUp0_Cf5ov6QXz0o'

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
