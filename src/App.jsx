import { useState, useEffect } from 'react'
import { supabase } from './lib/supabaseClient'
import Sidebar from './components/Sidebar'
import Dashboard from './components/Dashboard'
import TransactionList from './components/TransactionList'
import TransactionModal from './components/TransactionModal'
import IncomePage from './components/IncomePage'
import ExpensePage from './components/ExpensePage'
import RecurringPage from './components/RecurringPage'
import SettingsPage from './components/SettingsPage'
import LoginPage from './components/LoginPage'
import { Plus, LogOut } from 'lucide-react'

const STORAGE_KEY = 'finance_app_react_data'

const DEFAULT_CATEGORIES = {
  expense: ['Alquiler', 'Comida', 'Transporte', 'Servicios', 'Salud', 'Ocio', 'Compras', 'Otros'],
  income: ['Sueldo', 'Venta', 'Inversión', 'Regalo', 'Otros']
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

  // Auth State
  const [user, setUser] = useState(null)
  const [loading, setLoading] = useState(true)

  // Check active session on mount
  useEffect(() => {
    const getSession = async () => {
      const { data: { session } } = await supabase.auth.getSession()
      setUser(session?.user ?? null)
      setLoading(false)
    }
    getSession()

    const { data: { subscription } } = supabase.auth.onAuthStateChange((_event, session) => {
      setUser(session?.user ?? null)
    })

    return () => subscription.unsubscribe()
  }, [])

  // Load transactions and categories when user changes
  useEffect(() => {
    if (user) {
      loadData()
    } else {
      setState({ transactions: [], categories: DEFAULT_CATEGORIES, pendingConfirmations: [] })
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
    if (!user) return

    // Load categories
    const { data: categoriesData } = await supabase
      .from('categories')
      .select('*')
      .eq('user_id', user.id)

    if (categoriesData) {
      const expense = categoriesData.filter(c => c.type === 'expense').map(c => c.name)
      const income = categoriesData.filter(c => c.type === 'income').map(c => c.name)
      setState(prev => ({ ...prev, categories: { expense, income } }))
    }

    // Load transactions
    const { data: transactionsData } = await supabase
      .from('transactions')
      .select('*')
      .eq('user_id', user.id)
      .order('date', { ascending: false })

    if (transactionsData) {
      setState(prev => ({ ...prev, transactions: transactionsData }))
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
    if (!user) return

    const transactionData = {
      user_id: user.id,
      name: data.name,
      amount: data.amount,
      type: data.type,
      category: data.category,
      date: data.date,
      frequency: data.frequency || 'one-time',
      notes: data.notes || ''
    }

    let resultTransaction
    if (editingTransaction) {
      // Update existing transaction
      const { data: updated, error } = await supabase
        .from('transactions')
        .update(transactionData)
        .eq('id', editingTransaction.id)
        .select()
        .single()

      if (error) {
        console.error('Error updating transaction:', error)
        return
      }
      resultTransaction = updated
    } else {
      // Insert new transaction
      const { data: created, error } = await supabase
        .from('transactions')
        .insert([transactionData])
        .select()
        .single()

      if (error) {
        console.error('Error creating transaction:', error)
        return
      }
      resultTransaction = created
    }

    // Update local state
    setState(prev => {
      if (editingTransaction) {
        return {
          ...prev,
          transactions: prev.transactions.map(t => t.id === editingTransaction.id ? resultTransaction : t)
        }
      }
      return {
        ...prev,
        transactions: [resultTransaction, ...prev.transactions]
      }
    })
    setEditingTransaction(null)
    setIsModalOpen(false)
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

  const openEditModal = (transaction) => {
    setEditingTransaction(transaction)
    setIsModalOpen(true)
  }

  const currentMonth = new Date().getMonth()
  const currentYear = new Date().getFullYear()
  const filteredTransactions = state.transactions.filter(t => {
    const d = new Date(t.date)
    return d.getMonth() === currentMonth && d.getFullYear() === currentYear
  })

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
    <div className="flex min-h-screen bg-[#010101]/50">
      <Sidebar currentView={view} setView={setView} onLogout={handleLogout} user={user} />

      <main className="flex-1 p-6 lg:p-10 space-y-8 overflow-y-auto">
        {view === 'dashboard' ? (
          <>
            <header className="flex justify-between items-center">
              <div>
                <h1 className="text-3xl font-bold tracking-tight">
                  Resumen de <span className="text-accent-primary capitalize">
                    {new Date().toLocaleDateString('es-PE', { month: 'long' })}
                  </span>
                </h1>
                <p className="text-slate-400 mt-1">
                  {new Date().toLocaleDateString('es-PE', { weekday: 'long', day: 'numeric', month: 'long', year: 'numeric' })}
                </p>
              </div>

              <button
                onClick={() => { setEditingTransaction(null); setIsModalOpen(true); }}
                className="flex items-center gap-2 bg-accent-primary hover:bg-accent-secondary px-6 py-3 rounded-xl font-semibold transition-all shadow-lg shadow-indigo-500/20 active:scale-95"
              >
                <Plus size={20} />
                Añadir Registro
              </button>
            </header>

            <Dashboard transactions={filteredTransactions} />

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
        ) : view === 'recurring' ? (
          <RecurringPage
            transactions={state.transactions}
            onDelete={deleteTransaction}
            onEdit={openEditModal}
            onAdd={() => { setEditingTransaction(null); setIsModalOpen(true); }}
            categories={state.categories}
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
