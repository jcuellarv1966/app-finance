import { useState } from 'react'
import { Plus, Search, Calendar, Edit3, Trash2, Filter, ArrowRight } from 'lucide-react'
import { formatCurrency } from '../utils/format'

const RecurringPage = ({ transactions, onDelete, onEdit, onAdd, categories }) => {
  const [search, setSearch] = useState('')
  const [typeFilter, setTypeFilter] = useState('expense') // Default to 'expense' as requested
  const [catFilter, setCatFilter] = useState('all')

  const recurringTransactions = transactions.filter(t => t.frequency !== 'once')

  // Filtering
  const filtered = recurringTransactions
    .filter(t => {
      const matchesSearch = t.name.toLowerCase().includes(search.toLowerCase())
      const matchesType = typeFilter === 'all' || t.type === typeFilter
      const matchesCat = catFilter === 'all' || t.category === catFilter
      return matchesSearch && matchesType && matchesCat
    })
    .sort((a,b) => new Date(b.date) - new Date(a.date))

  // Projection Calculations
  const calculateAnnual = (t) => {
    const amt = t.amount
    if (t.frequency === 'daily') return amt * 365
    if (t.frequency === 'weekly') return amt * 52
    if (t.frequency === 'monthly') return amt * 12
    if (t.frequency === 'yearly') return amt
    return 0
  }

  const projectedAnnual = recurringTransactions
    .filter(t => t.type === 'expense')
    .reduce((sum, t) => sum + calculateAnnual(t), 0)

  const projectedMonthly = projectedAnnual / 12

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <header className="flex justify-between items-end">
        <div>
          <h2 className="text-3xl font-bold flex items-center gap-3">
            <Calendar className="text-accent-secondary" size={32} />
            Pagos Recurrentes
          </h2>
          <p className="text-slate-400 mt-1">Gestión de suscripciones y facturas periódicas</p>
        </div>
        <button 
          onClick={onAdd}
          className="flex items-center gap-2 bg-accent-secondary hover:bg-violet-700 px-4 py-2 rounded-xl text-sm font-bold whitespace-nowrap transition-all shadow-lg shadow-violet-500/20 active:scale-95"
        >
          <Plus size={18} />
          Nuevo Recurrente
        </button>
      </header>

      {/* Projection Cards */}
      <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
        <div className="glass-card p-6 rounded-3xl border-l-4 border-l-accent-secondary">
          <span className="text-slate-500 text-xs font-bold uppercase tracking-wider">Compromiso Mensual Proyectado (Gastos)</span>
          <div className="text-3xl font-bold mt-2 text-white">
            {formatCurrency(projectedMonthly)}
          </div>
        </div>
        <div className="glass-card p-6 rounded-3xl border-l-4 border-l-accent-secondary">
          <span className="text-slate-500 text-xs font-bold uppercase tracking-wider">Compromiso Anual Proyectado (Gastos)</span>
          <div className="text-3xl font-bold mt-2 text-white">
            {formatCurrency(projectedAnnual)}
          </div>
        </div>
      </div>

      {/* Filter Section */}
      <div className="glass-card rounded-3xl p-8 space-y-6">
        <div className="grid grid-cols-1 lg:grid-cols-4 gap-4">
          <div className="relative lg:col-span-2">
            <Search className="absolute left-4 top-1/2 -translate-y-1/2 text-slate-500" size={18} />
            <input 
              type="text"
              placeholder="Buscar por nombre..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="glass-input w-full pl-12"
            />
          </div>
          
          <select 
            value={typeFilter}
            onChange={(e) => setTypeFilter(e.target.value)}
            className="glass-input"
          >
            <option value="all">Todos los Tipos</option>
            <option value="income">Solo Ingresos</option>
            <option value="expense">Solo Gastos</option>
          </select>

          <select 
            value={catFilter}
            onChange={(e) => setCatFilter(e.target.value)}
            className="glass-input"
          >
            <option value="all">Todas las Categorías</option>
            {[...categories.income, ...categories.expense].map(c => (
              <option key={c} value={c}>{c}</option>
            ))}
          </select>
        </div>

        <div className="overflow-x-auto">
          <table className="w-full text-left">
            <thead>
              <tr className="border-b border-white/5 text-slate-500 text-xs font-bold uppercase tracking-wider">
                <th className="px-4 py-4">Frecuencia</th>
                <th className="px-4 py-4">Nombre</th>
                <th className="px-4 py-4">Categoría</th>
                <th className="px-4 py-4 text-right">Importe</th>
                <th className="px-4 py-4 text-right">Acciones</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/5">
              {filtered.map(t => (
                <tr key={t.id} className="group hover:bg-white/[0.02] transition-colors">
                  <td className="px-4 py-4">
                    <span className="bg-white/5 border border-white/10 px-3 py-1 rounded-lg text-xs font-bold text-slate-300 flex items-center w-fit gap-2">
                      <ArrowRight size={12} className="text-accent-secondary" />
                      {t.frequency}
                    </span>
                  </td>
                  <td className="px-4 py-4 font-semibold text-slate-100">{t.name}</td>
                  <td className="px-4 py-4 text-sm text-slate-400">{t.category}</td>
                  <td className={`px-4 py-4 text-right font-bold ${t.type === 'income' ? 'text-income' : 'text-expense'}`}>
                    {formatCurrency(t.amount)}
                  </td>
                  <td className="px-4 py-4 text-right">
                    <div className="flex justify-end gap-2 transition-opacity">
                      <button 
                        onClick={() => onEdit(t)}
                        className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all shadow-xl"
                      >
                        <Edit3 size={16} />
                      </button>
                      <button 
                        onClick={() => onDelete(t.id)}
                        className="p-2 bg-red-500/10 hover:bg-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all shadow-xl"
                      >
                        <Trash2 size={16} />
                      </button>
                    </div>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
          
          {filtered.length === 0 && (
            <div className="py-20 text-center text-slate-500">
              No se encontraron recurrentes con los criterios actuales.
            </div>
          )}
        </div>
      </div>
    </div>
  )
}

export default RecurringPage
