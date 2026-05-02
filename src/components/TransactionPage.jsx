import { useState, useMemo, useEffect } from 'react'
import { Plus, Search, ArrowUpDown, Edit3, Trash2, TrendingUp, TrendingDown, Calendar, ChevronsLeft, ChevronsRight, ChevronLeft, ChevronRight } from 'lucide-react'
import { formatCurrency, formatDateShort } from '../utils/format'
import { useDateFilter } from '../hooks/useDateFilter'
import { sortTransactions } from '../utils/sort'
import { calculateTotals, calculateFilteredTotal } from '../utils/finance'

/**
 * Componente unificado para gestionar Ingresos y Gastos
 * Reemplaza IncomePage.jsx y ExpensePage.jsx
 * 
 * @param {Object} props
 * @param {Array} props.transactions - Lista de transacciones
 * @param {function} props.onDelete - Handler para eliminar
 * @param {function} props.onEdit - Handler para editar
 * @param {function} props.onAdd - Handler para agregar
 * @param {string} props.type - 'income' o 'expense'
 * @param {string} props.title - Título de la página
 * @param {string} props.subtitle - Subtítulo opcional
 */
const TransactionPage = ({ 
  transactions, 
  onDelete, 
  onEdit, 
  onAdd, 
  type = 'expense',
  title,
  subtitle
}) => {
  const [search, setSearch] = useState('')
  const [sort, setSort] = useState('newest')
  
  // Paginación
  const [currentPage, setCurrentPage] = useState(1)
  const itemsPerPage = 20

  // Usar hook personalizado para filtros de fecha
  const { 
    startDate: headerStartDate, 
    setStartDate: setHeaderStartDate,
    endDate: headerEndDate, 
    setEndDate: setHeaderEndDate,
    clearFilters 
  } = useDateFilter(type, transactions, type)

  // Filtrar transacciones por tipo
  const typeTransactions = useMemo(
    () => transactions.filter(t => t.type === type),
    [transactions, type]
  )

  // Filtrar por rango de fechas
  const filteredByDate = useMemo(() => {
    return typeTransactions.filter(t => {
      if (!headerStartDate || !headerEndDate) return true
      return t.date >= headerStartDate && t.date <= headerEndDate
    })
  }, [typeTransactions, headerStartDate, headerEndDate])

  // Calcular referencia para resúmenes
  const getReferenceDate = () => {
    if (headerEndDate) return new Date(headerEndDate + 'T00:00:00')
    if (headerStartDate) return new Date(headerStartDate + 'T00:00:00')
    if (typeTransactions.length > 0) {
      const maxDate = typeTransactions.reduce((max, t) => t.date > max ? t.date : max, typeTransactions[0].date)
      return new Date(maxDate + 'T00:00:00')
    }
    return new Date()
  }

  const refDate = getReferenceDate()
  const currentMonth = refDate.getMonth()
  const currentYear = refDate.getFullYear()

  // Calcular resúmenes
  const sevenDaysAgo = new Date(refDate)
  sevenDaysAgo.setDate(refDate.getDate() - 6)

  const janFirst = new Date(currentYear, 0, 1)
  const endOfMonth = new Date(currentYear, currentMonth + 1, 0)

  const periodicTotal = calculateFilteredTotal(typeTransactions, {
    startDate: sevenDaysAgo.toISOString().split('T')[0],
    endDate: refDate.toISOString().split('T')[0]
  })

  const monthlyTotal = typeTransactions
    .filter(t => {
      const d = new Date(t.date + 'T00:00:00')
      return d.getMonth() === currentMonth && d.getFullYear() === currentYear
    })
    .reduce((sum, t) => sum + t.amount, 0)

  const yearlyTotal = typeTransactions
    .filter(t => {
      const d = new Date(t.date + 'T00:00:00')
      return d >= janFirst && d <= endOfMonth
    })
    .reduce((sum, t) => sum + t.amount, 0)

  // Filtrado y ordenamiento
  const filtered = filteredByDate
    .filter(t => t.name.toLowerCase().includes(search.toLowerCase()))

  const sortedTransactions = sortTransactions(filtered, sort)

  // Aplicar paginación
  const paginatedTransactions = useMemo(() => {
    const startIndex = (currentPage - 1) * itemsPerPage
    return sortedTransactions.slice(startIndex, startIndex + itemsPerPage)
  }, [sortedTransactions, currentPage])

  const totalPages = Math.ceil(sortedTransactions.length / itemsPerPage)

  // Resetear a la primera página si cambia la búsqueda, el orden o los filtros
  useEffect(() => {
    setCurrentPage(1)
  }, [search, sort, headerStartDate, headerEndDate])

  // Calcular total
  const totalAmount = sortedTransactions.reduce((sum, t) => sum + t.amount, 0)

  // Configuración dinámica según tipo
  const config = {
    income: {
      icon: TrendingUp,
      color: 'text-income',
      bg: 'bg-income',
      hoverBg: 'hover:bg-emerald-600',
      shadow: 'shadow-emerald-500/20',
      badge: 'bg-income/10 text-income border-income/20',
      buttonLabel: 'Nuevo Ingreso',
      searchPlaceholder: 'Buscar por nombre...',
      summaryLabel: ['Semanal (7 días)', 'Mensual (Actual)', 'Anual (Desde Ene 1)']
    },
    expense: {
      icon: TrendingDown,
      color: 'text-expense',
      bg: 'bg-expense',
      hoverBg: 'hover:bg-rose-600',
      shadow: 'shadow-rose-500/20',
      badge: 'bg-expense/10 text-expense border-expense/20',
      buttonLabel: 'Nuevo Gasto',
      searchPlaceholder: 'Buscar gasto por nombre...',
      summaryLabel: ['Semanal (7 días)', 'Mensual (Actual)', 'Anual (Desde Ene 1)']
    }
  }[type]

  const Icon = config.icon

  return (
    <div className="space-y-6 lg:space-y-8 animate-in fade-in duration-500">
      <header className="flex flex-col gap-4">
        <div>
          <h2 className="text-2xl lg:text-3xl font-bold flex items-center gap-3">
            <Icon className={config.color} size={28} />
            {title}
          </h2>
          {subtitle && (
            <p className="text-slate-400 mt-1 text-sm lg:text-base">{subtitle}</p>
          )}
        </div>
        <div className="flex flex-col md:flex-row md:items-center gap-3">
          <div className="flex-1 w-full">
            <DatePicker
              value={headerStartDate}
              onChange={setHeaderStartDate}
              label="Desde"
            />
          </div>
          <div className="flex-1 w-full">
            <DatePicker
              value={headerEndDate}
              onChange={setHeaderEndDate}
              label="Hasta"
            />
          </div>
          {(headerStartDate || headerEndDate) && (
            <button
              onClick={clearFilters}
              className="text-xs text-slate-400 hover:text-white text-left px-1 whitespace-nowrap"
            >
              Limpiar filtros
            </button>
          )}
          <button
            onClick={onAdd}
            className={`w-full md:w-auto flex items-center justify-center gap-2 ${config.bg} ${config.hoverBg} px-4 py-3 rounded-xl text-sm font-bold transition-all shadow-lg ${config.shadow} active:scale-95 whitespace-nowrap`}
          >
            <Plus size={18} />
            {config.buttonLabel}
          </button>
        </div>
      </header>

      {/* Summary Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4 lg:gap-6">
        {[
          { label: config.summaryLabel[0], value: periodicTotal },
          { label: config.summaryLabel[1], value: monthlyTotal },
          { label: config.summaryLabel[2], value: yearlyTotal },
        ].map((card, idx) => (
          <div key={idx} className={`glass-card p-4 lg:p-6 rounded-2xl lg:rounded-3xl border-l-4 border-l-${type}`}>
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
              placeholder={config.searchPlaceholder}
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
              {paginatedTransactions.map(t => (
                <tr key={t.id} className="group hover:bg-white/[0.02] transition-colors">
                  <td className="pl-2 pr-1 py-3 text-xs text-slate-400 whitespace-nowrap">
                    {formatDateShort(t.date)}
                  </td>
                  <td className="pl-1 pr-2 py-3 font-semibold text-slate-100 text-xs truncate max-w-[400px]">{t.name}</td>
                  <td className="px-2 py-3 whitespace-nowrap w-[1%]">
                    <span className={`${config.badge} px-2 py-1 rounded-full text-[10px] font-bold whitespace-nowrap`}>
                      {t.category}
                    </span>
                  </td>
                  <td className={`pr-1 pl-2 py-3 text-right font-bold text-sm whitespace-nowrap ${config.color}`}>
                    {formatCurrency(t.amount)}
                  </td>
                  <td className="pl-1 pr-2 py-3 text-right whitespace-nowrap">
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
                <td className={`px-4 py-4 text-right font-bold text-xl ${config.color}`}>
                  {formatCurrency(totalAmount)}
                </td>
                <td></td>
              </tr>
            </tfoot>
          </table>
        </div>

        {/* Mobile Cards */}
        <div className="md:hidden space-y-4">
          {paginatedTransactions.map(t => (
            <div key={t.id} className="glass-card bg-white/[0.03] border border-white/10 rounded-2xl p-5 shadow-sm active:bg-white/[0.05] transition-colors">
              <div className="flex justify-between items-start gap-3">
                <div className="flex-1 min-w-0">
                  <p className="font-bold text-white text-base leading-tight truncate">{t.name}</p>
                  <div className="flex items-center gap-2 mt-2">
                    <span className={`${config.badge} px-2.5 py-0.5 rounded-full text-[9px] font-black uppercase tracking-wider`}>
                      {t.category}
                    </span>
                    <span className="text-[10px] text-slate-500 font-medium flex items-center gap-1">
                      <Calendar size={10} /> {formatDateShort(t.date)}
                    </span>
                  </div>
                </div>
                <div className="text-right">
                  <p className={`text-lg font-black ${config.color} tabular-nums`}>
                    {formatCurrency(t.amount)}
                  </p>
                </div>
              </div>

              <div className="flex justify-between items-center pt-4 mt-1 border-t border-white/5">
                <p className="text-[10px] text-slate-500 font-bold uppercase tracking-widest">Acciones</p>
                <div className="flex gap-3">
                  <button
                    onClick={() => onEdit(t)}
                    className="p-2.5 bg-white/5 hover:bg-white/10 rounded-xl text-slate-400 hover:text-white transition-all border border-white/5"
                  >
                    <Edit3 size={18} />
                  </button>
                  <button
                    onClick={() => onDelete(t.id)}
                    className="p-2.5 bg-red-500/10 hover:bg-red-500/20 rounded-xl text-red-400 hover:text-red-300 transition-all border border-red-500/10"
                  >
                    <Trash2 size={18} />
                  </button>
                </div>
              </div>
            </div>
          ))}

          {paginatedTransactions.length > 0 && (
            <div className="glass-card bg-gradient-to-br from-white/[0.08] to-transparent border border-white/10 rounded-2xl p-5 mt-6 shadow-xl">
              <div className="flex justify-between items-center">
                <div>
                  <p className="text-white font-black text-lg">TOTAL</p>
                  <p className="text-[10px] text-slate-400 uppercase font-bold tracking-widest mt-0.5">Vista Filtrada</p>
                </div>
                <span className={`font-black text-2xl ${config.color} tabular-nums`}>
                  {formatCurrency(totalAmount)}
                </span>
              </div>
            </div>
          )}
        </div>

        {/* Controles de Paginación */}
        {totalPages > 1 && (
          <div className="flex flex-col sm:flex-row items-center justify-between gap-4 pt-4 border-t border-white/5">
            <div className="text-xs text-slate-500">
              Mostrando <span className="text-slate-300">{paginatedTransactions.length}</span> de <span className="text-slate-300">{sortedTransactions.length}</span> registros
            </div>
            <div className="flex items-center gap-2">
              <div className="flex items-center gap-1">
                <button
                  onClick={() => setCurrentPage(1)}
                  disabled={currentPage === 1}
                  className="p-2 rounded-lg bg-white/5 hover:bg-white/10 disabled:opacity-30 disabled:cursor-not-allowed transition-all"
                  title="Primera página"
                >
                  <ChevronsLeft size={16} />
                </button>
                <button
                  onClick={() => setCurrentPage(prev => Math.max(1, prev - 1))}
                  disabled={currentPage === 1}
                  className="p-2 rounded-lg bg-white/5 hover:bg-white/10 disabled:opacity-30 disabled:cursor-not-allowed transition-all"
                  title="Página anterior"
                >
                  <ChevronLeft size={16} />
                </button>
              </div>

              <div className="flex items-center gap-1 mx-2">
                {[...Array(totalPages)].map((_, i) => {
                  const pageNum = i + 1
                  if (
                    pageNum === 1 ||
                    pageNum === totalPages ||
                    (pageNum >= currentPage - 1 && pageNum <= currentPage + 1)
                  ) {
                    return (
                      <button
                        key={pageNum}
                        onClick={() => setCurrentPage(pageNum)}
                        className={`w-8 h-8 rounded-lg text-xs font-bold transition-all ${
                          currentPage === pageNum
                            ? `${config.bg} text-white shadow-lg ${config.shadow}`
                            : 'bg-white/5 text-slate-400 hover:bg-white/10'
                        }`}
                      >
                        {pageNum}
                      </button>
                    )
                  }
                  if (pageNum === currentPage - 2 || pageNum === currentPage + 2) {
                    return <span key={pageNum} className="text-slate-600 px-1">...</span>
                  }
                  return null
                })}
              </div>

              <div className="flex items-center gap-1">
                <button
                  onClick={() => setCurrentPage(prev => Math.min(totalPages, prev + 1))}
                  disabled={currentPage === totalPages}
                  className="p-2 rounded-lg bg-white/5 hover:bg-white/10 disabled:opacity-30 disabled:cursor-not-allowed transition-all"
                  title="Página siguiente"
                >
                  <ChevronRight size={16} />
                </button>
                <button
                  onClick={() => setCurrentPage(totalPages)}
                  disabled={currentPage === totalPages}
                  className="p-2 rounded-lg bg-white/5 hover:bg-white/10 disabled:opacity-30 disabled:cursor-not-allowed transition-all"
                  title="Última página"
                >
                  <ChevronsRight size={16} />
                </button>
              </div>
            </div>
          </div>
        )}

        {sortedTransactions.length === 0 && (
          <div className="py-20 text-center text-slate-500">
            No se encontraron {type === 'income' ? 'ingresos' : 'gastos'} que coincidan con la búsqueda o el período.
          </div>
        )}
      </div>
    </div>
  )
}

// Componente DatePicker inline (para evitar import circular)
const DatePicker = ({ value, onChange, label, className = '' }) => {
  return (
    <div className={`flex items-center gap-2 bg-white/5 border border-white/10 rounded-xl px-3 py-2 ${className}`}>
      {label && (
        <label className="text-[10px] font-semibold text-slate-500 uppercase whitespace-nowrap">
          {label}
        </label>
      )}
      <div className="relative flex-1 flex items-center">
        <input
          ref={(ref) => {
            if (ref) {
              ref.style.setProperty('-webkit-calendar-picker-indicator', 'none', 'important')
            }
          }}
          type="date"
          value={value || ''}
          onChange={(e) => onChange(e.target.value)}
          className="bg-transparent text-xs text-white focus:outline-none pr-6 w-full cursor-pointer"
        />
        <button
          type="button"
          onClick={(e) => {
            e.preventDefault()
            e.currentTarget.previousSibling?.showPicker?.()
          }}
          className="absolute right-0 top-1/2 -translate-y-1/2 text-slate-400 hover:text-white transition-colors cursor-pointer p-1"
          tabIndex={-1}
        >
          <Calendar size={14} />
        </button>
      </div>
    </div>
  )
}

export default TransactionPage
