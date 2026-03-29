export const formatCurrency = (val) => {
  return new Intl.NumberFormat('es-PE', { 
    style: 'currency', 
    currency: 'PEN',
    minimumFractionDigits: 2
  }).format(val)
}

export const formatDateShort = (dateStr) => {
  const d = new Date(dateStr)
  return d.toLocaleDateString('es-PE', { day: '2-digit', month: 'short' })
}

export const formatDateLong = (dateStr) => {
  const d = new Date(dateStr)
  return d.toLocaleDateString('es-PE', { day: '2-digit', month: 'long', year: 'numeric' })
}
