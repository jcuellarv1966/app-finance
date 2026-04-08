import { useState, useMemo } from 'react'

const ResumenPage = ({ transactions, categories }) => {
  const [selectedYear, setSelectedYear] = useState(() => {
    if (!transactions || transactions.length === 0) return new Date().getFullYear()
    const years = transactions
      .filter(t => t.type === 'expense')
      .map(t => new Date(t.date).getFullYear())
    return Math.max(...years, new Date().getFullYear())
  })

  console.log('[ResumenPage] === RENDER ===')
  console.log('[ResumenPage] Selected year:', selectedYear)
  console.log('[ResumenPage] Categories prop:', categories)

  // Get ALL expense categories from categories prop
  const expenseCategories = useMemo(() => {
    const cats = categories?.expense || []
    console.log('[ResumenPage] Expense categories:', cats)
    return cats
  }, [categories])

  // Generate months that have transactions for selected year
  const months = useMemo(() => {
    if (!transactions || !selectedYear) return []

    const monthsWithData = new Set()
    transactions
      .filter(t => {
        const tYear = new Date(t.date).getFullYear()
        return t.type === 'expense' && tYear === selectedYear
      })
      .forEach(t => {
        const tDate = new Date(t.date)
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

    console.log('[ResumenPage] Months with data:', result)
    return result
  }, [transactions, selectedYear])

  // Calculate monthly totals PER CATEGORY
  const categoryData = useMemo(() => {
    console.log('[ResumenPage] Calculating category data...')
    console.log('[ResumenPage] Expense categories to process:', expenseCategories.length)

    if (!expenseCategories.length || !months.length) {
      console.log('[ResumenPage] No categories or months')
      return {}
    }

    const data = {}

    // Initialize ALL categories from categories table
    expenseCategories.forEach(cat => {
      data[cat] = {
        concepto: cat,
        meses: months.map(() => 0),
        acumulado: 0
      }
    })

    // Initialize TOTAL row
    data['TOTAL'] = {
      concepto: 'TOTAL',
      meses: months.map(() => 0),
      acumulado: 0
    }

    let processedCount = 0
    let totalAmount = 0

    // Process each expense transaction INCLUDING negatives
    transactions.forEach(t => {
      if (t.type !== 'expense') return

      const amount = parseFloat(t.amount) || 0
      // Skip ONLY zero amounts, allow negatives
      if (amount === 0 || isNaN(amount)) return

      const tDate = new Date(t.date)
      const tYear = tDate.getFullYear()
      const tMonth = tDate.getMonth()

      // Only transactions for selected year
      if (tYear !== selectedYear) return

      // Find month index
      const monthIndex = months.findIndex(m => m.month === tMonth)
      if (monthIndex === -1) return

      // Get the category (must match exactly with categories.expense)
      const category = t.category?.trim()

      if (category && data[category]) {
        // Add to THIS category (including negative amounts)
        data[category].meses[monthIndex] += amount
        data[category].acumulado += amount

        // Add to TOTAL
        data['TOTAL'].meses[monthIndex] += amount
        data['TOTAL'].acumulado += amount

        processedCount++
        totalAmount += amount
      } else if (category) {
        // Auto-create missing category dynamically
        console.warn('[ResumenPage] Auto-creating missing expense category:', category)
        data[category] = {
          concepto: category,
          meses: months.map(() => 0),
          acumulado: 0
        }
        // Add the transaction to the newly created category
        data[category].meses[monthIndex] += amount
        data[category].acumulado += amount
        data['TOTAL'].meses[monthIndex] += amount
        data['TOTAL'].acumulado += amount
        processedCount++
        totalAmount += amount
      }
    })

    console.log('[ResumenPage] Processed:', processedCount, 'transactions')
    console.log('[ResumenPage] Total amount:', totalAmount)
    console.log('[ResumenPage] Data keys:', Object.keys(data))

    return data
  }, [transactions, expenseCategories, months, selectedYear])

  // Calculate year totals for summary cards
  const yearTotals = useMemo(() => {
    if (!transactions) return {}

    const totals = {}
    transactions.forEach(t => {
      if (t.type !== 'expense') return
      const amount = parseFloat(t.amount) || 0
      const tYear = new Date(t.date).getFullYear()
      if (!totals[tYear]) totals[tYear] = 0
      totals[tYear] += amount
    })

    return totals
  }, [transactions])

  // Get available years
  const availableYears = useMemo(() => {
    if (!transactions) return []
    const years = new Set()
    transactions.forEach(t => {
      years.add(new Date(t.date).getFullYear())
    })
    return Array.from(years).sort((a, b) => b - a)
  }, [transactions])

  // Format currency
  const formatCurrency = (amount) => {
    if (amount === 0 || amount === null || amount === undefined || isNaN(amount)) return '-'
    return new Intl.NumberFormat('es-PE', {
      style: 'currency',
      currency: 'PEN',
      minimumFractionDigits: 2
    }).format(amount)
  }

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col md:flex-row md:items-center justify-between gap-4">
        <div>
          <h1 className="text-3xl font-bold tracking-tight text-white">Resumen</h1>
          <p className="text-slate-400 mt-1">
            Totales mensuales por categoría de gastos
          </p>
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
            className={`glass-card rounded-2xl p-6 border border-white/10 ${year === selectedYear ? 'bg-white/10' : ''
              }`}
          >
            <p className="text-xs text-slate-400 font-semibold uppercase tracking-wider">
              {year}
            </p>
            <p className={`text-2xl font-bold mt-1 ${year === selectedYear ? 'text-emerald-400' : 'text-slate-400'
              }`}>
              {formatCurrency(yearTotals[year] || 0)}
            </p>
          </div>
        ))}
      </div>

      {/* Data Table */}
      <div className="glass-card rounded-2xl border border-white/10 overflow-hidden">
        <div className="p-6 border-b border-white/10">
          <h2 className="text-lg font-bold text-white">
            Resumen {selectedYear}
          </h2>
          <p className="text-xs text-slate-400 mt-1">
            {expenseCategories.length} categorías | {months.length} meses con datos
          </p>
        </div>

        <div className="overflow-x-auto">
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
                <th className="px-4 py-3 text-right text-xs font-semibold text-emerald-400 uppercase tracking-wider min-w-[150px] whitespace-nowrap bg-white/5">
                  Total {selectedYear}
                </th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/5">
              {expenseCategories.map((category) => {
                const catData = categoryData[category]
                if (!catData) return null

                return (
                  <tr
                    key={category}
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
                      <span className={`text-sm font-semibold ${catData.acumulado < 0 ? 'text-red-400' : 'text-emerald-400'
                        }`}>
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
                  <span className={`text-sm ${(categoryData['TOTAL']?.acumulado || 0) < 0 ? 'text-red-400' : 'text-emerald-400'
                    }`}>
                    {(categoryData['TOTAL']?.acumulado || 0) === 0 ? '-' : formatCurrency(categoryData['TOTAL']?.acumulado || 0)}
                  </span>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  )
}

export default ResumenPage
