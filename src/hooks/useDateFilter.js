import { useState, useEffect } from 'react'
import { getLatestMonthWithData } from '../utils/date'

/**
 * Hook personalizado para gestionar filtros de fecha
 * Persiste automáticamente en localStorage
 * 
 * @param {string} type - Tipo de filtro ('income', 'expense', 'dashboard', etc.)
 * @param {Array} transactions - Lista de transacciones para auto-configurar
 * @param {string} filterType - Tipo de transacción para filtrar ('income', 'expense', o null para todas)
 * @returns {Object} { startDate, setStartDate, endDate, setEndDate, clearFilters }
 */
export const useDateFilter = (type, transactions = [], filterType = null) => {
  const START_KEY = `${type}_header_start_date`
  const END_KEY = `${type}_header_end_date`

  // Inicializar desde localStorage
  const [startDate, setStartDate] = useState(() => {
    const saved = localStorage.getItem(START_KEY)
    return saved || null
  })
  
  const [endDate, setEndDate] = useState(() => {
    const saved = localStorage.getItem(END_KEY)
    return saved || null
  })

  // Auto-configurar al último mes con datos (solo si no hay filtros guardados)
  useEffect(() => {
    const hasNoFilters = !startDate || !endDate
    
    if (transactions.length > 0 && hasNoFilters) {
      const { startDate: autoStart, endDate: autoEnd } = getLatestMonthWithData(transactions, filterType)
      setStartDate(autoStart)
      setEndDate(autoEnd)
    }
  }, [transactions, filterType])

  // Persistir startDate en localStorage
  useEffect(() => {
    if (startDate !== null) {
      localStorage.setItem(START_KEY, startDate)
    }
  }, [startDate])

  // Persistir endDate en localStorage
  useEffect(() => {
    if (endDate !== null) {
      localStorage.setItem(END_KEY, endDate)
    }
  }, [endDate])

  // Limpiar filtros
  const clearFilters = () => {
    setStartDate(null)
    setEndDate(null)
    localStorage.removeItem(START_KEY)
    localStorage.removeItem(END_KEY)
  }

  return {
    startDate,
    setStartDate,
    endDate,
    setEndDate,
    clearFilters
  }
}
