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

  // 30s timeout for data queries
  const timeoutMs = 30000
  const controller = new AbortController()
  const timeoutId = setTimeout(() => {
    console.warn('[Supabase] Request timeout after', timeoutMs, 'ms:', url)
    controller.abort()
  }, timeoutMs)

  // Merge with any existing signal from options
  const { signal: existingSignal, ...restOptions } = options
  if (existingSignal) {
    existingSignal.addEventListener('abort', () => controller.abort())
  }

  return fetch(url, {
    ...restOptions,
    signal: controller.signal,
  }).finally(() => clearTimeout(timeoutId))
}

// Use sessionStorage to avoid NavigatorLock contention between tabs/React Strict Mode
const localStore = {
  getItem: (key) => {
    try {
      return sessionStorage.getItem(key) ?? localStorage.getItem(key)
    } catch (e) {
      console.warn('[Supabase] storage read error:', e)
      return null
    }
  },
  setItem: (key, value) => {
    try {
      sessionStorage.setItem(key, value)
      localStorage.setItem(key, value)
    } catch (e) {
      console.warn('[Supabase] storage write error:', e)
    }
  },
  removeItem: (key) => {
    try {
      sessionStorage.removeItem(key)
      localStorage.removeItem(key)
    } catch (e) {
      console.warn('[Supabase] storage remove error:', e)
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
