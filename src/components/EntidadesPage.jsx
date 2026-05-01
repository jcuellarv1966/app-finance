import { useState, useMemo, useEffect } from 'react'
import { supabase } from '../lib/supabaseClient'
import { Plus, Search, Edit3, Trash2, Wallet, XCircle, CheckCircle2, Calendar } from 'lucide-react'

// Helper para obtener fecha actual en formato local
const getLocalDateString = (date = new Date()) => {
  const year = date.getFullYear()
  const month = String(date.getMonth() + 1).padStart(2, '0')
  const day = String(date.getDate()).padStart(2, '0')
  return `${year}-${month}-${day}`
}

// Formatear moneda
const formatCurrency = (amount, currency = 'PEN') => {
  if (amount === 0 || amount === null || amount === undefined) return 'S/ 0.00'
  const symbols = { PEN: 'S/', USD: '$', EUR: '€' }
  return new Intl.NumberFormat('es-PE', {
    style: 'currency',
    currency: currency || 'PEN',
    minimumFractionDigits: 2
  }).format(amount).replace('PEN', symbols.PEN).replace('USD', symbols.USD).replace('EUR', symbols.EUR)
}

// Modal para agregar/editar entidad financiera
const EntidadModal = ({ isOpen, onClose, onSubmit, initialData, saving }) => {
  const [formData, setFormData] = useState({
    entidad: '',
    tipo_cuenta: 'Ahorros',
    numero_cuenta: '',
    cci: '',
    tipo_tarjeta: 'Debito',
    monto_inicial: '',
    tipo_moneda: 'PEN',
    fecha_apertura: getLocalDateString()
  })
  const [validationErrors, setValidationErrors] = useState({})

  useEffect(() => {
    if (isOpen) {
      if (initialData) {
        setFormData({
          entidad: initialData.entidad || '',
          tipo_cuenta: initialData.tipo_cuenta || 'Ahorros',
          numero_cuenta: initialData.numero_cuenta || '',
          cci: initialData.cci || '',
          tipo_tarjeta: initialData.tipo_tarjeta || 'Debito',
          monto_inicial: initialData.monto_inicial !== null && initialData.monto_inicial !== undefined ? String(initialData.monto_inicial) : '',
          tipo_moneda: initialData.tipo_moneda || 'PEN',
          fecha_apertura: initialData.fecha_apertura || getLocalDateString()
        })
      } else {
        setFormData({
          entidad: '',
          tipo_cuenta: 'Ahorros',
          numero_cuenta: '',
          cci: '',
          tipo_tarjeta: 'Debito',
          monto_inicial: '',
          tipo_moneda: 'PEN',
          fecha_apertura: getLocalDateString()
        })
      }
      setValidationErrors({})
    }
  }, [initialData, isOpen])

  if (!isOpen) return null

  const validateForm = () => {
    const errors = {}

    if (!formData.entidad || !formData.entidad.trim()) {
      errors.entidad = 'El nombre de la entidad es obligatorio'
    }

    if (!formData.tipo_cuenta) {
      errors.tipo_cuenta = 'Selecciona un tipo de cuenta'
    }

    if (!formData.tipo_moneda) {
      errors.tipo_moneda = 'Selecciona un tipo de moneda'
    }

    if (!formData.numero_cuenta || !formData.numero_cuenta.trim()) {
      errors.numero_cuenta = 'El número de cuenta es obligatorio'
    }

    if (formData.monto_inicial === '' || formData.monto_inicial === null) {
      errors.monto_inicial = 'El monto inicial es obligatorio'
    } else if (isNaN(parseFloat(formData.monto_inicial))) {
      errors.monto_inicial = 'Ingresa un monto válido'
    }

    if (!formData.fecha_apertura) {
      errors.fecha_apertura = 'La fecha de apertura es obligatoria'
    }

    setValidationErrors(errors)
    return Object.keys(errors).length === 0
  }

  const handleSubmit = (e) => {
    e.preventDefault()
    console.log('[EntidadModal] handleSubmit - Datos:', formData)

    if (!isFormValid()) {
      validateForm()
      console.log('[EntidadModal] Errores:', validationErrors)
      return
    }

    console.log('[EntidadModal] Formulario válido, llamando onSubmit')
    onSubmit({ ...formData, monto_inicial: parseFloat(formData.monto_inicial) || 0 })
  }

  const handleChange = (e) => {
    const { id, value } = e.target
    setFormData(prev => ({ ...prev, [id]: value }))
    if (validationErrors[id]) {
      setValidationErrors(prev => {
        const newErrors = { ...prev }
        delete newErrors[id]
        return newErrors
      })
    }
  }

  const getInputClassName = (fieldId) => {
    const baseClass = "glass-input w-full text-sm"
    if (validationErrors[fieldId]) {
      return `${baseClass} !border-red-500 focus:!border-red-400 focus:ring-2 focus:ring-red-400/20`
    }
    return baseClass
  }

  const isFormValid = () => {
    return Boolean(
      formData.entidad &&
      formData.entidad.trim() &&
      formData.tipo_cuenta &&
      formData.tipo_moneda &&
      formData.numero_cuenta &&
      formData.numero_cuenta.trim() &&
      formData.monto_inicial !== '' &&
      formData.monto_inicial !== null &&
      !isNaN(parseFloat(formData.monto_inicial)) &&
      formData.fecha_apertura
    )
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
          {initialData ? 'Editar Cuenta' : 'Nueva Cuenta Bancaria'}
        </h2>

        <form onSubmit={handleSubmit} className="space-y-4">
          {/* Entidad Financiera */}
          <div className="space-y-1.5">
            <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">
              Nombre de Entidad Financiera <span className="text-red-500">*</span>
            </label>
            <input
              id="entidad"
              type="text"
              value={formData.entidad}
              onChange={handleChange}
              className={getInputClassName('entidad')}
              placeholder="Ej. BCP, Interbank, BBVA..."
            />
            {validationErrors.entidad && (
              <p className="text-red-400 text-xs mt-1">{validationErrors.entidad}</p>
            )}
          </div>

          {/* Tipo de Cuenta y Tipo de Moneda */}
          <div className="grid grid-cols-2 gap-3 sm:gap-4">
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">
                Tipo de Cuenta <span className="text-red-500">*</span>
              </label>
              <select
                id="tipo_cuenta"
                value={formData.tipo_cuenta}
                onChange={handleChange}
                className={getInputClassName('tipo_cuenta')}
              >
                <option value="Ahorros">Ahorros</option>
                <option value="Plazo Fijo">Plazo Fijo</option>
                <option value="Cuenta Corriente">Cuenta Corriente</option>
              </select>
              {validationErrors.tipo_cuenta && (
                <p className="text-red-400 text-xs mt-1">{validationErrors.tipo_cuenta}</p>
              )}
            </div>
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">
                Tipo de Moneda <span className="text-red-500">*</span>
              </label>
              <select
                id="tipo_moneda"
                value={formData.tipo_moneda}
                onChange={handleChange}
                className={getInputClassName('tipo_moneda')}
              >
                <option value="PEN">Soles</option>
                <option value="USD">Dólares</option>
                <option value="EUR">Euros</option>
              </select>
              {validationErrors.tipo_moneda && (
                <p className="text-red-400 text-xs mt-1">{validationErrors.tipo_moneda}</p>
              )}
            </div>
          </div>

          {/* Número de Cuenta y CCI */}
          <div className="grid grid-cols-2 gap-3 sm:gap-4">
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">
                Número de Cuenta <span className="text-red-500">*</span>
              </label>
              <input
                id="numero_cuenta"
                type="text"
                value={formData.numero_cuenta}
                onChange={handleChange}
                className={getInputClassName('numero_cuenta')}
                placeholder="Ej. 194-1234567-0-12"
              />
              {validationErrors.numero_cuenta && (
                <p className="text-red-400 text-xs mt-1">{validationErrors.numero_cuenta}</p>
              )}
            </div>
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">
                CCI
              </label>
              <input
                id="cci"
                type="text"
                value={formData.cci}
                onChange={handleChange}
                className="glass-input w-full text-sm"
                placeholder="Ej. 002-1234567890123456-78"
              />
            </div>
          </div>

          {/* Tipo de Tarjeta y Monto Inicial */}
          <div className="grid grid-cols-2 gap-3 sm:gap-4">
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">
                Tarjeta
              </label>
              <select
                id="tipo_tarjeta"
                value={formData.tipo_tarjeta}
                onChange={handleChange}
                className="glass-input w-full text-sm"
              >
                <option value="Debito">Débito</option>
                <option value="Credito">Crédito</option>
                <option value="Ninguna">Ninguna</option>
              </select>
            </div>
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">
                Monto Inicial <span className="text-red-500">*</span>
              </label>
              <input
                id="monto_inicial"
                type="number"
                step="0.01"
                value={formData.monto_inicial}
                onChange={handleChange}
                className={getInputClassName('monto_inicial')}
                placeholder="0.00"
              />
              {validationErrors.monto_inicial && (
                <p className="text-red-400 text-xs mt-1">{validationErrors.monto_inicial}</p>
              )}
            </div>
          </div>

          {/* Fecha de Apertura */}
          <div className="space-y-1.5">
            <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">
              Fecha de Apertura <span className="text-red-500">*</span>
            </label>
            <div className="relative flex items-center">
              <input
                id="fecha_apertura"
                type="date"
                value={formData.fecha_apertura}
                onChange={handleChange}
                className={getInputClassName('fecha_apertura') + ' pr-8 cursor-pointer'}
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
            {validationErrors.fecha_apertura && (
              <p className="text-red-400 text-xs mt-1">{validationErrors.fecha_apertura}</p>
            )}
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
              disabled={saving || !isFormValid()}
              className={`flex-1 py-2.5 sm:py-3 px-4 rounded-xl font-bold transition-all shadow-lg text-sm ${isFormValid() && !saving
                ? 'bg-accent-primary text-white hover:bg-accent-secondary shadow-indigo-500/20'
                : 'bg-accent-primary/50 text-white/70 cursor-not-allowed shadow-none'
                }`}
            >
              {saving ? (
                <div className="flex items-center justify-center gap-2">
                  <div className="w-4 h-4 border-2 border-white/30 border-t-white rounded-full animate-spin" />
                  Guardando...
                </div>
              ) : isFormValid() ? (
                'Guardar Cuenta'
              ) : (
                'Complete los campos requeridos'
              )}
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

const EntidadesPage = ({ user }) => {
  const [entidades, setEntidades] = useState([])
  const [loading, setLoading] = useState(true)
  const [loadError, setLoadError] = useState(null)
  const [retryCount, setRetryCount] = useState(0)
  const [search, setSearch] = useState('')
  const [isModalOpen, setIsModalOpen] = useState(false)
  const [editingEntidad, setEditingEntidad] = useState(null)
  const [transactions, setTransactions] = useState([])
  const [saving, setSaving] = useState(false)

  // Cargar entidades y transacciones desde Supabase
  useEffect(() => {
    const controller = new AbortController()
    
    const loadData = async () => {
      if (!user) {
        setLoading(false)
        return
      }

      setLoading(true)
      setLoadError(null)

      try {
        console.log('[Entidades] 🏃 Iniciando carga para usuario:', user.id)
        const loadStart = Date.now()

        // Usar signal para poder cancelar la petición si el componente se desmonta
        const [entidadesRes, txRes] = await Promise.all([
          supabase
            .from('entidades_financieras')
            .select('*')
            .eq('user_id', user.id)
            .order('fecha_apertura', { ascending: false })
            .abortSignal(controller.signal),
          supabase
            .from('finance_transactions')
            .select('entidad_id, tipo_transaccion, monto')
            .eq('user_id', user.id)
            .abortSignal(controller.signal)
        ])

        console.log(`[Entidades] ✅ Fetches completados en ${Date.now() - loadStart}ms`)

        if (entidadesRes.error) {
          if (entidadesRes.error.message !== 'Fetch is aborted') {
            console.error('[Entidades] ❌ Error cargando entidades:', entidadesRes.error)
            setLoadError('Error al cargar entidades: ' + entidadesRes.error.message)
          }
        } else {
          setEntidades(entidadesRes.data || [])
          console.log('[Entidades] 🏁 Entidades procesadas:', entidadesRes.data.length)
        }

        if (txRes.error) {
          if (txRes.error.message !== 'Fetch is aborted') {
            console.error('[Entidades] ❌ Error cargando transacciones:', txRes.error)
          }
        } else {
          setTransactions(txRes.data || [])
          console.log('[Entidades] 🏁 Transacciones procesadas:', txRes.data?.length || 0)
        }
      } catch (err) {
        if (err.name !== 'AbortError') {
          console.error('[Entidades] Error:', err)
          setLoadError('Error inesperado: ' + err.message)
        }
      } finally {
        if (!controller.signal.aborted) {
          setLoading(false)
        }
      }
    }

    loadData()
    return () => {
      console.log('[Entidades] 🛑 Cancelando peticiones pendientes...')
      controller.abort()
    }
  }, [user, retryCount])

  // Pre-calcular saldos contables para todas las entidades de forma eficiente
  const saldosContables = useMemo(() => {
    console.log('[Entidades] 🧮 Calculando saldos para', entidades.length, 'entidades...')
    const saldos = {}
    
    // Inicializar saldos en 0
    entidades.forEach(e => {
      saldos[e.id] = 0
    })

    // Una sola pasada sobre todas las transacciones (O(n))
    transactions.forEach(tx => {
      if (saldos[tx.entidad_id] !== undefined) {
        const monto = parseFloat(tx.monto) || 0
        if (tx.tipo_transaccion === 'Abono') {
          saldos[tx.entidad_id] += monto
        } else {
          saldos[tx.entidad_id] -= monto
        }
      }
    })

    return saldos
  }, [entidades, transactions])

  // Función simplificada para obtener el saldo pre-calculado
  const getSaldoContable = (entidadId) => saldosContables[entidadId] || 0

  // Filtrar por búsqueda
  const filtered = useMemo(() => {
    return entidades.filter(e =>
      e.entidad?.toLowerCase().includes(search.toLowerCase()) ||
      e.numero_cuenta?.toLowerCase().includes(search.toLowerCase()) ||
      e.tipo_cuenta?.toLowerCase().includes(search.toLowerCase())
    )
  }, [entidades, search])

  // Agregar o actualizar entidad
  const handleSubmit = async (data) => {
    console.log('[Entidades] handleSubmit llamado con:', data)
    console.log('[Entidades] editingEntidad:', editingEntidad)
    console.log('[Entidades] isModalOpen:', isModalOpen)
    console.log('[Entidades] user:', user)

    if (!user) {
      console.error('[Entidades] No hay usuario autenticado')
      alert('Error: No hay usuario autenticado. Por favor recarga la página.')
      return
    }

    if (saving) return

    setSaving(true)

    try {
      console.log('[Entidades] Usuario autenticado:', user.id)

      const entidadData = {
        user_id: user.id,
        entidad: data.entidad,
        tipo_cuenta: data.tipo_cuenta,
        numero_cuenta: data.numero_cuenta,
        cci: data.cci || '',
        tipo_tarjeta: data.tipo_tarjeta || 'Ninguna',
        monto_inicial: parseFloat(data.monto_inicial) || 0,
        tipo_moneda: data.tipo_moneda,
        fecha_apertura: data.fecha_apertura
      }

      console.log('[Entidades] Datos a guardar:', entidadData)

      let result
      if (editingEntidad) {
        console.log('[Entidades] Actualizando entidad:', editingEntidad.id)

        const updatePromise = supabase
          .from('entidades_financieras')
          .update(entidadData)
          .eq('id', editingEntidad.id)
          .select()
          .single()

        const { data: updated, error } = await updatePromise

        if (error) {
          console.error('[Entidades] Error actualizando:', error)
          alert('Error al actualizar: ' + error.message)
          return
        }
        result = updated
        console.log('[Entidades] Entidad actualizada:', result)
      } else {
        console.log('[Entidades] Creando nueva entidad')

        const insertPromise = supabase
          .from('entidades_financieras')
          .insert([entidadData])
          .select()
          .single()

        const { data: created, error } = await insertPromise

        if (error) {
          console.error('[Entidades] Error creando:', error)
          alert('Error al guardar: ' + error.message)
          return
        }
        result = created
        console.log('[Entidades] Entidad creada:', result)

        const montoInicial = parseFloat(data.monto_inicial) || 0
        if (montoInicial > 0) {
          console.log('[Entidades] Registrando movimiento inicial:', montoInicial)

          const movPromise = supabase
            .from('finance_transactions')
            .insert([{
              user_id: user.id,
              entidad_id: result.id,
              fecha: data.fecha_apertura,
              concepto: 'Deposito de Apertura',
              tipo_transaccion: 'Abono',
              monto: montoInicial,
              saldo_contable: montoInicial,
              categoria: 'Deposito Inicial'
            }])

          const { error: movError } = await movPromise

          if (movError) {
            console.error('[Entidades] Error registrando movimiento inicial:', movError)
            alert('Cuenta creada, pero hubo un problema al registrar el movimiento inicial. Puedes agregarlo manualmente.')
          } else {
            console.log('[Entidades] Movimiento de apertura registrado:', montoInicial)
          }
        }
      }

      console.log('[Entidades] Actualizando lista de entidades')
      setEntidades(prev => {
        if (editingEntidad) {
          return prev.map(e => e.id === editingEntidad.id ? result : e)
        }
        return [result, ...prev]
      })

      console.log('[Entidades] Cerrando modal y limpiando estado')
      setEditingEntidad(null)
      setIsModalOpen(false)
      console.log('[Entidades] ✅ Modal cerrado exitosamente')
    } catch (err) {
      console.error('[Entidades] ❌ Error:', err)
      alert('Error inesperado: ' + err.message)
    } finally {
      setSaving(false)
    }
  }

  // Eliminar entidad
  const handleDelete = async (id) => {
    if (!confirm('¿Estás seguro de eliminar esta cuenta?')) return

    try {
      const { error } = await supabase
        .from('entidades_financieras')
        .delete()
        .eq('id', id)

      if (error) {
        console.error('[Entidades] Error eliminando:', error)
        alert('Error al eliminar: ' + error.message)
        return
      }

      setEntidades(prev => prev.filter(e => e.id !== id))
    } catch (err) {
      console.error('[Entidades] Error:', err)
      alert('Error inesperado: ' + err.message)
    }
  }

  // Editar entidad
  const handleEdit = (entidad) => {
    setEditingEntidad(entidad)
    setIsModalOpen(true)
  }

  // Abrir modal para nueva entidad
  const handleAdd = () => {
    setEditingEntidad(null)
    setIsModalOpen(true)
  }

  // Formato de moneda para la entidad
  const formatCurrencyForEntidad = (amount, currency) => {
    const symbols = { PEN: 'S/', USD: '$', EUR: '€' }
    const symbol = symbols[currency] || 'S/'
    return `${symbol} ${parseFloat(amount || 0).toFixed(2)}`
  }

  if (loading) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="text-center space-y-4">
          <div className="w-16 h-16 border-4 border-accent-primary border-t-transparent rounded-full animate-spin mx-auto"></div>
          <p className="text-slate-400 text-sm">Cargando entidades financieras...</p>
        </div>
      </div>
    )
  }

  if (loadError) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="text-center space-y-4 max-w-sm">
          <div className="w-16 h-16 rounded-full bg-red-500/10 flex items-center justify-center mx-auto">
            <XCircle className="text-red-400" size={32} />
          </div>
          <p className="text-slate-300 font-semibold">Error al cargar</p>
          <p className="text-red-400 text-sm">{loadError}</p>
          <button
            onClick={() => setRetryCount(c => c + 1)}
            className="mt-2 px-4 py-2 bg-accent-primary hover:bg-accent-secondary rounded-xl text-sm font-bold transition-all"
          >
            Reintentar
          </button>
        </div>
      </div>
    )
  }

  return (
    <div className="space-y-6 lg:space-y-8 animate-in fade-in duration-500">
      {/* Header */}
      <header className="flex flex-col gap-4">
        <div>
          <h2 className="text-2xl lg:text-3xl font-bold flex items-center gap-3">
            <Wallet className="text-accent-primary" size={28} />
            Entidades Financieras
          </h2>
          <p className="text-slate-400 mt-1 text-sm lg:text-base">Gestión de cuentas bancarias y entidades financieras</p>
        </div>
        <div className="flex flex-col md:flex-row md:items-center gap-3">
          <div className="relative flex-1">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-500" size={18} />
            <input
              type="text"
              placeholder="Buscar por entidad, número de cuenta..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="glass-input w-full pl-10 text-sm"
            />
          </div>
          <button
            onClick={handleAdd}
            className="w-full md:w-auto flex items-center justify-center gap-2 bg-accent-primary hover:bg-accent-secondary px-4 py-3 rounded-xl text-sm font-bold transition-all shadow-lg shadow-indigo-500/20 active:scale-95 whitespace-nowrap"
          >
            <Plus size={18} />
            Nueva Cuenta
          </button>
        </div>
      </header>

      {/* Summary Card */}
      <div className="glass-card p-4 lg:p-6 rounded-2xl lg:rounded-3xl border-l-4 border-l-accent-primary">
        <span className="text-slate-500 text-[10px] lg:text-xs font-bold uppercase tracking-wider">Total de Cuentas Registradas</span>
        <div className="text-xl lg:text-3xl font-bold mt-1 lg:mt-2 text-white">
          {entidades.length} cuenta{entidades.length !== 1 ? 's' : ''}
        </div>
      </div>

      {/* Table Section */}
      <div className="glass-card rounded-2xl lg:rounded-3xl p-4 lg:p-8 space-y-4 lg:space-y-6">
        {/* Desktop Table */}
        <div className="hidden md:block overflow-x-auto">
          <table className="w-full text-left">
            <thead>
              <tr className="border-b border-white/5 text-slate-500 text-[10px] font-bold uppercase tracking-wider">
                <th className="pl-2 pr-1 py-3 whitespace-nowrap">Entidad</th>
                <th className="px-2 py-3 whitespace-nowrap">Tipo de Cuenta</th>
                <th className="px-2 py-3 whitespace-nowrap">Número de Cuenta</th>
                <th className="px-2 py-3 whitespace-nowrap">CCI</th>
                <th className="px-2 py-3 whitespace-nowrap">Tarjeta</th>
                <th className="px-2 py-3 whitespace-nowrap">Moneda</th>
                <th className="pr-1 pl-2 py-3 text-right whitespace-nowrap">Monto Inicial</th>
                <th className="px-2 py-3 text-right whitespace-nowrap">Saldo Contable</th>
                <th className="px-2 py-3 whitespace-nowrap">Fecha Apertura</th>
                <th className="pl-1 pr-2 py-3 text-right whitespace-nowrap">Acciones</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/5">
              {filtered.map(e => (
                <tr key={e.id} className="group hover:bg-white/[0.02] transition-colors">
                  <td className="pl-2 pr-1 py-3 font-semibold text-slate-100 text-xs whitespace-nowrap">{e.entidad}</td>
                  <td className="px-2 py-3 whitespace-nowrap">
                    <span className="bg-accent-primary/10 text-accent-primary border border-accent-primary/20 px-2 py-1 rounded-full text-[10px] font-bold whitespace-nowrap">
                      {e.tipo_cuenta}
                    </span>
                  </td>
                  <td className="px-2 py-3 text-xs text-slate-300 font-mono whitespace-nowrap">{e.numero_cuenta}</td>
                  <td className="px-2 py-3 text-xs text-slate-400 font-mono whitespace-nowrap">{e.cci || '-'}</td>
                  <td className="px-2 py-3 whitespace-nowrap">
                    <span className={`px-2 py-1 rounded-full text-[10px] font-bold whitespace-nowrap ${e.tipo_tarjeta === 'Credito'
                      ? 'bg-emerald-500/10 text-emerald-400 border border-emerald-500/20'
                      : e.tipo_tarjeta === 'Debito'
                        ? 'bg-blue-500/10 text-blue-400 border border-blue-500/20'
                        : 'bg-slate-500/10 text-slate-400 border border-slate-500/20'
                      }`}>
                      {e.tipo_tarjeta}
                    </span>
                  </td>
                  <td className="px-2 py-3 whitespace-nowrap">
                    <span className="text-xs text-slate-300">
                      {e.tipo_moneda === 'PEN' ? 'Soles' : e.tipo_moneda === 'USD' ? 'Dólares' : 'Euros'}
                    </span>
                  </td>
                  <td className="pr-1 pl-2 py-3 text-right font-bold text-accent-primary text-sm whitespace-nowrap">
                    {formatCurrencyForEntidad(e.monto_inicial, e.tipo_moneda)}
                  </td>
                  <td className="px-2 py-3 text-right font-bold text-sm whitespace-nowrap">
                    {(() => {
                      const saldo = getSaldoContable(e.id)
                      const esNegativo = saldo < 0
                      return (
                        <span className={esNegativo ? 'text-red-400' : 'text-emerald-400'}>
                          {formatCurrencyForEntidad(saldo, e.tipo_moneda)}
                        </span>
                      )
                    })()}
                  </td>
                  <td className="px-2 py-3 text-xs text-slate-400 whitespace-nowrap">
                    {new Date(e.fecha_apertura + 'T00:00:00').toLocaleDateString('es-PE', { day: '2-digit', month: '2-digit', year: 'numeric' })}
                  </td>
                  <td className="pl-1 pr-2 py-3 text-right whitespace-nowrap">
                    <div className="flex justify-end gap-2 transition-opacity">
                      <button
                        onClick={() => handleEdit(e)}
                        className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all"
                      >
                        <Edit3 size={16} />
                      </button>
                      <button
                        onClick={() => handleDelete(e.id)}
                        className="p-2 bg-red-500/10 hover:bg-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all"
                      >
                        <Trash2 size={16} />
                      </button>
                    </div>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>

        {/* Mobile Cards */}
        <div className="md:hidden space-y-3">
          {filtered.map(e => (
            <div key={e.id} className="bg-white/5 border border-white/10 rounded-xl p-4 space-y-3">
              <div className="flex justify-between items-start">
                <div>
                  <p className="font-semibold text-white text-sm">{e.entidad}</p>
                  <p className="text-xs text-slate-400 mt-1">{e.tipo_cuenta} - {e.tipo_moneda}</p>
                </div>
                <div className="text-right">
                  <div className="text-xs text-slate-400">Monto Inicial</div>
                  <div className="font-bold text-accent-primary text-sm">
                    {formatCurrencyForEntidad(e.monto_inicial, e.tipo_moneda)}
                  </div>
                  <div className="text-xs text-slate-400 mt-2">Saldo Contable</div>
                  <div className={`font-bold text-sm ${getSaldoContable(e.id) < 0 ? 'text-red-400' : 'text-emerald-400'}`}>
                    {formatCurrencyForEntidad(getSaldoContable(e.id), e.tipo_moneda)}
                  </div>
                </div>
              </div>

              <div className="text-xs text-slate-400 space-y-1">
                <p>Cuenta: {e.numero_cuenta}</p>
                {e.cci && <p>CCI: {e.cci}</p>}
                <p>Tarjeta: {e.tipo_tarjeta}</p>
              </div>

              <div className="flex justify-end gap-2">
                <button
                  onClick={() => handleEdit(e)}
                  className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all"
                >
                  <Edit3 size={14} />
                </button>
                <button
                  onClick={() => handleDelete(e.id)}
                  className="p-2 bg-red-500/10 hover:bg-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all"
                >
                  <Trash2 size={14} />
                </button>
              </div>
            </div>
          ))}
        </div>

        {filtered.length === 0 && (
          <div className="py-20 text-center text-slate-500">
            {search ? 'No se encontraron cuentas que coincidan con la búsqueda.' : 'No hay cuentas registradas aún. Agrega tu primera cuenta bancaria.'}
          </div>
        )}
      </div>

      {/* Modal */}
      <EntidadModal
        isOpen={isModalOpen}
        onClose={() => setIsModalOpen(false)}
        onSubmit={handleSubmit}
        initialData={editingEntidad}
        saving={saving}
      />
    </div>
  )
}

export default EntidadesPage
