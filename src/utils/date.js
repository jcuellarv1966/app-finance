/**
 * Utilidades de fecha reutilizables
 * Funciones para manipulación y formateo de fechas
 */

/**
 * Obtiene el primer día del mes actual
 * @param {Date} date - Fecha de referencia (default: hoy)
 * @returns {string} YYYY-MM-DD
 */
export const getStartOfMonth = (date = new Date()) => {
  const year = date.getFullYear()
  const month = String(date.getMonth() + 1).padStart(2, '0')
  return `${year}-${month}-01`
}

/**
 * Obtiene el último día del mes actual
 * @param {Date} date - Fecha de referencia (default: hoy)
 * @returns {string} YYYY-MM-DD
 */
export const getEndOfMonth = (date = new Date()) => {
  const year = date.getFullYear()
  const month = date.getMonth()
  const lastDay = new Date(year, month + 1, 0).getDate()
  const monthStr = String(month + 1).padStart(2, '0')
  return `${year}-${monthStr}-${String(lastDay).padStart(2, '0')}`
}

/**
 * Obtiene el primer día del mes de una fecha dada
 * @param {string} dateStr - Fecha en formato YYYY-MM-DD
 * @returns {string} Primer día del mes YYYY-MM-DD
 */
export const getStartOfMonthFromDate = (dateStr) => {
  const date = new Date(dateStr + 'T00:00:00')
  return getStartOfMonth(date)
}

/**
 * Obtiene el último día del mes de una fecha dada
 * @param {string} dateStr - Fecha en formato YYYY-MM-DD
 * @returns {string} Último día del mes YYYY-MM-DD
 */
export const getEndOfMonthFromDate = (dateStr) => {
  const date = new Date(dateStr + 'T00:00:00')
  return getEndOfMonth(date)
}

/**
 * Obtiene fecha local en formato YYYY-MM-DD
 * @param {Date} date - Fecha (default: hoy)
 * @returns {string} YYYY-MM-DD
 */
export const getLocalDateString = (date = new Date()) => {
  const year = date.getFullYear()
  const month = String(date.getMonth() + 1).padStart(2, '0')
  const day = String(date.getDate()).padStart(2, '0')
  return `${year}-${month}-${day}`
}

/**
 * Genera labels de días para un rango de fechas
 * @param {string} startDate - YYYY-MM-DD
 * @param {string} endDate - YYYY-MM-DD
 * @returns {Array<string>} Array de labels 'dd-mm'
 */
export const generateDayLabels = (startDate, endDate) => {
  const startDateObj = new Date(startDate + 'T00:00:00')
  const endDateObj = new Date(endDate + 'T00:00:00')
  const daysInRange = Math.ceil((endDateObj - startDateObj) / (1000 * 60 * 60 * 24)) + 1
  
  return Array.from({ length: daysInRange }, (_, i) => {
    const d = new Date(startDateObj)
    d.setDate(d.getDate() + i)
    return `${String(d.getDate()).padStart(2, '0')}-${String(d.getMonth() + 1).padStart(2, '0')}`
  })
}

/**
 * Encuentra el mes más reciente con transacciones
 * @param {Array} transactions - Lista de transacciones
 * @param {string} type - 'income' o 'expense' (opcional)
 * @returns {Object} { startDate, endDate } del mes más reciente
 */
export const getLatestMonthWithData = (transactions, type = null) => {
  let filtered = transactions
  if (type) {
    filtered = transactions.filter(t => t.type === type)
  }
  
  if (filtered.length === 0) {
    const now = new Date()
    return {
      startDate: getStartOfMonth(now),
      endDate: getEndOfMonth(now)
    }
  }
  
  const latestDate = filtered.reduce((max, t) => t.date > max ? t.date : max, filtered[0].date)
  const latestDateObj = new Date(latestDate + 'T00:00:00')
  
  return {
    startDate: getStartOfMonthFromDate(latestDate),
    endDate: getEndOfMonthFromDate(latestDate)
  }
}

/**
 * Verifica si una fecha es válida
 * @param {string} dateStr - Fecha en formato YYYY-MM-DD
 * @returns {boolean}
 */
export const isValidDate = (dateStr) => {
  if (!dateStr) return false
  const date = new Date(dateStr + 'T00:00:00')
  return date instanceof Date && !isNaN(date)
}

/**
 * Compara dos fechas (ignora timezone)
 * @param {string} date1 - YYYY-MM-DD
 * @param {string} date2 - YYYY-MM-DD
 * @returns {number} -1, 0, o 1
 */
export const compareDates = (date1, date2) => {
  if (date1 === date2) return 0
  return date1 < date2 ? -1 : 1
}
