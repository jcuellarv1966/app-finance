import { useMemo } from 'react'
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
import { formatCurrency } from '../utils/format'
import { calculateTotals, calculateDailyData, calculateCategoryData } from '../utils/finance'
import { generateDayLabels } from '../utils/date'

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
  // Filter transactions by date range
  const filteredTransactions = useMemo(() => {
    return transactions.filter(t => {
      const tDate = t.date
      return tDate >= dateFilter.startDate && tDate <= dateFilter.endDate
    })
  }, [transactions, dateFilter])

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
    </div>
  )
}

export default Dashboard
