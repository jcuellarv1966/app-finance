import { useMemo, useState, useEffect } from 'react'
import {
  Chart as ChartJS,
  CategoryScale,
  LinearScale,
  PointElement,
  LineElement,
  Title,
  Tooltip,
  Legend,
  ArcElement,
  Filler,
  BarElement
} from 'chart.js'
import { Bar, Doughnut } from 'react-chartjs-2'
import { formatCurrency, formatDateShort } from '../utils/format'
import { calculateTotals, calculateDailyData, calculateCategoryData } from '../utils/finance'
import { generateDayLabels } from '../utils/date'
import { Calendar, ChevronsLeft, ChevronsRight, ChevronLeft, ChevronRight, TrendingUp, TrendingDown } from 'lucide-react'

ChartJS.register(
  CategoryScale,
  LinearScale,
  PointElement,
  LineElement,
  Title,
  Tooltip,
  Legend,
  ArcElement,
  Filler,
  BarElement
)

const Dashboard = ({ transactions, dateFilter }) => {
  const [currentPage, setCurrentPage] = useState(1)
  const itemsPerPage = 20

  // Filter transactions by date range and sort descending
  const filteredTransactions = useMemo(() => {
    return transactions.filter(t => {
      const tDate = t.date
      return tDate >= dateFilter.startDate && tDate <= dateFilter.endDate
    }).sort((a, b) => {
      if (a.date !== b.date) return a.date > b.date ? -1 : 1
      return b.amount - a.amount
    })
  }, [transactions, dateFilter])

  // Reset page when filter changes
  useEffect(() => {
    setCurrentPage(1)
  }, [dateFilter])

  const paginatedTransactions = useMemo(() => {
    const startIndex = (currentPage - 1) * itemsPerPage
    return filteredTransactions.slice(startIndex, startIndex + itemsPerPage)
  }, [filteredTransactions, currentPage])

  const totalPages = Math.ceil(filteredTransactions.length / itemsPerPage)

  // Calculate totals using shared utility
  const { income, expense, balance } = useMemo(() => {
    return calculateTotals(filteredTransactions)
  }, [filteredTransactions])

  // Daily data for cashflow chart
  const dailyData = useMemo(() => {
    return calculateDailyData(filteredTransactions)
  }, [filteredTransactions])

  // Category data for expense breakdown
  const catData = useMemo(() => {
    return calculateCategoryData(filteredTransactions, 'expense')
  }, [filteredTransactions])

  // Generate dynamic labels based on date range
  const labels = useMemo(() => {
    return generateDayLabels(dateFilter.startDate, dateFilter.endDate)
  }, [dateFilter])

  const cashflowData = useMemo(() => ({
    labels,
    datasets: [
      {
        label: 'Ingresos',
        data: labels.map(day => dailyData[day]?.income || 0),
        backgroundColor: 'rgba(16, 185, 129, 0.8)',
        borderColor: '#10b981',
        borderWidth: 1,
        barPercentage: 0.8,
        categoryPercentage: 0.9
      },
      {
        label: 'Gastos',
        data: labels.map(day => dailyData[day]?.expense || 0),
        backgroundColor: 'rgba(244, 63, 94, 0.8)',
        borderColor: '#f43f5e',
        borderWidth: 1,
        barPercentage: 0.8,
        categoryPercentage: 0.9
      }
    ]
  }), [labels, dailyData])

  const categoryData = useMemo(() => ({
    labels: Object.keys(catData),
    datasets: [{
      data: Object.values(catData),
      backgroundColor: ['#6366f1', '#8b5cf6', '#ec4899', '#f43f5e', '#f59e0b', '#10b981', '#06b6d4'],
      borderWidth: 0
    }]
  }), [catData])

  const commonOptions = {
    responsive: true,
    maintainAspectRatio: false,
    plugins: { legend: { display: false } },
    scales: {
      y: { grid: { color: 'rgba(255,255,255,0.05)' }, ticks: { color: '#94a3b8' } },
      x: { grid: { display: false }, ticks: { color: '#94a3b8' } }
    }
  }

  return (
    <div className="space-y-6 lg:space-y-8 animate-in fade-in duration-700">
      {/* Summary Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4 lg:gap-6">
        {[
          { label: 'Ingresos Totales', value: income, color: 'text-income' },
          { label: 'Gastos Totales', value: expense, color: 'text-expense' },
          { label: 'Balance Neto', value: balance, color: 'text-white' },
        ].map((card, idx) => (
          <div key={idx} className="glass-card rounded-2xl lg:rounded-3xl p-4 lg:p-8 hover:scale-[1.02] transition-transform duration-300">
            <span className="text-slate-400 text-xs lg:text-sm font-medium">{card.label}</span>
            <div className={`text-2xl lg:text-4xl font-bold mt-1 lg:mt-2 ${card.color}`}>
              {formatCurrency(card.value)}
            </div>
          </div>
        ))}
      </div>

      {/* Charts */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-4 lg:gap-8">
        <div className="lg:col-span-2 glass-card rounded-2xl lg:rounded-3xl p-4 lg:p-8">
          <h3 className="text-base lg:text-lg font-bold mb-4 lg:mb-6">Flujo de Caja</h3>
          <div className="h-[250px] sm:h-[300px]">
            <Bar data={cashflowData} options={commonOptions} />
          </div>
        </div>
        <div className="glass-card rounded-2xl lg:rounded-3xl p-4 lg:p-8">
          <h3 className="text-base lg:text-lg font-bold mb-4 lg:mb-6">Categorías</h3>
          <div className="h-[250px] sm:h-[300px]">
            <Doughnut data={categoryData} options={{ ...commonOptions, plugins: { legend: { display: true, position: 'bottom', labels: { color: '#94a3b8', font: { size: 10 } } } } }} />
          </div>
        </div>
      </div>

      {/* Recent Transactions List (Mobile Card Style) */}
      <div className="glass-card rounded-2xl lg:rounded-3xl p-4 lg:p-8">
        <h3 className="text-base lg:text-lg font-bold mb-4 lg:mb-6">Movimientos Recientes</h3>
        <div className="space-y-4">
          {paginatedTransactions.map(t => {
            const isExpense = t.type === 'expense'
            const color = isExpense ? 'text-expense' : 'text-income'
            const badge = isExpense ? 'bg-expense/10 text-expense border-expense/20' : 'bg-income/10 text-income border-income/20'
            const Icon = isExpense ? TrendingDown : TrendingUp

            return (
              <div key={t.id} className="glass-card bg-white/[0.03] border border-white/10 rounded-2xl p-5 shadow-sm active:bg-white/[0.05] transition-colors">
                <div className="flex justify-between items-start gap-3">
                  <div className="flex-1 min-w-0">
                    <p className="font-bold text-white text-base leading-tight truncate flex items-center gap-2">
                      <Icon size={16} className={color} /> {t.name}
                    </p>
                    <div className="flex items-center gap-2 mt-2">
                      <span className={`${badge} px-2.5 py-0.5 rounded-full text-[9px] font-black uppercase tracking-wider`}>
                        {t.category}
                      </span>
                      <span className="text-[10px] text-slate-500 font-medium flex items-center gap-1">
                        <Calendar size={10} /> {formatDateShort(t.date)}
                      </span>
                    </div>
                  </div>
                  <div className="text-right">
                    <p className={`text-lg font-black ${color} tabular-nums`}>
                      {isExpense ? '-' : '+'} {formatCurrency(t.amount)}
                    </p>
                  </div>
                </div>
              </div>
            )
          })}
        </div>

        {/* Controles de Paginación */}
        {totalPages > 1 && (
          <div className="flex flex-col sm:flex-row items-center justify-between gap-4 pt-6 mt-6 border-t border-white/5">
            <div className="text-xs text-slate-500">
              Mostrando <span className="text-slate-300">{paginatedTransactions.length}</span> de <span className="text-slate-300">{filteredTransactions.length}</span> registros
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
                            ? 'bg-accent-primary text-white shadow-lg shadow-indigo-500/20'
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

        {filteredTransactions.length === 0 && (
          <div className="py-20 text-center text-slate-500">
            No se encontraron movimientos en este período.
          </div>
        )}
      </div>
    </div>
  )
}

export default Dashboard
