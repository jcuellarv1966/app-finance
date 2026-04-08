import { useState, useEffect } from 'react'
import { supabase } from './lib/supabaseClient'
import Sidebar from './components/Sidebar'
import Dashboard from './components/Dashboard'
import TransactionList from './components/TransactionList'
import TransactionModal from './components/TransactionModal'
import IncomePage from './components/IncomePage'
import ExpensePage from './components/ExpensePage'
import SaldosPage from './components/SaldosPage'
import ResumenPage from './components/ResumenPage'
import ResumenIngresosPage from './components/ResumenIngresosPage'
import ConsolidadoPage from './components/ConsolidadoPage'
import RecurringPage from './components/RecurringPage'
import SettingsPage from './components/SettingsPage'
import CategoriesPage from './components/CategoriesPage'
import LoginPage from './components/LoginPage'
import EntidadesPage from './components/EntidadesPage'
import MovimientosPage from './components/MovimientosPage'
import { Plus, LogOut, Calendar, Menu, Wallet } from 'lucide-react'

const STORAGE_KEY = 'finance_app_react_data'

const DEFAULT_CATEGORIES = {
  expense: [
    'Ajuste por Diferencia',
    'Alquiler',
    'Alquileres de Inmuebles',
    'Articulos Personales',
    'Articulos Personales para Terceros',
    'Cambio de Divisas',
    'Combustibles',
    'Comida',
    'Compra de 01 Balon de Gas',
    'Compra de US$',
    'Compras',
    'Corte de Pelo',
    'Costos por Envios de Dinero',
    'Depositos Bancarios',
    'Devolucion de Prestamos',
    'Envios de Dinero',
    'Equipos, Perifericos y Accesorios',
    'Esparcimiento',
    'Fotocopias',
    'Gastos Medicos',
    'Gastos Varios',
    'Habilitacion de Infraestructura',
    'Internet',
    'Llamadas Telefonicas',
    'Mascotas',
    'Materiales de Limpieza',
    'Materiales de Oficina',
    'Materiales Educativos',
    'Ocio',
    'Otros',
    'Pago de Remuneraciones',
    'Pago de Servicios Publicos',
    'Pasajes',
    'Prestamos a Terceros',
    'Propaganda y Publicidad',
    'Resarcimiento para Terceros',
    'Retiros Bancarios',
    'Ropa y Accesorios',
    'Salud',
    'Servicios',
    'Servicios de Lavanderia',
    'Trámites',
    'Transporte',
    'Transportes Interprovinciales',
    'Tributos por Pagar',
    'Viaticos'
  ],
  income: ['Sueldo', 'Venta', 'Inversión', 'Regalo', 'Ingresos Extra', 'Otros']
}

// Helper para obtener fecha inicial del mes actual
const getStartOfMonth = () => {
  const now = new Date()
  return `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}-01`
}

// Helper para obtener fecha final del mes actual
const getEndOfMonth = () => {
  const now = new Date()
  const lastDay = new Date(now.getFullYear(), now.getMonth() + 1, 0).getDate()
  return `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}-${String(lastDay).padStart(2, '0')}`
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
  const [isMobile, setIsMobile] = useState(false)

  // Detect mobile on mount and resize
  useEffect(() => {
    const checkMobile = () => {
      setIsMobile(window.innerWidth < 1024)
    }
    checkMobile()
    window.addEventListener('resize', checkMobile)
    return () => window.removeEventListener('resize', checkMobile)
  }, [])

  // Auth State
  const [user, setUser] = useState(null)
  const [userProfile, setUserProfile] = useState(null)
  const [loading, setLoading] = useState(true)

  // Check active session on mount
  useEffect(() => {
    let isMounted = true

    // Solo usar onAuthStateChange, no getSession manualmente
    const { data: { subscription } } = supabase.auth.onAuthStateChange(async (event, session) => {
      console.log('[Auth] State change event:', event)
      const currentUser = session?.user ?? null

      if (isMounted) {
        setUser(currentUser)

        // Extract user full_name from auth metadata or profiles table
        if (currentUser) {
          let fullName = currentUser.user_metadata?.full_name ||
            currentUser.user_metadata?.name

          // If not in metadata, try profiles table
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

          // Fallback to email username
          if (!fullName) {
            fullName = currentUser.email?.split('@')[0]
          }

          setUserProfile({ full_name: fullName, email: currentUser.email })
          console.log('[Auth] User loaded, full_name:', fullName)
        } else {
          setUserProfile(null)
          console.log('[Auth] No user')
        }

        setLoading(false)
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
    if (user && !isDataLoading) {
      console.log('[App] User logged in, loading data for:', user.email)
      loadData()
    } else if (!user) {
      console.log('[App] No user, clearing data')
      setState({ transactions: [], categories: DEFAULT_CATEGORIES, pendingConfirmations: [] })
      setLoading(false)
      setIsDataLoading(false)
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

    // Prevent double loading
    if (isDataLoading) {
      console.warn('[Data] Already loading, skipping')
      return
    }

    console.log('[Data] Loading data for user:', user.id)
    setIsDataLoading(true)
    setLoading(true)

    // Helper para crear queries con timeout
    const withTimeout = (promise, timeoutMs, label) => {
      return Promise.race([
        promise,
        new Promise((_, reject) =>
          setTimeout(() => reject(new Error(`${label} timed out after ${timeoutMs}ms`)), timeoutMs)
        )
      ])
    }

    try {
      // ── CATEGORÍAS ─────────────────────────────────────────────────────
      console.log('[Data] Loading categories...')

      try {
        const { data: categoriesData, error: categoriesError } = await withTimeout(
          supabase.from('categories').select('*').eq('user_id', user.id),
          15000, // Reduced to 15 seconds
          'Categories query'
        )

        console.log('[Data] Categories query completed')

        if (categoriesError) {
          console.error('[Data] Categories error:', categoriesError.message)
          setState(prev => ({ ...prev, categories: DEFAULT_CATEGORIES }))
        } else {
          console.log('[Data] Categories loaded from DB:', categoriesData?.length || 0)

          const dbExpenseNames = (categoriesData || []).filter(c => c.type === 'expense').map(c => c.name)
          const dbIncomeNames = (categoriesData || []).filter(c => c.type === 'income').map(c => c.name)

          // AUTO-SYNC: Detectar categorías faltantes
          const missingExpense = DEFAULT_CATEGORIES.expense.filter(name => !dbExpenseNames.includes(name))
          const missingIncome = DEFAULT_CATEGORIES.income.filter(name => !dbIncomeNames.includes(name))

          if (missingExpense.length > 0 || missingIncome.length > 0) {
            console.log('[Data] Auto-sync:', missingExpense.length, 'expense,', missingIncome.length, 'income categories')
            const toInsert = [
              ...missingExpense.map(name => ({ user_id: user.id, name, type: 'expense' })),
              ...missingIncome.map(name => ({ user_id: user.id, name, type: 'income' }))
            ]
            supabase.from('categories').upsert(toInsert, { onConflict: 'user_id,name,type', ignoreDuplicates: true })
              .then(({ error }) => { if (error) console.warn('[Data] Auto-insert warning:', error.message) })
          }

          const mergedExpense = [...new Set([...DEFAULT_CATEGORIES.expense, ...dbExpenseNames])].sort((a, b) => a.localeCompare(b, 'es'))
          const mergedIncome = [...new Set([...DEFAULT_CATEGORIES.income, ...dbIncomeNames])]

          console.log('[Data] Final categories - expense:', mergedExpense.length, '| income:', mergedIncome.length)
          setState(prev => ({ ...prev, categories: { expense: mergedExpense, income: mergedIncome } }))
        }
      } catch (timeoutErr) {
        console.error('[Data] Categories query failed:', timeoutErr.message)
        // Use default categories on error
        setState(prev => ({ ...prev, categories: DEFAULT_CATEGORIES }))
      }

      // ── TRANSACCIONES ──────────────────────────────────────────────────
      console.log('[Data] Loading transactions...')

      try {
        // For large datasets, use pagination to avoid timeout
        const allTransactions = []
        let hasMore = true
        let rangeStart = 0
        const batchSize = 1000

        while (hasMore) {
          const { data: batchData, error: batchError } = await withTimeout(
            supabase
              .from('transactions')
              .select('*')
              .eq('user_id', user.id)
              .order('date', { ascending: false })
              .range(rangeStart, rangeStart + batchSize - 1),
            15000, // Reduced to 15 seconds
            `Transactions query (batch ${rangeStart / batchSize + 1})`
          )

          if (batchError) {
            console.error('[Data] Transactions batch error:', batchError.message)
            break
          }

          if (batchData) {
            allTransactions.push(...batchData)
            console.log(`[Data] Loaded batch: ${batchData.length} transactions (total: ${allTransactions.length})`)

            if (batchData.length < batchSize) {
              hasMore = false
            } else {
              rangeStart += batchSize
            }
          } else {
            hasMore = false
          }
        }

        console.log('[Data] Transactions loaded:', allTransactions.length)
        setState(prev => ({ ...prev, transactions: allTransactions }))
      } catch (timeoutErr) {
        console.error('[Data] Transactions query failed:', timeoutErr.message)
        // Set empty transactions on error
        setState(prev => ({ ...prev, transactions: [] }))
      }
    } catch (err) {
      console.error('[Data] Unexpected error:', err)
      setState(prev => ({ ...prev, categories: DEFAULT_CATEGORIES }))
    } finally {
      setLoading(false)
      setIsDataLoading(false)
      console.log('[Data] Data loading complete')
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
    setUser(data.user)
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

  const handleLogout = async () => {
    await supabase.auth.signOut()
    setUser(null)
    setView('dashboard')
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
    return (
      <div className="min-h-screen bg-[#010101]/50 flex items-center justify-center">
        <div className="text-center space-y-4">
          <div className="w-16 h-16 border-4 border-accent-primary border-t-transparent rounded-full animate-spin mx-auto"></div>
          <p className="text-slate-400">Cargando...</p>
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
          <IncomePage
            transactions={state.transactions}
            onDelete={deleteTransaction}
            onEdit={openEditModal}
            onAdd={() => { setEditingTransaction(null); setIsModalOpen(true); }}
          />
        ) : view === 'expense' ? (
          <ExpensePage
            transactions={state.transactions}
            onDelete={deleteTransaction}
            onEdit={openEditModal}
            onAdd={() => { setEditingTransaction(null); setIsModalOpen(true); }}
          />
        ) : view === 'saldos' ? (
          <SaldosPage
            user={user}
            transactions={state.transactions}
          />
        ) : view === 'resumen' ? (
          <ResumenPage
            transactions={state.transactions}
            categories={state.categories}
          />
        ) : view === 'resumen-ingresos' ? (
          <ResumenIngresosPage
            transactions={state.transactions}
            categories={state.categories}
          />
        ) : view === 'consolidado' ? (
          <ConsolidadoPage />
        ) : view === 'entidades' ? (
          <EntidadesPage user={user} />
        ) : view === 'movimientos' ? (
          <MovimientosPage />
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
