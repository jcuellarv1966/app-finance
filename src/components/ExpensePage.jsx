import { useState, useMemo, useEffect } from 'react'
import { Plus, Search, ArrowUpDown, Edit3, Trash2, TrendingDown, Calendar } from 'lucide-react'
import { formatCurrency, formatDateShort } from '../utils/format'

const ExpensePage = ({ transactions, onDelete, onEdit, onAdd }) => {
  const [search, setSearch] = useState('')
  const [sort, setSort] = useState('newest')

  // Initialize date filters from localStorage or empty string
  const [headerStartDate, setHeaderStartDate] = useState(() => {
    return localStorage.getItem('expense_header_start_date') || ''
  })
  const [headerEndDate, setHeaderEndDate] = useState(() => {
    return localStorage.getItem('expense_header_end_date') || ''
  })
  const [tableStartDate, setTableStartDate] = useState(() => {
    return localStorage.getItem('expense_table_start_date') || ''
  })
  const [tableEndDate, setTableEndDate] = useState(() => {
    return localStorage.getItem('expense_table_end_date') || ''
  })

  // Persist date filters to localStorage
  useEffect(() => {
    localStorage.setItem('expense_header_start_date', headerStartDate)
  }, [headerStartDate])

  useEffect(() => {
    localStorage.setItem('expense_header_end_date', headerEndDate)
  }, [headerEndDate])

  useEffect(() => {
    localStorage.setItem('expense_table_start_date', tableStartDate)
  }, [tableStartDate])

  useEffect(() => {
    localStorage.setItem('expense_table_end_date', tableEndDate)
  }, [tableEndDate])

  const expenseTransactions = useMemo(() => transactions.filter(t => t.type === 'expense'), [transactions])

  // Filter by date range (header filter)
  const filteredByDate = useMemo(() => {
    return expenseTransactions.filter(t => {
      if (!headerStartDate && !headerEndDate) return true
      if (headerStartDate && headerEndDate) {
        return t.date >= headerStartDate && t.date <= headerEndDate
      }
      if (headerStartDate) return t.date >= headerStartDate
      if (headerEndDate) return t.date <= headerEndDate
      return true
    })
  }, [expenseTransactions, headerStartDate, headerEndDate])

  // Filter by table date range
  const filteredByTableDate = useMemo(() => {
    return filteredByDate.filter(t => {
      if (!tableStartDate && !tableEndDate) return true
      if (tableStartDate && tableEndDate) {
        return t.date >= tableStartDate && t.date <= tableEndDate
      }
      if (tableStartDate) return t.date >= tableStartDate
      if (tableEndDate) return t.date <= tableEndDate
      return true
    })
  }, [filteredByDate, tableStartDate, tableEndDate])

  // Summaries (based on filtered transactions)
  const today = new Date()
  const currentMonth = today.getMonth()
  const currentYear = today.getFullYear()

  const sevenDaysAgo = new Date()
  sevenDaysAgo.setDate(today.getDate() - 7)

  const janFirst = new Date(currentYear, 0, 1)

  const weeklyExpense = filteredByDate
    .filter(t => new Date(t.date) >= sevenDaysAgo)
    .reduce((sum, t) => sum + t.amount, 0)

  const monthlyExpense = filteredByDate
    .filter(t => {
      const d = new Date(t.date)
      return d.getMonth() === currentMonth && d.getFullYear() === currentYear
    })
    .reduce((sum, t) => sum + t.amount, 0)

  const yearlyExpense = filteredByDate
    .filter(t => new Date(t.date) >= janFirst)
    .reduce((sum, t) => sum + t.amount, 0)

  // Filtering & Sorting
  const filtered = filteredByTableDate
    .filter(t => t.name.toLowerCase().includes(search.toLowerCase()))
    .sort((a, b) => {
      if (sort === 'newest') return new Date(b.date) - new Date(a.date)
      if (sort === 'oldest') return new Date(a.date) - new Date(b.date)
      if (sort === 'highest') return b.amount - a.amount
      if (sort === 'lowest') return a.amount - b.amount
      return 0
    })

  // Calculate total amount
  const totalAmount = filtered.reduce((sum, t) => sum + t.amount, 0)

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <header className="flex flex-col md:flex-row justify-between items-end gap-4">
        <div>
          <h2 className="text-3xl font-bold flex items-center gap-3">
            <TrendingDown className="text-expense" size={32} />
            Gestión de Gastos
          </h2>
          <p className="text-slate-400 mt-1">Control exhaustivo de tus salidas de dinero</p>
        </div>
        <div className="flex flex-wrap items-center gap-3">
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
                value={headerStartDate}
                onChange={(e) => setHeaderStartDate(e.target.value)}
                className="bg-transparent text-sm text-white focus:outline-none pr-8 cursor-pointer"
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
                <Calendar size={14} />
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
                value={headerEndDate}
                onChange={(e) => setHeaderEndDate(e.target.value)}
                className="bg-transparent text-sm text-white focus:outline-none pr-8 cursor-pointer"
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
                <Calendar size={14} />
              </button>
            </div>
            {(headerStartDate || headerEndDate) && (
              <button
                onClick={() => { setHeaderStartDate(''); setHeaderEndDate(''); }}
                className="text-xs text-slate-400 hover:text-white ml-2"
              >
                Limpiar
              </button>
            )}
          </div>
          <button
            onClick={onAdd}
            className="flex items-center gap-2 bg-expense hover:bg-rose-600 px-6 py-3 rounded-xl font-bold transition-all shadow-lg shadow-rose-500/20 active:scale-95"
          >
            <Plus size={20} />
            Nuevo Gasto
          </button>
        </div>
      </header>

      {/* Summary Cards */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        {[
          { label: 'Semanal (7 días)', value: weeklyExpense },
          { label: 'Mensual (Actual)', value: monthlyExpense },
          { label: 'Anual (Desde Ene 1)', value: yearlyExpense },
        ].map((card, idx) => (
          <div key={idx} className="glass-card p-6 rounded-3xl border-l-4 border-l-expense">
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
              placeholder="Buscar gasto por nombre..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="glass-input w-full pl-12"
            />
          </div>

          <div className="flex flex-wrap items-center gap-3">
            <div className="flex items-center gap-2 bg-white/5 border border-white/10 rounded-xl px-3 py-2">
              <label className="text-xs font-semibold text-slate-500 uppercase">Desde:</label>
              <div className="relative flex items-center">
                <input
                  ref={(ref) => {
                    if (ref) {
                      ref.style.setProperty('-webkit-calendar-picker-indicator', 'none', 'important');
                    }
                  }}
                  type="date"
                  value={tableStartDate}
                  onChange={(e) => setTableStartDate(e.target.value)}
                  className="bg-transparent text-sm text-white focus:outline-none pr-7 cursor-pointer"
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
                  <Calendar size={14} />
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
                  value={tableEndDate}
                  onChange={(e) => setTableEndDate(e.target.value)}
                  className="bg-transparent text-sm text-white focus:outline-none pr-7 cursor-pointer"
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
                  <Calendar size={14} />
                </button>
              </div>
              {(tableStartDate || tableEndDate) && (
                <button
                  onClick={() => { setTableStartDate(''); setTableEndDate(''); }}
                  className="text-xs text-slate-400 hover:text-white ml-1"
                >
                  ✕
                </button>
              )}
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
        </div>

        <div className="overflow-x-auto">
          <table className="w-full text-left">
            <thead>
              <tr className="border-b border-white/5 text-slate-500 text-[10px] font-bold uppercase tracking-wider">
                <th className="px-3 py-3">Fecha</th>
                <th className="px-3 py-3">Nombre</th>
                <th className="px-3 py-3">Categoría</th>
                <th className="px-3 py-3 text-right">Importe</th>
                <th className="px-3 py-3 text-right">Acciones</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/5">
              {filtered.map(t => (
                <tr key={t.id} className="group hover:bg-white/[0.02] transition-colors">
                  <td className="px-3 py-3 text-xs text-slate-400">
                    {formatDateShort(t.date)}
                  </td>
                  <td className="px-3 py-3 font-semibold text-slate-100 text-xs truncate max-w-xs">{t.name}</td>
                  <td className="px-3 py-3">
                    <span className="bg-expense/10 text-expense border border-expense/20 px-3 py-1 rounded-full text-[10px] font-bold whitespace-nowrap">
                      {t.category}
                    </span>
                  </td>
                  <td className="px-3 py-3 text-right font-bold text-expense text-sm">
                    {formatCurrency(t.amount)}
                  </td>
                  <td className="px-3 py-3 text-right">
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
            <tfoot>
              <tr className="border-t-2 border-white/10">
                <td colSpan="3" className="px-4 py-4 text-right font-bold text-white">TOTAL:</td>
                <td className="px-4 py-4 text-right font-bold text-expense text-xl">
                  {formatCurrency(totalAmount)}
                </td>
                <td></td>
              </tr>
            </tfoot>
          </table>

          {filtered.length === 0 && (
            <div className="py-20 text-center text-slate-500">
              No se encontraron gastos que coincidan con la búsqueda o el período.
            </div>
          )}
        </div>
      </div>
    </div>
  )
}

export default ExpensePage
