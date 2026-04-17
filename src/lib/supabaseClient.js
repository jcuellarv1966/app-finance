import { createClient } from '@supabase/supabase-js'

// Supabase backend configuration
const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY

if (!supabaseUrl || !supabaseAnonKey) {
  console.error('[Supabase] Missing configuration. Check .env.local file.')
}

// Custom fetch with timeout for REST API calls
let requestCount = 0
const fetchWithTimeout = (url, options = {}) => {
  const requestId = ++requestCount
  const urlStr = String(url)
  const isAuthRequest = urlStr.includes('/auth/v1/') || urlStr.includes('/token') || urlStr.includes('/user')

  console.log(`[Supabase #${requestId}] 🚀 [${isAuthRequest ? 'AUTH' : 'DATA'}] Fetch starting:`, urlStr)

  if (isAuthRequest) {
    const startTime = Date.now()
    return fetch(url, options)
      .then(res => {
        console.log(`[Supabase #${requestId}] ✅ AUTH Response (${res.status}) in ${Date.now() - startTime}ms`)
        return res
      })
      .catch(err => {
        console.error(`[Supabase #${requestId}] ❌ AUTH Error:`, err.message)
        throw err
      })
  }

  // 30s timeout for data queries
  const timeoutMs = 30000
  const controller = new AbortController()
  const timeoutId = setTimeout(() => {
    console.warn(`[Supabase #${requestId}] 🚨 DATA Request timeout after ${timeoutMs}ms:`, urlStr)
    controller.abort()
  }, timeoutMs)

  // Merge with any existing signal from options
  const { signal: existingSignal, ...restOptions } = options
  if (existingSignal) {
    existingSignal.addEventListener('abort', () => controller.abort())
  }

  const startTime = Date.now()
  return fetch(url, {
    ...restOptions,
    signal: controller.signal,
  })
    .then(async (response) => {
      const duration = Date.now() - startTime
      console.log(`[Supabase #${requestId}] ✅ DATA Response (${response.status}) in ${duration}ms`)
      return response
    })
    .catch((error) => {
      const duration = Date.now() - startTime
      if (error.name === 'AbortError') {
        console.error(`[Supabase #${requestId}] ❌ DATA Aborted after ${duration}ms`)
      } else {
        console.error(`[Supabase #${requestId}] ❌ DATA Error after ${duration}ms:`, error.message)
      }
      throw error
    })
    .finally(() => clearTimeout(timeoutId))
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

// Singleton instance to prevent multiple GoTrue instances and Navigator Lock conflicts
let supabaseInstance

const getProxiedClient = (client) => {
  return new Proxy(client, {
    get(target, prop) {
      if (prop === 'from') {
        return (table) => {
          console.log(`[Supabase] 📡 Initiating query on table: ${table}`)
          return target.from(table)
        }
      }
      return target[prop]
    }
  })
}

if (import.meta.env.DEV) {
  if (!window.__supabaseInstance) {
    console.log('[Supabase] 🛠️ Creating new singleton client instance (DEV)')
    const client = createClient(supabaseUrl, supabaseAnonKey, {
      fetch: fetchWithTimeout,
      global: {
        fetch: fetchWithTimeout,
      },
      auth: {
        persistSession: true,
        autoRefreshToken: true,
        detectSessionInUrl: false,
        storage: localStore,
        storageKey: 'sb-app-finance-auth-v6',
      },
    })
    window.__supabaseInstance = getProxiedClient(client)
  } else {
    console.log('[Supabase] ♻️ Reusing singleton instance (DEV)')
  }
  supabaseInstance = window.__supabaseInstance
} else {
  const client = createClient(supabaseUrl, supabaseAnonKey, {
    fetch: fetchWithTimeout,
    global: {
      fetch: fetchWithTimeout,
    },
    auth: {
      persistSession: true,
      autoRefreshToken: true,
      detectSessionInUrl: false,
      storage: localStore,
      storageKey: 'sb-app-finance-auth-v6',
    },
  })
  supabaseInstance = getProxiedClient(client)
}

export const supabase = supabaseInstance
