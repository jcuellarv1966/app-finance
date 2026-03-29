import { useState, useEffect } from 'react'
import { XCircle, CheckCircle2 } from 'lucide-react'

const TransactionModal = ({ isOpen, onClose, onSubmit, categories, initialData }) => {
  const [formData, setFormData] = useState({
    type: 'expense',
    amount: '',
    name: '',
    category: '',
    subcategory: '',
    date: new Date().toISOString().split('T')[0],
    frequency: 'once',
    notes: ''
  })

  useEffect(() => {
    if (initialData) {
      setFormData(initialData)
    } else {
      setFormData(prev => ({ ...prev, category: categories.expense[0] }))
    }
  }, [initialData, categories])

  if (!isOpen) return null

  const handleSubmit = (e) => {
    e.preventDefault()
    onSubmit({ ...formData, amount: parseFloat(formData.amount) })
    onClose()
  }

  const handleChange = (e) => {
    const { id, value } = e.target
    setFormData(prev => {
      const newData = { ...prev, [id]: value }
      if (id === 'type') {
        newData.category = categories[value][0]
      }
      return newData
    })
  }

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60 backdrop-blur-sm animate-in fade-in duration-300">
      <div className="glass-card w-full max-w-xl rounded-3xl p-8 shadow-2xl relative border-white/10">
        <button 
          onClick={onClose}
          className="absolute top-6 right-6 text-slate-500 hover:text-white transition-colors"
        >
          <XCircle size={28} />
        </button>

        <h2 className="text-2xl font-bold mb-8 flex items-center gap-3">
          <CheckCircle2 className="text-accent-primary" />
          {initialData ? 'Editar Registro' : 'Nuevo Registro'}
        </h2>

        <form onSubmit={handleSubmit} className="space-y-6">
          <div className="grid grid-cols-2 gap-4">
            <div className="space-y-2">
              <label className="text-xs font-semibold text-slate-500 uppercase tracking-wider">Tipo</label>
              <select 
                id="type"
                value={formData.type}
                onChange={handleChange}
                className="glass-input w-full"
                required
              >
                <option value="income">Ingreso</option>
                <option value="expense">Gasto</option>
              </select>
            </div>
            <div className="space-y-2">
              <label className="text-xs font-semibold text-slate-500 uppercase tracking-wider">Importe (€)</label>
              <input 
                id="amount"
                type="number"
                step="0.01"
                value={formData.amount}
                onChange={handleChange}
                className="glass-input w-full"
                placeholder="0.00"
                required
              />
            </div>
          </div>

          <div className="space-y-2">
            <label className="text-xs font-semibold text-slate-500 uppercase tracking-wider">Nombre / Concepto</label>
            <input 
              id="name"
              type="text"
              value={formData.name}
              onChange={handleChange}
              className="glass-input w-full"
              placeholder="Ej. Alquiler, Sueldo..."
              required
            />
          </div>

          <div className="grid grid-cols-2 gap-4">
            <div className="space-y-2">
              <label className="text-xs font-semibold text-slate-500 uppercase tracking-wider">Categoría</label>
              <select 
                id="category"
                value={formData.category}
                onChange={handleChange}
                className="glass-input w-full"
                required
              >
                {categories[formData.type].map(cat => (
                  <option key={cat} value={cat}>{cat}</option>
                ))}
              </select>
            </div>
            <div className="space-y-2">
              <label className="text-xs font-semibold text-slate-500 uppercase tracking-wider">Subcategoría</label>
              <input 
                id="subcategory"
                type="text"
                value={formData.subcategory}
                onChange={handleChange}
                className="glass-input w-full"
                placeholder="Opcional"
              />
            </div>
          </div>

          <div className="grid grid-cols-2 gap-4">
            <div className="space-y-2">
              <label className="text-xs font-semibold text-slate-500 uppercase tracking-wider">Fecha</label>
              <input 
                id="date"
                type="date"
                value={formData.date}
                onChange={handleChange}
                className="glass-input w-full"
                required
              />
            </div>
            <div className="space-y-2">
              <label className="text-xs font-semibold text-slate-500 uppercase tracking-wider">Frecuencia</label>
              <select 
                id="frequency"
                value={formData.frequency}
                onChange={handleChange}
                className="glass-input w-full"
              >
                <option value="once">Una vez</option>
                <option value="daily">Diario</option>
                <option value="weekly">Semanal</option>
                <option value="monthly">Mensual</option>
                <option value="yearly">Anual</option>
              </select>
            </div>
          </div>

          <div className="space-y-2">
            <label className="text-xs font-semibold text-slate-500 uppercase tracking-wider">Notas</label>
            <textarea 
              id="notes"
              rows="3"
              value={formData.notes}
              onChange={handleChange}
              className="glass-input w-full resize-none"
              placeholder="Detalles adicionales..."
            />
          </div>

          <div className="flex gap-4 pt-4">
            <button 
              type="button"
              onClick={onClose}
              className="flex-1 py-4 px-6 rounded-2xl border border-white/10 text-slate-400 font-bold hover:bg-white/5 transition-all"
            >
              Cancelar
            </button>
            <button 
              type="submit"
              className="flex-1 py-4 px-6 rounded-2xl bg-accent-primary text-white font-bold hover:bg-accent-secondary transition-all shadow-lg shadow-indigo-500/20"
            >
              Guardar Registro
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default TransactionModal
