import { useState, useMemo, useEffect } from 'react'
import { supabase } from '../lib/supabaseClient'
import { Plus, Search, Edit3, Trash2, Calendar, TrendingUp, TrendingDown, Wallet, XCircle, CheckCircle2, ChevronDown, ChevronUp, ChevronsUpDown, Download, Filter, ChevronLeft, ChevronRight } from 'lucide-react'

// Helper para obtener fecha actual en formato local
const getLocalDateString = (date = new Date()) => {
  const year = date.getFullYear()
  const month = String(date.getMonth() + 1).padStart(2, '0')
  const day = String(date.getDate()).padStart(2, '0')
  return `${year}-${month}-${day}`
}

// Formatear fecha para visualización
const formatDate = (dateStr) => {
  if (!dateStr) return '-'
  return new Date(dateStr + 'T00:00:00').toLocaleDateString('es-PE', { day: '2-digit', month: '2-digit', year: 'numeric' })
}

// Modal para agregar/editar movimiento bancario
const MovimientoModal = ({ isOpen, onClose, onSubmit, entidades, categoriasGasto, initialData }) => {
  const [formData, setFormData] = useState({
    entidad_id: '',
    fecha: getLocalDateString(),
    concepto: '',
    tipo_transaccion: 'Cargo',
    monto: '',
    saldo_contable: '',
    categoria: ''
  })

  useEffect(() => {
    if (initialData) {
      setFormData(initialData)
    } else {
      setFormData(prev => ({
        ...prev,
        entidad_id: entidades.length > 0 ? entidades[0].id : ''
      }))
    }
  }, [initialData, entidades])

  if (!isOpen) return null

  const handleSubmit = (e) => {
    e.preventDefault()
    onSubmit({
      ...formData,
      monto: parseFloat(formData.monto) || 0,
      saldo_contable: formData.saldo_contable ? parseFloat(formData.saldo_contable) : null
    })
  }

  const handleChange = (e) => {
    const { id, value } = e.target
    setFormData(prev => ({ ...prev, [id]: value }))
  }

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 sm:p-6 bg-black/60 backdrop-blur-sm animate-in fade-in duration-300 overflow-y-auto">
      <div className="glass-card w-full max-w-2xl rounded-2xl sm:rounded-3xl p-4 sm:p-6 my-8 shadow-2xl relative border-white/10">
        <button
          onClick={onClose}
          className="absolute top-3 right-3 sm:top-4 sm:right-4 text-slate-500 hover:text-white transition-colors z-10"
        >
          <XCircle size={20} />
        </button>

        <h2 className="text-lg sm:text-xl font-bold mb-4 sm:mb-6 flex items-center gap-3">
          <CheckCircle2 className="text-accent-primary" size={20} />
          {initialData ? 'Editar Movimiento' : 'Nuevo Movimiento Bancario'}
        </h2>

        <form onSubmit={handleSubmit} className="space-y-4">
          {/* Entidad Financiera */}
          <div className="space-y-1.5">
            <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">Cuenta Bancaria</label>
            <select
              id="entidad_id"
              value={formData.entidad_id}
              onChange={handleChange}
              className="glass-input w-full text-sm"
              required
            >
              <option value="">Seleccionar cuenta...</option>
              {entidades.map(e => (
                <option key={e.id} value={e.id}>
                  {e.entidad} - {e.tipo_cuenta} ({e.numero_cuenta})
                </option>
              ))}
            </select>
          </div>

          {/* Fecha y Tipo de Transacción */}
          <div className="grid grid-cols-2 gap-3 sm:gap-4">
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">Fecha</label>
              <div className="relative flex items-center">
                <input
                  id="fecha"
                  type="date"
                  value={formData.fecha}
                  onChange={handleChange}
                  className="glass-input w-full text-sm pr-8 cursor-pointer"
                  required
                />
                <button
                  type="button"
                  onClick={(e) => {
                    e.preventDefault()
                    const input = e.currentTarget.previousSibling
                    input?.showPicker?.()
                  }}
                  className="absolute right-0 top-1/2 -translate-y-1/2 text-slate-400 hover:text-white transition-colors cursor-pointer p-1"
                >
                  <Calendar size={16} />
                </button>
              </div>
            </div>
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">Tipo de Movimiento</label>
              <select
                id="tipo_transaccion"
                value={formData.tipo_transaccion}
                onChange={handleChange}
                className="glass-input w-full text-sm"
                required
              >
                <option value="Cargo">Cargo (Salida)</option>
                <option value="Abono">Abono (Entrada)</option>
              </select>
            </div>
          </div>

          {/* Concepto */}
          <div className="space-y-1.5">
            <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">Concepto / Descripción</label>
            <input
              id="concepto"
              type="text"
              value={formData.concepto}
              onChange={handleChange}
              className="glass-input w-full text-sm"
              placeholder="Ej. Deposito en Efectivo, Pago de Servicios..."
              required
            />
          </div>

          {/* Monto y Saldo Contable */}
          <div className="grid grid-cols-2 gap-3 sm:gap-4">
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">Monto</label>
              <input
                id="monto"
                type="number"
                step="0.01"
                value={formData.monto}
                onChange={handleChange}
                className="glass-input w-full text-sm"
                placeholder="0.00"
                required
              />
            </div>
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">Categoría de Gasto</label>
              <select
                id="categoria"
                value={formData.categoria}
                onChange={handleChange}
                className="glass-input w-full text-sm"
              >
                <option value="">Seleccionar categoría...</option>
                {categoriasGasto.map(cat => (
                  <option key={`modal-expense-${cat}`} value={cat}>{cat}</option>
                ))}
              </select>
            </div>
          </div>

          {/* Botones */}
          <div className="flex gap-3 pt-2">
            <button
              type="button"
              onClick={onClose}
              className="flex-1 py-2.5 sm:py-3 px-4 rounded-xl border border-white/10 text-slate-400 font-bold hover:bg-white/5 transition-all text-sm"
            >
              Cancelar
            </button>
            <button
              type="submit"
              className="flex-1 py-2.5 sm:py-3 px-4 rounded-xl bg-accent-primary text-white font-bold hover:bg-accent-secondary transition-all shadow-lg shadow-indigo-500/20 text-sm"
            >
              Guardar Movimiento
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

const MovimientosPage = () => {
  const [movimientos, setMovimientos] = useState([])
  const [entidades, setEntidades] = useState([])
  const [categoriasGasto, setCategoriasGasto] = useState([])
  const [loading, setLoading] = useState(true)
  const [search, setSearch] = useState('')
  const [selectedEntidad, setSelectedEntidad] = useState('')
  const [isModalOpen, setIsModalOpen] = useState(false)
  const [editingMovimiento, setEditingMovimiento] = useState(null)

  // Nuevos filtros
  const [fechaDesde, setFechaDesde] = useState('')
  const [fechaHasta, setFechaHasta] = useState('')
  const [selectedCategoria, setSelectedCategoria] = useState('')
  const [selectedTipo, setSelectedTipo] = useState('')
  const [showFilters, setShowFilters] = useState(false)

  // Ordenamiento
  const [sortColumn, setSortColumn] = useState('fecha')
  const [sortDirection, setSortDirection] = useState('desc')

  // Paginación
  const [currentPage, setCurrentPage] = useState(1)
  const itemsPerPage = 20

  // Cargar movimientos, entidades y categorías desde Supabase
  useEffect(() => {
    const loadData = async () => {
      try {
        const { data: { user } } = await supabase.auth.getUser()
        if (!user) {
          setLoading(false)
          return
        }

        // Cargar categorías de gastos desde la tabla categories
        console.log('[Movimientos] Iniciando carga de categorías...')
        const { data: catData, error: catError } = await supabase
          .from('categories')
          .select('name, type, user_id')
          .eq('user_id', user.id)
          .eq('type', 'expense')
          .order('name')

        if (catError) {
          console.error('[Movimientos] ❌ Error cargando categorías:', catError)
        } else {
          // Use Set to ensure unique names even if DB has duplicates
          const cats = catData ? [...new Set(catData.map(c => c.name))] : []
          setCategoriasGasto(cats)
          console.log('[Movimientos] ✅ Categorías de gasto cargadas:', cats.length)
        }

        // Cargar entidades
        const { data: entidadesData, error: entidadesError } = await supabase
          .from('entidades_financieras')
          .select('*')
          .eq('user_id', user.id)
          .order('entidad')

        if (!entidadesError && entidadesData) {
          setEntidades(entidadesData)
          // Auto-seleccionar la primera cuenta bancaria al cargar
          if (entidadesData.length > 0) {
            setSelectedEntidad(entidadesData[0].id)
          }
        }

        // Cargar movimientos
        const { data: movsData, error: movsError } = await supabase
          .from('finance_transactions')
          .select(`
            *,
            entidades_financieras (
              id, entidad, tipo_cuenta, numero_cuenta, tipo_moneda
            )
          `)
          .eq('user_id', user.id)
          .order('fecha', { ascending: false })

        if (movsError) {
          console.error('[Movimientos] Error cargando:', movsError)
        } else {
          setMovimientos(movsData || [])
        }
      } catch (err) {
        console.error('[Movimientos] Error:', err)
      } finally {
        setLoading(false)
      }
    }

    loadData()
  }, [])

  // Categorias únicas de los movimientos bancarios
  const categoriasEnMovimientos = useMemo(() => {
    const cats = new Set()
    movimientos.forEach(m => {
      const cat = m.categoria?.trim()
      if (cat) {
        cats.add(cat)
      }
    })
    const sorted = Array.from(cats).sort((a, b) => a.localeCompare(b, 'es'))
    console.log('[Movimientos] Categorías en movimientos:', sorted.length, sorted)
    return sorted
  }, [movimientos])

  // Filtrar por búsqueda, entidad, fecha, categoría y tipo
  const filtered = useMemo(() => {
    return movimientos.filter(m => {
      const matchSearch = !search ||
        m.concepto?.toLowerCase().includes(search.toLowerCase()) ||
        m.categoria?.toLowerCase().includes(search.toLowerCase())

      const matchEntidad = !selectedEntidad || selectedEntidad === 'todas' || m.entidad_id === selectedEntidad

      // Filtro de categoría - comparación exacta con trim
      const matchCategoria = !selectedCategoria || m.categoria?.trim() === selectedCategoria

      const matchTipo = !selectedTipo || m.tipo_transaccion === selectedTipo

      // Filtros de fecha
      let matchFechaDesde = true
      let matchFechaHasta = true
      if (fechaDesde) {
        matchFechaDesde = m.fecha >= fechaDesde
      }
      if (fechaHasta) {
        matchFechaHasta = m.fecha <= fechaHasta
      }

      const result = matchSearch && matchEntidad && matchCategoria && matchTipo && matchFechaDesde && matchFechaHasta
      return result
    })
  }, [movimientos, search, selectedEntidad, selectedCategoria, selectedTipo, fechaDesde, fechaHasta])

  // Calcular totales y saldos usando fórmulas del Excel BCP_CtaAhorros_MN
  // Fórmula: Saldo_actual = Saldo_anterior + Cargos - Abonos
  const totales = useMemo(() => {
    const cargos = filtered.filter(m => m.tipo_transaccion === 'Cargo').reduce((sum, m) => sum + (m.monto || 0), 0)
    const abonos = filtered.filter(m => m.tipo_transaccion === 'Abono').reduce((sum, m) => sum + (m.monto || 0), 0)
    return { cargos, abonos, neto: abonos - cargos }
  }, [filtered])

  // Calcular saldo acumulado para cada movimiento (igual que Excel)
  const movimientosConSaldo = useMemo(() => {
    // Ordenar por fecha ascendente para cálculo correcto del saldo
    const sorted = [...filtered].sort((a, b) => {
      const dateA = new Date(a.fecha)
      const dateB = new Date(b.fecha)
      return dateA - dateB || a.created_at.localeCompare(b.created_at)
    })

    let lastSaldo = 0
    const movimientosConSaldoCalc = sorted.map((m, index) => {
      const isAbono = m.tipo_transaccion === 'Abono'
      const monto = m.monto || 0

      // Prioridad 1: Usar el saldo contable que viene de la DB (traído de Excel)
      // Prioridad 2: Si no existe (registros nuevos), calcularlo acumulativamente
      let currentSaldo
      if (m.saldo_contable !== null && m.saldo_contable !== undefined) {
        currentSaldo = m.saldo_contable
      } else {
        currentSaldo = lastSaldo + (isAbono ? monto : -monto)
      }

      lastSaldo = currentSaldo
      return {
        ...m,
        saldo_calculado: Math.round(currentSaldo * 100) / 100
      }
    })

    return movimientosConSaldoCalc
  }, [filtered])

  // Ordenamiento
  const sortedAndPaged = useMemo(() => {
    const sorted = [...movimientosConSaldo].sort((a, b) => {
      let valA, valB
      switch (sortColumn) {
        case 'fecha':
          valA = new Date(a.fecha)
          valB = new Date(b.fecha)
          break
        case 'concepto':
          valA = a.concepto?.toLowerCase() || ''
          valB = b.concepto?.toLowerCase() || ''
          break
        case 'monto':
          valA = parseFloat(a.monto) || 0
          valB = parseFloat(b.monto) || 0
          break
        case 'saldo':
          valA = a.saldo_calculado || 0
          valB = b.saldo_calculado || 0
          break
        case 'categoria':
          valA = a.categoria?.toLowerCase() || ''
          valB = b.categoria?.toLowerCase() || ''
          break
        default:
          valA = new Date(a.fecha)
          valB = new Date(b.fecha)
      }

      if (valA < valB) return sortDirection === 'asc' ? -1 : 1
      if (valA > valB) return sortDirection === 'asc' ? 1 : -1
      
      // Tiebreaker para orden cronológico estricto (especialmente para misma fecha)
      const tieA = a.created_at || ''
      const tieB = b.created_at || ''
      return sortDirection === 'asc' ? tieA.localeCompare(tieB) : tieB.localeCompare(tieA)
    })

    // Paginación
    const startIndex = (currentPage - 1) * itemsPerPage
    const endIndex = startIndex + itemsPerPage
    return {
      data: sorted.slice(startIndex, endIndex),
      total: sorted.length,
      totalPages: Math.ceil(sorted.length / itemsPerPage)
    }
  }, [movimientosConSaldo, sortColumn, sortDirection, currentPage])

  // Resetear página al cambiar filtros
  useEffect(() => {
    setCurrentPage(1)
  }, [search, selectedEntidad, selectedCategoria, selectedTipo, fechaDesde, fechaHasta])

  // Debug: Log cuando cambia el filtro de categoría
  useEffect(() => {
    if (selectedCategoria) {
      console.log('[Movimientos] Filtro categoría aplicado:', selectedCategoria)
      console.log('[Movimientos] Movimientos con esta categoría:',
        movimientos.filter(m => m.categoria?.trim() === selectedCategoria).length)
      console.log('[Movimientos] Filtrados:', filtered.length)
    }
  }, [selectedCategoria, movimientos, filtered])

  // Exportar a CSV
  const exportToCSV = () => {
    const headers = ['Fecha', 'Entidad', 'Cuenta', 'Concepto', 'Categoría', 'Tipo', 'Monto', 'Saldo']
    const rows = movimientosConSaldo.map(m => {
      const entidad = m.entidades_financieras
      const esCargo = m.tipo_transaccion === 'Cargo'
      const saldoMostrar = m.saldo_calculado !== undefined ? m.saldo_calculado : m.saldo_contable
      return [
        m.fecha,
        entidad?.entidad || '-',
        entidad?.numero_cuenta || '',
        `"${(m.concepto || '').replace(/"/g, '""')}"`,
        m.categoria || '-',
        esCargo ? 'Cargo' : 'Abono',
        m.monto.toFixed(2),
        saldoMostrar ? saldoMostrar.toFixed(2) : ''
      ]
    })

    const csvContent = [headers.join(','), ...rows.map(r => r.join(','))].join('\n')
    const blob = new Blob(['\ufeff' + csvContent], { type: 'text/csv;charset=utf-8;' })
    const url = URL.createObjectURL(blob)
    const link = document.createElement('a')
    link.href = url
    link.download = `movimientos_bancarios_${new Date().toISOString().split('T')[0]}.csv`
    link.click()
    URL.revokeObjectURL(url)
  }

  // Limpiar filtros
  const clearFilters = () => {
    setSearch('')
    setSelectedEntidad('')
    setSelectedCategoria('')
    setSelectedTipo('')
    setFechaDesde('')
    setFechaHasta('')
    setShowFilters(false)
  }

  // Toggle ordenamiento
  const handleSort = (column) => {
    if (sortColumn === column) {
      setSortDirection(prev => prev === 'asc' ? 'desc' : prev === 'desc' ? null : 'asc')
      if (sortDirection === 'desc') setSortDirection(null)
    } else {
      setSortColumn(column)
      setSortDirection('asc')
    }
  }

  const getSortIcon = (column) => {
    if (sortColumn !== column) return <ChevronsUpDown size={14} className="inline ml-1 opacity-40" />
    if (sortDirection === 'asc') return <ChevronUp size={14} className="inline ml-1" />
    if (sortDirection === 'desc') return <ChevronDown size={14} className="inline ml-1" />
    return <ChevronsUpDown size={14} className="inline ml-1 opacity-40" />
  }

  // Formatear moneda según tipo de moneda de la entidad
  const formatCurrency = (amount, moneda = 'PEN') => {
    const symbols = { PEN: 'S/', USD: '$', EUR: '€' }
    const symbol = symbols[moneda] || 'S/'
    return `${symbol} ${parseFloat(amount || 0).toFixed(2)}`
  }

  // Agregar o actualizar movimiento (con doble asiento contable para Cargos)
  const handleSubmit = async (data) => {
    console.log('[Movimientos] handleSubmit llamado con:', data)

    try {
      const { data: { user } } = await supabase.auth.getUser()
      if (!user) {
        console.error('[Movimientos] No hay usuario autenticado')
        alert('Error: No hay usuario autenticado')
        return
      }

      const movData = {
        user_id: user.id,
        entidad_id: data.entidad_id,
        fecha: data.fecha,
        concepto: data.concepto,
        tipo_transaccion: data.tipo_transaccion,
        monto: parseFloat(data.monto) || 0,
        saldo_contable: data.saldo_contable,
        categoria: data.categoria || ''
      }

      console.log('[Movimientos] Datos a guardar:', movData)

      // Validar campos obligatorios
      if (!movData.entidad_id) {
        alert('Error: Debes seleccionar una cuenta bancaria')
        return
      }
      if (!movData.fecha) {
        alert('Error: La fecha es obligatoria')
        return
      }
      if (!movData.concepto || !movData.concepto.trim()) {
        alert('Error: El concepto es obligatorio')
        return
      }
      if (!movData.monto || movData.monto <= 0) {
        alert('Error: El monto debe ser mayor a 0')
        return
      }
      if (!movData.tipo_transaccion) {
        alert('Error: Debes seleccionar un tipo de transacción')
        return
      }

      let result
      if (editingMovimiento) {
        // ── EDICIÓN: actualizar en finance_transactions ──
        const { data: updated, error } = await supabase
          .from('finance_transactions')
          .update(movData)
          .eq('id', editingMovimiento.id)
          .select(`
            *,
            entidades_financieras (
              id, entidad, tipo_cuenta, numero_cuenta, tipo_moneda
            )
          `)
          .single()

        if (error) {
          console.error('[Movimientos] Error actualizando:', error)
          alert('Error al actualizar: ' + error.message)
          return
        }
        result = updated

        // Borrar asientos contables anteriores vinculados a este movimiento
        const linkNoteOld = `banco:${editingMovimiento.id}`
        const { error: delErr } = await supabase
          .from('transactions')
          .delete()
          .eq('user_id', user.id)
          .eq('notes', linkNoteOld)

        if (delErr) console.warn('[Movimientos] Aviso al borrar asientos anteriores:', delErr.message)
        else console.log('[Movimientos] Asientos anteriores eliminados para movimiento:', editingMovimiento.id)

      } else {
        // ── CREACIÓN: insertar en finance_transactions ──
        const { data: created, error } = await supabase
          .from('finance_transactions')
          .insert([movData])
          .select(`
            *,
            entidades_financieras (
              id, entidad, tipo_cuenta, numero_cuenta, tipo_moneda
            )
          `)
          .single()

        if (error) {
          console.error('[Movimientos] Error creando:', error)
          alert('Error al guardar: ' + error.message)
          return
        }
        result = created
        console.log('[Movimientos] Registro creado exitosamente:', result)
      }

      // ── DOBLE ASIENTO CONTABLE para movimientos de tipo Cargo (gasto) ──
      if (data.tipo_transaccion === 'Cargo') {
        const financeId = result.id
        const linkNote = `banco:${financeId}`
        const monto = parseFloat(data.monto) || 0
        const categoriaGasto = data.categoria || 'Otros'

        // Asiento 1: Gasto real con la categoría seleccionada (monto positivo)
        // Asiento 2: Compensación de retiro bancario (monto negativo) para no duplicar flujo de caja
        const dobleAsiento = [
          {
            user_id: user.id,
            name: data.concepto,
            amount: monto,
            type: 'expense',
            category: categoriaGasto,
            date: data.fecha,
            frequency: 'one-time',
            notes: linkNote
          },
          {
            user_id: user.id,
            name: data.concepto,
            amount: -monto,
            type: 'expense',
            category: 'Retiros Bancarios',
            date: data.fecha,
            frequency: 'one-time',
            notes: linkNote
          }
        ]

        const { error: insertTxErr } = await supabase
          .from('transactions')
          .insert(dobleAsiento)

        if (insertTxErr) {
          console.warn('[Movimientos] ⚠️ Aviso al crear doble asiento en transactions:', insertTxErr.message)
        } else {
          console.log(`[Movimientos] ✅ Doble asiento creado | banco:${financeId} | categoría: ${categoriaGasto} | monto: +${monto} / -${monto}`)
        }
      }

      // Actualizar estado local
      setMovimientos(prev => {
        if (editingMovimiento) {
          return prev.map(m => m.id === editingMovimiento.id ? result : m)
        }
        return [result, ...prev]
      })
      setEditingMovimiento(null)
      setIsModalOpen(false)
    } catch (err) {
      console.error('[Movimientos] Error:', err)
      alert('Error inesperado: ' + err.message)
    }
  }

  // Eliminar movimiento y sus asientos contables vinculados
  const handleDelete = async (id) => {
    if (!confirm('¿Estás seguro de eliminar este movimiento? Se eliminarán también los asientos contables vinculados.')) return

    try {
      const { data: { user } } = await supabase.auth.getUser()
      if (!user) return

      // Primero: borrar asientos contables vinculados en tabla transactions
      const linkNote = `banco:${id}`
      const { error: delTxErr } = await supabase
        .from('transactions')
        .delete()
        .eq('user_id', user.id)
        .eq('notes', linkNote)

      if (delTxErr) {
        console.warn('[Movimientos] Aviso al borrar asientos contables:', delTxErr.message)
      } else {
        console.log('[Movimientos] ✅ Asientos contables eliminados para movimiento:', id)
      }

      // Segundo: borrar el movimiento bancario
      const { error } = await supabase
        .from('finance_transactions')
        .delete()
        .eq('id', id)

      if (error) {
        console.error('[Movimientos] Error eliminando:', error)
        alert('Error al eliminar: ' + error.message)
        return
      }

      setMovimientos(prev => prev.filter(m => m.id !== id))
    } catch (err) {
      console.error('[Movimientos] Error:', err)
      alert('Error inesperado: ' + err.message)
    }
  }

  // Función para cargar categorías de gastos
  const loadCategorias = async () => {
    try {
      const { data: { user } } = await supabase.auth.getUser()
      if (!user) {
        console.warn('[Movimientos] No hay usuario autenticado')
        return
      }

      console.log('[Movimientos] Cargando categorías para user_id:', user.id)

      // Consultar TODAS las categorías del usuario para debug
      const { data: allCats, error: allError } = await supabase
        .from('categories')
        .select('*')
        .eq('user_id', user.id)

      if (allError) {
        console.error('[Movimientos] Error cargando TODAS las categorías:', allError)
      } else {
        console.log('[Movimientos] TODAS las categorías del usuario:', allCats?.length || 0, allCats)
      }

      // Consultar solo las categorías de expense
      console.log('[Movimientos] Query: categories WHERE user_id =', user.id, 'AND type = expense')

      const { data: catData, error: catError } = await supabase
        .from('categories')
        .select('name, type, user_id')
        .eq('user_id', user.id)
        .eq('type', 'expense')
        .order('name')

      if (catError) {
        console.error('[Movimientos] Error cargando categorías de gasto:', catError)
        console.error('[Movimientos] Detalle del error:', JSON.stringify(catError))
      } else {
        const cats = catData ? [...new Set(catData.map(c => c.name))] : []
        setCategoriasGasto(cats)
        console.log('[Movimientos] ✅ Categorías de gasto cargadas correctamente:', cats.length)

        if (cats.length === 0) {
          console.warn('[Movimientos] ⚠️ No se encontraron categorías de gasto. Verifica que existan registros en la tabla categories con type=expense para este usuario.')
        }
      }
    } catch (err) {
      console.error('[Movimientos] Error inesperado cargando categorías:', err)
    }
  }

  // Abrir modal para nuevo movimiento
  const handleAdd = async () => {
    setEditingMovimiento(null)
    // Si no hay categorías cargadas, intentar cargarlas
    if (categoriasGasto.length === 0) {
      await loadCategorias()
    }
    setIsModalOpen(true)
  }

  // Editar movimiento
  const handleEdit = async (movimiento) => {
    setEditingMovimiento(movimiento)
    // Si no hay categorías cargadas, intentar cargarlas
    if (categoriasGasto.length === 0) {
      await loadCategorias()
    }
    setIsModalOpen(true)
  }

  if (loading) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="w-16 h-16 border-4 border-accent-primary border-t-transparent rounded-full animate-spin"></div>
      </div>
    )
  }

  return (
    <div className="space-y-6 lg:space-y-8 animate-in fade-in duration-500">
      {/* Header */}
      <header className="flex flex-col gap-4">
        <div>
          <h2 className="text-2xl lg:text-3xl font-bold flex items-center gap-3">
            <Calendar className="text-accent-primary" size={28} />
            Movimientos Bancarios
          </h2>
          <p className="text-slate-400 mt-1 text-sm lg:text-base">Registro detallado de movimientos por cuenta bancaria</p>
        </div>
        <div className="flex flex-col md:flex-row md:items-center gap-3">
          <div className="relative flex-1">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-500" size={18} />
            <input
              type="text"
              placeholder="Buscar por concepto o categoría..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="glass-input w-full pl-10 text-sm"
            />
          </div>
          <select
            value={selectedEntidad}
            onChange={(e) => setSelectedEntidad(e.target.value)}
            className="glass-input w-full md:w-56 text-sm"
          >
            <option value="todas">Todas las cuentas</option>
            {entidades.map(e => (
              <option key={e.id} value={e.id}>
                {e.entidad} - {e.numero_cuenta}
              </option>
            ))}
          </select>
          <button
            onClick={() => setShowFilters(!showFilters)}
            className={`w-full md:w-auto flex items-center justify-center gap-2 px-4 py-3 rounded-xl text-sm font-bold transition-all border ${showFilters ? 'bg-accent-primary/20 border-accent-primary text-accent-primary' : 'bg-white/5 border-white/10 text-slate-400 hover:bg-white/10'}`}
          >
            <Filter size={18} />
            Filtros
          </button>
          <button
            onClick={exportToCSV}
            className="w-full md:w-auto flex items-center justify-center gap-2 bg-emerald-600/20 hover:bg-emerald-600/30 border border-emerald-500/30 px-4 py-3 rounded-xl text-sm font-bold text-emerald-400 transition-all"
          >
            <Download size={18} />
            Exportar
          </button>
          <button
            onClick={handleAdd}
            className="w-full md:w-auto flex items-center justify-center gap-2 bg-accent-primary hover:bg-accent-secondary px-4 py-3 rounded-xl text-sm font-bold transition-all shadow-lg shadow-indigo-500/20 active:scale-95 whitespace-nowrap"
          >
            <Plus size={18} />
            Nuevo
          </button>
        </div>

        {/* Filtros avanzados */}
        {showFilters && (
          <div className="glass-card rounded-xl p-4 border border-white/10 space-y-4 animate-in fade-in slide-in-from-top-2 duration-300">
            <div className="flex items-center justify-between">
              <h3 className="text-sm font-bold text-white flex items-center gap-2">
                <Filter size={16} className="text-accent-primary" />
                Filtros Avanzados
              </h3>
              <button
                onClick={clearFilters}
                className="text-xs text-slate-400 hover:text-white transition-colors"
              >
                Limpiar todos
              </button>
            </div>
            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3">
              {/* Fecha Desde */}
              <div className="space-y-1.5">
                <label className="text-[10px] font-semibold text-slate-500 uppercase">Fecha Desde</label>
                <div className="relative flex items-center">
                  <input
                    type="date"
                    value={fechaDesde}
                    onChange={(e) => setFechaDesde(e.target.value)}
                    className="glass-input w-full text-sm pr-8 cursor-pointer"
                  />
                  <button
                    type="button"
                    onClick={(e) => {
                      const input = e.currentTarget.parentElement?.querySelector('input')
                      input?.showPicker?.()
                    }}
                    className="absolute right-1 top-1/2 -translate-y-1/2 text-slate-400 hover:text-accent-primary transition-colors cursor-pointer p-1"
                  >
                    <Calendar size={14} />
                  </button>
                </div>
              </div>
              {/* Fecha Hasta */}
              <div className="space-y-1.5">
                <label className="text-[10px] font-semibold text-slate-500 uppercase">Fecha Hasta</label>
                <div className="relative flex items-center">
                  <input
                    type="date"
                    value={fechaHasta}
                    onChange={(e) => setFechaHasta(e.target.value)}
                    className="glass-input w-full text-sm pr-8 cursor-pointer"
                  />
                  <button
                    type="button"
                    onClick={(e) => {
                      const input = e.currentTarget.parentElement?.querySelector('input')
                      input?.showPicker?.()
                    }}
                    className="absolute right-1 top-1/2 -translate-y-1/2 text-slate-400 hover:text-accent-primary transition-colors cursor-pointer p-1"
                  >
                    <Calendar size={14} />
                  </button>
                </div>
              </div>
              {/* Categoría */}
              <div className="space-y-1.5">
                <label className="text-[10px] font-semibold text-slate-500 uppercase">Categoría</label>
                <select
                  value={selectedCategoria}
                  onChange={(e) => setSelectedCategoria(e.target.value)}
                  className="glass-input w-full text-sm"
                >
                  <option value="">Todas</option>
                  {categoriasEnMovimientos.map(cat => (
                    <option key={`filter-mov-${cat}`} value={cat}>{cat}</option>
                  ))}
                </select>
              </div>
              {/* Tipo */}
              <div className="space-y-1.5">
                <label className="text-[10px] font-semibold text-slate-500 uppercase">Tipo</label>
                <select
                  value={selectedTipo}
                  onChange={(e) => setSelectedTipo(e.target.value)}
                  className="glass-input w-full text-sm"
                >
                  <option value="">Todos</option>
                  <option value="Cargo">Cargo (Salida)</option>
                  <option value="Abono">Abono (Entrada)</option>
                </select>
              </div>
              {/* Contador de resultados */}
              <div className="flex items-end">
                <div className="w-full bg-white/5 border border-white/10 rounded-xl px-3 py-2 text-xs text-slate-400">
                  <span className="font-bold text-white">{filtered.length}</span> resultados
                </div>
              </div>
            </div>
          </div>
        )}
      </header>

      {/* Summary Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-3 gap-4 lg:gap-6">
        <div className="glass-card p-4 lg:p-6 rounded-2xl lg:rounded-3xl border-l-4 border-l-red-500">
          <span className="text-slate-500 text-[10px] lg:text-xs font-bold uppercase tracking-wider">Total Cargos (Salidas)</span>
          <div className="text-xl lg:text-2xl font-bold mt-1 lg:mt-2 text-red-400">
            {formatCurrency(totales.cargos)}
          </div>
        </div>
        <div className="glass-card p-4 lg:p-6 rounded-2xl lg:rounded-3xl border-l-4 border-l-emerald-500">
          <span className="text-slate-500 text-[10px] lg:text-xs font-bold uppercase tracking-wider">Total Abonos (Entradas)</span>
          <div className="text-xl lg:text-2xl font-bold mt-1 lg:mt-2 text-emerald-400">
            {formatCurrency(totales.abonos)}
          </div>
        </div>
        <div className={`glass-card p-4 lg:p-6 rounded-2xl lg:rounded-3xl border-l-4 ${totales.neto >= 0 ? 'border-l-accent-primary' : 'border-l-red-500'}`}>
          <span className="text-slate-500 text-[10px] lg:text-xs font-bold uppercase tracking-wider">Neto</span>
          <div className={`text-xl lg:text-2xl font-bold mt-1 lg:mt-2 ${totales.neto >= 0 ? 'text-accent-primary' : 'text-red-400'}`}>
            {formatCurrency(totales.neto)}
          </div>
        </div>
      </div>

      {/* Table Section */}
      <div className="glass-card rounded-2xl lg:rounded-3xl p-4 lg:p-8 space-y-4 lg:space-y-6">
        {/* Desktop Table */}
        <div className="hidden md:block overflow-x-auto">
          <table className="w-full text-left">
            <thead>
              <tr className="border-b border-white/5 text-slate-500 text-[10px] font-bold uppercase tracking-wider">
                <th
                  className="pl-2 pr-1 py-3 whitespace-nowrap cursor-pointer hover:text-white transition-colors select-none"
                  onClick={() => handleSort('fecha')}
                >
                  Fecha {getSortIcon('fecha')}
                </th>
                <th className="px-2 py-3">Entidad</th>
                <th
                  className="px-2 py-3 cursor-pointer hover:text-white transition-colors select-none"
                  onClick={() => handleSort('concepto')}
                >
                  Concepto {getSortIcon('concepto')}
                </th>
                <th
                  className="px-2 py-3 whitespace-nowrap cursor-pointer hover:text-white transition-colors select-none"
                  onClick={() => handleSort('categoria')}
                >
                  Categoría {getSortIcon('categoria')}
                </th>
                <th className="px-2 py-3 text-center whitespace-nowrap">Tipo</th>
                <th
                  className="pr-1 pl-2 py-3 text-right whitespace-nowrap cursor-pointer hover:text-white transition-colors select-none"
                  onClick={() => handleSort('monto')}
                >
                  Monto {getSortIcon('monto')}
                </th>
                <th
                  className="px-2 py-3 text-right whitespace-nowrap cursor-pointer hover:text-white transition-colors select-none"
                  onClick={() => handleSort('saldo')}
                >
                  Saldo {getSortIcon('saldo')}
                </th>
                <th className="pl-1 pr-2 py-3 text-right whitespace-nowrap">Acciones</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/5">
              {sortedAndPaged.data.map(m => {
                const esCargo = m.tipo_transaccion === 'Cargo'
                const entidad = m.entidades_financieras
                const saldoMostrar = m.saldo_calculado !== undefined ? m.saldo_calculado : m.saldo_contable
                return (
                  <tr key={m.id} className="group hover:bg-white/[0.02] transition-colors">
                    <td className="pl-2 pr-1 py-3 text-xs text-slate-400 whitespace-nowrap">
                      {formatDate(m.fecha)}
                    </td>
                    <td className="px-2 py-3 whitespace-nowrap">
                      <div className="text-xs">
                        <p className="font-semibold text-slate-200">{entidad?.entidad || '-'}</p>
                        <p className="text-slate-500 text-[10px] font-mono">{entidad?.numero_cuenta || ''}</p>
                      </div>
                    </td>
                    <td className="px-2 py-3 text-xs text-slate-200 max-w-xs truncate">{m.concepto}</td>
                    <td className="px-2 py-3 whitespace-nowrap">
                      {m.categoria ? (
                        <span className="bg-accent-primary/10 text-accent-primary border border-accent-primary/20 px-2 py-1 rounded-full text-[10px] font-bold whitespace-nowrap">
                          {m.categoria}
                        </span>
                      ) : '-'}
                    </td>
                    <td className="px-2 py-3 text-center whitespace-nowrap">
                      {esCargo ? (
                        <span className="inline-flex items-center gap-1 bg-red-500/10 text-red-400 px-2 py-1 rounded-full text-[10px] font-bold">
                          <TrendingDown size={12} /> Cargo
                        </span>
                      ) : (
                        <span className="inline-flex items-center gap-1 bg-emerald-500/10 text-emerald-400 px-2 py-1 rounded-full text-[10px] font-bold">
                          <TrendingUp size={12} /> Abono
                        </span>
                      )}
                    </td>
                    <td className={`pr-1 pl-2 py-3 text-right font-bold text-sm whitespace-nowrap ${esCargo ? 'text-red-400' : 'text-emerald-400'}`}>
                      {formatCurrency(m.monto, entidad?.tipo_moneda)}
                    </td>
                    <td className="px-2 py-3 text-right text-xs text-slate-400 font-mono whitespace-nowrap">
                      {saldoMostrar !== undefined && saldoMostrar !== null ? formatCurrency(saldoMostrar, entidad?.tipo_moneda) : '-'}
                    </td>
                    <td className="pl-1 pr-2 py-3 text-right whitespace-nowrap">
                      <div className="flex justify-end gap-2 transition-opacity">
                        <button
                          onClick={() => handleEdit(m)}
                          className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all"
                        >
                          <Edit3 size={16} />
                        </button>
                        <button
                          onClick={() => handleDelete(m.id)}
                          className="p-2 bg-red-500/10 hover:bg-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all"
                        >
                          <Trash2 size={16} />
                        </button>
                      </div>
                    </td>
                  </tr>
                )
              })}
            </tbody>
          </table>

          {/* Paginación Desktop */}
          {sortedAndPaged.totalPages > 1 && (
            <div className="flex items-center justify-between px-2 py-4 border-t border-white/5">
              <p className="text-xs text-slate-500">
                Mostrando {((currentPage - 1) * itemsPerPage) + 1}-{Math.min(currentPage * itemsPerPage, sortedAndPaged.total)} de {sortedAndPaged.total}
              </p>
              <div className="flex items-center gap-2">
                <button
                  onClick={() => setCurrentPage(p => Math.max(1, p - 1))}
                  disabled={currentPage === 1}
                  className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all disabled:opacity-30 disabled:cursor-not-allowed"
                >
                  <ChevronLeft size={16} />
                </button>
                <span className="text-xs text-slate-400 px-3 py-1">
                  Página {currentPage} de {sortedAndPaged.totalPages}
                </span>
                <button
                  onClick={() => setCurrentPage(p => Math.min(sortedAndPaged.totalPages, p + 1))}
                  disabled={currentPage === sortedAndPaged.totalPages}
                  className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all disabled:opacity-30 disabled:cursor-not-allowed"
                >
                  <ChevronRight size={16} />
                </button>
              </div>
            </div>
          )}
        </div>

        {/* Mobile Cards */}
        <div className="md:hidden space-y-3">
          {sortedAndPaged.data.map(m => {
            const esCargo = m.tipo_transaccion === 'Cargo'
            const entidad = m.entidades_financieras
            const saldoMostrar = m.saldo_calculado !== undefined ? m.saldo_calculado : m.saldo_contable
            return (
              <div key={m.id} className="bg-white/5 border border-white/10 rounded-xl p-4 space-y-3">
                <div className="flex justify-between items-start">
                  <div>
                    <p className="font-semibold text-white text-sm">{m.concepto}</p>
                    <p className="text-xs text-slate-400 mt-1">{formatDate(m.fecha)}</p>
                  </div>
                  <div className={`text-right font-bold text-sm ${esCargo ? 'text-red-400' : 'text-emerald-400'}`}>
                    {esCargo ? '- ' : '+ '}{formatCurrency(m.monto, entidad?.tipo_moneda)}
                  </div>
                </div>

                <div className="text-xs text-slate-400 space-y-1">
                  <p className="flex items-center gap-1">
                    <Wallet size={12} /> {entidad?.entidad} - {entidad?.numero_cuenta}
                  </p>
                  {m.categoria && <p>Categoría: {m.categoria}</p>}
                  {saldoMostrar !== undefined && saldoMostrar !== null && <p>Saldo: {formatCurrency(saldoMostrar, entidad?.tipo_moneda)}</p>}
                </div>

                <div className="flex justify-end gap-2">
                  <button
                    onClick={() => handleEdit(m)}
                    className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all"
                  >
                    <Edit3 size={14} />
                  </button>
                  <button
                    onClick={() => handleDelete(m.id)}
                    className="p-2 bg-red-500/10 hover:bg-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all"
                  >
                    <Trash2 size={14} />
                  </button>
                </div>
              </div>
            )
          })}

          {/* Paginación Mobile */}
          {sortedAndPaged.totalPages > 1 && (
            <div className="flex items-center justify-center gap-3 pt-4">
              <button
                onClick={() => setCurrentPage(p => Math.max(1, p - 1))}
                disabled={currentPage === 1}
                className="px-4 py-2 bg-white/5 hover:bg-white/10 rounded-xl text-slate-400 hover:text-white transition-all disabled:opacity-30 disabled:cursor-not-allowed text-xs font-bold"
              >
                ← Anterior
              </button>
              <span className="text-xs text-slate-500">
                {currentPage}/{sortedAndPaged.totalPages}
              </span>
              <button
                onClick={() => setCurrentPage(p => Math.min(sortedAndPaged.totalPages, p + 1))}
                disabled={currentPage === sortedAndPaged.totalPages}
                className="px-4 py-2 bg-white/5 hover:bg-white/10 rounded-xl text-slate-400 hover:text-white transition-all disabled:opacity-30 disabled:cursor-not-allowed text-xs font-bold"
              >
                Siguiente →
              </button>
            </div>
          )}
        </div>

        {sortedAndPaged.total === 0 && (
          <div className="py-20 text-center text-slate-500">
            {search || (selectedEntidad && selectedEntidad !== 'todas')
              ? 'No se encontraron movimientos para esta cuenta o filtro.'
              : 'No hay movimientos registrados aún. Agrega tu primer movimiento bancario.'}
          </div>
        )}
      </div>

      {/* Modal */}
      <MovimientoModal
        isOpen={isModalOpen}
        onClose={() => setIsModalOpen(false)}
        onSubmit={handleSubmit}
        entidades={entidades}
        categoriasGasto={categoriasGasto}
        initialData={editingMovimiento}
      />
    </div>
  )
}

export default MovimientosPage
