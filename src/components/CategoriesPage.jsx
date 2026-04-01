import { useState } from 'react'
import { Plus, Search, Edit3, Trash2, Tag, TrendingUp, TrendingDown } from 'lucide-react'

const CategoriesPage = ({ categories, onAddCategory, onDeleteCategory, onEditCategory }) => {
  const [filter, setFilter] = useState('all') // 'all', 'income', 'expense'
  const [search, setSearch] = useState('')
  const [isModalOpen, setIsModalOpen] = useState(false)
  const [editingCategory, setEditingCategory] = useState(null)
  const [formData, setFormData] = useState({
    name: '',
    type: 'expense',
    icon: ''
  })

  // Filtrar categorías
  const filteredCategories = {
    income: categories.income.filter(cat =>
      cat.toLowerCase().includes(search.toLowerCase())
    ),
    expense: categories.expense.filter(cat =>
      cat.toLowerCase().includes(search.toLowerCase())
    )
  }

  const handleOpenModal = (category = null, type = 'expense') => {
    if (category) {
      setEditingCategory(category)
      setFormData({ name: category, type, icon: '' })
    } else {
      setEditingCategory(null)
      setFormData({ name: '', type, icon: '' })
    }
    setIsModalOpen(true)
  }

  const handleSubmit = (e) => {
    e.preventDefault()
    if (editingCategory) {
      onEditCategory(editingCategory, formData.name, formData.type)
    } else {
      onAddCategory(formData.name, formData.type)
    }
    setIsModalOpen(false)
    setFormData({ name: '', type: 'expense', icon: '' })
  }

  const handleDelete = (category, type) => {
    if (confirm(`¿Estás seguro de eliminar la categoría "${category}"?`)) {
      onDeleteCategory(category, type)
    }
  }

  const displayCategories = filter === 'all'
    ? [...filteredCategories.income, ...filteredCategories.expense]
    : filteredCategories[filter]

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <header className="flex justify-between items-end">
        <div>
          <h2 className="text-3xl font-bold flex items-center gap-3">
            <Tag className="text-accent-primary" size={32} />
            Gestión de Categorías
          </h2>
          <p className="text-slate-400 mt-1">Organiza tus transacciones por categorías personalizadas</p>
        </div>
        <button
          onClick={() => handleOpenModal(null, 'expense')}
          className="flex items-center gap-2 bg-accent-primary hover:bg-accent-secondary px-4 py-2 rounded-xl text-sm font-bold whitespace-nowrap transition-all shadow-lg shadow-indigo-500/20 active:scale-95"
        >
          <Plus size={18} />
          Nueva Categoría
        </button>
      </header>

      {/* Filtros */}
      <div className="glass-card rounded-3xl p-6">
        <div className="flex flex-col md:flex-row justify-between gap-4">
          <div className="flex gap-2">
            <button
              onClick={() => setFilter('all')}
              className={`px-4 py-2 rounded-xl font-bold transition-all ${filter === 'all'
                  ? 'bg-accent-primary text-white'
                  : 'bg-white/5 text-slate-400 hover:bg-white/10'
                }`}
            >
              Todas
            </button>
            <button
              onClick={() => setFilter('income')}
              className={`px-4 py-2 rounded-xl font-bold transition-all flex items-center gap-2 ${filter === 'income'
                  ? 'bg-emerald-500 text-white'
                  : 'bg-white/5 text-slate-400 hover:bg-white/10'
                }`}
            >
              <TrendingUp size={18} />
              Ingresos
            </button>
            <button
              onClick={() => setFilter('expense')}
              className={`px-4 py-2 rounded-xl font-bold transition-all flex items-center gap-2 ${filter === 'expense'
                  ? 'bg-rose-500 text-white'
                  : 'bg-white/5 text-slate-400 hover:bg-white/10'
                }`}
            >
              <TrendingDown size={18} />
              Gastos
            </button>
          </div>

          <div className="relative flex-1 max-w-md">
            <Search className="absolute left-4 top-1/2 -translate-y-1/2 text-slate-500" size={18} />
            <input
              type="text"
              placeholder="Buscar categoría..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="glass-input w-full pl-12"
            />
          </div>
        </div>
      </div>

      {/* Tabla de Categorías */}
      <div className="glass-card rounded-3xl p-8">
        <div className="overflow-x-auto">
          <table className="w-full text-left">
            <thead>
              <tr className="border-b border-white/5 text-slate-500 text-xs font-bold uppercase tracking-wider">
                <th className="px-4 py-4">Nombre</th>
                <th className="px-4 py-4">Tipo</th>
                <th className="px-4 py-4 text-right">Acciones</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-white/5">
              {filter === 'all' && filteredCategories.income.map(cat => (
                <tr key={`income-${cat}`} className="group hover:bg-white/[0.02] transition-colors">
                  <td className="px-4 py-4 font-semibold text-slate-100">{cat}</td>
                  <td className="px-4 py-4">
                    <span className="bg-emerald-500/10 text-emerald-400 border border-emerald-500/20 px-3 py-1 rounded-full text-[10px] font-bold flex items-center gap-1 w-fit">
                      <TrendingUp size={12} />
                      Ingreso
                    </span>
                  </td>
                  <td className="px-4 py-4 text-right">
                    <div className="flex justify-end gap-2 transition-opacity">
                      <button
                        onClick={() => handleOpenModal(cat, 'income')}
                        className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all"
                      >
                        <Edit3 size={16} />
                      </button>
                      <button
                        onClick={() => handleDelete(cat, 'income')}
                        className="p-2 bg-red-500/10 hover:bg-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all"
                      >
                        <Trash2 size={16} />
                      </button>
                    </div>
                  </td>
                </tr>
              ))}
              {filter === 'all' && filteredCategories.expense.map(cat => (
                <tr key={`expense-${cat}`} className="group hover:bg-white/[0.02] transition-colors">
                  <td className="px-4 py-4 font-semibold text-slate-100">{cat}</td>
                  <td className="px-4 py-4">
                    <span className="bg-rose-500/10 text-rose-400 border border-rose-500/20 px-3 py-1 rounded-full text-[10px] font-bold flex items-center gap-1 w-fit">
                      <TrendingDown size={12} />
                      Gasto
                    </span>
                  </td>
                  <td className="px-4 py-4 text-right">
                    <div className="flex justify-end gap-2 transition-opacity">
                      <button
                        onClick={() => handleOpenModal(cat, 'expense')}
                        className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all"
                      >
                        <Edit3 size={16} />
                      </button>
                      <button
                        onClick={() => handleDelete(cat, 'expense')}
                        className="p-2 bg-red-500/10 hover:bg-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all"
                      >
                        <Trash2 size={16} />
                      </button>
                    </div>
                  </td>
                </tr>
              ))}
              {filter === 'income' && filteredCategories.income.map(cat => (
                <tr key={`income-${cat}`} className="group hover:bg-white/[0.02] transition-colors">
                  <td className="px-4 py-4 font-semibold text-slate-100">{cat}</td>
                  <td className="px-4 py-4">
                    <span className="bg-emerald-500/10 text-emerald-400 border border-emerald-500/20 px-3 py-1 rounded-full text-[10px] font-bold flex items-center gap-1 w-fit">
                      <TrendingUp size={12} />
                      Ingreso
                    </span>
                  </td>
                  <td className="px-4 py-4 text-right">
                    <div className="flex justify-end gap-2 transition-opacity">
                      <button
                        onClick={() => handleOpenModal(cat, 'income')}
                        className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all"
                      >
                        <Edit3 size={16} />
                      </button>
                      <button
                        onClick={() => handleDelete(cat, 'income')}
                        className="p-2 bg-red-500/10 hover:bg-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all"
                      >
                        <Trash2 size={16} />
                      </button>
                    </div>
                  </td>
                </tr>
              ))}
              {filter === 'expense' && filteredCategories.expense.map(cat => (
                <tr key={`expense-${cat}`} className="group hover:bg-white/[0.02] transition-colors">
                  <td className="px-4 py-4 font-semibold text-slate-100">{cat}</td>
                  <td className="px-4 py-4">
                    <span className="bg-rose-500/10 text-rose-400 border border-rose-500/20 px-3 py-1 rounded-full text-[10px] font-bold flex items-center gap-1 w-fit">
                      <TrendingDown size={12} />
                      Gasto
                    </span>
                  </td>
                  <td className="px-4 py-4 text-right">
                    <div className="flex justify-end gap-2 transition-opacity">
                      <button
                        onClick={() => handleOpenModal(cat, 'expense')}
                        className="p-2 bg-white/5 hover:bg-white/10 rounded-lg text-slate-400 hover:text-white transition-all"
                      >
                        <Edit3 size={16} />
                      </button>
                      <button
                        onClick={() => handleDelete(cat, 'expense')}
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

          {displayCategories.length === 0 && (
            <div className="py-20 text-center text-slate-500">
              <Tag size={48} className="mx-auto mb-4 opacity-50" />
              <p>No se encontraron categorías que coincidan con la búsqueda.</p>
            </div>
          )}
        </div>
      </div>

      {/* Modal para agregar/editar categoría */}
      {isModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60 backdrop-blur-sm animate-in fade-in duration-300">
          <div className="glass-card w-full max-w-md rounded-3xl p-6 shadow-2xl relative border-white/10">
            <button
              onClick={() => setIsModalOpen(false)}
              className="absolute top-4 right-4 text-slate-500 hover:text-white transition-colors"
            >
              <Trash2 size={20} className="rotate-45" />
            </button>

            <h2 className="text-2xl font-bold mb-6">
              {editingCategory ? 'Editar Categoría' : 'Nueva Categoría'}
            </h2>

            <form onSubmit={handleSubmit} className="space-y-6">
              <div className="space-y-2">
                <label className="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                  Nombre de la Categoría
                </label>
                <input
                  type="text"
                  value={formData.name}
                  onChange={(e) => setFormData(prev => ({ ...prev, name: e.target.value }))}
                  className="glass-input w-full"
                  placeholder="Ej. Transporte, Sueldo..."
                  required
                  autoFocus
                />
              </div>

              <div className="space-y-2">
                <label className="text-xs font-semibold text-slate-500 uppercase tracking-wider">
                  Tipo
                </label>
                <div className="grid grid-cols-2 gap-3">
                  <button
                    type="button"
                    onClick={() => setFormData(prev => ({ ...prev, type: 'expense' }))}
                    className={`p-4 rounded-xl border font-bold transition-all flex items-center justify-center gap-2 ${formData.type === 'expense'
                        ? 'bg-rose-500/20 border-rose-500 text-rose-400'
                        : 'border-white/10 text-slate-400 hover:bg-white/5'
                      }`}
                  >
                    <TrendingDown size={20} />
                    Gasto
                  </button>
                  <button
                    type="button"
                    onClick={() => setFormData(prev => ({ ...prev, type: 'income' }))}
                    className={`p-4 rounded-xl border font-bold transition-all flex items-center justify-center gap-2 ${formData.type === 'income'
                        ? 'bg-emerald-500/20 border-emerald-500 text-emerald-400'
                        : 'border-white/10 text-slate-400 hover:bg-white/5'
                      }`}
                  >
                    <TrendingUp size={20} />
                    Ingreso
                  </button>
                </div>
              </div>

              <div className="flex gap-4 pt-4">
                <button
                  type="button"
                  onClick={() => setIsModalOpen(false)}
                  className="flex-1 py-3 px-4 rounded-xl border border-white/10 text-slate-400 font-bold hover:bg-white/5 transition-all"
                >
                  Cancelar
                </button>
                <button
                  type="submit"
                  className="flex-1 py-3 px-4 rounded-xl bg-accent-primary text-white font-bold hover:bg-accent-secondary transition-all shadow-lg shadow-indigo-500/20"
                >
                  {editingCategory ? 'Actualizar' : 'Guardar'}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  )
}

export default CategoriesPage
