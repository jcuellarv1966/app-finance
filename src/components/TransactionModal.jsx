import { useState, useEffect } from 'react'
import { XCircle, CheckCircle2, Calendar } from 'lucide-react'
import { getLocalDateString } from '../utils/format'

const TransactionModal = ({ isOpen, onClose, onSubmit, categories, initialData }) => {
  const CATEGORIA_INFRA = 'Habilitación de Infraestructura'

  const [formData, setFormData] = useState({
    type: 'expense',
    amount: '',
    name: '',
    category: '',
    date: getLocalDateString(),
    frequency: 'one-time',
    notes: '',
    subtipo: ''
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
    // Validar que se elija subtipo cuando la categoría lo requiere
    if (formData.category === CATEGORIA_INFRA && !formData.subtipo) {
      alert('Debes seleccionar el tipo de registro para Infraestructura (Compra de Materiales o Pago de Mano de Obra)')
      return
    }
    onSubmit({ ...formData, amount: parseFloat(formData.amount) })
    // Don't call onClose() here - let the parent component handle closing after async operation completes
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
          {initialData ? 'Editar Registro' : 'Nuevo Registro'}
        </h2>

        <form onSubmit={handleSubmit} className="space-y-4">
          <div className="grid grid-cols-2 gap-3 sm:gap-4">
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">Tipo</label>
              <select
                id="type"
                value={formData.type}
                onChange={handleChange}
                className="glass-input w-full text-sm"
                required
              >
                <option value="income">Ingreso</option>
                <option value="expense">Gasto</option>
              </select>
            </div>
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">Importe (€)</label>
              <input
                id="amount"
                type="number"
                step="0.01"
                value={formData.amount}
                onChange={handleChange}
                className="glass-input w-full text-sm"
                placeholder="0.00"
                required
              />
            </div>
          </div>

          <div className="space-y-1.5">
            <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">Nombre / Concepto</label>
            <input
              id="name"
              type="text"
              value={formData.name}
              onChange={handleChange}
              className="glass-input w-full text-sm"
              placeholder="Ej. Alquiler, Sueldo..."
              required
            />
          </div>

          <div className="grid grid-cols-2 gap-3 sm:gap-4">
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">Categoría</label>
              <select
                id="category"
                value={formData.category}
                onChange={handleChange}
                className="glass-input w-full text-sm"
                required
              >
                {categories[formData.type].map(cat => (
                  <option key={`${formData.type}-${cat}`} value={cat}>{cat}</option>
                ))}
              </select>
            </div>
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">Fecha</label>
              <div className="relative flex items-center">
                <input
                  ref={(ref) => {
                    if (ref) {
                      ref.style.setProperty('-webkit-calendar-picker-indicator', 'none', 'important');
                    }
                  }}
                  id="date"
                  type="date"
                  value={formData.date}
                  onChange={handleChange}
                  className="glass-input w-full text-sm pr-8 cursor-pointer"
                  required
                />
                <button
                  type="button"
                  onClick={(e) => {
                    e.preventDefault();
                    const input = e.currentTarget.previousSibling;
                    input?.showPicker?.();
                  }}
                  className="absolute right-0 top-1/2 -translate-y-1/2 text-slate-400 hover:text-white transition-colors cursor-pointer p-1"
                >
                  <Calendar size={16} />
                </button>
              </div>
            </div>
          </div>

          {/* Selector de Subtipo — solo visible para 'Habilitación de Infraestructura' */}
          {formData.category === CATEGORIA_INFRA && (
            <div className="space-y-1.5">
              <label className="text-[10px] sm:text-xs font-semibold uppercase tracking-wider" style={{ color: '#818cf8' }}>
                🏗️ Registrar en Infraestructura como:
              </label>
              <select
                id="subtipo"
                value={formData.subtipo}
                onChange={handleChange}
                className="glass-input w-full text-sm border-indigo-500/40"
                required
              >
                <option value="">Seleccionar tipo de registro...</option>
                <option value="materiales">🧱 Compra de Materiales</option>
                <option value="mano_obra">👷 Pago de Mano de Obra</option>
              </select>
              <p className="text-[10px] text-indigo-400/70">
                Este registro se creará automáticamente en app-infraestructura.
              </p>
            </div>
          )}

          <div className="space-y-1.5">
            <label className="text-[10px] sm:text-xs font-semibold text-slate-500 uppercase tracking-wider">Notas</label>
            <textarea
              id="notes"
              rows="2"
              value={formData.notes}
              onChange={handleChange}
              className="glass-input w-full resize-none text-sm"
              placeholder="Detalles adicionales..."
            />
          </div>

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
              Guardar Registro
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default TransactionModal
