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
import { formatCurrency, getDayFromDate } from '../utils/format'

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

const Dashboard = ({ transactions }) => {
  const income = transactions.filter(t => t.type === 'income').reduce((sum, t) => sum + t.amount, 0)
  const expense = transactions.filter(t => t.type === 'expense').reduce((sum, t) => sum + t.amount, 0)
  const balance = income - expense

  // Cashflow Chart Data
  const dailyData = {}
  transactions.forEach(t => {
    const day = getDayFromDate(t.date)
    if (!dailyData[day]) dailyData[day] = { income: 0, expense: 0 }
    dailyData[day][t.type] += t.amount
  })

  const labels = Array.from({ length: 31 }, (_, i) => i + 1)
  const cashflowData = {
    labels,
    datasets: [
      {
        label: 'Ingresos',
        data: labels.map(l => dailyData[l]?.income || 0),
        backgroundColor: 'rgba(16, 185, 129, 0.8)',
        borderColor: '#10b981',
        borderWidth: 1,
        barPercentage: 0.8,
        categoryPercentage: 0.9
      },
      {
        label: 'Gastos',
        data: labels.map(l => dailyData[l]?.expense || 0),
        backgroundColor: 'rgba(244, 63, 94, 0.8)',
        borderColor: '#f43f5e',
        borderWidth: 1,
        barPercentage: 0.8,
        categoryPercentage: 0.9
      }
    ]
  }

  // Category Chart Data
  const catData = {}
  transactions.filter(t => t.type === 'expense').forEach(t => {
    catData[t.category] = (catData[t.category] || 0) + t.amount
  })

  const categoryData = {
    labels: Object.keys(catData),
    datasets: [{
      data: Object.values(catData),
      backgroundColor: ['#6366f1', '#8b5cf6', '#ec4899', '#f43f5e', '#f59e0b', '#10b981', '#06b6d4'],
      borderWidth: 0
    }]
  }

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
    <div className="space-y-8 animate-in fade-in duration-700">
      {/* Summary Cards */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        {[
          { label: 'Ingresos Totales', value: income, color: 'text-income' },
          { label: 'Gastos Totales', value: expense, color: 'text-expense' },
          { label: 'Balance Neto', value: balance, color: 'text-white' },
        ].map((card, idx) => (
          <div key={idx} className="glass-card rounded-3xl p-8 hover:scale-[1.02] transition-transform duration-300">
            <span className="text-slate-400 text-sm font-medium">{card.label}</span>
            <div className={`text-4xl font-bold mt-2 ${card.color}`}>
              {formatCurrency(card.value)}
            </div>
          </div>
        ))}
      </div>

      {/* Charts */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
        <div className="lg:col-span-2 glass-card rounded-3xl p-8">
          <h3 className="text-lg font-bold mb-6">Flujo de Caja</h3>
          <div className="h-[300px]">
            <Bar data={cashflowData} options={commonOptions} />
          </div>
        </div>
        <div className="glass-card rounded-3xl p-8">
          <h3 className="text-lg font-bold mb-6">Categorías</h3>
          <div className="h-[300px]">
            <Doughnut data={categoryData} options={{ ...commonOptions, plugins: { legend: { display: true, position: 'bottom', labels: { color: '#94a3b8' } } } }} />
          </div>
        </div>
      </div>
    </div>
  )
}

export default Dashboard
