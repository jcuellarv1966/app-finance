/**
 * Utilidades financieros reutilizables
 * Cálculos de totales, balances y métricas
 */

/**
 * Calcula totales de ingresos, gastos y balance
 * @param {Array} transactions - Lista de transacciones
 * @returns {Object} { income, expense, balance }
 */
export const calculateTotals = (transactions) => {
  const income = transactions
    .filter(t => t.type === 'income')
    .reduce((sum, t) => sum + parseFloat(t.amount), 0)
  
  const expense = transactions
    .filter(t => t.type === 'expense')
    .reduce((sum, t) => sum + parseFloat(t.amount), 0)
  
  return {
    income,
    expense,
    balance: income - expense
  }
}

/**
 * Calcula totales filtrados por tipo y rango de fechas
 * @param {Array} transactions - Lista de transacciones
 * @param {Object} filters - { type, startDate, endDate }
 * @returns {number} Total calculado
 */
export const calculateFilteredTotal = (transactions, filters) => {
  let filtered = transactions
  
  if (filters.type) {
    filtered = filtered.filter(t => t.type === filters.type)
  }
  
  if (filters.startDate) {
    filtered = filtered.filter(t => t.date >= filters.startDate)
  }
  
  if (filters.endDate) {
    filtered = filtered.filter(t => t.date <= filters.endDate)
  }
  
  return filtered.reduce((sum, t) => sum + parseFloat(t.amount), 0)
}

/**
 * Calcula datos diarios para gráficos
 * @param {Array} transactions - Transacciones filtradas
 * @returns {Object} Mapa de datos diarios { 'dd-mm': { income, expense } }
 */
export const calculateDailyData = (transactions) => {
  const dailyData = {}
  
  transactions.forEach(t => {
    const [year, month, day] = t.date.split('-')
    const key = `${day}-${month}`
    
    if (!dailyData[key]) {
      dailyData[key] = { income: 0, expense: 0 }
    }
    
    dailyData[key][t.type] += parseFloat(t.amount)
  })
  
  return dailyData
}

/**
 * Calcula totales por categoría
 * @param {Array} transactions - Transacciones filtradas
 * @param {string} type - 'income' o 'expense'
 * @returns {Object} Mapa de categorías { [category]: total }
 */
export const calculateCategoryData = (transactions, type = 'expense') => {
  const catData = {}
  
  transactions
    .filter(t => t.type === type)
    .forEach(t => {
      catData[t.category] = (catData[t.category] || 0) + parseFloat(t.amount)
    })
  
  return catData
}

/**
 * Calcula proyección anual basada en frecuencia
 * @param {Object} transaction - Transacción con frecuencia
 * @returns {number} Proyección anual
 */
export const calculateAnnualProjection = (transaction) => {
  const amt = transaction.amount
  const frequency = transaction.frequency
  
  switch (frequency) {
    case 'daily': return amt * 365
    case 'weekly': return amt * 52
    case 'monthly': return amt * 12
    case 'yearly': return amt
    default: return 0
  }
}

/**
 * Calcula transacciones recurrentes
 * @param {Array} transactions - Todas las transacciones
 * @returns {Array} Solo transacciones recurrentes
 */
export const getRecurringTransactions = (transactions) => {
  return transactions.filter(t => t.frequency !== 'once' && t.frequency !== 'one-time')
}
