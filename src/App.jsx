import { useState, useEffect, useRef } from 'react'
import { supabase } from './lib/supabaseClient'
import { sincronizarConInfraestructura } from './services/infraSync'
import Sidebar from './components/Sidebar'
import Dashboard from './components/Dashboard'
import TransactionList from './components/TransactionList'
import TransactionModal from './components/TransactionModal'
import TransactionPage from './components/TransactionPage'
import SaldosPage from './components/SaldosPage'
import ResumenUnified from './components/ResumenUnified'
import ConsolidadoPage from './components/ConsolidadoPage'
import RecurringPage from './components/RecurringPage'
import SettingsPage from './components/SettingsPage'
import CategoriesPage from './components/CategoriesPage'
import LoginPage from './components/LoginPage'
import EntidadesPage from './components/EntidadesPage'
import MovimientosPage from './components/MovimientosPage'
import { Plus, LogOut, Calendar, Menu, Wallet } from 'lucide-react'
import { useIsMobile } from './hooks/useMediaQuery'
import { getStartOfMonth, getEndOfMonth } from './utils/date'

const STORAGE_KEY = 'finance_app_react_data'

const DEFAULT_CATEGORIES = {
  expense: [
    'Pasajes', 'Transportes Interprovinciales', 'Combustibles', 'Viaticos', 
    'Llamadas Telefonicas', 'Internet', 'Alquileres de Inmuebles', 
    'Pago de Servicios Publicos', 'Compra de 01 Balon de Gas', 'Corte de Pelo', 
    'Articulos Personales', 'Articulos Personales para Terceros', 'Ropa y Accesorios', 
    'Materiales de Limpieza', 'Servicios de Lavanderia', 'Gastos Medicos', 
    'Mascotas', 'Materiales Educativos', 'Materiales de Oficina', 
    'Propaganda y Publicidad', 'Fotocopias', 'Trámites', 'Pago de Remuneraciones', 
    'Esparcimiento', 'Equipos, Perifericos y Accesorios', 'Compra de US$', 
    'Cambio de Divisas', 'Envios de Dinero', 'Costos por Envios de Dinero', 
    'Depositos Bancarios', 'Retiros Bancarios', 'Tributos por Pagar', 
    'Ajuste por Diferencia', 'Habilitacion de Infraestructura', 
    'Resarcimiento para Terceros', 'Prestamos a Terceros', 'Devolucion de Prestamos'
  ],
  income: [
    'Ingresos por Remuneraciones / Intereses Devengados',
    'Alquileres de Locales',
    'TEC DATA - Ingresos x Matriculas y Pensiones',
    'Prestamos de Terceros',
    'Aportes de Terceros',
    'Otros'
  ]
}


function App() {
  const [state, setState] = useState({
    transactions: [],
    categories: DEFAULT_CATEGORIES,
    pendingConfirmations: []
  })

  const [isModalOpen, setIsModalOpen] = useState(false)
  const [editingTransaction, setEditingTransaction] = useState(null)
  const [view, setView] = useState('dashboard')
  const [darkMode, setDarkMode] = useState(() => {
    const saved = localStorage.getItem(`${STORAGE_KEY}_theme`)
    return saved ? JSON.parse(saved) : true
  })

  // Date filter state
  const [dateFilter, setDateFilter] = useState({
    startDate: getStartOfMonth(),
    endDate: getEndOfMonth()
  })
  const [initialDashboardMonthSet, setInitialDashboardMonthSet] = useState(false)

  // Automatically select the most recent month with data once transactions are loaded
  useEffect(() => {
    if (state.transactions.length > 0 && !initialDashboardMonthSet) {
      const latestDateStr = state.transactions.reduce((max, t) => t.date > max ? t.date : max, state.transactions[0].date);
      const latestDate = new Date(latestDateStr + 'T00:00:00');
      const year = latestDate.getFullYear();
      const month = String(latestDate.getMonth() + 1).padStart(2, '0');
      const lastDay = new Date(year, latestDate.getMonth() + 1, 0).getDate();

      setDateFilter({
        startDate: `${year}-${month}-01`,
        endDate: `${year}-${month}-${String(lastDay).padStart(2, '0')}`
      });
      setInitialDashboardMonthSet(true);
    }
  }, [state.transactions, initialDashboardMonthSet]);

  // Mobile menu state
  const [isMobileMenuOpen, setIsMobileMenuOpen] = useState(false)
  const isMobile = useIsMobile()

  // Auth State
  const [user, setUser] = useState(null)
  const [userProfile, setUserProfile] = useState(null)
  const [loading, setLoading] = useState(true)
  const [loadingError, setLoadingError] = useState(null)

  // Track which userId data has already been loaded to prevent duplicate loads
  const loadedUserIdRef = useRef(null)
  const isLoadingRef = useRef(false)

  // Safety timeout: if loading takes too long, show error with retry button
  useEffect(() => {
    if (loading && user) {
      const timeout = setTimeout(() => {
        console.warn('[App] Loading timeout after 45s - forcing load complete')
        isLoadingRef.current = false
        setLoading(false)
        setIsDataLoading(false)
        setLoadingError('Tiempo de espera agotado. El servidor puede estar lento. Intenta de nuevo.')
      }, 45000)

      return () => clearTimeout(timeout)
    }
  }, [loading, user])

  // Check active session on mount
  useEffect(() => {
    let isMounted = true
    const authInitializedRef = { current: false }

    const fetchUserProfile = async (currentUser) => {
      if (!currentUser) {
        if (isMounted) setLoading(false)
        return
      }

      let fullName = currentUser.user_metadata?.full_name || currentUser.user_metadata?.name

      if (!fullName) {
        try {
          const { data: profile, error } = await supabase
            .from('profiles')
            .select('full_name')
            .eq('id', currentUser.id)
            .maybeSingle()

          if (!error && profile?.full_name) {
            fullName = profile.full_name
          }
        } catch (err) {
          console.warn('[Auth] Could not fetch profile:', err)
        }
      }

      if (!fullName) {
        fullName = currentUser.email?.split('@')[0]
      }

      if (isMounted) {
        setUserProfile({ full_name: fullName, email: currentUser.email })
        setLoading(false)
        console.log('[Auth] User loaded, full_name:', fullName)
      }
    }

    const initializeAuth = async () => {
      if (authInitializedRef.current) return
      
      const { data: { session } } = await supabase.auth.getSession()
      const initialUser = session?.user ?? null

      if (isMounted) {
        setUser(initialUser)
        if (initialUser) {
          // Profile loading is handled by the common function below
          await fetchUserProfile(initialUser)
        } else {
          setLoading(false)
        }
        authInitializedRef.current = true
      }
    }

    initializeAuth()

    const { data: { subscription } } = supabase.auth.onAuthStateChange(async (event, session) => {
      console.log('[Auth] State change event:', event)
      const currentUser = session?.user ?? null

      if (isMounted) {
        // Only update if user changed or it's a critical event
        if (event === 'SIGNED_IN' || event === 'SIGNED_OUT' || event === 'USER_UPDATED') {
          // Optimization: only update state if user ID actually changed to prevent re-render loops
          setUser(prevUser => {
            if (currentUser?.id === prevUser?.id && event !== 'SIGNED_OUT') {
              return prevUser
            }
            return currentUser
          })

          if (currentUser) {
            await fetchUserProfile(currentUser)
          } else {
            setUserProfile(null)
            setLoading(false)
          }
        }
      }
    })

    return () => {
      isMounted = false
      subscription.unsubscribe()
    }
  }, [])

  // Load transactions and categories when user changes
  const [isDataLoading, setIsDataLoading] = useState(false)

  useEffect(() => {
    if (user) {
      // Only load if we haven't already loaded data for this specific user AND not currently loading
      if (loadedUserIdRef.current !== user.id && !isLoadingRef.current) {
        console.log('[App] User logged in, loading data for:', user.email)
        loadData()
      } else if (isLoadingRef.current) {
        console.log('[App] Data load already in progress, skipping duplicate for:', user.email)
      } else {
        console.log('[App] Data already loaded for user, skipping:', user.email)
      }
    } else {
      console.log('[App] No user, clearing data and states')
      // Reset all user-related refs and state
      loadedUserIdRef.current = null
      isLoadingRef.current = false
      
      setState({ 
        transactions: [], 
        categories: DEFAULT_CATEGORIES, 
        pendingConfirmations: [] 
      })
      
      setUserProfile(null)
      setLoading(false)
      setIsDataLoading(false)
      setLoadingError(null)
    }
  }, [user])

  useEffect(() => {
    localStorage.setItem(`${STORAGE_KEY}_theme`, JSON.stringify(darkMode))
    if (darkMode) {
      document.documentElement.classList.remove('light-mode')
    } else {
      document.documentElement.classList.add('light-mode')
    }
  }, [darkMode])

  const loadData = async () => {
    if (!user) {
      console.warn('[Data] No user to load data for')
      setLoading(false)
      setIsDataLoading(false)
      return
    }

    // Guard against concurrent calls
    if (isLoadingRef.current) {
      console.warn('[Data] Load already in progress, ignoring duplicate call')
      return
    }

    // Capture the user.id at the start so we can mark it as loaded even if user state changes
    const currentUserId = user.id

    console.log('[Data] Loading data for user:', currentUserId)
    isLoadingRef.current = true
    setIsDataLoading(true)
    setLoading(true)

    try {
      const startTime = Date.now()
      console.log(`[Data] 🚀 Loading data for user: ${currentUserId}`)
      const queryStart = Date.now()

      // 1. Fetch Categories
      console.log('[Data] 🏃 Fetching categories...')
      const catResultPromise = supabase
        .from('categories')
        .select('*')
        .eq('user_id', currentUserId)
        .then(res => {
          console.log(`[Data] ✅ Categories fetch finished in ${Date.now() - queryStart}ms`)
          return res
        })

      // 2. Fetch Transactions (Initial Batch)
      console.log('[Data] 🏃 Fetching transactions...')
      const transResultPromise = supabase
        .from('transactions')
        .select('*')
        .eq('user_id', currentUserId)
        .order('date', { ascending: false })
        .range(0, 999)
        .then(res => {
          console.log(`[Data] ✅ Transactions fetch finished in ${Date.now() - queryStart}ms`)
          return res
        })

      const [catResult, batchResult] = await Promise.all([
        catResultPromise,
        transResultPromise
      ])
      console.log(`[Data] 🏁 All parallel fetches completed in ${Date.now() - queryStart}ms`)

      // ── Process Categories ──────────────────────────────────────────
      if (catResult.error) {
        console.error('[Data] ❌ Categories error:', catResult.error.message)
        setState(prev => ({ ...prev, categories: DEFAULT_CATEGORIES }))
      } else {
        const categoriesData = catResult.data || []
        const dbExpenseNames = categoriesData.filter(c => c.type === 'expense').map(c => c.name.trim())
        const dbIncomeNames = categoriesData.filter(c => c.type === 'income').map(c => c.name.trim())

        // Sync with defaults (trimmed and unique)
        const mergedExpense = [...new Set([...DEFAULT_CATEGORIES.expense.map(c => c.trim()), ...dbExpenseNames])].sort((a, b) => a.localeCompare(b, 'es'))
        const mergedIncome = [...new Set([...DEFAULT_CATEGORIES.income.map(c => c.trim()), ...dbIncomeNames])].sort((a, b) => a.localeCompare(b, 'es'))

        setState(prev => ({ ...prev, categories: { expense: mergedExpense, income: mergedIncome } }))
      }

      // ── Process Transactions ────────────────────────────────────────
      const allTransactions = []
      if (batchResult.error) {
        console.error('[Data] ❌ Transactions first batch error:', batchResult.error.message)
        setLoadingError(`Error cargando transacciones: ${batchResult.error.message}`)
      } else {
        const batchData = batchResult.data || []
        allTransactions.push(...batchData)
        console.log(`[Data] 📥 First batch processed: ${batchData.length}`)

        // Update state with first batch immediately
        setState(prev => ({ ...prev, transactions: [...allTransactions] }))

        // 3. Load the rest if needed
        if (batchData.length === 1000) {
          let hasMore = true
          let rangeStart = 1000
          const batchSize = 1000

          while (hasMore) {
            // CRITICAL: Stop loading if the user logged out during the process
            if (!isLoadingRef.current) {
              console.log('[Data] 🛑 Loading aborted mid-process (user logged out)')
              hasMore = false
              break
            }

            console.log(`[Data] 📥 Loading more transactions (${rangeStart}...)`)
            const { data: moreData, error: moreError } = await supabase
              .from('transactions')
              .select('*')
              .eq('user_id', currentUserId)
              .order('date', { ascending: false })
              .range(rangeStart, rangeStart + batchSize - 1)

            if (moreError) {
              console.error('[Data] ❌ Batch error:', moreError.message)
              break
            }

            if (moreData && moreData.length > 0) {
              allTransactions.push(...moreData)
              setState(prev => ({ ...prev, transactions: [...allTransactions] }))

              if (moreData.length < batchSize) {
                hasMore = false
              } else {
                rangeStart += batchSize
              }
            } else {
              hasMore = false
            }
          }
        }
      }

      const totalTime = ((Date.now() - startTime) / 1000).toFixed(2)
      console.log(`[Data] ✨ Load sequence complete in ${totalTime}s. Total transactions: ${allTransactions.length}`)
      loadedUserIdRef.current = currentUserId
      
      // Aseguramos que el estado final tenga TODO antes de quitar el loading
      setState(prev => ({ ...prev, transactions: [...allTransactions] }))
    } catch (err) {
      console.error('[Data] ❌ Critical load error:', err)
      setLoadingError(`Error crítico al cargar datos: ${err.message || 'Error desconocido'}`)
    } finally {
      console.log('[Data] 🏁 Finally: clearing loading states')
      isLoadingRef.current = false
      setLoading(false)
      setIsDataLoading(false)
    }
  }

  const handleLogin = async (email, password) => {
    console.log('[Login] Attempting login for:', email)
    const { data, error } = await supabase.auth.signInWithPassword({ email, password })

    if (error) {
      console.error('[Login] Error:', error.message, 'Status:', error.status)
      return { success: false, message: error.message }
    }

    console.log('[Login] Success:', data.user.email)
    // Note: onAuthStateChange will handle setting the user state
    return { success: true }
  }

  const handleSignup = async (userData) => {
    console.log('[Signup] Attempting signup for:', userData.email)
    const { data, error } = await supabase.auth.signUp({
      email: userData.email,
      password: userData.password,
      options: { data: { full_name: userData.name } }
    })

    if (error) {
      console.error('[Signup] Error:', error.message, 'Status:', error.status, 'Details:', error)
      return { success: false, message: error.message }
    }

    console.log('[Signup] Success:', data)
    setUser(data.user)
    return { success: true }
  }

  const handleLogout = () => {
    console.log('[Logout] Initiating logout...')

    // 1. Stop any ongoing data loading
    isLoadingRef.current = false
    loadedUserIdRef.current = null

    // 2. Manually clear the session from both storages immediately.
    //    This prevents the old token from being restored on page refresh,
    //    regardless of whether the server-side signOut succeeds.
    const storageKey = 'sb-app-finance-auth-v6'
    try {
      sessionStorage.removeItem(storageKey)
      localStorage.removeItem(storageKey)
    } catch (e) {
      console.warn('[Logout] Could not clear storage:', e)
    }

    // 3. Update UI state synchronously — user sees login page instantly
    setUser(null)
    setUserProfile(null)
    setView('dashboard')

    // 4. Notify the server asynchronously (fire-and-forget).
    //    If the server is slow or unreachable, we are already logged out locally.
    supabase.auth.signOut().then(() => {
      console.log('[Logout] Server-side sign out complete')
    }).catch(err => {
      console.warn('[Logout] Server sign out failed (local logout still complete):', err.message)
    })
  }

  const handleResetPassword = async (email) => {
    const { error } = await supabase.auth.resetPasswordForEmail(email, {
      redirectTo: `${window.location.origin}/auth/callback`
    })
    if (error) {
      return { success: false, message: error.message }
    }
    return { success: true }
  }

  const addTransaction = async (data) => {
    if (!user) {
      console.error('[Transaction] No user logged in')
      return
    }

    console.log('[Transaction] Creating transaction:', data)

    const transactionData = {
      user_id: user.id,
      name: data.name,
      amount: parseFloat(data.amount),
      type: data.type,
      category: data.category,
      date: data.date,
      frequency: data.frequency || 'one-time',
      notes: data.notes || ''
    }

    let resultTransaction
    try {
      if (editingTransaction) {
        // Update existing transaction
        console.log('[Transaction] Updating transaction:', editingTransaction.id)
        const { data: updated, error } = await supabase
          .from('transactions')
          .update(transactionData)
          .eq('id', editingTransaction.id)
          .select()
          .single()

        if (error) {
          console.error('[Transaction] Update error:', error)
          alert('Error al actualizar: ' + error.message)
          return
        }
        resultTransaction = updated
        console.log('[Transaction] Updated successfully:', resultTransaction)
      } else {
        // Insert new transaction
        console.log('[Transaction] Inserting new transaction')
        const { data: created, error } = await supabase
          .from('transactions')
          .insert([transactionData])
          .select()
          .single()

        if (error) {
          console.error('[Transaction] Insert error:', error)
          alert('Error al guardar: ' + error.message)
          return
        }
        resultTransaction = created
        console.log('[Transaction] Created successfully:', resultTransaction)

        // ── Sincronizar con app-infraestructura si aplica ──────────────────
        if (data.category === 'Habilitación de Infraestructura' && data.subtipo) {
          console.log('[Transaction] Disparando sync con infraestructura, subtipo:', data.subtipo)
          await sincronizarConInfraestructura(resultTransaction, data.subtipo)
        }
        // ──────────────────────────────────────────────────────────────────
      }

      // Update local state - create new array to ensure React detects the change
      const updatedTransactions = editingTransaction
        ? state.transactions.map(t => t.id === editingTransaction.id ? resultTransaction : t)
        : [resultTransaction, ...state.transactions]

      console.log('[Transaction] Updating state:', updatedTransactions.length, 'transactions')

      setState(prev => ({
        ...prev,
        transactions: updatedTransactions
      }))

      setEditingTransaction(null)
      setIsModalOpen(false)
      console.log('[Transaction] Local state updated, modal closed')
    } catch (err) {
      console.error('[Transaction] Unexpected error:', err)
      alert('Error inesperado: ' + err.message)
    }
  }

  const deleteTransaction = async (id) => {
    if (!user) return

    const { error } = await supabase
      .from('transactions')
      .delete()
      .eq('id', id)

    if (error) {
      console.error('Error deleting transaction:', error)
      return
    }

    setState(prev => ({
      ...prev,
      transactions: prev.transactions.filter(t => t.id !== id)
    }))
  }

  // Funciones para gestionar categorías
  const addCategory = async (name, type) => {
    if (!user) return

    console.log('[Category] Adding category:', name, type)

    // Verificar si ya existe
    if (state.categories[type].includes(name)) {
      alert('Esta categoría ya existe')
      return
    }

    // Guardar en Supabase
    const { data, error } = await supabase
      .from('categories')
      .insert([{ user_id: user.id, name, type }])
      .select()
      .single()

    if (error) {
      console.error('[Category] Error adding:', error)
      alert('Error al guardar: ' + error.message)
      return
    }

    // Actualizar estado local
    setState(prev => ({
      ...prev,
      categories: {
        ...prev.categories,
        [type]: [...prev.categories[type], name]
      }
    }))
    console.log('[Category] Added successfully:', data)
  }

  const deleteCategory = async (name, type) => {
    if (!user) return

    console.log('[Category] Deleting category:', name, type)

    // Eliminar de Supabase
    const { error } = await supabase
      .from('categories')
      .delete()
      .eq('user_id', user.id)
      .eq('name', name)
      .eq('type', type)

    if (error) {
      console.error('[Category] Error deleting:', error)
      alert('Error al eliminar: ' + error.message)
      return
    }

    // Actualizar estado local
    setState(prev => ({
      ...prev,
      categories: {
        ...prev.categories,
        [type]: prev.categories[type].filter(cat => cat !== name)
      }
    }))
    console.log('[Category] Deleted successfully:', name)
  }

  const editCategory = async (oldName, newName, newType) => {
    if (!user) return

    console.log('[Category] Editing category:', oldName, '->', newName, newType)

    // Verificar si ya existe
    if (state.categories[newType].includes(newName) && oldName !== newName) {
      alert('Esta categoría ya existe')
      return
    }

    // Determinar el tipo anterior buscando en las categorías
    const oldType = state.categories.expense.includes(oldName) ? 'expense' : 'income'

    // Actualizar en Supabase
    const { error } = await supabase
      .from('categories')
      .update({ name: newName, type: newType })
      .eq('user_id', user.id)
      .eq('name', oldName)

    if (error) {
      console.error('[Category] Error editing:', error)
      alert('Error al actualizar: ' + error.message)
      return
    }

    // Actualizar estado local - primero eliminar la antigua
    setState(prev => ({
      ...prev,
      categories: {
        expense: prev.categories.expense.filter(cat => cat !== oldName),
        income: prev.categories.income.filter(cat => cat !== oldName)
      }
    }))
    // Luego agregar la nueva
    setTimeout(() => {
      setState(prev => ({
        ...prev,
        categories: {
          ...prev.categories,
          [newType]: [...prev.categories[newType], newName]
        }
      }))
    }, 0)
    console.log('[Category] Edited successfully')
  }

  const openEditModal = (transaction) => {
    setEditingTransaction(transaction)
    setIsModalOpen(true)
  }

  // Mostrar TODAS las transacciones (sin filtrar por mes)
  const filteredTransactions = state.transactions

  if (loading) {
    const transactionCount = state.transactions.length
    return (
      <div className="min-h-screen bg-[#010101]/50 flex items-center justify-center">
        <div className="text-center space-y-4">
          <div className="w-16 h-16 border-4 border-accent-primary border-t-transparent rounded-full animate-spin mx-auto"></div>
          <p className="text-slate-400">
            {transactionCount > 0
              ? `Cargando ${transactionCount} transacciones...`
              : 'Cargando...'
            }
          </p>
          {loadingError && (
            <div className="mt-4 p-3 bg-red-500/10 border border-red-500/20 rounded-xl">
              <p className="text-red-400 text-sm">{loadingError}</p>
              <button
                onClick={() => { setLoadingError(null); setLoading(true); }}
                className="mt-2 text-xs text-accent-primary hover:underline"
              >
                Reintentar
              </button>
            </div>
          )}
        </div>
      </div>
    )
  }

  if (!user) {
    return (
      <LoginPage
        onLogin={handleLogin}
        onSignup={handleSignup}
        onReset={handleResetPassword}
      />
    )
  }

  return (
    <div className="flex min-h-screen bg-[#010101]/50 overflow-hidden">
      <Sidebar
        currentView={view}
        setView={setView}
        onLogout={handleLogout}
        user={user}
        userProfile={userProfile}
        isOpen={isMobileMenuOpen}
        onClose={() => setIsMobileMenuOpen(false)}
        isMobile={isMobile}
      />

      {/* Mobile Header - Fixed outside scrollable main */}
      {isMobile && (
        <header className="fixed top-4 left-4 right-4 z-30 glass-card rounded-2xl p-4 flex items-center justify-between">
          <div className="flex items-center gap-2 text-lg font-bold bg-gradient-to-r from-accent-primary to-accent-secondary bg-clip-text text-transparent">
            <Wallet className="text-accent-primary" size={24} />
            FinanceApp
          </div>
          <button
            onClick={() => setIsMobileMenuOpen(true)}
            className="p-2 text-slate-400 hover:text-white transition-colors"
          >
            <Menu size={24} />
          </button>
        </header>
      )}

      <main className="flex-1 p-4 lg:p-10 lg:pl-8 space-y-6 lg:space-y-8 overflow-y-auto" style={{ paddingTop: isMobile ? '84px' : undefined }}>

        {view === 'dashboard' ? (
          <>
            <header className="hidden lg:flex flex-col md:flex-row md:items-center justify-between gap-4">
              <div>
                <h1 className="text-3xl font-bold tracking-tight">
                  Dashboard Financiero
                </h1>
                <p className="text-slate-400 mt-1">
                  {new Date().toLocaleDateString('es-ES', { weekday: 'long', day: 'numeric', month: 'long', year: 'numeric' })}
                </p>
              </div>

              <div className="flex items-center gap-3">
                <div className="flex items-center gap-2 bg-white/5 border border-white/10 rounded-xl px-4 py-2">
                  <label className="text-xs font-semibold text-slate-500 uppercase">Desde:</label>
                  <div className="relative flex items-center">
                    <input
                      ref={(ref) => {
                        if (ref) {
                          ref.style.setProperty('-webkit-calendar-picker-indicator', 'none', 'important');
                        }
                      }}
                      type="date"
                      value={dateFilter.startDate}
                      onChange={(e) => setDateFilter(prev => ({ ...prev, startDate: e.target.value }))}
                      onClick={(e) => {
                        const rect = e.target.getBoundingClientRect();
                        const x = rect.right - 20;
                        const y = rect.top + rect.height / 2;
                        if (e.detail === 2) {
                          e.target.showPicker?.();
                        }
                      }}
                      className="bg-transparent text-sm text-white focus:outline-none pr-6 cursor-pointer"
                    />
                    <button
                      type="button"
                      onClick={(e) => {
                        e.preventDefault();
                        const input = e.currentTarget.previousSibling;
                        input?.showPicker?.();
                      }}
                      className="absolute right-0 top-1/2 -translate-y-1/2 text-slate-400 hover:text-white transition-colors cursor-pointer p-1"
                    >
                      <Calendar size={16} />
                    </button>
                  </div>
                  <span className="text-slate-600">|</span>
                  <label className="text-xs font-semibold text-slate-500 uppercase">Hasta:</label>
                  <div className="relative flex items-center">
                    <input
                      ref={(ref) => {
                        if (ref) {
                          ref.style.setProperty('-webkit-calendar-picker-indicator', 'none', 'important');
                        }
                      }}
                      type="date"
                      value={dateFilter.endDate}
                      onChange={(e) => setDateFilter(prev => ({ ...prev, endDate: e.target.value }))}
                      onClick={(e) => {
                        const rect = e.target.getBoundingClientRect();
                        const x = rect.right - 20;
                        const y = rect.top + rect.height / 2;
                        if (e.detail === 2) {
                          e.target.showPicker?.();
                        }
                      }}
                      className="bg-transparent text-sm text-white focus:outline-none pr-6 cursor-pointer"
                    />
                    <button
                      type="button"
                      onClick={(e) => {
                        e.preventDefault();
                        const input = e.currentTarget.previousSibling;
                        input?.showPicker?.();
                      }}
                      className="absolute right-0 top-1/2 -translate-y-1/2 text-slate-400 hover:text-white transition-colors cursor-pointer p-1"
                    >
                      <Calendar size={16} />
                    </button>
                  </div>
                </div>
                <button
                  onClick={() => { setEditingTransaction(null); setIsModalOpen(true); }}
                  className="flex items-center gap-2 bg-accent-primary hover:bg-accent-secondary px-4 py-2 rounded-xl text-sm font-semibold whitespace-nowrap transition-all shadow-lg shadow-indigo-500/20 active:scale-95"
                >
                  <Plus size={18} />
                  Añadir Registro
                </button>
              </div>
            </header>

            {/* Mobile Header Dashboard */}
            {isMobile && (
              <div className="space-y-4">
                <div>
                  <h1 className="text-2xl font-bold tracking-tight">
                    Dashboard
                  </h1>
                  <p className="text-slate-400 text-sm mt-1">
                    {new Date().toLocaleDateString('es-ES', { day: 'numeric', month: 'short', year: 'numeric' })}
                  </p>
                </div>

                <div className="flex flex-col gap-3">
                  <div className="flex items-center gap-2 bg-white/5 border border-white/10 rounded-xl px-3 py-2">
                    <label className="text-[10px] font-semibold text-slate-500 uppercase">Desde:</label>
                    <div className="relative flex-1 flex items-center">
                      <input
                        ref={(ref) => {
                          if (ref) {
                            ref.style.setProperty('-webkit-calendar-picker-indicator', 'none', 'important');
                          }
                        }}
                        type="date"
                        value={dateFilter.startDate}
                        onChange={(e) => setDateFilter(prev => ({ ...prev, startDate: e.target.value }))}
                        className="bg-transparent text-xs text-white focus:outline-none pr-4 w-full"
                      />
                      <button
                        type="button"
                        onClick={(e) => {
                          e.preventDefault();
                          const input = e.currentTarget.previousSibling;
                          input?.showPicker?.();
                        }}
                        className="absolute right-0 text-slate-400 hover:text-white transition-colors cursor-pointer p-1"
                      >
                        <Calendar size={14} />
                      </button>
                    </div>
                  </div>
                  <div className="flex items-center gap-2 bg-white/5 border border-white/10 rounded-xl px-3 py-2">
                    <label className="text-[10px] font-semibold text-slate-500 uppercase">Hasta:</label>
                    <div className="relative flex-1 flex items-center">
                      <input
                        ref={(ref) => {
                          if (ref) {
                            ref.style.setProperty('-webkit-calendar-picker-indicator', 'none', 'important');
                          }
                        }}
                        type="date"
                        value={dateFilter.endDate}
                        onChange={(e) => setDateFilter(prev => ({ ...prev, endDate: e.target.value }))}
                        className="bg-transparent text-xs text-white focus:outline-none pr-4 w-full"
                      />
                      <button
                        type="button"
                        onClick={(e) => {
                          e.preventDefault();
                          const input = e.currentTarget.previousSibling;
                          input?.showPicker?.();
                        }}
                        className="absolute right-0 text-slate-400 hover:text-white transition-colors cursor-pointer p-1"
                      >
                        <Calendar size={14} />
                      </button>
                    </div>
                  </div>
                </div>

                <button
                  onClick={() => { setEditingTransaction(null); setIsModalOpen(true); }}
                  className="w-full flex items-center justify-center gap-2 bg-accent-primary hover:bg-accent-secondary px-4 py-3 rounded-xl text-sm font-semibold transition-all shadow-lg shadow-indigo-500/20 active:scale-95"
                >
                  <Plus size={18} />
                  Añadir Registro
                </button>
              </div>
            )}

            <Dashboard
              transactions={filteredTransactions}
              dateFilter={dateFilter}
              onDateFilterChange={setDateFilter}
            />

            <TransactionList
              transactions={filteredTransactions}
              onDelete={deleteTransaction}
              onEdit={openEditModal}
            />
          </>
        ) : view === 'income' ? (
          <TransactionPage
            transactions={state.transactions}
            onDelete={deleteTransaction}
            onEdit={openEditModal}
            onAdd={() => { setEditingTransaction(null); setIsModalOpen(true); }}
            type="income"
            title="Gestión de Ingresos"
            subtitle="Control detallado de tus entradas de capital"
          />
        ) : view === 'expense' ? (
          <TransactionPage
            transactions={state.transactions}
            onDelete={deleteTransaction}
            onEdit={openEditModal}
            onAdd={() => { setEditingTransaction(null); setIsModalOpen(true); }}
            type="expense"
            title="Gestión de Gastos"
            subtitle="Control exhaustivo de tus salidas de dinero"
          />
        ) : view === 'saldos' ? (
          <SaldosPage
            user={user}
            transactions={state.transactions}
          />
        ) : view === 'resumen' ? (
          <ResumenUnified
            transactions={state.transactions}
            categories={state.categories}
            type="expense"
            title="Resumen de Gastos"
            subtitle="Totales mensuales por categoría de gastos"
          />
        ) : view === 'resumen-ingresos' ? (
          <ResumenUnified
            transactions={state.transactions}
            categories={state.categories}
            type="income"
            title="Resumen de Ingresos"
            subtitle="Totales mensuales por categoría de ingresos"
          />
        ) : view === 'consolidado' ? (
          <ConsolidadoPage
            user={user}
            transactions={state.transactions}
            categories={state.categories}
          />
        ) : view === 'entidades' ? (
          <EntidadesPage user={user} />
        ) : view === 'movimientos' ? (
          <MovimientosPage user={user} categories={state.categories?.expense || []} />
        ) : view === 'recurring' ? (
          <RecurringPage
            transactions={state.transactions}
            onDelete={deleteTransaction}
            onEdit={openEditModal}
            onAdd={() => { setEditingTransaction(null); setIsModalOpen(true); }}
            categories={state.categories}
          />
        ) : view === 'categories' ? (
          <CategoriesPage
            categories={state.categories}
            onAddCategory={addCategory}
            onDeleteCategory={deleteCategory}
            onEditCategory={editCategory}
          />
        ) : view === 'settings' ? (
          <SettingsPage
            state={state}
            setState={setState}
            darkMode={darkMode}
            setDarkMode={setDarkMode}
          />
        ) : (
          <div className="flex items-center justify-center h-full text-slate-500">
            Vista en desarrollo...
          </div>
        )}
      </main>

      {isModalOpen && (
        <TransactionModal
          isOpen={isModalOpen}
          onClose={() => setIsModalOpen(false)}
          onSubmit={addTransaction}
          categories={state.categories}
          initialData={editingTransaction}
        />
      )}
    </div>
  )
}

export default App
