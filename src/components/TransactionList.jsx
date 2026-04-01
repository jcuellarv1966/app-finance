import { Edit3, Trash2, ArrowUpCircle, ArrowDownCircle, Filter } from 'lucide-react'
import { formatCurrency, formatDateShort } from '../utils/format'

const TransactionList = ({ transactions, onDelete, onEdit }) => {
  // Calculate totals
  const totalIncome = transactions.filter(t => t.type === 'income').reduce((sum, t) => sum + t.amount, 0)
  const totalExpense = transactions.filter(t => t.type === 'expense').reduce((sum, t) => sum + t.amount, 0)
  const netBalance = totalIncome - totalExpense

  return (
    <div className="glass-card rounded-3xl p-8 animate-in slide-in-from-bottom-5 duration-700">
      <div className="flex justify-between items-center mb-8">
        <h3 className="text-xl font-bold">Últimos Movimientos</h3>
        <button className="flex items-center gap-2 bg-white/5 border border-white/10 hover:bg-white/10 px-4 py-2 rounded-xl text-sm font-medium transition-all text-slate-300">
          <Filter size={16} />
          Filtros
        </button>
      </div>

      <div className="overflow-x-auto">
        <table className="w-full text-left border-collapse">
          <thead>
            <tr className="border-b border-white/5">
              <th className="pb-3 pt-2 px-3 text-slate-500 font-medium text-[10px] tracking-wider uppercase">Fecha</th>
              <th className="pb-3 pt-2 px-3 text-slate-500 font-medium text-[10px] tracking-wider uppercase">Nombre</th>
              <th className="pb-3 pt-2 px-3 text-slate-500 font-medium text-[10px] tracking-wider uppercase">Categoría</th>
              <th className="pb-3 pt-2 px-3 text-slate-500 font-medium text-[10px] tracking-wider uppercase">Frecuencia</th>
              <th className="pb-3 pt-2 px-3 text-slate-500 font-medium text-[10px] tracking-wider uppercase text-right">Importe</th>
              <th className="pb-3 pt-2 px-3 text-slate-500 font-medium text-[10px] tracking-wider uppercase text-right">Acciones</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-white/5">
            {transactions.sort((a, b) => new Date(b.date) - new Date(a.date)).map((t) => (
              <tr key={t.id} className="group hover:bg-white/[0.02] transition-colors">
                <td className="py-3 px-3 text-xs text-slate-400 font-medium">{formatDateShort(t.date)}</td>
                <td className="py-3 px-3 font-semibold text-slate-100 text-xs truncate max-w-xs">{t.name}</td>
                <td className="py-3 px-3">
                  <span className="bg-white/5 border border-white/10 px-3 py-1 rounded-full text-[10px] font-bold text-slate-300 whitespace-nowrap">
                    {t.category}
                  </span>
                </td>
                <td className="py-3 px-3 text-xs text-slate-500 capitalize">{t.frequency === 'once' ? 'Puntual' : t.frequency}</td>
                <td className={`py-3 px-3 text-right font-bold text-sm ${t.type === 'income' ? 'text-income' : 'text-expense'}`}>
                  {t.type === 'income' ? '+' : '-'}{formatCurrency(t.amount)}
                </td>
                <td className="py-3 px-3 text-right">
                  <div className="flex justify-end gap-2 transition-opacity">
                    <button
                      onClick={() => onEdit(t)}
                      className="p-2 bg-white/5 hover:bg-white/10 border border-white/10 rounded-lg text-slate-400 hover:text-white transition-all shadow-xl"
                    >
                      <Edit3 size={16} />
                    </button>
                    <button
                      onClick={() => onDelete(t.id)}
                      className="p-2 bg-red-500/10 hover:bg-red-500/20 border border-red-500/20 rounded-lg text-red-400 hover:text-red-300 transition-all shadow-xl"
                    >
                      <Trash2 size={16} />
                    </button>
                  </div>
                </td>
              </tr>
            ))}
          </tbody>
          <tfoot>
            <tr className="border-t-2 border-white/10">
              <td colSpan="4" className="px-4 py-4 text-right font-bold text-white">TOTALES:</td>
              <td className="px-4 py-4 text-right">
                <div className="flex flex-col gap-1 items-end">
                  <div className="text-xs text-slate-400">Ingresos: <span className="text-income font-bold">{formatCurrency(totalIncome)}</span></div>
                  <div className="text-xs text-slate-400">Gastos: <span className="text-expense font-bold">{formatCurrency(totalExpense)}</span></div>
                  <div className="text-sm text-white font-bold border-t border-white/10 pt-1 mt-1">
                    Neto: <span className={netBalance >= 0 ? 'text-income' : 'text-expense'}>{formatCurrency(netBalance)}</span>
                  </div>
                </div>
              </td>
              <td></td>
            </tr>
          </tfoot>
        </table>

        {transactions.length === 0 && (
          <div className="py-20 text-center space-y-4">
            <p className="text-slate-500 font-medium">No hay registros para este período.</p>
          </div>
        )}
      </div>
    </div>
  )
}

export default TransactionList
