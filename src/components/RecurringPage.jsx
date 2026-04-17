import React, { useState, Fragment } from 'react'
import { Plus, Search, Calendar, Edit3, Trash2, Filter, ArrowRight, ChevronDown, ChevronRight } from 'lucide-react'
import { formatCurrency } from '../utils/format'

const RecurringPage = ({ transactions, onDelete, onEdit, onAdd, categories }) => {
  const [search, setSearch] = useState('')
  const [typeFilter, setTypeFilter] = useState('expense') // Default to 'expense' as requested
  const [catFilter, setCatFilter] = useState('all')
  const [expandedCats, setExpandedCats] = useState({}) // Object to track expanded state

  const recurringTransactions = transactions.filter(t => t.frequency !== 'once')

  // Filtering
  const filtered = recurringTransactions
    .filter(t => {
      const matchesSearch = t.name.toLowerCase().includes(search.toLowerCase())
      const matchesType = typeFilter === 'all' || t.type === typeFilter
      const matchesCat = catFilter === 'all' || t.category === catFilter
      return matchesSearch && matchesType && matchesCat
    })
    .sort((a,b) => new Date(b.date) - new Date(a.date))

  // Projection Calculations
  const calculateAnnual = (t) => {
    const amt = t.amount
    if (t.frequency === 'daily') return amt * 365
    if (t.frequency === 'weekly') return amt * 52
    if (t.frequency === 'monthly') return amt * 12
    if (t.frequency === 'yearly') return amt
    return 0
  }

  const projectedAnnual = recurringTransactions
    .filter(t => t.type === 'expense')
    .reduce((sum, t) => sum + calculateAnnual(t), 0)

  const projectedMonthly = projectedAnnual / 12

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <header className="flex justify-between items-end">
        <div>
          <h2 className="text-3xl font-bold flex items-center gap-3">
            <Calendar className="text-accent-secondary" size={32} />
            Pagos Recurrentes
          </h2>
          <p className="text-slate-400 mt-1">Gestión de suscripciones y facturas periódicas</p>
        </div>
        <button 
          onClick={onAdd}
          className="flex items-center gap-2 bg-accent-secondary hover:bg-violet-700 px-4 py-2 rounded-xl text-sm font-bold whitespace-nowrap transition-all shadow-lg shadow-violet-500/20 active:scale-95"
        >
          <Plus size={18} />
          Nuevo Recurrente
        </button>
      </header>

      {/* Projection Cards */}
      <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
        <div className="glass-card p-6 rounded-3xl border-l-4 border-l-accent-secondary">
          <span className="text-slate-500 text-xs font-bold uppercase tracking-wider">Compromiso Mensual Proyectado (Gastos)</span>
          <div className="text-3xl font-bold mt-2 text-white">
            {formatCurrency(projectedMonthly)}
          </div>
        </div>
        <div className="glass-card p-6 rounded-3xl border-l-4 border-l-accent-secondary">
          <span className="text-slate-500 text-xs font-bold uppercase tracking-wider">Compromiso Anual Proyectado (Gastos)</span>
          <div className="text-3xl font-bold mt-2 text-white">
            {formatCurrency(projectedAnnual)}
          </div>
        </div>
      </div>

      {/* Category Summary Table */}
      <div className="glass-card rounded-3xl p-6 lg:p-8 space-y-6 border border-white/5 bg-gradient-to-br from-white/[0.02] to-transparent">
        <div className="flex items-center justify-between">
          <div>
            <h3 className="text-lg font-bold text-white flex items-center gap-2">
              <Filter className="text-accent-secondary" size={20} />
              Resumen por Categoría (Gastos Proyectados)
            </h3>
            <p className="text-xs text-slate-500 mt-1">Impacto mensual y anual según recurrencia</p>
          </div>
        </div>

        <div className="overflow-x-auto">
          <table className="w-full text-left">
            <thead>
              <tr className="border-b border-white/10 text-slate-500 text-[10px] font-bold uppercase tracking-wider">
                <th className="px-2 py-3">Categoría de Gasto</th>
                <th className="px-2 py-3 text-right">Cant.</th>
                <th className="px-2 py-3 text-right">Mensual Proyectado</th>
                <th className="px-2 py-3 text-right">Anual Proyectado</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/5">
              {(() => {
                const categoryImpact = {}
                recurringTransactions
                  .filter(t => t.type === 'expense')
                  .forEach(t => {
                    if (!categoryImpact[t.category]) {
                      categoryImpact[t.category] = { count: 0, annual: 0 }
                    }
                    categoryImpact[t.category].count++
                    categoryImpact[t.category].annual += calculateAnnual(t)
                  })

                const sortedCategories = Object.entries(categoryImpact).sort((a, b) => a[0].localeCompare(b[0], 'es'))

                if (sortedCategories.length === 0) {
                  return (
                    <tr>
                      <td colSpan="4" className="py-8 text-center text-slate-500 text-sm">
                        No hay gastos recurrentes registrados.
                      </td>
                    </tr>
                  )
                }

                return sortedCategories.map(([categoria, info]) => (
                  <tr key={`sum-${categoria}`} className="hover:bg-white/[0.02] transition-colors group">
                    <td className="px-2 py-4">
                      <span className="text-sm font-medium text-slate-300 group-hover:text-white transition-colors">{categoria}</span>
                    </td>
                    <td className="px-2 py-4 text-right">
                      <span className="text-xs text-slate-500 font-mono">{info.count}</span>
                    </td>
                    <td className="px-2 py-4 text-right font-bold text-slate-200">
                      {formatCurrency(info.annual / 12)}
                    </td>
                    <td className="px-2 py-4 text-right font-bold text-expense">
                      {formatCurrency(info.annual)}
                    </td>
                  </tr>
                ))
              })()}
            </tbody>
          </table>
        </div>
      </div>

      {/* Filter Section */}
      <div className="glass-card rounded-3xl p-8 space-y-6">
        <div className="grid grid-cols-1 lg:grid-cols-4 gap-4">
          <div className="relative lg:col-span-2">
            <Search className="absolute left-4 top-1/2 -translate-y-1/2 text-slate-500" size={18} />
            <input 
              type="text"
              placeholder="Buscar por nombre..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="glass-input w-full pl-12"
            />
          </div>
          
          <select 
            value={typeFilter}
            onChange={(e) => setTypeFilter(e.target.value)}
            className="glass-input"
          >
            <option value="all">Todos los Tipos</option>
            <option value="income">Solo Ingresos</option>
            <option value="expense">Solo Gastos</option>
          </select>

          <select 
            value={catFilter}
            onChange={(e) => setCatFilter(e.target.value)}
            className="glass-input"
          >
            <option value="all">Todas las Categorías</option>
            {categories.expense.map(c => (
              <option key={`exp-${c}`} value={c}>{c}</option>
            ))}
          </select>
        </div>

        <div className="overflow-x-auto">
          <table className="w-full text-left">
            <thead>
              <tr className="border-b border-white/5 text-slate-500 text-xs font-bold uppercase tracking-wider">
                <th className="px-4 py-4">Frecuencia</th>
                <th className="px-4 py-4">Nombre</th>
                <th className="px-4 py-4">Categoría</th>
                <th className="px-4 py-4 text-right">Importe</th>
                <th className="px-4 py-4 text-right">Acciones</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/5">
              {(() => {
                // Group transactions by category
                const groups = {}
                filtered.forEach(t => {
                  if (!groups[t.category]) groups[t.category] = []
                  groups[t.category].push(t)
                })

                // Sort category names alphabetically
                const sortedCatNames = Object.keys(groups).sort((a, b) => a.localeCompare(b, 'es'))

                if (sortedCatNames.length === 0) {
                  return (
                    <tr>
                      <td colSpan="5" className="py-20 text-center text-slate-500">
                        No se encontraron recurrentes con los criterios actuales.
                      </td>
                    </tr>
                  )
                }

                return sortedCatNames.map(catName => {
                  const isExpanded = expandedCats[catName] === true // Default to false

                  return (
                    <Fragment key={`group-${catName}`}>
                      {/* Category Header Row */}
                      <tr
                        className="bg-white/5 cursor-pointer hover:bg-white/10 transition-colors"
                        onClick={() => setExpandedCats(prev => ({ ...prev, [catName]: !isExpanded }))}
                      >
                        <td colSpan="5" className="px-4 py-2">
                          <div className="flex items-center gap-2">
                            {isExpanded ? <ChevronDown size={14} className="text-accent-secondary" /> : <ChevronRight size={14} className="text-accent-secondary" />}
                            <span className="text-[10px] font-black text-accent-secondary uppercase tracking-widest">
                              {catName}
                            </span>
                            <span className="text-[9px] text-slate-500 font-bold ml-2">
                              ({groups[catName].length} items)
                            </span>
                          </div>
                        </td>
                      </tr>
                      {/* Transactions in this category, sorted by name */}
                      {isExpanded && groups[catName]
                        .sort((a, b) => a.name.localeCompare(b.name, 'es'))
                        .map(t => (
                          <tr key={t.id} className="group hover:bg-white/[0.02] transition-colors">
                            <td className="px-4 py-4">
                              <span className="bg-white/5 border border-white/10 px-3 py-1 rounded-lg text-xs font-bold text-slate-300 flex items-center w-fit gap-2">
                                <ArrowRight size={12} className="text-accent-secondary" />
                                {t.frequency}
                              </span>
                            </td>
                            <td className="px-4 py-4 font-semibold text-slate-100">{t.name}</td>
                            <td className="px-4 py-4 text-sm text-slate-400">{t.category}</td>
                            <td className={`px-4 py-4 text-right font-bold ${t.type === 'income' ? 'text-income' : 'text-expense'}`}>
                              {formatCurrency(t.amount)}
                            </td>
                            <td className="px-4 py-4 text-right">
                              <div className="flex justify-end gap-2 transition-opacity">
                                <button
                                  onClick={() => onEdit(t)}
                                  className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all shadow-xl"
                                >
                                  <Edit3 size={16} />
                                </button>
                                <button
                                  onClick={() => onDelete(t.id)}
                                  className="p-2 bg-red-500/10 hover:bg-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all shadow-xl"
                                >
                                  <Trash2 size={16} />
                                </button>
                              </div>
                            </td>
                          </tr>
                        ))}
                    </Fragment>
                  )
                })
              })()}
            </tbody>
          </table>
          
          {filtered.length === 0 && (
            <div className="py-20 text-center text-slate-500">
              No se encontraron recurrentes con los criterios actuales.
            </div>
          )}
        </div>
      </div>
    </div>
  )
}

export default RecurringPage
