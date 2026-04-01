export const formatCurrency = (val) => {
  return new Intl.NumberFormat('es-PE', {
    style: 'currency',
    currency: 'PEN',
    minimumFractionDigits: 2
  }).format(val)
}

// Parse date string YYYY-MM-DD without timezone issues
export const parseDate = (dateStr) => {
  const [year, month, day] = dateStr.split('-')
  return { year, month, day }
}

const monthNames = {
  '01': 'ene', '02': 'feb', '03': 'mar', '04': 'abr', '05': 'may', '06': 'jun',
  '07': 'jul', '08': 'ago', '09': 'sep', '10': 'oct', '11': 'nov', '12': 'dic'
}

export const formatDateShort = (dateStr) => {
  const { year, month, day } = parseDate(dateStr)
  return `${day}/${month}/${year}`
}

export const formatDateLong = (dateStr) => {
  const { year, month, day } = parseDate(dateStr)
  const monthLong = {
    '01': 'enero', '02': 'febrero', '03': 'marzo', '04': 'abril', '05': 'mayo', '06': 'junio',
    '07': 'julio', '08': 'agosto', '09': 'septiembre', '10': 'octubre', '11': 'noviembre', '12': 'diciembre'
  }
  return `${day} de ${monthLong[month]} de ${year}`
}

export const getDayFromDate = (dateStr) => {
  const { day } = parseDate(dateStr)
  return parseInt(day, 10)
}

// Format date for display in dd/mm/yyyy format
export const formatDateDisplay = (dateStr) => {
  if (!dateStr) return ''
  const { year, month, day } = parseDate(dateStr)
  return `${day}/${month}/${year}`
}
