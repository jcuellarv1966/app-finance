import { Calendar } from 'lucide-react'

/**
 * Componente DatePicker reutilizable
 * Selector de fecha con botón para abrir el picker nativo
 * 
 * @param {string} value - Valor de la fecha (YYYY-MM-DD)
 * @param {function} onChange - Handler cuando cambia la fecha
 * @param {string} className - Clases CSS adicionales
 * @param {string} label - Label opcional
 * @param {object} props - Props adicionales para el input
 */
const DatePicker = ({ value, onChange, className = '', label, ...props }) => {
  return (
    <div className={`flex items-center gap-2 bg-white/5 border border-white/10 rounded-xl px-3 py-2 ${className}`}>
      {label && (
        <label className="text-[10px] font-semibold text-slate-500 uppercase whitespace-nowrap">
          {label}
        </label>
      )}
      <div className="relative flex-1 flex items-center">
        <input
          ref={(ref) => {
            if (ref) {
              ref.style.setProperty('-webkit-calendar-picker-indicator', 'none', 'important')
            }
          }}
          type="date"
          value={value || ''}
          onChange={(e) => onChange(e.target.value)}
          className="bg-transparent text-xs text-white focus:outline-none pr-6 w-full cursor-pointer"
          {...props}
        />
        <button
          type="button"
          onClick={(e) => {
            e.preventDefault()
            e.currentTarget.previousSibling?.showPicker?.()
          }}
          className="absolute right-0 top-1/2 -translate-y-1/2 text-slate-400 hover:text-white transition-colors cursor-pointer p-1"
          tabIndex={-1}
        >
          <Calendar size={14} />
        </button>
      </div>
    </div>
  )
}

export default DatePicker
