import { useState, useEffect, useMemo } from 'react'
import { Edit3, Trash2, ArrowUpCircle, ArrowDownCircle, Filter, ChevronLeft, ChevronRight } from 'lucide-react'
import { formatCurrency, formatDateShort } from '../utils/format'
import { calculateTotals } from '../utils/finance'
import { sortTransactions } from '../utils/sort'

const TransactionList = ({ transactions, onDelete, onEdit }) => {
  const [currentPage, setCurrentPage] = useState(1)
  const itemsPerPage = 10

  // Reset to page 1 when transactions change
  useEffect(() => {
    setCurrentPage(1)
  }, [transactions])

  // Calculate totals using shared utility
  const { income: totalIncome, expense: totalExpense, balance: netBalance } = useMemo(() => {
    return calculateTotals(transactions)
  }, [transactions])

  // Sort transactions by date (newest first) using shared utility
  const sortedTransactions = useMemo(() => {
    return sortTransactions(transactions, 'newest')
  }, [transactions])

  // Pagination
  const totalPages = Math.ceil(sortedTransactions.length / itemsPerPage)
  const startIndex = (currentPage - 1) * itemsPerPage
  const endIndex = startIndex + itemsPerPage
  const paginatedTransactions = sortedTransactions.slice(startIndex, endIndex)

  // Reset to page 1 when transactions change
  const handlePageChange = (page) => {
    setCurrentPage(page)
  }

  // Pagination controls component
  const PaginationControls = () => {
    if (totalPages <= 1) return null

    const getPageNumbers = () => {
      const pages = []
      const maxVisible = 5

      if (totalPages <= maxVisible) {
        for (let i = 1; i <= totalPages; i++) {
          pages.push(i)
        }
      } else {
        if (currentPage <= 3) {
          for (let i = 1; i <= 4; i++) pages.push(i)
          pages.push('...')
          pages.push(totalPages)
        } else if (currentPage >= totalPages - 2) {
          pages.push(1)
          pages.push('...')
          for (let i = totalPages - 3; i <= totalPages; i++) pages.push(i)
        } else {
          pages.push(1)
          pages.push('...')
          for (let i = currentPage - 1; i <= currentPage + 1; i++) pages.push(i)
          pages.push('...')
          pages.push(totalPages)
        }
      }

      return pages
    }

    return (
      <div className="flex items-center justify-between mt-6 pt-4 border-t border-white/10">
        <p className="text-xs text-slate-400">
          Mostrando {startIndex + 1}-{Math.min(endIndex, sortedTransactions.length)} de {sortedTransactions.length} registros
        </p>

        <div className="flex items-center gap-2">
          <button
            onClick={() => handlePageChange(currentPage - 1)}
            disabled={currentPage === 1}
            className="p-2 rounded-lg bg-white/5 border border-white/10 text-slate-400 hover:text-white hover:bg-white/10 transition-all disabled:opacity-30 disabled:cursor-not-allowed disabled:hover:bg-white/5"
          >
            <ChevronLeft size={16} />
          </button>

          <div className="hidden sm:flex items-center gap-1">
            {getPageNumbers().map((page, idx) => (
              page === '...' ? (
                <span key={`ellipsis-${idx}`} className="px-2 text-slate-500 text-sm">...</span>
              ) : (
                <button
                  key={page}
                  onClick={() => handlePageChange(page)}
                  className={`px-3 py-1.5 rounded-lg text-sm font-medium transition-all ${currentPage === page
                    ? 'bg-accent-primary text-white shadow-lg shadow-indigo-500/20'
                    : 'bg-white/5 border border-white/10 text-slate-400 hover:text-white hover:bg-white/10'
                    }`}
                >
                  {page}
                </button>
              )
            ))}
          </div>

          <span className="sm:hidden text-xs text-slate-400 px-2">
            Pág. {currentPage}/{totalPages}
          </span>

          <button
            onClick={() => handlePageChange(currentPage + 1)}
            disabled={currentPage === totalPages}
            className="p-2 rounded-lg bg-white/5 border border-white/10 text-slate-400 hover:text-white hover:bg-white/10 transition-all disabled:opacity-30 disabled:cursor-not-allowed disabled:hover:bg-white/5"
          >
            <ChevronRight size={16} />
          </button>
        </div>
      </div>
    )
  }

  return (
    <div className="glass-card rounded-2xl lg:rounded-3xl p-4 lg:p-8 animate-in slide-in-from-bottom-5 duration-700">
      <div className="flex justify-between items-center mb-6">
        <h3 className="text-lg lg:text-xl font-bold">Últimos Movimientos</h3>
        <button className="hidden sm:flex items-center gap-2 bg-white/5 border border-white/10 hover:bg-white/10 px-4 py-2 rounded-xl text-sm font-medium transition-all text-slate-300">
          <Filter size={16} />
          Filtros
        </button>
      </div>

      {/* Desktop Table */}
      <div className="hidden md:block overflow-x-auto">
        <table className="w-full text-left border-collapse">
          <thead>
            <tr className="border-b border-white/5">
              <th className="pb-3 pt-2 pl-2 pr-1 text-slate-500 font-medium text-[10px] tracking-wider uppercase whitespace-nowrap">Fecha</th>
              <th className="pb-3 pt-2 pl-1 pr-2 text-slate-500 font-medium text-[10px] tracking-wider uppercase">Nombre</th>
              <th className="pb-3 pt-2 px-2 text-slate-500 font-medium text-[10px] tracking-wider uppercase whitespace-nowrap w-[1%]">Categoría</th>
              <th className="pb-3 pt-2 px-2 text-slate-500 font-medium text-[10px] tracking-wider uppercase whitespace-nowrap">Frecuencia</th>
              <th className="pb-3 pt-2 pr-1 pl-2 text-slate-500 font-medium text-[10px] tracking-wider uppercase text-right whitespace-nowrap">Importe</th>
              <th className="pb-3 pt-2 pl-1 pr-2 text-slate-500 font-medium text-[10px] tracking-wider uppercase text-right whitespace-nowrap">Acciones</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-white/5">
            {paginatedTransactions.map((t) => (
              <tr key={t.id} className="group hover:bg-white/[0.02] transition-colors">
                <td className="py-3 pl-2 pr-1 text-xs text-slate-400 font-medium whitespace-nowrap">{formatDateShort(t.date)}</td>
                <td className="py-3 pl-1 pr-2 font-semibold text-slate-100 text-xs truncate max-w-[400px]">{t.name}</td>
                <td className="py-3 px-2 whitespace-nowrap w-[1%]">
                  <span className="bg-white/5 border border-white/10 px-2 py-1 rounded-full text-[10px] font-bold text-slate-300 whitespace-nowrap">
                    {t.category}
                  </span>
                </td>
                <td className="py-3 px-2 text-xs text-slate-500 capitalize whitespace-nowrap">{t.frequency === 'once' ? 'Puntual' : t.frequency}</td>
                <td className={`py-3 pr-1 pl-2 text-right font-bold text-sm whitespace-nowrap ${t.type === 'income' ? 'text-income' : 'text-expense'}`}>
                  {t.type === 'income' ? '+' : '-'}{formatCurrency(t.amount)}
                </td>
                <td className="py-3 pl-1 pr-2 text-right whitespace-nowrap">
                  <div className="flex justify-end gap-2 transition-opacity">
                    <button
                      onClick={() => onEdit(t)}
                      className="p-2 bg-white/5 hover:bg-white/10 border border-white/10 rounded-lg text-slate-400 hover:text-white transition-all shadow-xl"
                    >
                      <Edit3 size={16} />
                    </button>
                    <button
                      onClick={() => onDelete(t.id)}
                      className="p-2 bg-red-500/10 hover:bg-red-500/20 border border-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all shadow-xl"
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
              <td colSpan="4" className="px-4 py-4 text-right font-bold text-white">TOTALES:</td>
              <td className="px-4 py-4 text-right">
                <div className="flex flex-col gap-1 items-end">
                  <div className="text-xs text-slate-400">Ingresos: <span className="text-income font-bold">{formatCurrency(totalIncome)}</span></div>
                  <div className="text-xs text-slate-400">Gastos: <span className="text-expense font-bold">{formatCurrency(totalExpense)}</span></div>
                  <div className="text-sm text-white font-bold border-t border-white/10 pt-1 mt-1">
                    Neto: <span className={netBalance >= 0 ? 'text-income' : 'text-expense'}>{formatCurrency(netBalance)}</span>
                  </div>
                </div>
              </td>
              <td></td>
            </tr>
          </tfoot>
        </table>
      </div>

      {/* Mobile Cards */}
      <div className="md:hidden space-y-3">
        {paginatedTransactions.map((t) => (
          <div key={t.id} className="bg-white/5 border border-white/10 rounded-xl p-4 space-y-3">
            <div className="flex justify-between items-start">
              <div className="flex-1">
                <p className="font-semibold text-white text-sm">{t.name}</p>
                <p className="text-xs text-slate-400 mt-1">{formatDateShort(t.date)}</p>
              </div>
              <div className={`text-right font-bold text-sm ${t.type === 'income' ? 'text-income' : 'text-expense'}`}>
                {t.type === 'income' ? '+' : '-'}{formatCurrency(t.amount)}
              </div>
            </div>

            <div className="flex justify-between items-center">
              <div className="flex items-center gap-2">
                <span className="bg-white/5 border border-white/10 px-2 py-1 rounded-full text-[10px] font-bold text-slate-300">
                  {t.category}
                </span>
                <span className="text-xs text-slate-500 capitalize">
                  {t.frequency === 'once' ? 'Puntual' : t.frequency}
                </span>
              </div>
              <div className="flex gap-2">
                <button
                  onClick={() => onEdit(t)}
                  className="p-2 bg-white/5 hover:bg-white/10 border border-white/10 rounded-lg text-slate-400 hover:text-white transition-all"
                >
                  <Edit3 size={14} />
                </button>
                <button
                  onClick={() => onDelete(t.id)}
                  className="p-2 bg-red-500/10 hover:bg-red-500/20 border border-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all"
                >
                  <Trash2 size={14} />
                </button>
              </div>
            </div>
          </div>
        ))}

        {/* Mobile Totals */}
        {transactions.length > 0 && (
          <div className="bg-white/5 border border-white/10 rounded-xl p-4 space-y-2 mt-4">
            <div className="flex justify-between text-xs">
              <span className="text-slate-400">Ingresos:</span>
              <span className="text-income font-bold">{formatCurrency(totalIncome)}</span>
            </div>
            <div className="flex justify-between text-xs">
              <span className="text-slate-400">Gastos:</span>
              <span className="text-expense font-bold">{formatCurrency(totalExpense)}</span>
            </div>
            <div className="flex justify-between text-sm font-bold border-t border-white/10 pt-2">
              <span className="text-white">Neto:</span>
              <span className={netBalance >= 0 ? 'text-income' : 'text-expense'}>{formatCurrency(netBalance)}</span>
            </div>
          </div>
        )}
      </div>

      {transactions.length === 0 && (
        <div className="py-20 text-center space-y-4">
          <p className="text-slate-500 font-medium">No hay registros para este período.</p>
        </div>
      )}

      <PaginationControls />
    </div>
  )
}

export default TransactionList
