import { useState, useMemo, useEffect } from 'react'
import React from 'react'
import { supabase } from '../lib/supabaseClient'

// Mapeo de filas del Consolidado Excel -> categorías reales de la BD
// Cada fila del Excel se calcula sumando transacciones de categorías exactas de la BD
const FILAS_CONSOLIDADO = {
  ingresos: {
    titulo: 'INGRESOS',
    filas: [
      {
        label: 'Ingresos por Remuneraciones / Intereses Devengados',
        categorias: [],  // No existe en BD, se calcula aparte si es necesario
        tipo: 'income',
      },
      {
        label: 'Alquileres de Locales',
        categorias: ['Alquileres de Locales'],
        tipo: 'income',
      },
      {
        label: 'TEC DATA - Ingresos x Matriculas y Pensiones',
        categorias: ['TEC DATA - Ingresos x Matriculas y Pensiones'],
        tipo: 'income',
      },
      {
        label: 'Prestamos de Terceros',
        categorias: ['Prestamos de Terceros'],
        tipo: 'income',
      },
      {
        label: 'Aportes de Terceros',
        categorias: ['Aportes de Terceros'],
        tipo: 'income',
      },
    ],
    total: 'Total de Ingresos',
  },
  egresos: {
    titulo: 'EGRESOS',
    filas: [
      {
        label: 'Pasajes + Viaticos + Llamadas Telefonicas + Internet',
        categorias: ['Pasajes', 'Viaticos', 'Llamadas Telefonicas', 'Internet', 'Transportes Interprovinciales'],
        tipo: 'expense',
      },
      {
        label: 'Combustibles',
        categorias: ['Combustibles'],
        tipo: 'expense',
      },
      {
        label: 'Articulos Personales + Ropa y Accesorios',
        categorias: ['Articulos Personales', 'Articulos Personales para Terceros', 'Ropa y Accesorios'],
        tipo: 'expense',
      },
      {
        label: 'Corte de Pelo + Materiales de Limpieza + Lavanderia',
        categorias: ['Corte de Pelo', 'Materiales de Limpieza', 'Servicios de Lavanderia'],
        tipo: 'expense',
      },
      {
        label: 'Gastos Medicos',
        categorias: ['Gastos Medicos', 'Salud'],
        tipo: 'expense',
      },
      {
        label: 'Mascotas',
        categorias: ['Mascotas'],
        tipo: 'expense',
      },
      {
        label: 'Materiales Educativos + Materiales Oficina + Fotocopias',
        categorias: ['Materiales Educativos', 'Materiales de Oficina', 'Fotocopias'],
        tipo: 'expense',
      },
      {
        label: 'Propaganda y Publicidad',
        categorias: ['Propaganda y Publicidad'],
        tipo: 'expense',
      },
      {
        label: 'Trámites',
        categorias: ['Trámites'],
        tipo: 'expense',
      },
      {
        label: 'Esparcimiento',
        categorias: ['Esparcimiento'],
        tipo: 'expense',
      },
      {
        label: 'Equipos, Perifericos y Accesorios',
        categorias: ['Equipos, Perifericos y Accesorios'],
        tipo: 'expense',
      },
      {
        label: 'Compra de US$',
        categorias: ['Compra de US$'],
        tipo: 'expense',
      },
      {
        label: 'Cambio de Divisas',
        categorias: ['Cambio de Divisas'],
        tipo: 'expense',
      },
      {
        label: 'Envios de Dinero',
        categorias: ['Envios de Dinero'],
        tipo: 'expense',
      },
      {
        label: 'Costos por Envios de Dinero',
        categorias: ['Costos por Envios de Dinero'],
        tipo: 'expense',
      },
      {
        label: 'Depositos Bancarios',
        categorias: ['Depositos Bancarios'],
        tipo: 'expense',
      },
      {
        label: 'Retiros Bancarios',
        categorias: ['Retiros Bancarios'],
        tipo: 'expense',
      },
      {
        label: 'Pago de Remuneraciones',
        categorias: ['Pago de Remuneraciones'],
        tipo: 'expense',
      },
      {
        label: 'Tributos por Pagar',
        categorias: ['Tributos por Pagar'],
        tipo: 'expense',
      },
      {
        label: 'Ajuste por Diferencia',
        categorias: ['Ajuste por Diferencia'],
        tipo: 'expense',
      },
      {
        label: 'Alquileres Inmuebles + Servicios Publicos + Gas',
        categorias: ['Alquileres de Inmuebles', 'Pago de Servicios Publicos', 'Compra de 01 Balon de Gas'],
        tipo: 'expense',
      },
      {
        label: 'Habilitacion de Infraestructura',
        categorias: ['Habilitacion de Infraestructura'],
        tipo: 'expense',
      },
      {
        label: 'Resarcimiento para Terceros',
        categorias: ['Resarcimiento para Terceros'],
        tipo: 'expense',
      },
      {
        label: 'Prestamos a Terceros',
        categorias: ['Prestamos a Terceros'],
        tipo: 'expense',
      },
      {
        label: 'Devolucion de Prestamos',
        categorias: ['Devolucion de Prestamos'],
        tipo: 'expense',
      },
    ],
    total: 'Total de Egresos',
  },
  saldo: {
    titulo: 'SALDO',
    filas: [
      {
        label: 'Saldo en Efectivo',
        calcular: 'saldo', // Total Ingresos - Total Egresos
      },
    ],
    total: null,
  },
  flujoCaja: {
    titulo: 'FLUJO DE CAJA',
    filas: [
      {
        label: 'Flujo de Caja',
        calcular: 'flujo', // Acumulado mensual del saldo
      },
    ],
    total: null,
  },
}

const ConsolidadoPage = () => {
  const [transactions, setTransactions] = useState([])
  const [categories, setCategories] = useState([])
  const [loading, setLoading] = useState(true)
  const [selectedYear, setSelectedYear] = useState('todos')
  const [collapsedSections, setCollapsedSections] = useState({})
  const [showDebug, setShowDebug] = useState(false)
  const [userProfile, setUserProfile] = useState(null)

  // Cargar transacciones, categorías y perfil del usuario desde Supabase
  useEffect(() => {
    const loadData = async () => {
      try {
        const { data: { user } } = await supabase.auth.getUser()
        if (!user) {
          setLoading(false)
          return
        }

        // Cargar perfil del usuario desde la tabla profiles
        const { data: profile, error: profileError } = await supabase
          .from('profiles')
          .select('full_name, email')
          .eq('id', user.id)
          .maybeSingle()

        if (!profileError && profile) {
          setUserProfile(profile)
          console.log('[Consolidado] Perfil del usuario cargado:', profile)
        } else if (profileError) {
          console.warn('[Consolidado] Error cargando perfil:', profileError)
        }

        // Cargar transacciones
        console.log('[Consolidado] Cargando transacciones para user:', user.id)

        const txPromise = supabase
          .from('transactions')
          .select('*')
          .eq('user_id', user.id)
          .order('date', { ascending: true })

        const { data: txData, error: txError } = await Promise.race([
          txPromise,
          new Promise((_, reject) => setTimeout(() => reject(new Error('Timeout cargando transacciones')), 30000))
        ])

        if (txError) {
          console.error('[Consolidado] Error cargando transacciones:', txError)
          console.error('[Consolidado] Error details:', {
            message: txError.message,
            code: txError.code,
            details: txError.details,
            hint: txError.hint
          })
          alert('Error al cargar transacciones: ' + txError.message)
        } else {
          console.log('[Consolidado] Transacciones cargadas:', txData?.length || 0)
          setTransactions(txData || [])
        }

        // Cargar categorías
        const { data: catData, error: catError } = await supabase
          .from('categories')
          .select('*')
          .eq('user_id', user.id)
          .order('type')

        if (catError) {
          console.error('[Consolidado] Error cargando categorías:', catError)
        } else {
          setCategories(catData || [])
          console.log('[Consolidado] Categorías cargadas:', catData?.map(c => `${c.type}: ${c.name}`))
        }
      } catch (err) {
        console.error('[Consolidado] Error:', err)
      } finally {
        setLoading(false)
      }
    }

    loadData()
  }, [])

  // Generar lista de meses que tienen transacciones (ANTES del useEffect de auto-selección)
  const meses = useMemo(() => {
    if (!transactions.length) return []

    const mesesSet = new Set()
    transactions.forEach(t => {
      const d = new Date(t.date + 'T00:00:00')
      const key = `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}`
      mesesSet.add(key)
    })

    const mesesOrdenados = Array.from(mesesSet).sort()

    return mesesOrdenados.map(key => {
      const [year, month] = key.split('-')
      return {
        label: `${month}/${year}`,
        year: Number(year),
        month: Number(month),
        key,
      }
    })
  }, [transactions])

  // Años disponibles (ANTES del useEffect de auto-selección)
  const anosDisponibles = useMemo(() => {
    const anos = new Set(meses.map(m => m.year))
    return Array.from(anos).sort((a, b) => b - a)
  }, [meses])

  // Auto-seleccionar el último año con datos cuando se carguen las transacciones
  useEffect(() => {
    if (transactions.length > 0 && anosDisponibles.length > 0) {
      const latestYear = anosDisponibles[0] // Ya están ordenados descendente
      // Solo actualizar si el año seleccionado es diferente
      if (selectedYear !== String(latestYear)) {
        console.log('[Consolidado] Auto-seleccionando último año con datos:', latestYear)
        setSelectedYear(String(latestYear))
      }
    }
  }, [transactions, anosDisponibles])

  // Debug: mostrar categorías únicas en transacciones
  const categoriasEnTransacciones = useMemo(() => {
    const cats = new Set()
    transactions.forEach(t => cats.add(`${t.type}|${t.category}`))
    return Array.from(cats).sort()
  }, [transactions])

  // Filtrar meses por año seleccionado
  const mesesFiltrados = useMemo(() => {
    if (selectedYear === 'todos') return meses
    return meses.filter(m => m.year === Number(selectedYear))
  }, [meses, selectedYear])

  // Obtener índices de meses filtrados
  const mesesIndices = useMemo(() => {
    if (selectedYear === 'todos') return meses.map((_, i) => i)
    return meses
      .map((m, i) => ({ index: i, month: m }))
      .filter(({ month }) => month.year === Number(selectedYear))
      .map(({ index }) => index)
  }, [meses, selectedYear])

  // Calcular valores mensuales para una fila del consolidado
  // OPTIMIZADO: Usar caché para evitar recálculos
  const calcularValoresFila = (filaConfig) => {
    if (!meses.length) return []

    // Si es Saldo en Efectivo: Total Ingresos - Total Egresos por mes
    if (filaConfig.calcular === 'saldo') {
      const ingresos = calcularTotalPorMes('income')
      const egresos = calcularTotalPorMes('expense')
      return ingresos.map((ing, idx) => ing - egresos[idx])
    }

    // Si es Flujo de Caja: acumulado mensual continuo con arrastre entre años
    if (filaConfig.calcular === 'flujo') {
      const saldos = calcularValoresFila({ calcular: 'saldo' })
      let acumulado = 0
      return saldos.map((s, idx) => {
        acumulado += s
        return Math.round(acumulado * 100) / 100
      })
    }

    // Total de Ingresos: sum ALL income transactions by month
    if (filaConfig.esTotalIngresos) {
      return calcularTotalPorMes('income')
    }

    // Total de Egresos: sum ALL expense transactions by month
    if (filaConfig.esTotalEgresos) {
      return calcularTotalPorMes('expense')
    }

    return calcularValoresFilaSimple(filaConfig)
  }

  // Función helper para calcular total de un tipo por mes (optimizada)
  const calcularTotalPorMes = (tipo) => {
    const resultado = new Array(meses.length).fill(0)

    // Pre-calcular mapa de meses para acceso rápido
    const mesMap = new Map()
    meses.forEach((m, idx) => {
      mesMap.set(m.key, idx)
    })

    transactions.forEach(t => {
      if (t.type !== tipo) return
      const amount = parseFloat(t.amount) || 0
      const d = new Date(t.date + 'T00:00:00')
      const key = `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}`
      const mesIdx = mesMap.get(key)
      if (mesIdx !== undefined) {
        resultado[mesIdx] += amount
      }
    })

    return resultado.map(v => Math.round(v * 100) / 100)
  }

  // Calcular valores para una fila individual (busca por categorías exactas)
  const calcularValoresFilaSimple = (filaConfig) => {
    const resultado = new Array(meses.length).fill(0)

    if (!filaConfig.categorias || filaConfig.categorias.length === 0) return resultado

    transactions.forEach(t => {
      if (t.type !== filaConfig.tipo) return

      // Exact match only - we already have the exact category names from the BD
      const categoriaMatch = filaConfig.categorias.some(cat =>
        cat.toLowerCase().trim() === (t.category || '').toLowerCase().trim()
      )

      if (!categoriaMatch) return

      const amount = parseFloat(t.amount) || 0
      const d = new Date(t.date + 'T00:00:00')
      const key = `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}`
      const mesIdx = meses.findIndex(m => m.key === key)

      if (mesIdx !== -1) {
        resultado[mesIdx] += amount
      }
    })

    return resultado.map(v => Math.round(v * 100) / 100)
  }

  // Debug: encontrar transacciones NO mapeadas a ninguna fila
  const transaccionesNoMapeadas = useMemo(() => {
    const todasCategorias = []
    Object.values(FILAS_CONSOLIDADO).forEach(seccion => {
      seccion.filas.forEach(fila => {
        if (fila.categorias) {
          todasCategorias.push(...fila.categorias.map(c => ({ cat: c.toLowerCase().trim(), tipo: fila.tipo })))
        }
      })
    })

    const noMapeadas = []
    transactions.forEach(t => {
      const tCatLower = (t.category || '').toLowerCase().trim()
      const match = todasCategorias.some(({ cat, tipo }) => {
        if (t.type !== tipo) return false
        return tCatLower === cat
      })
      if (!match) {
        noMapeadas.push(t)
      }
    })

    // Group by category
    const grouped = {}
    noMapeadas.forEach(t => {
      const key = `${t.type}|${t.category}`
      if (!grouped[key]) grouped[key] = { category: t.category, type: t.type, count: 0, total: 0 }
      grouped[key].count++
      grouped[key].total += parseFloat(t.amount) || 0
    })

    return Object.values(grouped).sort((a, b) => Math.abs(b.total) - Math.abs(a.total))
  }, [transactions])

  // Calcular acumulado para una fila (solo meses filtrados)
  // OPTIMIZADO: Memoizado para evitar recálculos
  const calcularAcumulado = useMemo(() => {
    const cache = new Map()

    return (filaConfig) => {
      const cacheKey = `acum_${JSON.stringify(filaConfig)}_${selectedYear}`
      if (cache.has(cacheKey)) {
        return cache.get(cacheKey)
      }

      let resultado
      if (filaConfig.calcular === 'flujo') {
        const flujoTodos = calcularValoresFila({ calcular: 'flujo' })
        const ultimoIdx = mesesIndices[mesesIndices.length - 1]
        resultado = ultimoIdx !== undefined ? flujoTodos[ultimoIdx] || 0 : 0
      } else {
        const valores = calcularValoresFila(filaConfig)
        resultado = mesesIndices.reduce((sum, idx) => sum + (valores[idx] || 0), 0)
      }

      cache.set(cacheKey, resultado)
      return resultado
    }
  }, [mesesIndices, meses, transactions, selectedYear])

  // Obtener valores de una fila para meses filtrados
  // OPTIMIZADO: Memoizado para evitar recálculos
  const getValoresFila = useMemo(() => {
    const cache = new Map()

    return (filaConfig) => {
      const cacheKey = `valores_${JSON.stringify(filaConfig)}_${selectedYear}`
      if (cache.has(cacheKey)) {
        return cache.get(cacheKey)
      }

      const valores = calcularValoresFila(filaConfig)
      const resultado = mesesIndices.map(idx => valores[idx] || 0)
      cache.set(cacheKey, resultado)
      return resultado
    }
  }, [mesesIndices, meses, transactions, selectedYear])

  // Toggle collapse de sección
  const toggleSection = (sectionKey) => {
    setCollapsedSections(prev => ({
      ...prev,
      [sectionKey]: !prev[sectionKey]
    }))
  }

  // Format currency
  const formatCurrency = (amount) => {
    if (amount === 0 || amount === null || amount === undefined || isNaN(amount)) return '-'
    return new Intl.NumberFormat('es-PE', {
      style: 'currency',
      currency: 'PEN',
      minimumFractionDigits: 2
    }).format(amount)
  }

  // Format short for table cells
  const formatCell = (amount) => {
    if (amount === 0 || amount === null || amount === undefined || isNaN(amount)) return '-'
    return new Intl.NumberFormat('es-PE', {
      minimumFractionDigits: 2,
      maximumFractionDigits: 2
    }).format(amount)
  }

  // Renderizar fila de sección (header)
  const renderSectionRow = (sectionKey, seccion) => {
    const isCollapsed = collapsedSections[sectionKey] || false

    return (
      <React.Fragment key={sectionKey}>
        {/* Fila header de sección */}
        <tr
          className="cursor-pointer hover:bg-accent-primary/10 transition-colors"
          onClick={() => toggleSection(sectionKey)}
        >
          <td
            colSpan={mesesFiltrados.length + 2}
            className="px-4 py-2 bg-gradient-to-r from-accent-primary/20 to-accent-secondary/10"
          >
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <svg
                  className={`w-4 h-4 text-accent-primary transition-transform duration-200 ${isCollapsed ? '' : 'rotate-90'}`}
                  fill="none"
                  stroke="currentColor"
                  viewBox="0 0 24 24"
                >
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 5l7 7-7 7" />
                </svg>
                <h3 className="text-sm font-bold text-accent-primary uppercase tracking-wider">
                  {seccion.titulo}
                </h3>
              </div>
              <span className="text-xs text-slate-500">
                {isCollapsed ? 'Expandir' : 'Colapsar'}
              </span>
            </div>
          </td>
        </tr>

        {/* Filas de detalle */}
        {!isCollapsed && (
          <>
            {seccion.filas.map(fila => {
              const valores = getValoresFila(fila)
              const acumulado = calcularAcumulado(fila)

              return (
                <tr key={fila.label} className="hover:bg-white/5 transition-colors">
                  <td className="px-4 py-3 whitespace-nowrap sticky left-0 bg-[#010101]">
                    <span className="text-sm text-slate-300">{fila.label}</span>
                  </td>
                  {valores.map((valor, idx) => {
                    const isNeg = valor < 0
                    return (
                      <td key={idx} className="px-3 py-3 whitespace-nowrap text-right">
                        <span className={`text-xs font-mono ${valor === 0
                          ? 'text-slate-600'
                          : isNeg
                            ? 'text-red-400'
                            : 'text-slate-200'
                          }`}>
                          {valor === 0 ? '-' : formatCell(valor)}
                        </span>
                      </td>
                    )
                  })}
                  <td className="px-4 py-3 whitespace-nowrap text-right bg-white/5">
                    <span className={`text-xs font-semibold font-mono ${acumulado < 0 ? 'text-red-400' : 'text-emerald-400'}`}>
                      {acumulado === 0 ? '-' : formatCell(acumulado)}
                    </span>
                  </td>
                </tr>
              )
            })}

            {/* Fila Total */}
            {seccion.total && (() => {
              const valores = getValoresFila({
                label: seccion.total,
                categorias: [],
                tipo: sectionKey === 'ingresos' ? 'income' : 'expense',
                esTotalIngresos: sectionKey === 'ingresos',
                esTotalEgresos: sectionKey === 'egresos',
              })
              const acumulado = calcularAcumulado({
                label: seccion.total,
                categorias: [],
                tipo: sectionKey === 'ingresos' ? 'income' : 'expense',
                esTotalIngresos: sectionKey === 'ingresos',
                esTotalEgresos: sectionKey === 'egresos',
              })

              return (
                <tr key={`${sectionKey}-total`} className="bg-white/10 font-bold">
                  <td className="px-4 py-3 whitespace-nowrap sticky left-0 bg-[#010101]">
                    <span className="text-sm text-white font-semibold">{seccion.total}</span>
                  </td>
                  {valores.map((valor, idx) => {
                    const isNeg = valor < 0
                    return (
                      <td key={idx} className="px-3 py-3 whitespace-nowrap text-right">
                        <span className={`text-xs font-mono ${valor === 0
                          ? 'text-slate-600'
                          : isNeg
                            ? 'text-red-400'
                            : 'text-white'
                          }`}>
                          {valor === 0 ? '-' : formatCell(valor)}
                        </span>
                      </td>
                    )
                  })}
                  <td className="px-4 py-3 whitespace-nowrap text-right bg-white/5">
                    <span className={`text-xs font-semibold font-mono ${acumulado < 0 ? 'text-red-400' : 'text-emerald-400'}`}>
                      {acumulado === 0 ? '-' : formatCell(acumulado)}
                    </span>
                  </td>
                </tr>
              )
            })()}
          </>
        )}
      </React.Fragment>
    )
  }

  // Calcular Flujo de Caja para la tarjeta del año: es el valor del ultimo mes del año
  const calcularFlujoCajaAno = (ano, mesesArr, flujoTodos) => {
    const idxsDelAno = mesesArr
      .map((m, i) => ({ index: i, month: m }))
      .filter(({ month }) => month.year === ano)
      .map(({ index }) => index)

    if (idxsDelAno.length === 0) return 0

    const ultimoIdx = idxsDelAno[idxsDelAno.length - 1]
    return flujoTodos[ultimoIdx] || 0
  }

  // Calcular totales para tarjetas resumen
  const calcularTotalesAno = (ano, mesesArr, flujoTodos) => {
    const idxsParaAno = mesesArr
      .map((m, i) => ({ index: i, month: m }))
      .filter(({ month }) => month.year === ano)
      .map(({ index }) => index)

    const totalIngConfig = { categorias: [], tipo: 'income', esTotalIngresos: true }
    const totalEgConfig = { categorias: [], tipo: 'expense', esTotalEgresos: true }

    const ingValores = calcularValoresFila(totalIngConfig)
    const egValores = calcularValoresFila(totalEgConfig)

    const ingAno = idxsParaAno.reduce((sum, idx) => sum + (ingValores[idx] || 0), 0)
    const egAno = idxsParaAno.reduce((sum, idx) => sum + (egValores[idx] || 0), 0)
    const fcAno = calcularFlujoCajaAno(ano, mesesArr, flujoTodos)

    return { ingAno, egAno, fcAno }
  }

  // Pre-calcular datos de las tarjetas en useMemo para evitar stale closures
  // OPTIMIZADO: Solo recalcular cuando cambien las dependencias
  const datosTarjetas = useMemo(() => {
    if (!meses.length) return []

    // Precalcular flujo una sola vez
    const flujoTodos = calcularValoresFila({ calcular: 'flujo' })

    return anosDisponibles.slice(0, 4).map(ano => {
      const idxsParaAno = meses
        .map((m, i) => ({ index: i, month: m }))
        .filter(({ month }) => month.year === ano)
        .map(({ index }) => index)

      const ingValores = calcularValoresFila({ categorias: [], tipo: 'income', esTotalIngresos: true })
      const egValores = calcularValoresFila({ categorias: [], tipo: 'expense', esTotalEgresos: true })

      const ingAno = idxsParaAno.reduce((sum, idx) => sum + (ingValores[idx] || 0), 0)
      const egAno = idxsParaAno.reduce((sum, idx) => sum + (egValores[idx] || 0), 0)

      const ultimoIdx = idxsParaAno[idxsParaAno.length - 1]
      const fcAno = ultimoIdx !== undefined ? flujoTodos[ultimoIdx] || 0 : 0

      return { ano, ingAno, egAno, fcAno }
    })
  }, [anosDisponibles, meses, transactions])

  // Flujo de Caja Total General = valor del ultimo mes disponible
  // OPTIMIZADO: Memoizado para evitar recálculos
  const flujoCaja = useMemo(() => {
    if (!meses.length) return 0
    const flujoTodos = calcularValoresFila({ calcular: 'flujo' })
    const val = flujoTodos[meses.length - 1] || 0
    return val
  }, [meses, transactions])

  // Totales generales
  // OPTIMIZADO: Memoizado para evitar recálculos
  // IMPORTANTE: Debe estar ANTES de los retornos condicionales (Reglas de Hooks)
  const totalesGenerales = useMemo(() => {
    const totalIngConfig = { categorias: [], tipo: 'income', esTotalIngresos: true }
    const totalEgConfig = { categorias: [], tipo: 'expense', esTotalEgresos: true }
    return {
      totalIngresos: calcularAcumulado(totalIngConfig),
      totalEgresos: calcularAcumulado(totalEgConfig)
    }
  }, [mesesIndices, meses, transactions, selectedYear])

  if (loading) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="w-16 h-16 border-4 border-accent-primary border-t-transparent rounded-full animate-spin"></div>
      </div>
    )
  }

  if (!transactions.length) {
    return (
      <div className="space-y-6 animate-in fade-in duration-500">
        <div>
          <h1 className="text-3xl font-bold tracking-tight text-white">Consolidado</h1>
          <p className="text-slate-400 mt-1">
            Cuadro consolidado de ingresos y egresos - Conciliación de cuentas
          </p>
        </div>
        <div className="glass-card rounded-2xl p-12 border border-white/10 text-center">
          <p className="text-slate-400 text-lg">No hay transacciones registradas aún.</p>
          <p className="text-slate-500 text-sm mt-2">Agrega transacciones para ver el consolidado.</p>
        </div>
      </div>
    )
  }

  return (
    <div className="space-y-6 animate-in fade-in duration-500">
      {/* Header */}
      <div className="flex flex-col md:flex-row md:items-center justify-between gap-4">
        <div>
          <h1 className="text-3xl font-bold tracking-tight text-white">Consolidado</h1>
          <p className="text-slate-400 mt-1">
            Cuadro consolidado de ingresos y egresos - Conciliación de cuentas
          </p>
          <p className="text-emerald-400 text-sm mt-2 font-semibold">
            👤 {userProfile?.full_name || userProfile?.email || 'Cargando usuario...'}
          </p>
        </div>

        <div className="flex items-center gap-3">
          <div className="flex items-center gap-2 bg-white/5 border border-white/10 rounded-xl px-4 py-2">
            <span className="text-xs font-semibold text-slate-500 uppercase">Año:</span>
            <select
              value={selectedYear}
              onChange={(e) => setSelectedYear(e.target.value)}
              className="bg-transparent text-sm text-white focus:outline-none cursor-pointer"
            >
              <option value="todos" className="bg-[#010101]">Todos</option>
              {anosDisponibles.map(ano => (
                <option key={ano} value={ano} className="bg-[#010101]">
                  {ano}
                </option>
              ))}
            </select>
          </div>
        </div>
      </div>

      {/* Summary Cards */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-4">
        {datosTarjetas.map(({ ano, ingAno, egAno, fcAno }) => {
          return (
            <div
              key={ano}
              className={`glass-card rounded-2xl p-6 border border-white/10 ${ano === Number(selectedYear) ? 'bg-white/10' : ''
                }`}
            >
              <p className="text-xs text-slate-400 font-semibold uppercase tracking-wider">
                {ano}
              </p>
              <div className="mt-2 space-y-1">
                <p className="text-sm text-emerald-400">
                  ↑ {formatCurrency(ingAno)}
                </p>
                <p className="text-sm text-red-400">
                  ↓ {formatCurrency(egAno)}
                </p>
                <p className={`text-lg font-bold ${fcAno >= 0 ? 'text-emerald-400' : 'text-red-400'}`}>
                  Flujo: {formatCurrency(fcAno)}
                </p>
              </div>
            </div>
          )
        })}

        {/* Total General */}
        <div className="glass-card rounded-2xl p-6 border border-accent-primary/30 bg-gradient-to-br from-accent-primary/10 to-accent-secondary/5">
          <p className="text-xs text-slate-400 font-semibold uppercase tracking-wider">
            Total General
          </p>
          <div className="mt-2 space-y-1">
            <p className="text-sm text-emerald-400">
              ↑ {formatCurrency(totalesGenerales.totalIngresos)}
            </p>
            <p className="text-sm text-red-400">
              ↓ {formatCurrency(totalesGenerales.totalEgresos)}
            </p>
            <p className={`text-lg font-bold ${flujoCaja >= 0 ? 'text-emerald-400' : 'text-red-400'}`}>
              Flujo: {formatCurrency(flujoCaja)}
            </p>
          </div>
        </div>
      </div>

      {/* Data Table - Desktop */}
      <div className="hidden md:block">
        <div className="glass-card rounded-2xl border border-white/10 overflow-hidden">
          <div className="p-6 border-b border-white/10">
            <h2 className="text-lg font-bold text-white">
              Conciliación de Cuentas
            </h2>
            <p className="text-xs text-slate-400 mt-1">
              {mesesFiltrados.length} meses | {selectedYear === 'todos' ? 'Todos los años' : `Año ${selectedYear}`} | {transactions.length} transacciones
            </p>
          </div>

          <div className="overflow-x-auto">
            <table className="w-full">
              <thead className="bg-white/5">
                <tr>
                  <th className="px-4 py-3 text-left text-xs font-semibold text-slate-400 uppercase tracking-wider sticky left-0 bg-[#010101] min-w-[350px]">
                    Concepto
                  </th>
                  {mesesFiltrados.map((mes, idx) => (
                    <th
                      key={idx}
                      className="px-3 py-3 text-right text-[10px] font-semibold text-slate-400 uppercase tracking-wider min-w-[80px] whitespace-nowrap"
                    >
                      {mes.label}
                    </th>
                  ))}
                  <th className="px-4 py-3 text-right text-xs font-semibold text-emerald-400 uppercase tracking-wider min-w-[120px] whitespace-nowrap bg-white/5">
                    Acumulado
                  </th>
                </tr>
              </thead>
              <tbody className="divide-y divide-white/5">
                {Object.entries(FILAS_CONSOLIDADO).map(([key, seccion]) =>
                  renderSectionRow(key, seccion)
                )}
              </tbody>
            </table>
          </div>
        </div>
      </div>

      {/* Mobile Cards View */}
      <div className="md:hidden space-y-4">
        {/* Section selector */}
        <div className="flex gap-2 overflow-x-auto pb-2 scrollbar-hide">
          {Object.entries(FILAS_CONSOLIDADO).map(([key, seccion]) => (
            <button
              key={key}
              onClick={() => {
                setCollapsedSections(prev => {
                  const newState = {}
                  Object.keys(FILAS_CONSOLIDADO).forEach(k => {
                    newState[k] = k !== key
                  })
                  return newState
                })
              }}
              className={`flex-shrink-0 px-4 py-2 rounded-xl text-xs font-bold uppercase transition-all ${!collapsedSections[key]
                ? 'bg-accent-primary text-white shadow-lg shadow-indigo-500/20'
                : 'bg-white/5 text-slate-400 border border-white/10'
                }`}
            >
              {seccion.titulo}
            </button>
          ))}
        </div>

        {/* Expanded sections */}
        {Object.entries(FILAS_CONSOLIDADO).map(([key, seccion]) => {
          if (collapsedSections[key]) return null

          return (
            <div key={key} className="space-y-3">
              {/* Section header */}
              <div className="flex items-center gap-2 px-1">
                <h3 className="text-sm font-bold text-accent-primary uppercase tracking-wider">
                  {seccion.titulo}
                </h3>
                <div className="flex-1 h-px bg-white/10"></div>
              </div>

              {/* Rows as cards */}
              <div className="space-y-2">
                {seccion.filas.map(fila => {
                  const valores = getValoresFila(fila)
                  const acumulado = calcularAcumulado(fila)

                  return (
                    <div key={fila.label} className="glass-card rounded-xl p-4 border border-white/10">
                      <div className="flex items-center justify-between mb-3">
                        <span className="text-xs font-medium text-slate-300 flex-1">{fila.label}</span>
                        <span className={`text-sm font-bold font-mono ${acumulado < 0 ? 'text-red-400' : 'text-emerald-400'}`}>
                          {acumulado === 0 ? '-' : formatCurrency(acumulado)}
                        </span>
                      </div>
                      {/* Monthly values as compact pills */}
                      <div className="flex gap-1.5 overflow-x-auto pb-1 scrollbar-hide">
                        {valores.map((valor, idx) => (
                          <div
                            key={idx}
                            className={`flex-shrink-0 flex flex-col items-center px-2 py-1.5 rounded-lg min-w-[60px] ${valor === 0 ? 'bg-white/5' : valor < 0 ? 'bg-red-500/10' : 'bg-white/10'
                              }`}
                          >
                            <span className="text-[9px] text-slate-500 font-medium">{mesesFiltrados[idx]?.label}</span>
                            <span className={`text-[10px] font-mono font-semibold mt-0.5 ${valor === 0 ? 'text-slate-600' : valor < 0 ? 'text-red-400' : 'text-white'
                              }`}>
                              {valor === 0 ? '-' : formatCell(valor)}
                            </span>
                          </div>
                        ))}
                      </div>
                    </div>
                  )
                })}

                {/* Total row */}
                {seccion.total && (() => {
                  const valores = getValoresFila({
                    label: seccion.total,
                    categorias: [],
                    tipo: key === 'ingresos' ? 'income' : 'expense',
                    esTotalIngresos: key === 'ingresos',
                    esTotalEgresos: key === 'egresos',
                  })
                  const acumulado = calcularAcumulado({
                    label: seccion.total,
                    categorias: [],
                    tipo: key === 'ingresos' ? 'income' : 'expense',
                    esTotalIngresos: key === 'ingresos',
                    esTotalEgresos: key === 'egresos',
                  })

                  return (
                    <div className="glass-card rounded-xl p-4 border-2 border-accent-primary/30 bg-gradient-to-br from-accent-primary/10 to-accent-secondary/5">
                      <div className="flex items-center justify-between">
                        <span className="text-xs font-bold text-white">{seccion.total}</span>
                        <span className={`text-base font-bold font-mono ${acumulado < 0 ? 'text-red-400' : 'text-emerald-400'}`}>
                          {acumulado === 0 ? '-' : formatCurrency(acumulado)}
                        </span>
                      </div>
                    </div>
                  )
                })()}
              </div>
            </div>
          )
        })}
      </div>

      {/* Legend */}
      <div className="glass-card rounded-2xl p-4 border border-white/10">
        <div className="flex flex-wrap gap-4 text-xs">
          <div className="flex items-center gap-2">
            <div className="w-3 h-3 bg-emerald-400 rounded-sm"></div>
            <span className="text-slate-400">Ingresos / Positivo</span>
          </div>
          <div className="flex items-center gap-2">
            <div className="w-3 h-3 bg-red-400 rounded-sm"></div>
            <span className="text-slate-400">Egresos / Negativo</span>
          </div>
          <div className="flex items-center gap-2">
            <div className="w-3 h-3 bg-slate-600 rounded-sm"></div>
            <span className="text-slate-400">Sin movimiento</span>
          </div>
          <div className="ml-auto">
            <button
              onClick={() => setShowDebug(!showDebug)}
              className="px-3 py-1 rounded-lg bg-white/5 border border-white/10 text-slate-400 hover:text-white hover:bg-white/10 transition-colors"
            >
              {showDebug ? 'Ocultar Debug' : 'Mostrar Debug'}
            </button>
          </div>
        </div>
      </div >

      {/* Debug Panel */}
      {
        showDebug && (
          <div className="glass-card rounded-2xl border border-yellow-500/30 overflow-hidden">
            <div className="p-4 border-b border-white/10 bg-yellow-500/10">
              <h3 className="text-sm font-bold text-yellow-400">🔍 Panel de Debug - Categorías NO Mapeadas</h3>
              <p className="text-xs text-slate-400 mt-1">
                Estas categorías de transacciones NO están siendo incluidas en el consolidado
              </p>
            </div>

            <div className="p-4 space-y-4">
              {/* Unmapped transactions */}
              <div>
                <h4 className="text-xs font-semibold text-slate-400 uppercase mb-2">
                  Transacciones sin mapeo ({transaccionesNoMapeadas.length} categorías)
                </h4>
                {transaccionesNoMapeadas.length === 0 ? (
                  <p className="text-sm text-emerald-400">✅ Todas las transacciones están correctamente mapeadas.</p>
                ) : (
                  <div className="overflow-x-auto">
                    <table className="w-full text-sm">
                      <thead className="bg-white/5">
                        <tr>
                          <th className="px-3 py-2 text-left text-xs font-semibold text-slate-400">Tipo</th>
                          <th className="px-3 py-2 text-left text-xs font-semibold text-slate-400">Categoría</th>
                          <th className="px-3 py-2 text-right text-xs font-semibold text-slate-400">Transacciones</th>
                          <th className="px-3 py-2 text-right text-xs font-semibold text-slate-400">Total</th>
                        </tr>
                      </thead>
                      <tbody className="divide-y divide-white/5">
                        {transaccionesNoMapeadas.map((item, idx) => (
                          <tr key={idx} className="hover:bg-white/5">
                            <td className="px-3 py-2">
                              <span className={`text-xs px-2 py-0.5 rounded ${item.type === 'income' ? 'bg-emerald-500/20 text-emerald-400' : 'bg-red-500/20 text-red-400'}`}>
                                {item.type === 'income' ? 'Ingreso' : 'Egreso'}
                              </span>
                            </td>
                            <td className="px-3 py-2 text-slate-300 font-mono text-xs">{item.category}</td>
                            <td className="px-3 py-2 text-right text-white">{item.count}</td>
                            <td className={`px-3 py-2 text-right font-mono text-xs ${item.total < 0 ? 'text-red-400' : 'text-emerald-400'}`}>
                              {formatCurrency(item.total)}
                            </td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>
                )}
              </div>

              {/* All categories in transactions */}
              <div>
                <h4 className="text-xs font-semibold text-slate-400 uppercase mb-2">
                  Todas las categorías en transacciones ({categoriasEnTransacciones.length})
                </h4>
                <div className="flex flex-wrap gap-1">
                  {categoriasEnTransacciones.map((cat, idx) => {
                    const [tipo, nombre] = cat.split('|')
                    return (
                      <span
                        key={idx}
                        className={`text-[10px] px-2 py-0.5 rounded font-mono ${tipo === 'income' ? 'bg-emerald-500/20 text-emerald-400' : 'bg-red-500/20 text-red-400'}`}
                      >
                        {nombre}
                      </span>
                    )
                  })}
                </div>
              </div>
            </div>
          </div>
        )
      }
    </div >
  )
}

export default ConsolidadoPage
