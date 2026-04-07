import { LayoutDashboard, ArrowUpCircle, ArrowDownCircle, Calendar, Settings, Wallet, LogOut, User, Tag, PieChart, X, Menu, Table, BarChart3 } from 'lucide-react'

const Sidebar = ({ currentView, setView, onLogout, user, userProfile, isOpen, onClose, isMobile }) => {
  const navItems = [
    { id: 'dashboard', icon: LayoutDashboard, label: 'Dashboard' },
    { id: 'income', icon: ArrowUpCircle, label: 'Ingresos' },
    { id: 'expense', icon: ArrowDownCircle, label: 'Gastos' },
    { id: 'saldos', icon: PieChart, label: 'Saldos' },
    { id: 'resumen-ingresos', icon: Table, label: 'Resumen de Ingresos' },
    { id: 'resumen', icon: Table, label: 'Resumen de Gastos' },
    { id: 'consolidado', icon: BarChart3, label: 'Consolidado' },
    { id: 'entidades', icon: Wallet, label: 'Entidades Financieras' },
    { id: 'movimientos', icon: Calendar, label: 'Movimientos Bancarios' },
    { id: 'categories', icon: Tag, label: 'Categorías' },
    { id: 'recurring', icon: Calendar, label: 'Recurrentes', badge: 0 },
    { id: 'settings', icon: Settings, label: 'Ajustes' },
  ]

  const handleNavClick = (viewId) => {
    setView(viewId)
    if (isMobile) {
      onClose()
    }
  }

  // Mobile Drawer
  if (isMobile) {
    return (
      <>
        {/* Overlay */}
        {isOpen && (
          <div
            className="fixed inset-0 bg-black/60 backdrop-blur-sm z-40 lg:hidden"
            onClick={onClose}
          />
        )}

        {/* Drawer */}
        <aside className={`fixed top-0 left-0 h-full w-72 glass-card z-50 transform transition-transform duration-300 lg:hidden ${isOpen ? 'translate-x-0' : '-translate-x-full'
          }`}>
          <div className="flex flex-col h-full p-6">
            {/* Header */}
            <div className="flex items-center justify-between mb-8">
              <div className="flex items-center gap-3 text-2xl font-bold bg-gradient-to-r from-accent-primary to-accent-secondary bg-clip-text text-transparent">
                <Wallet className="text-accent-primary" size={32} />
                FinanceApp
              </div>
              <button
                onClick={onClose}
                className="p-2 text-slate-400 hover:text-white transition-colors"
              >
                <X size={24} />
              </button>
            </div>

            {/* User Info */}
            <div className="flex items-center gap-3 p-4 bg-white/5 rounded-2xl border border-white/5 mb-8">
              <div className="w-10 h-10 rounded-xl bg-orange-500/20 flex items-center justify-center text-orange-500">
                <User size={20} />
              </div>
              <div className="overflow-hidden">
                <p className="text-xs text-slate-500 font-bold uppercase tracking-wider">Usuario</p>
                <p className="text-sm font-bold text-white truncate">{userProfile?.full_name || user?.email?.split('@')[0] || 'Invitado'}</p>
              </div>
            </div>

            {/* Navigation */}
            <nav className="flex-1">
              <ul className="space-y-2">
                {navItems.map((item, index) => {
                  const isSecondToLast = index === navItems.length - 2;
                  const isLast = index === navItems.length - 1;

                  if (isSecondToLast) {
                    return (
                      <li key={item.id} className="grid grid-cols-2 gap-2">
                        <button
                          onClick={() => handleNavClick(item.id)}
                          className={`flex items-center gap-3 px-3 py-3 rounded-xl transition-all duration-300 ${currentView === item.id
                            ? 'bg-accent-primary text-white shadow-lg shadow-indigo-500/20'
                            : 'text-slate-400 hover:bg-white/5 hover:text-white'
                            }`}
                        >
                          <item.icon size={18} />
                          <span className="font-medium text-sm">{item.label}</span>
                        </button>
                        {(() => {
                          const nextItem = navItems[index + 1];
                          return (
                            <button
                              onClick={() => handleNavClick(nextItem.id)}
                              className={`flex items-center gap-3 px-3 py-3 rounded-xl transition-all duration-300 ${currentView === nextItem.id
                                ? 'bg-accent-primary text-white shadow-lg shadow-indigo-500/20'
                                : 'text-slate-400 hover:bg-white/5 hover:text-white'
                                }`}
                            >
                              <nextItem.icon size={18} />
                              <span className="font-medium text-sm">{nextItem.label}</span>
                            </button>
                          );
                        })()}
                      </li>
                    );
                  }

                  if (isLast) {
                    return null;
                  }

                  return (
                    <li key={item.id}>
                      <button
                        onClick={() => handleNavClick(item.id)}
                        className={`w-full flex items-center gap-4 px-4 py-3 rounded-xl transition-all duration-300 ${currentView === item.id
                          ? 'bg-accent-primary text-white shadow-lg shadow-indigo-500/20'
                          : 'text-slate-400 hover:bg-white/5 hover:text-white'
                          }`}
                      >
                        <item.icon size={20} />
                        <span className="font-medium">{item.label}</span>
                        {item.badge !== undefined && item.badge > 0 && (
                          <span className="ml-auto bg-accent-secondary text-white text-[10px] px-2 py-0.5 rounded-full">
                            {item.badge}
                          </span>
                        )}
                      </button>
                    </li>
                  );
                })}
              </ul>
            </nav>

            {/* Footer */}
            <div className="space-y-4 mt-auto">
              <button
                onClick={onLogout}
                className="w-full flex items-center gap-4 px-4 py-3 rounded-xl transition-all text-red-400 hover:bg-red-500/10 hover:text-red-300 font-bold"
              >
                <LogOut size={20} />
                <span className="font-medium">Cerrar Sesión</span>
              </button>

              <div className="p-4 rounded-2xl bg-gradient-to-br from-indigo-500/10 to-purple-500/10 border border-white/5 text-center">
                <p className="text-xs text-slate-400 font-medium">FinanceApp Pro</p>
                <p className="text-[10px] text-slate-500 mt-1">v2.0 Beta</p>
              </div>
            </div>
          </div>
        </aside>
      </>
    )
  }

  // Desktop Sidebar
  return (
    <aside className="w-64 glass-card h-screen sticky top-0 flex flex-col hidden lg:flex rounded-none border-r border-white/10">
      {/* Header - fixed */}
      <div className="p-4 pb-2 flex-shrink-0">
        <div className="flex items-center gap-3 text-xl font-bold bg-gradient-to-r from-accent-primary to-accent-secondary bg-clip-text text-transparent">
          <Wallet className="text-accent-primary" size={28} />
          FinanceApp
        </div>
        <div className="flex items-center gap-3 p-3 bg-white/5 rounded-xl border border-white/5 mt-3">
          <div className="w-8 h-8 rounded-lg bg-orange-500/20 flex items-center justify-center text-orange-500">
            <User size={16} />
          </div>
          <div className="overflow-hidden">
            <p className="text-[10px] text-slate-500 font-bold uppercase tracking-wider">Usuario</p>
            <p className="text-xs font-bold text-white truncate">{userProfile?.full_name || user?.email?.split('@')[0] || 'Invitado'}</p>
          </div>
        </div>
      </div>

      {/* Navigation - scrollable */}
      <nav className="flex-1 overflow-y-auto px-4 py-1">
        <ul className="space-y-1 pb-2">
          {navItems.map((item, index) => {
            const isSecondToLast = index === navItems.length - 2;
            const isLast = index === navItems.length - 1;

            if (isSecondToLast) {
              return (
                <li key={item.id} className="grid grid-cols-2 gap-1.5">
                  <button
                    onClick={() => setView(item.id)}
                    className={`flex items-center gap-2.5 px-3 py-2.5 rounded-xl transition-all duration-300 text-sm ${currentView === item.id
                      ? 'bg-accent-primary text-white shadow-lg shadow-indigo-500/20'
                      : 'text-slate-400 hover:bg-white/5 hover:text-white'
                      }`}
                  >
                    <item.icon size={16} />
                    <span className="font-medium">{item.label}</span>
                  </button>
                  {(() => {
                    const nextItem = navItems[index + 1];
                    return (
                      <button
                        onClick={() => setView(nextItem.id)}
                        className={`flex items-center gap-2.5 px-3 py-2.5 rounded-xl transition-all duration-300 text-sm ${currentView === nextItem.id
                          ? 'bg-accent-primary text-white shadow-lg shadow-indigo-500/20'
                          : 'text-slate-400 hover:bg-white/5 hover:text-white'
                          }`}
                      >
                        <nextItem.icon size={16} />
                        <span className="font-medium">{nextItem.label}</span>
                      </button>
                    );
                  })()}
                </li>
              );
            }

            if (isLast) {
              return null;
            }

            return (
              <li key={item.id}>
                <button
                  onClick={() => setView(item.id)}
                  className={`w-full flex items-center gap-3 px-3 py-2.5 rounded-xl transition-all duration-300 text-sm ${currentView === item.id
                    ? 'bg-accent-primary text-white shadow-lg shadow-indigo-500/20'
                    : 'text-slate-400 hover:bg-white/5 hover:text-white'
                    }`}
                >
                  <item.icon size={18} />
                  <span className="font-medium">{item.label}</span>
                  {item.badge !== undefined && item.badge > 0 && (
                    <span className="ml-auto bg-accent-secondary text-white text-[10px] px-2 py-0.5 rounded-full">
                      {item.badge}
                    </span>
                  )}
                </button>
              </li>
            );
          })}
        </ul>
      </nav>

      {/* Footer - fixed at bottom */}
      <div className="flex-shrink-0 p-4 pt-2 space-y-2 border-t border-white/10">
        <button
          onClick={onLogout}
          className="w-full flex items-center gap-3 px-3 py-2.5 rounded-xl transition-all text-red-400 hover:bg-red-500/10 hover:text-red-300 font-bold text-sm"
        >
          <LogOut size={18} />
          <span>Cerrar Sesión</span>
        </button>

        <div className="p-3 rounded-xl bg-gradient-to-br from-indigo-500/10 to-purple-500/10 border border-white/5 text-center">
          <p className="text-[10px] text-slate-400 font-medium">FinanceApp Pro</p>
          <p className="text-[9px] text-slate-500 mt-0.5">v2.0 Beta</p>
        </div>
      </div>
    </aside>
  )
}

export default Sidebar
