import { useState, useMemo } from 'react'
import { formatCurrency } from '../utils/format'

/**
 * Componente unificado para Resumen de Ingresos y Gastos
 * Reemplaza ResumenPage.jsx y ResumenIngresosPage.jsx
 * 
 * @param {Object} props
 * @param {Array} props.transactions - Lista de transacciones
 * @param {Object} props.categories - { income: [], expense: [] }
 * @param {string} props.type - 'income' o 'expense'
 * @param {string} props.title - Título de la página
 * @param {string} props.subtitle - Subtítulo opcional
 */
const ResumenPage = ({ transactions, categories, type = 'expense', title, subtitle }) => {
  const [selectedYear, setSelectedYear] = useState(() => {
    if (!transactions || transactions.length === 0) return new Date().getFullYear()
    const years = transactions
      .filter(t => t.type === type)
      .map(t => new Date(t.date).getFullYear())
    return Math.max(...years, new Date().getFullYear())
  })

  // Obtener categorías del tipo seleccionado
  const typeCategories = useMemo(() => {
    if (type === 'income') {
      return [
        'Ingresos por Remuneraciones / Intereses Devengados',
        'Alquileres de Locales',
        'TEC DATA - Ingresos x Matriculas y Pensiones',
        'Prestamos de Terceros',
        'Aportes de Terceros'
      ];
    }
    return categories?.[type] || []
  }, [categories, type])

  // Generar meses con datos para el año seleccionado
  const months = useMemo(() => {
    if (!transactions || !selectedYear) return []

    const monthsWithData = new Set()
    transactions
      .filter(t => {
        const [year, month, day] = t.date.split('-')
        const tDate = new Date(year, month - 1, day)
        return t.type === type && tDate.getFullYear() === selectedYear
      })
      .forEach(t => {
        const [year, month, day] = t.date.split('-')
        const tDate = new Date(year, month - 1, day)
        monthsWithData.add(tDate.getMonth())
      })

    const monthNames = ['01', '02', '03', '04', '05', '06', '07', '08', '09', '10', '11', '12']
    const result = Array.from(monthsWithData)
      .sort((a, b) => a - b)
      .map(monthIdx => ({
        year: selectedYear,
        month: monthIdx,
        label: `${monthNames[monthIdx]}/${selectedYear}`
      }))

    return result
  }, [transactions, selectedYear, type])

  // Calcular totales mensuales por categoría
  const categoryData = useMemo(() => {
    if (!typeCategories.length || !months.length) {
      return {}
    }

    const data = {}

    // Inicializar TODAS las categorías
    typeCategories.forEach(cat => {
      data[cat] = {
        concepto: cat,
        meses: months.map(() => 0),
        acumulado: 0
      }
    })

    // Inicializar fila TOTAL
    data['TOTAL'] = {
      concepto: 'TOTAL',
      meses: months.map(() => 0),
      acumulado: 0
    }

    // Procesar cada transacción
    transactions.forEach(t => {
      // FILTRO: Solo tomamos datos del origen "maestro" para el Resumen
      if (t.type !== type || (t.source && t.source !== 'excel_maestro')) return

      const amount = parseFloat(t.amount) || 0
      if (amount === 0 || isNaN(amount)) return

      // Extraer año y mes directamente del string YYYY-MM-DD
      const dateParts = t.date.split('-')
      if (dateParts.length < 2) return

      const tYear = parseInt(dateParts[0])
      const tMonth = parseInt(dateParts[1]) - 1

      // Solo transacciones del año seleccionado
      if (tYear !== selectedYear) return

      // Encontrar índice del mes
      const monthIndex = months.findIndex(m => m.month === tMonth)
      if (monthIndex === -1) return

      // Obtener la categoría (normalizada)
      const category = t.category?.trim() || 'Otros'

      // Sumar a la categoría específica
      if (data[category]) {
        data[category].meses[monthIndex] += amount
        data[category].acumulado += amount
      } else {
        // Si es una categoría nueva no definida en App.jsx, la agrupamos en Otros
        if (!data['Otros']) {
          data['Otros'] = { concepto: 'Otros', meses: months.map(() => 0), acumulado: 0 }
        }
        data['Otros'].meses[monthIndex] += amount
        data['Otros'].acumulado += amount
      }

      // SIEMPRE sumar al TOTAL
      data['TOTAL'].meses[monthIndex] += amount
      data['TOTAL'].acumulado += amount
    })

    return data
  }, [transactions, typeCategories, months, selectedYear, type])

  // Calcular totales por año para tarjetas de resumen
  const yearTotals = useMemo(() => {
    if (!transactions) return {}

    const totals = {}
    transactions.forEach(t => {
      if (t.type !== type) return
      const amount = parseFloat(t.amount) || 0
      const tYear = new Date(t.date).getFullYear()
      if (!totals[tYear]) totals[tYear] = 0
      totals[tYear] += amount
    })

    return totals
  }, [transactions, type])

  // Obtener años disponibles
  const availableYears = useMemo(() => {
    if (!transactions) return []
    const years = new Set()
    transactions.forEach(t => {
      if (t.type === type) {
        const [year, month, day] = t.date.split('-')
        const tDate = new Date(year, month - 1, day)
        years.add(tDate.getFullYear())
      }
    })
    if (years.size === 0) years.add(new Date().getFullYear())
    return Array.from(years).sort((a, b) => b - a)
  }, [transactions, type])

  // Configuración dinámica según tipo
  const config = {
    income: {
      selectedColor: 'text-indigo-400',
      unselectedColor: 'text-slate-400',
      totalColor: 'text-indigo-400',
      activeBg: 'bg-white/10'
    },
    expense: {
      selectedColor: 'text-emerald-400',
      unselectedColor: 'text-slate-400',
      totalColor: 'text-emerald-400',
      activeBg: 'bg-white/10'
    }
  }[type]

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col md:flex-row md:items-center justify-between gap-4">
        <div>
          <h1 className="text-3xl font-bold tracking-tight text-white">{title}</h1>
          {subtitle && (
            <p className="text-slate-400 mt-1">{subtitle}</p>
          )}
        </div>

        <div className="flex items-center gap-3">
          <div className="flex items-center gap-2 bg-white/5 border border-white/10 rounded-xl px-4 py-2">
            <span className="text-xs font-semibold text-slate-500 uppercase">Año:</span>
            <select
              value={selectedYear}
              onChange={(e) => setSelectedYear(Number(e.target.value))}
              className="bg-transparent text-sm text-white focus:outline-none cursor-pointer"
            >
              {availableYears.map(year => (
                <option key={year} value={year} className="bg-[#010101]">
                  {year}
                </option>
              ))}
            </select>
          </div>
        </div>
      </div>

      {/* Summary Cards */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        {availableYears.slice(0, 4).map((year) => (
          <div
            key={year}
            className={`glass-card rounded-2xl p-6 border border-white/10 ${year === selectedYear ? config.activeBg : ''}`}
          >
            <p className="text-xs text-slate-400 font-semibold uppercase tracking-wider">
              {year}
            </p>
            <p className={`text-2xl font-bold mt-1 ${year === selectedYear ? config.selectedColor : config.unselectedColor}`}>
              {formatCurrency(yearTotals[year] || 0)}
            </p>
          </div>
        ))}
      </div>

      {/* Data Table / Mobile Cards */}
      <div className="glass-card rounded-2xl lg:rounded-3xl border border-white/10 overflow-hidden">
        <div className="p-4 lg:p-6 border-b border-white/10 flex justify-between items-center">
          <div>
            <h2 className="text-lg font-bold text-white">
              Detalle {selectedYear}
            </h2>
            <p className="text-xs text-slate-400 mt-1">
              {typeCategories.length} categorías | {months.length} meses
            </p>
          </div>
        </div>

        {/* Desktop Table View */}
        <div className="hidden md:block overflow-x-auto">
          <table className="w-full">
            <thead className="bg-white/5">
              <tr>
                <th className="px-4 py-3 text-left text-xs font-semibold text-slate-400 uppercase tracking-wider sticky left-0 bg-[#010101] min-w-[200px]">
                  Categoría
                </th>
                {months.map((month, idx) => (
                  <th
                    key={idx}
                    className="px-4 py-3 text-right text-xs font-semibold text-slate-400 uppercase tracking-wider min-w-[120px] whitespace-nowrap"
                  >
                    {month.label}
                  </th>
                ))}
                <th className={`px-4 py-3 text-right text-xs font-semibold uppercase tracking-wider min-w-[150px] whitespace-nowrap bg-white/5 ${config.totalColor}`}>
                  Total {selectedYear}
                </th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/5">
              {[...new Set(typeCategories)].map((category) => {
                const catData = categoryData[category]
                if (!catData) return null

                return (
                  <tr
                    key={`${type}-${category}`}
                    className="hover:bg-white/5 transition-colors"
                  >
                    <td className="px-4 py-3 whitespace-nowrap sticky left-0 bg-[#010101]">
                      <span className="text-sm font-medium text-slate-300">
                        {category}
                      </span>
                    </td>
                    {months.map((_, colIdx) => {
                      const value = catData.meses[colIdx] || 0
                      return (
                        <td key={colIdx} className="px-4 py-3 whitespace-nowrap text-right">
                          <span className={`text-sm ${value === 0 ? 'text-slate-600' :
                            value < 0 ? 'text-red-400 font-semibold' :
                              'text-white font-semibold'
                            }`}>
                            {value === 0 ? '-' : formatCurrency(value)}
                          </span>
                        </td>
                      )
                    })}
                    <td className="px-4 py-3 whitespace-nowrap text-right bg-white/5">
                      <span className={`text-sm font-semibold ${catData.acumulado < 0 ? 'text-red-400' : config.selectedColor}`}>
                        {catData.acumulado === 0 ? '-' : formatCurrency(catData.acumulado)}
                      </span>
                    </td>
                  </tr>
                )
              })}

              {/* TOTAL ROW */}
              <tr className="bg-white/10 font-bold">
                <td className="px-4 py-3 whitespace-nowrap sticky left-0 bg-[#010101]">
                  <span className="text-sm text-white">TOTAL</span>
                </td>
                {months.map((_, idx) => {
                  const value = categoryData['TOTAL']?.meses[idx] || 0
                  return (
                    <td key={idx} className="px-4 py-3 whitespace-nowrap text-right">
                      <span className={`text-sm ${value === 0 ? 'text-slate-600' :
                        value < 0 ? 'text-red-400' :
                          'text-white'
                        }`}>
                        {value === 0 ? '-' : formatCurrency(value)}
                      </span>
                    </td>
                  )
                })}
                <td className="px-4 py-3 whitespace-nowrap text-right bg-white/5">
                  <span className={`text-sm ${(categoryData['TOTAL']?.acumulado || 0) < 0 ? 'text-red-400' : config.selectedColor}`}>
                    {(categoryData['TOTAL']?.acumulado || 0) === 0 ? '-' : formatCurrency(categoryData['TOTAL']?.acumulado || 0)}
                  </span>
                </td>
              </tr>
            </tbody>
          </table>
        </div>

        {/* Mobile Cards View */}
        <div className="md:hidden p-4 space-y-4">
          {[...new Set(typeCategories), 'TOTAL'].map((category) => {
            const catData = categoryData[category]
            if (!catData) return null
            const isTotal = category === 'TOTAL'

            return (
              <div key={category} className={`glass-card rounded-2xl p-4 border ${isTotal ? 'border-accent-primary/30 bg-gradient-to-br from-accent-primary/10 to-transparent' : 'border-white/10 shadow-sm'}`}>
                <div className="flex justify-between items-start mb-4 pb-3 border-b border-white/5">
                  <div className="flex-1">
                    <h3 className={`text-base font-black ${isTotal ? 'text-white' : 'text-slate-200'}`}>
                      {category}
                    </h3>
                    <p className="text-[9px] text-slate-500 uppercase font-bold tracking-widest mt-0.5">Categoría</p>
                  </div>
                  <div className="text-right">
                    <p className={`text-lg font-black ${catData.acumulado < 0 ? 'text-red-400' : isTotal ? config.selectedColor : 'text-emerald-400'}`}>
                      {formatCurrency(catData.acumulado)}
                    </p>
                    <p className="text-[9px] text-slate-500 uppercase font-bold tracking-widest mt-0.5">Total Anual</p>
                  </div>
                </div>

                {/* Horizontal Scroll of Months */}
                <div className="flex gap-2 overflow-x-auto pb-2 scrollbar-hide snap-x">
                  {months.map((month, idx) => {
                    const val = catData.meses[idx] || 0
                    return (
                      <div key={idx} className="flex-shrink-0 bg-white/[0.03] border border-white/5 rounded-xl p-2.5 min-w-[85px] text-center snap-start">
                        <p className="text-[9px] text-slate-400 font-bold uppercase tracking-widest mb-1">{month.label.split('/')[0]}</p>
                        <p className={`text-xs font-black ${val === 0 ? 'text-slate-600' : val < 0 ? 'text-red-400' : 'text-slate-200'}`}>
                          {val === 0 ? '-' : formatCurrency(val)}
                        </p>
                      </div>
                    )
                  })}
                </div>
              </div>
            )
          })}
        </div>
      </div>
    </div>
  )
}

export default ResumenPage
