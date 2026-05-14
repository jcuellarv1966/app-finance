import { useState, useMemo, useEffect } from 'react'
import { supabase } from '../lib/supabaseClient'
import { Plus, Search, Edit3, Trash2, Calendar, TrendingUp, TrendingDown, Wallet, XCircle, CheckCircle2, ChevronDown, ChevronUp, ChevronsUpDown, Download, Filter, ChevronLeft, ChevronRight, ChevronsLeft, ChevronsRight } from 'lucide-react'

import { formatCurrency, formatDateShort } from '../utils/format'

// Modal para agregar/editar movimiento bancario
const MovimientoModal = ({ isOpen, onClose, onSubmit, entidades, categoriasGasto, initialData }) => {
  const [formData, setFormData] = useState({
    entidad_id: '',
    fecha: new Date().toISOString().split('T')[0],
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

export default function MovimientosPage({ user, categories = [] }) {
  const [entidades, setEntidades] = useState([])
  const [selectedEntidad, setSelectedEntidad] = useState(null)
  const [movimientos, setMovimientos] = useState([])
  const categorias = Array.isArray(categories) ? categories : (categories?.expense || [])
  const [loading, setLoading] = useState(true)
  const [search, setSearch] = useState('')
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
    const controller = new AbortController()

    const loadData = async () => {
      if (!user) {
        setLoading(false)
        return
      }

      setLoading(true)

      try {
        console.log('[Movimientos] 🏃 Iniciando carga para usuario:', user.id)
        
        // Cargar entidades
        const { data: entidadesData, error: entidadesError } = await supabase
          .from('entidades_financieras')
          .select('*')
          .eq('user_id', user.id)
          .order('entidad')
          .abortSignal(controller.signal)

        if (!entidadesError && entidadesData) {
          setEntidades(entidadesData)
          // Auto-seleccionar la primera cuenta bancaria si no hay selección
          if (entidadesData.length > 0 && !selectedEntidad) {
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
          .abortSignal(controller.signal)

        if (movsError) {
          if (movsError.message !== 'Fetch is aborted') {
            console.error('[Movimientos] Error cargando:', movsError)
          }
        } else {
          setMovimientos(movsData || [])
        }
      } catch (err) {
        if (err.name !== 'AbortError') {
          console.error('[Movimientos] Error:', err)
        }
      } finally {
        if (!controller.signal.aborted) {
          setLoading(false)
        }
      }
    }

    loadData()
    return () => controller.abort()
  }, [user?.id])

  // Categorias únicas de los movimientos bancarios para el filtro
  const categoriasEnMovimientos = useMemo(() => {
    const cats = new Set(categorias)
    movimientos.forEach(m => {
      const cat = m.categoria?.trim()
      if (cat) cats.add(cat)
    })
    return Array.from(cats).sort((a, b) => a.localeCompare(b, 'es'))
  }, [movimientos, categorias])

  // Filtrar por búsqueda, entidad, fecha, categoría y tipo
  const filtered = useMemo(() => {
    return movimientos.filter(m => {
      const matchSearch = !search ||
        m.concepto?.toLowerCase().includes(search.toLowerCase()) ||
        m.categoria?.toLowerCase().includes(search.toLowerCase())

      const matchEntidad = !selectedEntidad || selectedEntidad === 'todas' || m.entidad_id === selectedEntidad

      // Filtro de categoría inteligente: busca en el campo categoría O dentro del concepto
      const matchCategoria = !selectedCategoria || 
        m.categoria?.trim() === selectedCategoria ||
        m.concepto?.toLowerCase().includes(selectedCategoria.toLowerCase())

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

    // Obtener el monto inicial de la entidad seleccionada
    const entidadSeleccionada = entidades.find(e => e.id === selectedEntidad)
    const montoInicial = parseFloat(entidadSeleccionada?.monto_inicial) || 0
    
    let lastSaldo = montoInicial
    const movimientosConSaldoCalc = sorted.map((m, index) => {
      const isAbono = m.tipo_transaccion === 'Abono'
      const monto = parseFloat(m.monto) || 0

      // Prioridad 1: Usar el saldo contable que viene de la DB (traído de Excel)
      // Prioridad 2: Si no existe (registros nuevos), calcularlo acumulativamente
      let currentSaldo
      if (m.saldo_contable !== null && m.saldo_contable !== undefined) {
        currentSaldo = Number(parseFloat(m.saldo_contable).toFixed(2))
      } else {
        currentSaldo = Number((lastSaldo + (isAbono ? monto : -monto)).toFixed(2))
      }

      lastSaldo = currentSaldo
      return {
        ...m,
        saldo_calculado: currentSaldo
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

  // Los helpers se importan de ../utils/format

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

  // loadCategorias eliminada - se usan props

  // Abrir modal para nuevo movimiento
  const handleAdd = () => {
    setEditingMovimiento(null)
    setIsModalOpen(true)
  }

  // Editar movimiento
  const handleEdit = (movimiento) => {
    setEditingMovimiento(movimiento)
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
                  id="categoria-filter"
                  value={selectedCategoria}
                  onChange={(e) => setSelectedCategoria(e.target.value)}
                  className="glass-input w-full text-xs pr-8"
                >
                  <option value="">Todas</option>
                  {categoriasEnMovimientos.map(cat => (
                    <option key={`filter-cat-${cat}`} value={cat}>
                      {cat}
                    </option>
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
                      {formatDateShort(m.fecha)}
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
        </div>

        {/* Mobile Cards */}
        <div className="md:hidden space-y-4">
          {sortedAndPaged.data.map(m => {
            const esCargo = m.tipo_transaccion === 'Cargo'
            const entidad = m.entidades_financieras
            const saldoMostrar = m.saldo_calculado !== undefined ? m.saldo_calculado : m.saldo_contable
            return (
              <div key={m.id} className="glass-card bg-white/[0.03] border border-white/10 rounded-2xl p-5 shadow-sm active:bg-white/[0.05] transition-colors">
                <div className="flex justify-between items-start gap-3">
                  <div className="flex-1 min-w-0">
                    <p className="font-bold text-white text-base leading-tight truncate">{m.concepto}</p>
                    <div className="flex items-center gap-2 mt-2">
                      {m.categoria && (
                        <span className="bg-accent-primary/10 text-accent-primary border border-accent-primary/20 px-2.5 py-0.5 rounded-full text-[9px] font-black uppercase tracking-wider">
                          {m.categoria}
                        </span>
                      )}
                      <span className="text-[10px] text-slate-500 font-medium flex items-center gap-1">
                        <Calendar size={10} /> {formatDateShort(m.fecha)}
                      </span>
                    </div>
                  </div>
                  <div className="text-right">
                    <p className={`text-lg font-black ${esCargo ? 'text-red-400' : 'text-emerald-400'} tabular-nums`}>
                      {esCargo ? '- ' : '+ '}{formatCurrency(m.monto, entidad?.tipo_moneda)}
                    </p>
                  </div>
                </div>

                <div className="grid grid-cols-2 gap-3 mt-4 text-xs">
                  <div className="bg-white/[0.02] rounded-xl p-2.5 border border-white/5">
                    <p className="text-slate-500 text-[10px] uppercase font-bold tracking-wider mb-1 flex items-center gap-1">
                      <Wallet size={10} /> Cuenta
                    </p>
                    <p className="font-semibold text-slate-300 truncate">
                      {entidad?.entidad}
                    </p>
                    <p className="text-[10px] text-slate-500 font-mono mt-0.5">{entidad?.numero_cuenta}</p>
                  </div>
                  <div className="bg-white/[0.02] rounded-xl p-2.5 border border-white/5 flex flex-col justify-center">
                    <p className="text-slate-500 text-[10px] uppercase font-bold tracking-wider mb-1">Saldo</p>
                    <p className="font-semibold text-slate-300">
                      {saldoMostrar !== undefined && saldoMostrar !== null ? formatCurrency(saldoMostrar, entidad?.tipo_moneda) : '-'}
                    </p>
                  </div>
                </div>

                <div className="flex justify-between items-center pt-4 mt-4 border-t border-white/5">
                  <p className="text-[10px] text-slate-500 font-bold uppercase tracking-widest">Acciones</p>
                  <div className="flex gap-3">
                    <button
                      onClick={() => handleEdit(m)}
                      className="p-2.5 bg-white/5 hover:bg-white/10 rounded-xl text-slate-400 hover:text-white transition-all border border-white/5"
                    >
                      <Edit3 size={18} />
                    </button>
                    <button
                      onClick={() => handleDelete(m.id)}
                      className="p-2.5 bg-red-500/10 hover:bg-red-500/20 rounded-xl text-red-400 hover:text-red-300 transition-all border border-red-500/10"
                    >
                      <Trash2 size={18} />
                    </button>
                  </div>
                </div>
              </div>
            )
          })}
        </div>

        {/* Controles de Paginación Avanzada */}
        {sortedAndPaged.totalPages > 1 && (
          <div className="flex flex-col sm:flex-row items-center justify-between gap-4 pt-4 border-t border-white/5">
            <div className="text-xs text-slate-500">
              Mostrando <span className="text-slate-300">{sortedAndPaged.data.length}</span> de <span className="text-slate-300">{sortedAndPaged.total}</span> registros
            </div>
            <div className="flex items-center gap-2">
              <div className="flex items-center gap-1">
                <button
                  onClick={() => setCurrentPage(1)}
                  disabled={currentPage === 1}
                  className="p-2 rounded-lg bg-white/5 hover:bg-white/10 disabled:opacity-30 disabled:cursor-not-allowed transition-all text-slate-400 hover:text-white"
                  title="Primera página"
                >
                  <ChevronsLeft size={18} />
                </button>
                <button
                  onClick={() => setCurrentPage(prev => Math.max(1, prev - 1))}
                  disabled={currentPage === 1}
                  className="p-2 rounded-lg bg-white/5 hover:bg-white/10 disabled:opacity-30 disabled:cursor-not-allowed transition-all"
                  title="Página anterior"
                >
                  <ChevronLeft size={16} />
                </button>
              </div>

              <div className="flex items-center gap-1 mx-2">
                {[...Array(sortedAndPaged.totalPages)].map((_, i) => {
                  const pageNum = i + 1
                  if (
                    pageNum === 1 ||
                    pageNum === sortedAndPaged.totalPages ||
                    (pageNum >= currentPage - 1 && pageNum <= currentPage + 1)
                  ) {
                    return (
                      <button
                        key={pageNum}
                        onClick={() => setCurrentPage(pageNum)}
                        className={`w-8 h-8 rounded-lg text-xs font-bold transition-all ${
                          currentPage === pageNum
                            ? 'bg-accent-primary text-white shadow-lg shadow-indigo-500/20'
                            : 'bg-white/5 text-slate-400 hover:bg-white/10'
                        }`}
                      >
                        {pageNum}
                      </button>
                    )
                  }
                  if (pageNum === currentPage - 2 || pageNum === currentPage + 2) {
                    return <span key={pageNum} className="text-slate-600 px-1">...</span>
                  }
                  return null
                })}
              </div>

              <div className="flex items-center gap-1">
                <button
                  onClick={() => setCurrentPage(prev => Math.min(sortedAndPaged.totalPages, prev + 1))}
                  disabled={currentPage === sortedAndPaged.totalPages}
                  className="p-2 rounded-lg bg-white/5 hover:bg-white/10 disabled:opacity-30 disabled:cursor-not-allowed transition-all"
                  title="Página siguiente"
                >
                  <ChevronRight size={16} />
                </button>
                <button
                  onClick={() => setCurrentPage(sortedAndPaged.totalPages)}
                  disabled={currentPage === sortedAndPaged.totalPages}
                  className="p-2 rounded-lg bg-white/5 hover:bg-white/10 disabled:opacity-30 disabled:cursor-not-allowed transition-all text-slate-400 hover:text-white"
                  title="Última página"
                >
                  <ChevronsRight size={18} />
                </button>
              </div>
            </div>
          </div>
        )}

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
        categoriasGasto={categorias.map(c => c.name || c)}
        initialData={editingMovimiento}
      />
    </div>
  )
}


// Fin del componente
