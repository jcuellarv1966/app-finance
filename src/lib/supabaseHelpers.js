import { supabase } from './supabaseClient'

/**
 * Obtiene todas las transacciones de un usuario
 */
export async function getTransactions(userId) {
  const { data, error } = await supabase
    .from('transactions')
    .select('*')
    .eq('user_id', userId)
    .order('date', { ascending: false })

  if (error) throw error
  return data
}

/**
 * Obtiene transacciones filtradas por tipo y fecha
 */
export async function getTransactionsByType(userId, type, startDate, endDate) {
  let query = supabase
    .from('transactions')
    .select('*')
    .eq('user_id', userId)
    .eq('type', type)

  if (startDate && endDate) {
    query = query.gte('date', startDate).lte('date', endDate)
  }

  const { data, error } = await query.order('date', { ascending: false })

  if (error) throw error
  return data
}

/**
 * Crea una nueva transacción
 */
export async function createTransaction(transaction) {
  const { data, error } = await supabase
    .from('transactions')
    .insert([transaction])
    .select()
    .single()

  if (error) throw error
  return data
}

/**
 * Actualiza una transacción existente
 */
export async function updateTransaction(id, transaction) {
  const { data, error } = await supabase
    .from('transactions')
    .update(transaction)
    .eq('id', id)
    .select()
    .single()

  if (error) throw error
  return data
}

/**
 * Elimina una transacción
 */
export async function deleteTransaction(id) {
  const { error } = await supabase
    .from('transactions')
    .delete()
    .eq('id', id)

  if (error) throw error
  return true
}

/**
 * Obtiene todas las categorías de un usuario
 */
export async function getCategories(userId) {
  const { data, error } = await supabase
    .from('categories')
    .select('*')
    .eq('user_id', userId)
    .order('type')
    .thenOrder('name')

  if (error) throw error
  return data
}

/**
 * Crea una nueva categoría
 */
export async function createCategory(category) {
  const { data, error } = await supabase
    .from('categories')
    .insert([category])
    .select()
    .single()

  if (error) throw error
  return data
}

/**
 * Elimina una categoría
 */
export async function deleteCategory(id) {
  const { error } = await supabase
    .from('categories')
    .delete()
    .eq('id', id)

  if (error) throw error
  return true
}

/**
 * Obtiene el perfil de un usuario
 */
export async function getUserProfile(userId) {
  const { data, error } = await supabase
    .from('profiles')
    .select('*')
    .eq('id', userId)
    .single()

  if (error) throw error
  return data
}

/**
 * Actualiza el perfil de un usuario
 */
export async function updateUserProfile(userId, profile) {
  const { data, error } = await supabase
    .from('profiles')
    .update(profile)
    .eq('id', userId)
    .select()
    .single()

  if (error) throw error
  return data
}

/**
 * Obtiene resumen financiero del mes
 */
export async function getMonthlySummary(userId, month, year) {
  const startDate = `${year}-${String(month + 1).padStart(2, '0')}-01`
  const endDate = `${year}-${String(month + 1).padStart(2, '0')}-31`

  const { data: transactions, error } = await supabase
    .from('transactions')
    .select('amount, type')
    .eq('user_id', userId)
    .gte('date', startDate)
    .lte('date', endDate)

  if (error) throw error

  const income = transactions
    .filter(t => t.type === 'income')
    .reduce((sum, t) => sum + parseFloat(t.amount), 0)

  const expenses = transactions
    .filter(t => t.type === 'expense')
    .reduce((sum, t) => sum + parseFloat(t.amount), 0)

  return {
    income,
    expenses,
    balance: income - expenses
  }
}
