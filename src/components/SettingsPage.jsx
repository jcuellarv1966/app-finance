import { useState } from 'react'
import { Settings, Moon, Sun, Download, Upload, Trash2, Plus, X, ShieldAlert, FileText, Loader2 } from 'lucide-react'
import Papa from 'papaparse'
import { supabase } from '../lib/supabaseClient'

const SettingsPage = ({ state, setState, darkMode, setDarkMode }) => {
  const [activeTab, setActiveTab] = useState('categories')
  const [newCat, setNewCat] = useState('')
  const [showConfirmReset, setShowConfirmReset] = useState(false)
  const [isImporting, setIsImporting] = useState(false)
  const [importProgress, setImportProgress] = useState('')

  // Category Handlers
  const addCategory = (type) => {
    if (!newCat.trim()) return
    setState(prev => ({
      ...prev,
      categories: {
        ...prev.categories,
        [type]: [...prev.categories[type], newCat.trim()]
      }
    }))
    setNewCat('')
  }

  const deleteCategory = (type, cat) => {
    setState(prev => ({
      ...prev,
      categories: {
        ...prev.categories,
        [type]: prev.categories[type].filter(c => c !== cat)
      }
    }))
  }

  // Backup/Restore
  const exportData = () => {
    const dataStr = "data:text/json;charset=utf-8," + encodeURIComponent(JSON.stringify(state))
    const downloadAnchorNode = document.createElement('a')
    downloadAnchorNode.setAttribute("href", dataStr)
    downloadAnchorNode.setAttribute("download", `finance_app_backup_${new Date().toISOString().split('T')[0]}.json`)
    document.body.appendChild(downloadAnchorNode)
    downloadAnchorNode.click()
    downloadAnchorNode.remove()
  }

  const importData = (e) => {
    const file = e.target.files[0]
    if (!file) return
    const reader = new FileReader()
    reader.onload = (event) => {
      try {
        const imported = JSON.parse(event.target.result)
        if (imported.transactions && imported.categories) {
          setState(imported)
          alert('Datos importados correctamente')
        }
      } catch (err) {
        alert('Error al importar el archivo. Formato no válido.')
      }
    }
    reader.readAsText(file)
  }

  const handleCSVImport = (e) => {
    const file = e.target.files[0]
    if (!file) return

    setIsImporting(true)
    setImportProgress('Leyendo archivo...')

    Papa.parse(file, {
      header: true,
      skipEmptyLines: true,
      complete: async (results) => {
        try {
          const data = results.data
          if (data.length === 0) {
            throw new Error('El archivo CSV está vacío')
          }

          setImportProgress(`Procesando ${data.length} registros...`)

          // Sanitize and format data for Supabase
          const formattedData = data.map(row => ({
            id: row.id || undefined,
            user_id: user.id, // Ensure it belongs to the current user
            name: row.name,
            amount: parseFloat(row.amount),
            type: row.type,
            category: row.category,
            date: row.date,
            frequency: row.frequency || 'one-time',
            notes: row.notes || '',
            created_at: row.created_at || new Date().toISOString(),
            updated_at: row.updated_at || new Date().toISOString()
          }))

          // Perform upsert to avoid duplicate key errors (23505)
          const { error } = await supabase
            .from('transactions')
            .upsert(formattedData, { 
              onConflict: 'id',
              ignoreDuplicates: false // We want to update if it exists
            })

          if (error) throw error

          setImportProgress('Sincronizando estado local...')
          
          // Trigger a reload of data in the parent app by updating state or just informing
          // In this app, state.transactions comes from the parent. 
          // After a bulk upsert, the best way is to fetch again or update local state.
          // Since we have the formattedData, we can update local state to reflect changes immediately.
          setState(prev => {
            const existingIds = new Set(formattedData.map(d => d.id))
            const filteredOld = prev.transactions.filter(t => !existingIds.has(t.id))
            return {
              ...prev,
              transactions: [...filteredOld, ...formattedData].sort((a, b) => new Date(b.date) - new Date(a.date))
            }
          })

          alert(`¡Éxito! Se han importado/actualizado ${formattedData.length} registros.`)
        } catch (err) {
          console.error('CSV Import Error:', err)
          alert('Error al importar CSV: ' + (err.message || 'Error desconocido'))
        } finally {
          setIsImporting(false)
          setImportProgress('')
          e.target.value = '' // Reset input
        }
      },
      error: (error) => {
        console.error('PapaParse Error:', error)
        alert('Error al procesar el archivo CSV')
        setIsImporting(false)
      }
    })
  }

  const resetAllData = () => {
    localStorage.clear()
    window.location.reload()
  }

  return (
    <div className="max-w-4xl mx-auto space-y-8 animate-in fade-in slide-in-from-bottom-4 duration-500">
      <header className="flex items-center gap-4">
        <div className="p-3 bg-accent-primary/10 rounded-2xl">
          <Settings className="text-accent-primary" size={32} />
        </div>
        <div>
          <h2 className="text-3xl font-bold">Ajustes</h2>
          <p className="text-slate-400">Configura la aplicación para una gestión óptima</p>
        </div>
      </header>

      <div className="flex flex-col gap-8">
        {/* Navigation */}
        <nav className="flex gap-2 overflow-x-auto pb-4 scrollbar-hide border-b border-white/5">
          {[
            { id: 'categories', label: 'Categorías', icon: Plus },
            { id: 'data', label: 'Datos & Backup', icon: Download },
            { id: 'appearance', label: 'Apariencia', icon: Sun },
          ].map(tab => (
            <button
              key={tab.id}
              onClick={() => setActiveTab(tab.id)}
              className={`flex items-center gap-3 px-6 py-3 rounded-xl transition-all whitespace-nowrap ${
                activeTab === tab.id 
                  ? 'bg-accent-primary text-white shadow-lg shadow-indigo-500/20' 
                  : 'text-slate-400 hover:bg-white/5 hover:text-white border border-transparent'
              }`}
            >
              <tab.icon size={18} />
              <span className="font-medium">{tab.label}</span>
            </button>
          ))}
        </nav>

        {/* Content Area */}
        <div className="space-y-6">
          
          {activeTab === 'categories' && (
            <div className="glass-card p-8 rounded-3xl space-y-8">
              {['income', 'expense'].map(type => (
                <div key={type} className="space-y-4">
                  <h3 className="text-lg font-bold capitalize flex items-center gap-2">
                    {type === 'income' ? 'Categorías de Ingresos' : 'Categorías de Gastos'}
                    <span className="text-xs font-normal text-slate-500">(Total: {state.categories[type].length})</span>
                  </h3>
                  
                  <div className="flex flex-wrap gap-2">
                    {state.categories[type].map(cat => (
                      <span key={`${type}-${cat}`} className="flex items-center gap-2 bg-white/5 border border-white/10 px-3 py-1.5 rounded-lg text-sm text-slate-300 group">
                        {cat}
                        <button 
                          onClick={() => deleteCategory(type, cat)}
                          className="text-slate-500 hover:text-red-400 transition-colors"
                        >
                          <X size={14} />
                        </button>
                      </span>
                    ))}
                  </div>

                  <div className="flex gap-2 max-w-sm">
                    <input 
                      type="text" 
                      placeholder="Nueva categoría..." 
                      value={newCat}
                      onChange={(e) => setTypeTab(type) || setNewCat(e.target.value)}
                      className="glass-input flex-1 py-2 text-sm"
                      onKeyDown={(e) => {
                        if (e.key === 'Enter') addCategory(type)
                      }}
                    />
                    <button 
                      onClick={() => addCategory(type)}
                      className="bg-accent-primary hover:bg-accent-secondary p-2 rounded-xl transition-all active:scale-95"
                    >
                      <Plus size={20} />
                    </button>
                  </div>
                </div>
              ))}
            </div>
          )}

          {activeTab === 'data' && (
            <div className="space-y-6">
              <div className="glass-card p-8 rounded-3xl space-y-4">
                <h3 className="text-lg font-bold">Copia de Seguridad</h3>
                <p className="text-sm text-slate-400">Tus datos se guardan localmente. Exporta periódicamente para evitar pérdidas.</p>
                <div className="flex flex-wrap gap-4 pt-2">
                  <button 
                    onClick={exportData}
                    className="flex items-center gap-2 bg-indigo-500/10 hover:bg-indigo-500/20 text-indigo-400 border border-indigo-500/20 px-6 py-3 rounded-xl font-bold transition-all"
                  >
                    <Download size={18} />
                    Exportar JSON
                  </button>
                  
                  <label className="flex items-center gap-2 bg-emerald-500/10 hover:bg-emerald-500/20 text-emerald-400 border border-emerald-500/20 px-6 py-3 rounded-xl font-bold transition-all cursor-pointer">
                    <Upload size={18} />
                    Restaurar Backup
                    <input type="file" accept=".json" onChange={importData} className="hidden" />
                  </label>

                  <label className={`flex items-center gap-2 bg-blue-500/10 hover:bg-blue-500/20 text-blue-400 border border-blue-500/20 px-6 py-3 rounded-xl font-bold transition-all cursor-pointer ${isImporting ? 'opacity-50 pointer-events-none' : ''}`}>
                    {isImporting ? <Loader2 className="animate-spin" size={18} /> : <FileText size={18} />}
                    {isImporting ? 'Importando...' : 'Importar CSV'}
                    <input type="file" accept=".csv" onChange={handleCSVImport} className="hidden" disabled={isImporting} />
                  </label>
                </div>
                {isImporting && (
                  <div className="mt-4 p-4 bg-blue-500/10 border border-blue-500/20 rounded-2xl animate-pulse">
                    <p className="text-sm text-blue-400 font-medium flex items-center gap-2">
                       <Loader2 className="animate-spin" size={14} />
                       {importProgress}
                    </p>
                  </div>
                )}
              </div>

              <div className="glass-card p-8 rounded-3xl border-l-4 border-l-red-500/50 space-y-4">
                <h3 className="text-lg font-bold text-red-400 flex items-center gap-2">
                  <ShieldAlert size={20} />
                  Zona de Peligro
                </h3>
                <p className="text-sm text-slate-400">Eliminar todos los datos restablecerá la aplicación a su estado inicial. Esta acción no se puede deshacer.</p>
                
                {!showConfirmReset ? (
                  <button 
                    onClick={() => setShowConfirmReset(true)}
                    className="flex items-center gap-2 text-red-400 hover:text-red-300 font-bold transition-all"
                  >
                    <Trash2 size={18} />
                    Borrar todos los datos
                  </button>
                ) : (
                  <div className="flex items-center gap-4 animate-in slide-in-from-left-2 duration-300">
                    <span className="text-sm font-bold text-white px-3 py-2 bg-red-500 rounded-lg">¿Estás seguro?</span>
                    <button onClick={resetAllData} className="text-red-400 hover:underline font-bold">Sí, borrar</button>
                    <button onClick={() => setShowConfirmReset(false)} className="text-slate-400 hover:text-white">Cancelar</button>
                  </div>
                )}
              </div>
            </div>
          )}

          {activeTab === 'appearance' && (
            <div className="glass-card p-8 rounded-3xl space-y-6">
              <h3 className="text-lg font-bold">Apariencia y Sistema</h3>
              
              <div className="flex items-center justify-between p-4 bg-white/5 rounded-2xl border border-white/5">
                <div className="flex items-center gap-4">
                  <div className={`p-3 rounded-xl ${darkMode ? 'bg-indigo-500/20 text-indigo-400' : 'bg-amber-500/20 text-amber-500'}`}>
                    {darkMode ? <Moon size={24} /> : <Sun size={24} />}
                  </div>
                  <div>
                    <p className="font-bold">{darkMode ? 'Modo Oscuro Activo' : 'Modo Claro Activo'}</p>
                    <p className="text-xs text-slate-400">Elige el tema que mejor se adapte a tu vista</p>
                  </div>
                </div>
                <button 
                  onClick={() => setDarkMode(!darkMode)}
                  className={`w-14 h-8 rounded-full p-1 transition-colors duration-300 flex items-center ${darkMode ? 'bg-accent-primary' : 'bg-slate-300'}`}
                >
                  <div className={`w-6 h-6 rounded-full bg-white shadow-md transform transition-transform duration-300 ${darkMode ? 'translate-x-6' : 'translate-x-0'}`} />
                </button>
              </div>

              <div className="grid grid-cols-2 gap-4">
                <div className="p-4 bg-white/5 rounded-2xl border border-white/5 text-center">
                  <p className="text-xs text-slate-500 font-bold uppercase tracking-wider">Versión</p>
                  <p className="text-xl font-bold mt-1">2.1.0 Beta</p>
                </div>
                <div className="p-4 bg-white/5 rounded-2xl border border-white/5 text-center">
                  <p className="text-xs text-slate-500 font-bold uppercase tracking-wider">Región</p>
                  <p className="text-xl font-bold mt-1">Perú (PEN)</p>
                </div>
              </div>
            </div>
          )}

        </div>
      </div>
    </div>
  )
}

export default SettingsPage
