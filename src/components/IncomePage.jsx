import { useState } from 'react'
import { Plus, Search, ArrowUpDown, Edit3, Trash2, TrendingUp } from 'lucide-react'
import { formatCurrency } from '../utils/format'

const IncomePage = ({ transactions, onDelete, onEdit, onAdd }) => {
  const [search, setSearch] = useState('')
  const [sort, setSort] = useState('newest')

  const incomeTransactions = transactions.filter(t => t.type === 'income')

  // Summaries
  const today = new Date()
  const currentMonth = today.getMonth()
  const currentYear = today.getFullYear()
  
  const sevenDaysAgo = new Date()
  sevenDaysAgo.setDate(today.getDate() - 7)

  const janFirst = new Date(currentYear, 0, 1)

  const weeklyIncome = incomeTransactions
    .filter(t => new Date(t.date) >= sevenDaysAgo)
    .reduce((sum, t) => sum + t.amount, 0)

  const monthlyIncome = incomeTransactions
    .filter(t => {
      const d = new Date(t.date)
      return d.getMonth() === currentMonth && d.getFullYear() === currentYear
    })
    .reduce((sum, t) => sum + t.amount, 0)

  const yearlyIncome = incomeTransactions
    .filter(t => new Date(t.date) >= janFirst)
    .reduce((sum, t) => sum + t.amount, 0)

  // Filtering & Sorting
  const filtered = incomeTransactions
    .filter(t => t.name.toLowerCase().includes(search.toLowerCase()))
    .sort((a, b) => {
      if (sort === 'newest') return new Date(b.date) - new Date(a.date)
      if (sort === 'oldest') return new Date(a.date) - new Date(b.date)
      if (sort === 'highest') return b.amount - a.amount
      if (sort === 'lowest') return a.amount - b.amount
      return 0
    })

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <header className="flex justify-between items-end">
        <div>
          <h2 className="text-3xl font-bold flex items-center gap-3">
            <TrendingUp className="text-income" size={32} />
            Gestión de Ingresos
          </h2>
          <p className="text-slate-400 mt-1">Control detallado de tus entradas de capital</p>
        </div>
        <button 
          onClick={onAdd}
          className="flex items-center gap-2 bg-income hover:bg-emerald-600 px-6 py-3 rounded-xl font-bold transition-all shadow-lg shadow-emerald-500/20 active:scale-95"
        >
          <Plus size={20} />
          Nuevo Ingreso
        </button>
      </header>

      {/* Summary Cards */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        {[
          { label: 'Semanal (7 días)', value: weeklyIncome },
          { label: 'Mensual (Actual)', value: monthlyIncome },
          { label: 'Anual (Desde Ene 1)', value: yearlyIncome },
        ].map((card, idx) => (
          <div key={idx} className="glass-card p-6 rounded-3xl border-l-4 border-l-income">
            <span className="text-slate-500 text-xs font-bold uppercase tracking-wider">{card.label}</span>
            <div className="text-3xl font-bold mt-2 text-white">
              {formatCurrency(card.value)}
            </div>
          </div>
        ))}
      </div>

      {/* Table Section */}
      <div className="glass-card rounded-3xl p-8 space-y-6">
        <div className="flex flex-col md:flex-row justify-between gap-4">
          <div className="relative flex-1 max-w-md">
            <Search className="absolute left-4 top-1/2 -translate-y-1/2 text-slate-500" size={18} />
            <input 
              type="text"
              placeholder="Buscar por nombre..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="glass-input w-full pl-12"
            />
          </div>
          
          <div className="flex items-center gap-3">
            <ArrowUpDown size={18} className="text-slate-500" />
            <select 
              value={sort}
              onChange={(e) => setSort(e.target.value)}
              className="glass-input min-w-[180px]"
            >
              <option value="newest">Más recientes</option>
              <option value="oldest">Más antiguos</option>
              <option value="highest">Mayor importe</option>
              <option value="lowest">Menor importe</option>
            </select>
          </div>
        </div>

        <div className="overflow-x-auto">
          <table className="w-full text-left">
            <thead>
              <tr className="border-b border-white/5 text-slate-500 text-xs font-bold uppercase tracking-wider">
                <th className="px-4 py-4">Fecha</th>
                <th className="px-4 py-4">Nombre</th>
                <th className="px-4 py-4">Categoría</th>
                <th className="px-4 py-4 text-right">Importe</th>
                <th className="px-4 py-4 text-right">Acciones</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/5">
              {filtered.map(t => (
                <tr key={t.id} className="group hover:bg-white/[0.02] transition-colors">
                  <td className="px-4 py-4 text-sm text-slate-400">
                    {new Date(t.date).toLocaleDateString('es-ES', { day: '2-digit', month: 'short', year: 'numeric' })}
                  </td>
                  <td className="px-4 py-4 font-semibold text-slate-100">{t.name}</td>
                  <td className="px-4 py-4">
                    <span className="bg-income/10 text-income border border-income/20 px-3 py-1 rounded-full text-[10px] font-bold">
                      {t.category}
                    </span>
                  </td>
                  <td className="px-4 py-4 text-right font-bold text-income">
                    {formatCurrency(t.amount)}
                  </td>
                  <td className="px-4 py-4 text-right">
                    <div className="flex justify-end gap-2 transition-opacity">
                      <button 
                        onClick={() => onEdit(t)}
                        className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all"
                      >
                        <Edit3 size={16} />
                      </button>
                      <button 
                        onClick={() => onDelete(t.id)}
                        className="p-2 bg-red-500/10 hover:bg-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all"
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
              No se encontraron ingresos que coincidan con la búsqueda.
            </div>
          )}
        </div>
      </div>
    </div>
  )
}

export default IncomePage
