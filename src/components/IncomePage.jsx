import { useState, useMemo, useEffect } from 'react'
import { Plus, Search, ArrowUpDown, Edit3, Trash2, TrendingUp, Calendar } from 'lucide-react'
import { formatCurrency, formatDateShort } from '../utils/format'

const IncomePage = ({ transactions, onDelete, onEdit, onAdd }) => {
  const [search, setSearch] = useState('')
  const [sort, setSort] = useState('newest')

  // Initialize date filters from localStorage or empty string
  const [headerStartDate, setHeaderStartDate] = useState(() => {
    return localStorage.getItem('income_header_start_date') || ''
  })
  const [headerEndDate, setHeaderEndDate] = useState(() => {
    return localStorage.getItem('income_header_end_date') || ''
  })

  // Persist date filters to localStorage
  useEffect(() => {
    localStorage.setItem('income_header_start_date', headerStartDate)
  }, [headerStartDate])

  useEffect(() => {
    localStorage.setItem('income_header_end_date', headerEndDate)
  }, [headerEndDate])

  const incomeTransactions = useMemo(() => transactions.filter(t => t.type === 'income'), [transactions])

  // Filter by date range (header filter)
  const filteredByDate = useMemo(() => {
    return incomeTransactions.filter(t => {
      if (!headerStartDate && !headerEndDate) return true
      if (headerStartDate && headerEndDate) {
        return t.date >= headerStartDate && t.date <= headerEndDate
      }
      if (headerStartDate) return t.date >= headerStartDate
      if (headerEndDate) return t.date <= headerEndDate
      return true
    })
  }, [incomeTransactions, headerStartDate, headerEndDate])



  // Summaries (based on contextual reference date from selection)
  const getReferenceDate = () => {
    if (headerEndDate) return new Date(headerEndDate + 'T00:00:00')
    if (headerStartDate) return new Date(headerStartDate + 'T00:00:00')
    if (incomeTransactions.length > 0) {
      const maxDate = incomeTransactions.reduce((max, t) => t.date > max ? t.date : max, incomeTransactions[0].date)
      return new Date(maxDate + 'T00:00:00')
    }
    return new Date()
  }

  const refDate = getReferenceDate()
  const currentMonth = refDate.getMonth()
  const currentYear = refDate.getFullYear()

  const sevenDaysAgo = new Date(refDate)
  sevenDaysAgo.setDate(refDate.getDate() - 6)

  const janFirst = new Date(currentYear, 0, 1)
  const endOfMonth = new Date(currentYear, currentMonth + 1, 0)

  const weeklyIncome = incomeTransactions
    .filter(t => {
      const d = new Date(t.date + 'T00:00:00')
      return d >= sevenDaysAgo && d <= refDate
    })
    .reduce((sum, t) => sum + t.amount, 0)

  const monthlyIncome = incomeTransactions
    .filter(t => {
      const d = new Date(t.date + 'T00:00:00')
      return d.getMonth() === currentMonth && d.getFullYear() === currentYear
    })
    .reduce((sum, t) => sum + t.amount, 0)

  const yearlyIncome = incomeTransactions
    .filter(t => {
      const d = new Date(t.date + 'T00:00:00')
      return d >= janFirst && d <= endOfMonth
    })
    .reduce((sum, t) => sum + t.amount, 0)

  // Filtering & Sorting
  const filtered = filteredByDate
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
    <div className="space-y-6 lg:space-y-8 animate-in fade-in duration-500">
      <header className="flex flex-col gap-4">
        <div>
          <h2 className="text-2xl lg:text-3xl font-bold flex items-center gap-3">
            <TrendingUp className="text-income" size={28} />
            Gestión de Ingresos
          </h2>
          <p className="text-slate-400 mt-1 text-sm lg:text-base">Control detallado de tus entradas de capital</p>
        </div>
        <div className="flex flex-col md:flex-row md:items-center gap-3">
          <div className="flex-1 w-full flex items-center gap-2 bg-white/5 border border-white/10 rounded-xl px-3 py-2">
            <label className="text-[10px] font-semibold text-slate-500 uppercase">Desde:</label>
            <div className="relative flex-1 flex items-center">
              <input
                ref={(ref) => {
                  if (ref) {
                    ref.style.setProperty('-webkit-calendar-picker-indicator', 'none', 'important');
                  }
                }}
                type="date"
                value={headerStartDate}
                onChange={(e) => setHeaderStartDate(e.target.value)}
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
          <div className="flex-1 w-full flex items-center gap-2 bg-white/5 border border-white/10 rounded-xl px-3 py-2">
            <label className="text-[10px] font-semibold text-slate-500 uppercase">Hasta:</label>
            <div className="relative flex-1 flex items-center">
              <input
                ref={(ref) => {
                  if (ref) {
                    ref.style.setProperty('-webkit-calendar-picker-indicator', 'none', 'important');
                  }
                }}
                type="date"
                value={headerEndDate}
                onChange={(e) => setHeaderEndDate(e.target.value)}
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
          {(headerStartDate || headerEndDate) && (
            <button
              onClick={() => { setHeaderStartDate(''); setHeaderEndDate(''); }}
              className="text-xs text-slate-400 hover:text-white text-left px-1 whitespace-nowrap"
            >
              Limpiar filtros
            </button>
          )}
          <button
            onClick={onAdd}
            className="w-full md:w-auto flex items-center justify-center gap-2 bg-income hover:bg-emerald-600 px-4 py-3 rounded-xl text-sm font-bold transition-all shadow-lg shadow-emerald-500/20 active:scale-95 whitespace-nowrap"
          >
            <Plus size={18} />
            Nuevo Ingreso
          </button>
        </div>
      </header>

      {/* Summary Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4 lg:gap-6">
        {[
          { label: 'Semanal (7 días)', value: weeklyIncome },
          { label: 'Mensual (Actual)', value: monthlyIncome },
          { label: 'Anual (Desde Ene 1)', value: yearlyIncome },
        ].map((card, idx) => (
          <div key={idx} className="glass-card p-4 lg:p-6 rounded-2xl lg:rounded-3xl border-l-4 border-l-income">
            <span className="text-slate-500 text-[10px] lg:text-xs font-bold uppercase tracking-wider">{card.label}</span>
            <div className="text-xl lg:text-3xl font-bold mt-1 lg:mt-2 text-white">
              {formatCurrency(card.value)}
            </div>
          </div>
        ))}
      </div>

      {/* Table Section */}
      <div className="glass-card rounded-2xl lg:rounded-3xl p-4 lg:p-8 space-y-4 lg:space-y-6">
        <div className="flex flex-col md:flex-row gap-3">
          <div className="relative flex-1">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-500" size={18} />
            <input
              type="text"
              placeholder="Buscar por nombre..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="glass-input w-full pl-10 text-sm"
            />
          </div>

          <div className="flex items-center gap-3 w-full md:w-auto">
            <ArrowUpDown size={18} className="text-slate-500" />
            <select
              value={sort}
              onChange={(e) => setSort(e.target.value)}
              className="glass-input w-full md:w-48 text-sm"
            >
              <option value="newest">Más recientes</option>
              <option value="oldest">Más antiguos</option>
              <option value="highest">Mayor importe</option>
              <option value="lowest">Menor importe</option>
            </select>
          </div>
        </div>

        {/* Desktop Table */}
        <div className="hidden md:block overflow-x-auto">
          <table className="w-full text-left">
            <thead>
              <tr className="border-b border-white/5 text-slate-500 text-[10px] font-bold uppercase tracking-wider">
                <th className="pl-2 pr-1 py-3 whitespace-nowrap">Fecha</th>
                <th className="pl-1 pr-2 py-3">Nombre</th>
                <th className="px-2 py-3 whitespace-nowrap w-[1%]">Categoría</th>
                <th className="pr-1 pl-2 py-3 text-right whitespace-nowrap">Importe</th>
                <th className="pl-1 pr-2 py-3 text-right whitespace-nowrap">Acciones</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/5">
              {filtered.map(t => (
                <tr key={t.id} className="group hover:bg-white/[0.02] transition-colors">
                  <td className="pl-2 pr-1 py-3 text-xs text-slate-400 whitespace-nowrap">
                    {formatDateShort(t.date)}
                  </td>
                  <td className="pl-1 pr-2 py-3 font-semibold text-slate-100 text-xs truncate max-w-[400px]">{t.name}</td>
                  <td className="px-2 py-3 whitespace-nowrap w-[1%]">
                    <span className="bg-income/10 text-income border border-income/20 px-2 py-1 rounded-full text-[10px] font-bold whitespace-nowrap">
                      {t.category}
                    </span>
                  </td>
                  <td className="pr-1 pl-2 py-3 text-right font-bold text-income text-sm whitespace-nowrap">
                    {formatCurrency(t.amount)}
                  </td>
                  <td className="pl-1 pr-2 py-3 text-right whitespace-nowrap">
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
            <tfoot>
              <tr className="border-t-2 border-white/10">
                <td colSpan="3" className="px-4 py-4 text-right font-bold text-white">TOTAL:</td>
                <td className="px-4 py-4 text-right font-bold text-income text-xl">
                  {formatCurrency(totalAmount)}
                </td>
                <td></td>
              </tr>
            </tfoot>
          </table>
        </div>

        {/* Mobile Cards */}
        <div className="md:hidden space-y-3">
          {filtered.map(t => (
            <div key={t.id} className="bg-white/5 border border-white/10 rounded-xl p-4 space-y-3">
              <div className="flex justify-between items-start">
                <div className="flex-1">
                  <p className="font-semibold text-white text-sm">{t.name}</p>
                  <p className="text-xs text-slate-400 mt-1">{formatDateShort(t.date)}</p>
                </div>
                <div className="text-right font-bold text-income text-sm">
                  {formatCurrency(t.amount)}
                </div>
              </div>

              <div className="flex justify-between items-center">
                <span className="bg-income/10 text-income border border-income/20 px-2 py-1 rounded-full text-[10px] font-bold">
                  {t.category}
                </span>
                <div className="flex gap-2">
                  <button
                    onClick={() => onEdit(t)}
                    className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all"
                  >
                    <Edit3 size={14} />
                  </button>
                  <button
                    onClick={() => onDelete(t.id)}
                    className="p-2 bg-red-500/10 hover:bg-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all"
                  >
                    <Trash2 size={14} />
                  </button>
                </div>
              </div>
            </div>
          ))}

          {filtered.length > 0 && (
            <div className="bg-white/5 border border-white/10 rounded-xl p-4 mt-4">
              <div className="flex justify-between items-center">
                <span className="text-white font-bold">TOTAL:</span>
                <span className="text-income font-bold text-xl">{formatCurrency(totalAmount)}</span>
              </div>
            </div>
          )}
        </div>

        {filtered.length === 0 && (
          <div className="py-20 text-center text-slate-500">
            No se encontraron ingresos que coincidan con la búsqueda.
          </div>
        )}
      </div>
    </div>
  )
}

export default IncomePage
