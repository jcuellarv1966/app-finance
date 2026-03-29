import { useState, useEffect } from 'react'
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
const USERS_KEY = 'finance_app_users'

const DEFAULT_CATEGORIES = {
  expense: ['Alquiler', 'Comida', 'Transporte', 'Servicios', 'Salud', 'Ocio', 'Compras', 'Otros'],
  income: ['Sueldo', 'Venta', 'Inversión', 'Regalo', 'Otros']
}

function App() {
  const [state, setState] = useState(() => {
    const saved = localStorage.getItem(STORAGE_KEY)
    if (saved) return JSON.parse(saved)
    return {
      transactions: [
        { id: '1', name: 'Sueldo Mensual', amount: 3500, type: 'income', category: 'Sueldo', date: new Date().toISOString().split('T')[0], frequency: 'monthly' },
        { id: '2', name: 'Alquiler Septiembre', amount: 1200, type: 'expense', category: 'Alquiler', date: new Date().toISOString().split('T')[0], frequency: 'monthly' },
      ],
      categories: DEFAULT_CATEGORIES,
      pendingConfirmations: []
    }
  })

  const [isModalOpen, setIsModalOpen] = useState(false)
  const [editingTransaction, setEditingTransaction] = useState(null)
  const [view, setView] = useState('dashboard')
  const [darkMode, setDarkMode] = useState(() => {
    const saved = localStorage.getItem(`${STORAGE_KEY}_theme`)
    return saved ? JSON.parse(saved) : true
  })

  // Auth State
  const [user, setUser] = useState(() => {
    const saved = localStorage.getItem(`${STORAGE_KEY}_user`)
    return saved ? JSON.parse(saved) : null
  })

  useEffect(() => {
    if (user) {
      localStorage.setItem(`${STORAGE_KEY}_user`, JSON.stringify(user))
    } else {
      localStorage.removeItem(`${STORAGE_KEY}_user`)
    }
  }, [user])

  useEffect(() => {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(state))
  }, [state])

  useEffect(() => {
    localStorage.setItem(`${STORAGE_KEY}_theme`, JSON.stringify(darkMode))
    if (darkMode) {
      document.documentElement.classList.remove('light-mode')
    } else {
      document.documentElement.classList.add('light-mode')
    }
  }, [darkMode])

  const handleLogin = (email, password) => {
    const users = JSON.parse(localStorage.getItem(USERS_KEY) || '[]')
    const found = users.find(u => u.email === email && u.password === password)
    if (found) {
      setUser(found)
      return { success: true }
    }
    return { success: false, message: 'Credenciales inválidas' }
  }

  const handleSignup = (userData) => {
    const users = JSON.parse(localStorage.getItem(USERS_KEY) || '[]')
    if (users.find(u => u.email === userData.email)) {
      return { success: false, message: 'El usuario ya existe' }
    }
    const newUser = { ...userData, id: Date.now().toString() }
    localStorage.setItem(USERS_KEY, JSON.stringify([...users, newUser]))
    setUser(newUser)
    return { success: true }
  }

  const handleLogout = () => {
    setUser(null)
    setView('dashboard')
  }

  const handleResetPassword = (email, newPassword) => {
    const users = JSON.parse(localStorage.getItem(USERS_KEY) || '[]')
    const index = users.findIndex(u => u.email === email)
    if (index !== -1) {
      users[index].password = newPassword
      localStorage.setItem(USERS_KEY, JSON.stringify(users))
      return { success: true }
    }
    return { success: false, message: 'Usuario no encontrado' }
  }

  const addTransaction = (data) => {
    const newTransaction = {
      ...data,
      id: editingTransaction ? editingTransaction.id : Date.now().toString(),
      createdAt: editingTransaction ? editingTransaction.createdAt : new Date().toISOString()
    }

    setState(prev => {
      if (editingTransaction) {
        return {
          ...prev,
          transactions: prev.transactions.map(t => t.id === editingTransaction.id ? newTransaction : t)
        }
      }
      return {
        ...prev,
        transactions: [...prev.transactions, newTransaction]
      }
    })
    setEditingTransaction(null)
  }

  const deleteTransaction = (id) => {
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
