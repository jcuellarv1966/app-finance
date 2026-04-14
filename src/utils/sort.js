/**
 * Utilidades de ordenamiento reutilizables
 * Funciones para ordenar transacciones y otros datos
 */

/**
 * Ordena transacciones según el criterio especificado
 * @param {Array} transactions - Lista de transacciones
 * @param {string} sortType - 'newest', 'oldest', 'highest', 'lowest', 'name-asc', 'name-desc'
 * @returns {Array} Transacciones ordenadas (nuevo array)
 */
export const sortTransactions = (transactions, sortType = 'newest') => {
  const sorters = {
    'newest': (a, b) => new Date(b.date) - new Date(a.date),
    'oldest': (a, b) => new Date(a.date) - new Date(b.date),
    'highest': (a, b) => parseFloat(b.amount) - parseFloat(a.amount),
    'lowest': (a, b) => parseFloat(a.amount) - parseFloat(b.amount),
    'name-asc': (a, b) => (a.name || '').localeCompare(b.name || '', 'es'),
    'name-desc': (a, b) => (b.name || '').localeCompare(a.name || '', 'es'),
  }
  
  const sorter = sorters[sortType] || sorters['newest']
  return [...transactions].sort(sorter)
}

/**
 * Ordena categorías alfabéticamente
 * @param {Array} categories - Lista de nombres de categorías
 * @param {string} locale - Locale para ordenamiento (default: 'es')
 * @returns {Array} Categorías ordenadas
 */
export const sortCategories = (categories, locale = 'es') => {
  return [...categories].sort((a, b) => a.localeCompare(b, locale))
}

/**
 * Ordena objetos por una propiedad específica
 * @param {Array} items - Lista de objetos
 * @param {string} property - Nombre de la propiedad
 * @param {string} order - 'asc' o 'desc'
 * @returns {Array} Items ordenados
 */
export const sortByProperty = (items, property, order = 'asc') => {
  return [...items].sort((a, b) => {
    const aVal = a[property]
    const bVal = b[property]
    
    if (typeof aVal === 'string') {
      return order === 'asc' 
        ? aVal.localeCompare(bVal, 'es')
        : bVal.localeCompare(aVal, 'es')
    }
    
    return order === 'asc' ? aVal - bVal : bVal - aVal
  })
}
