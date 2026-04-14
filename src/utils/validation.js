/**
 * Utilidades de validación reutilizables
 * Validación de formularios y datos
 */

/**
 * Valida datos de una transacción
 * @param {Object} data - Datos de la transacción
 * @returns {Object} { isValid: boolean, errors: string[] }
 */
export const validateTransaction = (data) => {
  const errors = []
  
  // Validar nombre
  if (!data.name || !data.name.trim()) {
    errors.push('El nombre es requerido')
  } else if (data.name.length > 100) {
    errors.push('El nombre no puede tener más de 100 caracteres')
  }
  
  // Validar monto
  const amount = parseFloat(data.amount)
  if (isNaN(amount)) {
    errors.push('El monto debe ser un número válido')
  } else if (amount <= 0) {
    errors.push('El monto debe ser mayor a 0')
  } else if (amount > 999999999) {
    errors.push('El monto excede el límite permitido')
  }
  
  // Validar tipo
  if (!data.type || !['income', 'expense'].includes(data.type)) {
    errors.push('El tipo debe ser "income" o "expense"')
  }
  
  // Validar categoría
  if (!data.category || !data.category.trim()) {
    errors.push('La categoría es requerida')
  }
  
  // Validar fecha
  if (!data.date) {
    errors.push('La fecha es requerida')
  } else {
    const dateObj = new Date(data.date + 'T00:00:00')
    if (isNaN(dateObj.getTime())) {
      errors.push('La fecha no es válida')
    }
  }
  
  // Validar frecuencia (opcional)
  if (data.frequency && !['one-time', 'once', 'daily', 'weekly', 'monthly', 'yearly'].includes(data.frequency)) {
    errors.push('La frecuencia no es válida')
  }
  
  return {
    isValid: errors.length === 0,
    errors
  }
}

/**
 * Valida datos de una categoría
 * @param {Object} data - { name, type }
 * @returns {Object} { isValid: boolean, errors: string[] }
 */
export const validateCategory = (data) => {
  const errors = []
  
  if (!data.name || !data.name.trim()) {
    errors.push('El nombre es requerido')
  } else if (data.name.length > 50) {
    errors.push('El nombre no puede tener más de 50 caracteres')
  }
  
  if (!data.type || !['income', 'expense'].includes(data.type)) {
    errors.push('El tipo debe ser "income" o "expense"')
  }
  
  return {
    isValid: errors.length === 0,
    errors
  }
}

/**
 * Valida que no exista duplicados
 * @param {string} name - Nombre a verificar
 * @param {Array} existingNames - Nombres existentes
 * @returns {boolean} True si existe duplicado
 */
export const isDuplicate = (name, existingNames) => {
  const normalizedName = name.trim().toLowerCase()
  return existingNames.some(
    existing => existing.toLowerCase() === normalizedName
  )
}

/**
 * Valida email básico
 * @param {string} email
 * @returns {boolean}
 */
export const isValidEmail = (email) => {
  if (!email) return false
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
  return emailRegex.test(email)
}

/**
 * Valida contraseña (mínimo 6 caracteres)
 * @param {string} password
 * @returns {Object} { isValid: boolean, errors: string[] }
 */
export const validatePassword = (password) => {
  const errors = []
  
  if (!password) {
    errors.push('La contraseña es requerida')
  } else if (password.length < 6) {
    errors.push('La contraseña debe tener al menos 6 caracteres')
  } else if (password.length > 100) {
    errors.push('La contraseña es demasiado larga')
  }
  
  return {
    isValid: errors.length === 0,
    errors
  }
}
