// Formateo de moneda con soporte para múltiples símbolos
export const formatCurrency = (val, moneda = 'PEN') => {
  const symbols = { PEN: 'S/', USD: '$', EUR: '€' }
  const symbol = symbols[moneda] || 'S/'
  
  return `${symbol} ${new Intl.NumberFormat('es-PE', {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2
  }).format(val || 0)}`
}

// Alias para compatibilidad con código antiguo que espera el formato de Entidades
export const formatCurrencyForEntidad = formatCurrency

// Parsear string de fecha YYYY-MM-DD sin problemas de zona horaria
export const parseDate = (dateStr) => {
  if (!dateStr) return { year: '', month: '', day: '' }
  const [year, month, day] = dateStr.split('-')
  return { year, month, day }
}

const monthNamesShort = {
  '01': 'ene', '02': 'feb', '03': 'mar', '04': 'abr', '05': 'may', '06': 'jun',
  '07': 'jul', '08': 'ago', '09': 'sep', '10': 'oct', '11': 'nov', '12': 'dic'
}

const monthNamesLong = {
  '01': 'enero', '02': 'febrero', '03': 'marzo', '04': 'abril', '05': 'mayo', '06': 'junio',
  '07': 'julio', '08': 'agosto', '09': 'septiembre', '10': 'octubre', '11': 'noviembre', '12': 'diciembre'
}

// Formato corto: 25/12/2026
export const formatDateShort = (dateStr) => {
  if (!dateStr) return '-'
  const { year, month, day } = parseDate(dateStr)
  return `${day}/${month}/${year}`
}

// Formato largo: 25 de diciembre de 2026
export const formatDateLong = (dateStr) => {
  if (!dateStr) return '-'
  const { year, month, day } = parseDate(dateStr)
  return `${day} de ${monthNamesLong[month]} de ${year}`
}

export const getDayFromDate = (dateStr) => {
  const { day } = parseDate(dateStr)
  return parseInt(day, 10) || 0
}

// Formato para visualización en tablas
export const formatDateDisplay = formatDateShort

// Obtener nombre de mes por índice (0-11)
export const getMonthName = (monthIdx, format = 'long') => {
  const monthNum = String(monthIdx + 1).padStart(2, '0')
  return format === 'short' ? monthNamesShort[monthNum] : monthNamesLong[monthNum]
}

/**
 * Obtiene la fecha actual en formato local YYYY-MM-DD
 * @param {Date} date - Objeto Date opcional
 * @returns {string} Fecha formateada
 */
export const getLocalDateString = (date = new Date()) => {
  const year = date.getFullYear()
  const month = String(date.getMonth() + 1).padStart(2, '0')
  const day = String(date.getDate()).padStart(2, '0')
  return `${year}-${month}-${day}`
}
