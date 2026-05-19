import { useState, useEffect, useMemo } from 'react'
import { supabase } from '../lib/supabaseClient'
import { TrendingUp, TrendingDown, Wallet, Calendar, DollarSign, ChevronsLeft, ChevronsRight, ChevronLeft, ChevronRight } from 'lucide-react'
import { formatCurrency, formatDateShort } from '../utils/format'

const SaldosPage = ({ user, transactions }) => {
  const [saldos, setSaldos] = useState([])
  const [loading, setLoading] = useState(true)
  const [selectedMonth, setSelectedMonth] = useState('')
  const [initialMonthSet, setInitialMonthSet] = useState(false)

  // Paginación
  const [currentPage, setCurrentPage] = useState(1)
  const itemsPerPage = 15

  // Automatically select the most recent month with data once saldos are calculated
  useEffect(() => {
    if (!loading && !initialMonthSet) {
      if (saldos.length > 0) {
        const months = Array.from(new Set(saldos.map(s => s.fecha.substring(0, 7)))).sort().reverse()
        if (months.length > 0) {
          setSelectedMonth(months[0])
        }
      } else {
        const now = new Date()
        setSelectedMonth(`${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}`)
      }
      setInitialMonthSet(true)
    }
  }, [saldos, loading, initialMonthSet])

  // Calculate balances from transactions
  useEffect(() => {
    const calculateSaldos = async () => {
      if (!user || !transactions) {
        setLoading(false)
        return
      }

      setLoading(true)

      try {
        // Group transactions by date
        const dailyData = {}

        // 1. Calculamos el saldo acumulado histórico (antes del 01 de agosto de 2023)
        const priorTransactions = transactions.filter(txn => txn.date < '2023-08-01')
        const initialBalance = priorTransactions.reduce((sum, txn) => {
          const amt = parseFloat(txn.amount) || 0
          return txn.type === 'income' ? sum + amt : sum - amt
        }, 0)

        // 2. Filtramos las transacciones para la tabla (desde el 01 de agosto de 2023)
        const validTransactions = transactions.filter(txn => txn.date >= '2023-08-01')

        validTransactions.forEach(txn => {
          const date = txn.date
          if (!dailyData[date]) {
            dailyData[date] = {
              fecha: date,
              ingresos: 0,
              egresos: 0,
              saldo_diario: 0,
              saldo_acumulado: 0
            }
          }

          const amount = parseFloat(txn.amount) || 0
          if (txn.type === 'income') {
            dailyData[date].ingresos = Number((dailyData[date].ingresos + amount).toFixed(2))
          } else if (txn.type === 'expense') {
            dailyData[date].egresos = Number((dailyData[date].egresos + amount).toFixed(2))
          }
        })

        // 3. Calculamos los saldos diarios y el acumulado corriendo
        const sortedDates = Object.keys(dailyData).sort()
        let runningBalance = Number(initialBalance.toFixed(2))

        const saldosData = sortedDates.map(date => {
          const data = dailyData[date]
          data.saldo_diario = Number((data.ingresos - data.egresos).toFixed(2))
          runningBalance = Number((runningBalance + data.saldo_diario).toFixed(2))
          data.saldo_acumulado = runningBalance
          return data
        })

        setSaldos(saldosData)
      } catch (error) {
        console.error('Error calculating saldos:', error)
      } finally {
        setLoading(false)
      }
    }

    calculateSaldos()
  }, [user, transactions])

  // Filter by month and sort most recent first
  const sortedFilteredSaldos = saldos
    .filter(s => s.fecha.startsWith(selectedMonth))
    .sort((a, b) => b.fecha.localeCompare(a.fecha))

  // Aplicar paginación
  const paginatedSaldos = useMemo(() => {
    const startIndex = (currentPage - 1) * itemsPerPage
    return sortedFilteredSaldos.slice(startIndex, startIndex + itemsPerPage)
  }, [sortedFilteredSaldos, currentPage])

  const totalPages = Math.ceil(sortedFilteredSaldos.length / itemsPerPage)

  // Resetear a la primera página si cambia el mes
  useEffect(() => {
    setCurrentPage(1)
  }, [selectedMonth])

  // Calculate summary
  const summary = useMemo(() => {
    const totalIngresos = sortedFilteredSaldos.reduce((sum, s) => sum + s.ingresos, 0)
    const totalEgresos = sortedFilteredSaldos.reduce((sum, s) => sum + s.egresos, 0)
    
    // El saldo final es el saldo acumulado del último día disponible hasta el mes seleccionado
    let saldoFinal = 0
    if (sortedFilteredSaldos.length > 0) {
      saldoFinal = sortedFilteredSaldos[0].saldo_acumulado // sortedFilteredSaldos está ordenado descendente
    } else {
      // Si el mes está vacío, buscamos el último saldo acumulado antes de este mes
      const lastBefore = [...saldos]
        .filter(s => s.fecha < selectedMonth)
        .sort((a, b) => b.fecha.localeCompare(a.fecha))[0]
      saldoFinal = lastBefore ? lastBefore.saldo_acumulado : 0
    }

    return {
      totalIngresos: Number(totalIngresos.toFixed(2)),
      totalEgresos: Number(totalEgresos.toFixed(2)),
      saldoFinal: Number(saldoFinal.toFixed(2)),
      diasConMovimientos: sortedFilteredSaldos.length
    }
  }, [sortedFilteredSaldos, saldos, selectedMonth])

  // Filter by month
  const getMonthOptions = () => {
    const months = new Set()
    saldos.forEach(s => {
      const month = s.fecha.substring(0, 7) // YYYY-MM
      months.add(month)
    })
    return Array.from(months).sort().reverse()
  }

  if (loading) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="text-center space-y-4">
          <div className="w-16 h-16 border-4 border-accent-primary border-t-transparent rounded-full animate-spin mx-auto"></div>
          <p className="text-slate-400">Cargando saldos...</p>
        </div>
      </div>
    )
  }

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col md:flex-row md:items-center justify-between gap-4">
        <div>
          <h1 className="text-3xl font-bold tracking-tight">Saldos</h1>
          <p className="text-slate-400 mt-1">Balance diario de ingresos y egresos</p>
        </div>

        <div className="flex items-center gap-3">
          <div className="flex items-center gap-2 bg-white/5 border border-white/10 rounded-xl px-4 py-2">
            <Calendar className="text-slate-400" size={18} />
            <select
              value={selectedMonth}
              onChange={(e) => setSelectedMonth(e.target.value)}
              className="bg-transparent text-sm text-white focus:outline-none cursor-pointer"
            >
              {getMonthOptions().map(month => {
                const [year, monthNum] = month.split('-')
                const date = new Date(year, monthNum - 1)
                const monthName = new Intl.DateTimeFormat('es-ES', { month: 'long', year: 'numeric' }).format(date)
                return (
                  <option key={month} value={month} className="bg-[#010101]">
                    {monthName.charAt(0).toUpperCase() + monthName.slice(1)}
                  </option>
                )
              })}
            </select>
          </div>
        </div>
      </div>

      {/* Summary Cards */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        {/* Total Ingresos */}
        <div className="glass-card rounded-2xl p-6 border border-white/10">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-xs text-slate-400 font-semibold uppercase tracking-wider">Ingresos</p>
              <p className="text-xl font-bold text-emerald-400 mt-1 whitespace-nowrap">
                {formatCurrency(summary.totalIngresos)}
              </p>
            </div>
            <div className="w-12 h-12 rounded-xl bg-emerald-500/20 flex items-center justify-center text-emerald-400">
              <TrendingUp size={24} />
            </div>
          </div>
        </div>

        {/* Total Egresos */}
        <div className="glass-card rounded-2xl p-6 border border-white/10">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-xs text-slate-400 font-semibold uppercase tracking-wider">Egresos</p>
              <p className="text-xl font-bold text-red-400 mt-1 whitespace-nowrap">
                {formatCurrency(summary.totalEgresos)}
              </p>
            </div>
            <div className="w-12 h-12 rounded-xl bg-red-500/20 flex items-center justify-center text-red-400">
              <TrendingDown size={24} />
            </div>
          </div>
        </div>

        {/* Saldo Final */}
        <div className="glass-card rounded-2xl p-6 border border-white/10">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-xs text-slate-400 font-semibold uppercase tracking-wider">Saldo Final</p>
              <p className={`text-xl font-bold mt-1 whitespace-nowrap ${summary.saldoFinal >= 0 ? 'text-blue-400' : 'text-orange-400'}`}>
                {formatCurrency(summary.saldoFinal)}
              </p>
            </div>
            <div className="w-12 h-12 rounded-xl bg-blue-500/20 flex items-center justify-center text-blue-400">
              <Wallet size={24} />
            </div>
          </div>
        </div>

        {/* Días con Movimientos */}
        <div className="glass-card rounded-2xl p-6 border border-white/10">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-xs text-slate-400 font-semibold uppercase tracking-wider">Días</p>
              <p className="text-xl font-bold text-white mt-1 whitespace-nowrap">
                {summary.diasConMovimientos}
              </p>
            </div>
            <div className="w-12 h-12 rounded-xl bg-purple-500/20 flex items-center justify-center text-purple-400">
              <Calendar size={24} />
            </div>
          </div>
        </div>
      </div>

      {/* Balances Table */}
      <div className="glass-card rounded-2xl border border-white/10 overflow-hidden">
        <div className="p-6 border-b border-white/10">
          <h2 className="text-lg font-bold text-white">Detalle Diario</h2>
          <p className="text-xs text-slate-400 mt-1">
            Movimientos día a día con saldo acumulado
          </p>
        </div>

        <div className="hidden md:block overflow-x-auto">
          <table className="w-full">
            <thead className="bg-white/5">
              <tr>
                <th className="px-6 py-3 text-left text-xs font-semibold text-slate-400 uppercase tracking-wider">
                  Fecha
                </th>
                <th className="px-6 py-3 text-right text-xs font-semibold text-emerald-400 uppercase tracking-wider">
                  Ingresos
                </th>
                <th className="px-6 py-3 text-right text-xs font-semibold text-red-400 uppercase tracking-wider">
                  Egresos
                </th>
                <th className="px-6 py-3 text-right text-xs font-semibold text-slate-400 uppercase tracking-wider">
                  Saldo Día
                </th>
                <th className="px-6 py-3 text-right text-xs font-semibold text-blue-400 uppercase tracking-wider">
                  Saldo Acumulado
                </th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/5">
              {paginatedSaldos.length === 0 ? (
                <tr>
                  <td colSpan={5} className="px-6 py-12 text-center text-slate-400">
                    <DollarSign size={48} className="mx-auto mb-4 opacity-50" />
                    <p>No hay movimientos en este mes</p>
                  </td>
                </tr>
              ) : (
                paginatedSaldos.map((saldo, index) => (
                  <tr
                    key={saldo.fecha}
                    className="hover:bg-white/5 transition-colors"
                  >
                    <td className="px-6 py-4 whitespace-nowrap">
                      <div className="flex items-center gap-3">
                        <div className={`w-2 h-2 rounded-full ${saldo.ingresos > 0 && saldo.egresos === 0 ? 'bg-emerald-500' :
                          saldo.egresos > 0 && saldo.ingresos === 0 ? 'bg-red-500' :
                            'bg-purple-500'
                          }`} />
                        <span className="text-sm font-medium text-white">
                          {formatDateShort(saldo.fecha)}
                        </span>
                      </div>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-right">
                      <span className={`text-sm font-semibold ${saldo.ingresos > 0 ? 'text-emerald-400' : 'text-slate-600'
                        }`}>
                        {saldo.ingresos > 0 ? formatCurrency(saldo.ingresos) : '-'}
                      </span>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-right">
                      <span className={`text-sm font-semibold ${saldo.egresos > 0 ? 'text-red-400' : 'text-slate-600'
                        }`}>
                        {saldo.egresos > 0 ? formatCurrency(saldo.egresos) : '-'}
                      </span>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-right">
                      <span className={`text-sm font-bold ${saldo.saldo_diario >= 0 ? 'text-emerald-400' : 'text-red-400'
                        }`}>
                        {saldo.saldo_diario !== 0 ? formatCurrency(saldo.saldo_diario) : '-'}
                      </span>
                    </td>
                    <td className="px-6 py-4 whitespace-nowrap text-right">
                      <span className={`text-sm font-bold ${saldo.saldo_acumulado >= 0 ? 'text-blue-400' : 'text-orange-400'
                        }`}>
                        {formatCurrency(saldo.saldo_acumulado)}
                      </span>
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>

        {/* Mobile Cards View */}
        <div className="md:hidden p-4 space-y-3">
          {paginatedSaldos.length === 0 ? (
            <div className="py-12 text-center text-slate-400">
              <DollarSign size={48} className="mx-auto mb-4 opacity-50" />
              <p>No hay movimientos en este mes</p>
            </div>
          ) : (
            paginatedSaldos.map((saldo) => (
              <div key={saldo.fecha} className="glass-card bg-white/[0.03] border border-white/10 rounded-2xl p-4 shadow-sm active:bg-white/[0.05] transition-colors space-y-3">
                <div className="flex justify-between items-center border-b border-white/5 pb-3">
                  <div className="flex items-center gap-2">
                    <div className={`w-2.5 h-2.5 rounded-full shadow-sm ${saldo.ingresos > 0 && saldo.egresos === 0 ? 'bg-emerald-500 shadow-emerald-500/50' :
                      saldo.egresos > 0 && saldo.ingresos === 0 ? 'bg-red-500 shadow-red-500/50' :
                      'bg-purple-500 shadow-purple-500/50'
                    }`} />
                    <span className="font-bold text-white text-sm tracking-wide">
                      {formatDateShort(saldo.fecha)}
                    </span>
                  </div>
                  <div className="text-right">
                    <span className={`text-base font-black ${saldo.saldo_diario >= 0 ? 'text-emerald-400' : 'text-red-400'}`}>
                      {saldo.saldo_diario > 0 ? '+' : ''}{saldo.saldo_diario !== 0 ? formatCurrency(saldo.saldo_diario) : '-'}
                    </span>
                    <p className="text-[9px] text-slate-500 uppercase font-bold tracking-widest mt-0.5">Saldo Día</p>
                  </div>
                </div>
                
                <div className="grid grid-cols-2 gap-3 text-xs">
                  <div className="bg-white/[0.02] rounded-xl p-2.5 border border-white/5">
                    <p className="text-slate-500 text-[10px] uppercase font-bold tracking-wider mb-1">Ingresos</p>
                    <p className={`font-semibold ${saldo.ingresos > 0 ? 'text-emerald-400' : 'text-slate-600'}`}>
                      {saldo.ingresos > 0 ? formatCurrency(saldo.ingresos) : '-'}
                    </p>
                  </div>
                  <div className="bg-white/[0.02] rounded-xl p-2.5 border border-white/5">
                    <p className="text-slate-500 text-[10px] uppercase font-bold tracking-wider mb-1">Egresos</p>
                    <p className={`font-semibold ${saldo.egresos > 0 ? 'text-red-400' : 'text-slate-600'}`}>
                      {saldo.egresos > 0 ? formatCurrency(saldo.egresos) : '-'}
                    </p>
                  </div>
                </div>

                <div className="pt-3 border-t border-white/5 flex justify-between items-center">
                  <span className="text-[10px] text-slate-400 uppercase font-bold tracking-widest">Acumulado</span>
                  <span className={`text-base font-black ${saldo.saldo_acumulado >= 0 ? 'text-blue-400' : 'text-orange-400'}`}>
                    {formatCurrency(saldo.saldo_acumulado)}
                  </span>
                </div>
              </div>
            ))
          )}
        </div>

        {/* Controles de Paginación */}
        {totalPages > 1 && (
          <div className="flex flex-col sm:flex-row items-center justify-between gap-4 p-6 border-t border-white/10 bg-white/[0.02]">
            <div className="text-xs text-slate-500">
              Mostrando <span className="text-slate-300">{paginatedSaldos.length}</span> de <span className="text-slate-300">{sortedFilteredSaldos.length}</span> días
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
                            ? 'bg-blue-600 text-white shadow-lg shadow-blue-500/20'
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
      </div>
    </div>
  )
}

export default SaldosPage
