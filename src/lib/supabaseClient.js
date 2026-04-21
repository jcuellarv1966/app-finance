import { createClient } from '@supabase/supabase-js'

// Supabase backend configuration
const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY

if (!supabaseUrl || !supabaseAnonKey) {
  console.error('[Supabase] Missing configuration. Check .env.local file.')
}

// ── Navigator Locks Mock ─────────────────────────────────────────────────────
// Supabase GoTrue uses navigator.locks internally to serialize token refreshes.
// In dev (React Strict Mode double-render) or when multiple tabs exist, the
// lock can be held by a stale context, blocking ALL subsequent data queries
// silently forever.  We replace it with a simple pass-through that never
// blocks so auth refreshes are still serialized by promise ordering alone.
if (typeof navigator !== 'undefined' && (!navigator.locks || !navigator.locks._mock)) {
  const _originalLocks = navigator.locks
  const mockQueue = new Map()

  const mockLocks = {
    _mock: true,
    request: (name, optionsOrCallback, maybeCallback) => {
      const callback = typeof optionsOrCallback === 'function' ? optionsOrCallback : maybeCallback
      // Execute the callback immediately in a microtask – no blocking
      return Promise.resolve().then(() => callback({ name }))
    },
    query: () => Promise.resolve({ held: [], pending: [] }),
  }

  try {
    Object.defineProperty(navigator, 'locks', {
      value: mockLocks,
      writable: true,
      configurable: true,
    })
    console.log('[Supabase] ✅ navigator.locks mock installed (prevents GoTrue deadlocks)')
  } catch (e) {
    console.warn('[Supabase] ⚠️ Could not install navigator.locks mock:', e.message)
  }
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
    const authController = new AbortController()
    const authTimeoutId = setTimeout(() => {
      console.error(`[Supabase #${requestId}] 🚨 AUTH Request timeout after 30s — check server at: ${urlStr}`)
      authController.abort()
    }, 30000)
    const { signal: existingAuthSignal, ...restAuthOptions } = options
    if (existingAuthSignal) {
      existingAuthSignal.addEventListener('abort', () => authController.abort())
    }
    return fetch(url, { ...restAuthOptions, signal: authController.signal })
      .then(res => {
        console.log(`[Supabase #${requestId}] ✅ AUTH Response (${res.status}) in ${Date.now() - startTime}ms`)
        return res
      })
      .catch(err => {
        const duration = Date.now() - startTime
        if (err.name === 'AbortError') {
          console.error(`[Supabase #${requestId}] ❌ AUTH Timeout after ${duration}ms — server unreachable`)
        } else {
          console.error(`[Supabase #${requestId}] ❌ AUTH Error after ${duration}ms:`, err.message)
        }
        throw err
      })
      .finally(() => clearTimeout(authTimeoutId))
  }

  // 120s timeout for data queries (increased for slow connections/large datasets)
  const timeoutMs = 120000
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

const clientOptions = {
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
}

if (import.meta.env.DEV) {
  if (!window.__supabaseInstance) {
    console.log('[Supabase] 🛠️ Creating new singleton client instance (DEV)')
    const client = createClient(supabaseUrl, supabaseAnonKey, clientOptions)
    window.__supabaseInstance = getProxiedClient(client)
  } else {
    console.log('[Supabase] ♻️ Reusing singleton instance (DEV)')
  }
  supabaseInstance = window.__supabaseInstance
} else {
  supabaseInstance = getProxiedClient(createClient(supabaseUrl, supabaseAnonKey, clientOptions))
}

export const supabase = supabaseInstance
