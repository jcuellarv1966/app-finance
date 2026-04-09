import { createClient } from '@supabase/supabase-js'

// Supabase backend configuration
const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY

if (!supabaseUrl || !supabaseAnonKey) {
  console.error('[Supabase] Missing configuration. Check .env.local file.')
}

console.log('[Supabase] Initializing client with URL:', supabaseUrl)

// Custom fetch with timeout for REST API calls, but NO timeout for auth requests
const fetchWithTimeout = (url, options = {}) => {
  const isAuthRequest = url.includes('/auth/v1/') || url.includes('/token') || url.includes('/user')

  if (isAuthRequest) {
    return fetch(url, options)
  }

  // Increased timeout to 30s for data queries
  const timeoutMs = 30000
  const controller = new AbortController()
  const timeoutId = setTimeout(() => controller.abort(), timeoutMs)

  return fetch(url, {
    ...options,
    signal: controller.signal,
  }).finally(() => clearTimeout(timeoutId))
}

// Custom localStorage to avoid NavigatorLock issues
const localStore = {
  getItem: (key) => {
    try {
      return localStorage.getItem(key)
    } catch (e) {
      console.warn('[Supabase] localStorage read error:', e)
      return null
    }
  },
  setItem: (key, value) => {
    try {
      localStorage.setItem(key, value)
    } catch (e) {
      console.warn('[Supabase] localStorage write error:', e)
    }
  },
  removeItem: (key) => {
    try {
      localStorage.removeItem(key)
    } catch (e) {
      console.warn('[Supabase] localStorage remove error:', e)
    }
  }
}

export const supabase = createClient(supabaseUrl, supabaseAnonKey, {
  auth: {
    persistSession: true,
    autoRefreshToken: true,
    detectSessionInUrl: false,
    storage: localStore,
    // Usar sessionStorage para evitar conflictos entre tabs
    storageKey: 'sb-app-finance-auth-token',
  },
  global: {
    fetch: fetchWithTimeout,
  },
})
