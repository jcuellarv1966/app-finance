import { useState } from 'react'
import { Wallet, Mail, Lock, User, ArrowRight, Key, Search, Eye, EyeOff, ChevronLeft } from 'lucide-react'

const LoginPage = ({ onLogin, onSignup, onReset }) => {
  const [mode, setMode] = useState('login') // 'login', 'signup', 'reset'
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [name, setName] = useState('')
  const [showPassword, setShowPassword] = useState(false)
  const [error, setError] = useState('')
  const [success, setSuccess] = useState('')
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e) => {
    e.preventDefault()
    setError('')
    setSuccess('')
    setLoading(true)

    if (mode === 'login') {
      const res = await onLogin(email, password)
      if (!res.success) setError(res.message)
    } else if (mode === 'signup') {
      const res = await onSignup({ name, email, password })
      if (!res.success) setError(res.message)
    } else if (mode === 'reset') {
      const res = await onReset(email)
      if (res.success) {
        setSuccess('Se ha enviado un correo para restablecer tu contraseña')
        setMode('login')
      } else {
        setError(res.message)
      }
    }
    setLoading(false)
  }

  return (
    <div className="min-h-screen w-full flex bg-white font-sans text-slate-900">

      {/* Left Pane - Form */}
      <div className="w-full p-6 sm:p-8 lg:p-20 flex flex-col justify-between">
        <div className="flex justify-between items-center">
          <div className="flex items-center gap-2 text-xl font-bold text-indigo-600">
            <Wallet size={28} />
            <span>FinanceApp</span>
          </div>
          <div className="text-xs sm:text-sm font-medium">
            {mode === 'login' ? (
              <>¿No tienes cuenta? <button onClick={() => setMode('signup')} className="text-orange-500 hover:underline">Registrarse</button></>
            ) : (
              <>¿Ya tienes cuenta? <button onClick={() => setMode('login')} className="text-orange-500 hover:underline">Iniciar Sesión</button></>
            )}
          </div>
        </div>

        <div className="max-w-md w-full mx-auto space-y-6 sm:space-y-8 py-8 sm:py-12">
          <header className="space-y-2 sm:space-y-3">
            <h1 className="text-3xl sm:text-4xl font-extrabold tracking-tight text-slate-900">
              {mode === 'login' && 'Bienvenido de nuevo'}
              {mode === 'signup' && 'Crea tu cuenta'}
              {mode === 'reset' && 'Recuperar contraseña'}
            </h1>
            <p className="text-slate-500 text-sm sm:text-base">
              {mode === 'login' && 'Ingresa tus credenciales para acceder a tu panel financiero.'}
              {mode === 'signup' && 'Comienza a gestionar tus finanzas de forma profesional.'}
              {mode === 'reset' && 'Introduce tu correo para restablecer tu acceso.'}
            </p>
          </header>

          <form onSubmit={handleSubmit} className="space-y-4 sm:space-y-6">
            <div className="flex gap-3 sm:gap-4">
              <button type="button" className="flex-1 flex items-center justify-center gap-2 border border-slate-200 py-2.5 sm:py-3 rounded-xl hover:bg-slate-50 transition-all font-medium">
                <Key size={18} />
                <span className="hidden sm:inline">GitHub</span>
              </button>
              <button type="button" className="flex-1 flex items-center justify-center gap-2 border border-slate-200 py-2.5 sm:py-3 rounded-xl hover:bg-slate-50 transition-all font-medium text-slate-700">
                <Search size={18} className="text-red-500" />
                <span className="hidden sm:inline">Google</span>
              </button>
            </div>

            <div className="relative flex items-center">
              <div className="flex-grow border-t border-slate-200"></div>
              <span className="flex-shrink mx-4 text-slate-400 text-[10px] sm:text-xs uppercase font-bold tracking-widest">o con tu correo</span>
              <div className="flex-grow border-t border-slate-200"></div>
            </div>

            <div className="space-y-3 sm:space-y-4">
              {mode === 'signup' && (
                <div className="space-y-1">
                  <label className="text-sm font-bold text-slate-700">Nombre Completo</label>
                  <div className="relative">
                    <User className="absolute left-3 top-3.5 text-slate-400" size={18} />
                    <input
                      type="text"
                      required
                      placeholder="Ej. Juan Pérez"
                      className="w-full pl-10 pr-4 py-3 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-orange-500/20 focus:border-orange-500 outline-none transition-all"
                      value={name}
                      onChange={(e) => setName(e.target.value)}
                    />
                  </div>
                </div>
              )}

              <div className="space-y-1">
                <label className="text-sm font-bold text-slate-700">Correo Electrónico</label>
                <div className="relative">
                  <Mail className="absolute left-3 top-3.5 text-slate-400" size={18} />
                  <input
                    type="email"
                    required
                    placeholder="correo@ejemplo.com"
                    className="w-full pl-10 pr-4 py-3 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-orange-500/20 focus:border-orange-500 outline-none transition-all"
                    value={email}
                    onChange={(e) => setEmail(e.target.value)}
                  />
                </div>
              </div>

              <div className="space-y-1">
                <div className="flex justify-between items-center">
                  <label className="text-sm font-bold text-slate-700">Contraseña</label>
                  {mode === 'login' && (
                    <button type="button" onClick={() => setMode('reset')} className="text-xs font-bold text-orange-500 hover:underline">¿Olvidaste tu contraseña?</button>
                  )}
                </div>
                <div className="relative">
                  <Lock className="absolute left-3 top-3.5 text-slate-400" size={18} />
                  <input
                    type={showPassword ? 'text' : 'password'}
                    required
                    placeholder="••••••••"
                    className="w-full pl-10 pr-12 py-3 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-orange-500/20 focus:border-orange-500 outline-none transition-all"
                    value={password}
                    onChange={(e) => setPassword(e.target.value)}
                  />
                  <button
                    type="button"
                    onClick={() => setShowPassword(!showPassword)}
                    className="absolute right-3 top-3.5 text-slate-400 hover:text-slate-600"
                  >
                    {showPassword ? <EyeOff size={18} /> : <Eye size={18} />}
                  </button>
                </div>
              </div>
            </div>

            {error && <p className="text-red-500 text-sm font-bold">{error}</p>}
            {success && <p className="text-green-500 text-sm font-bold">{success}</p>}

            <button
              type="submit"
              disabled={loading}
              className="w-full bg-gradient-to-r from-orange-500 to-red-600 text-white font-bold py-3 sm:py-4 rounded-xl shadow-lg shadow-orange-500/30 hover:shadow-orange-500/40 active:scale-[0.98] transition-all flex items-center justify-center gap-2 group disabled:opacity-50 disabled:cursor-not-allowed"
            >
              {loading ? 'Procesando...' : (mode === 'login' ? 'Entrar al Panel' : mode === 'signup' ? 'Crear mi Cuenta' : 'Restablecer Contraseña')}
              {!loading && <ArrowRight size={20} className="group-hover:translate-x-1 transition-transform" />}
            </button>
          </form>

          {mode === 'reset' && (
            <button
              onClick={() => setMode('login')}
              className="flex items-center gap-2 text-slate-500 hover:text-slate-900 font-bold transition-all mx-auto"
            >
              <ChevronLeft size={18} />
              Volver al inicio de sesión
            </button>
          )}
        </div>

        <div className="text-[10px] sm:text-xs text-slate-400 text-center mt-6 sm:mt-8">
          © {new Date().getFullYear()} FinanceApp Pro. Todos los derechos reservados.
        </div>
      </div>

      {/* Right Pane - Visual Preview */}
      <div className="hidden lg:flex w-[45%] bg-[#0a0a0c] relative overflow-hidden items-center justify-center p-12">
        {/* Background Decorative Elements */}
        <div className="absolute top-0 right-0 w-96 h-96 bg-indigo-500/10 blur-[100px] rounded-full -translate-y-1/2 translate-x-1/2"></div>
        <div className="absolute bottom-0 left-0 w-96 h-96 bg-orange-500/10 blur-[100px] rounded-full translate-y-1/2 -translate-x-1/2"></div>

        <div className="relative z-10 w-full max-w-lg space-y-10 text-center">
          <div className="space-y-4">
            <span className="bg-orange-500/20 text-orange-400 px-4 py-1 rounded-full text-sm font-bold tracking-wide uppercase">Control de Gastos Inteligente</span>
            <h2 className="text-4xl font-bold text-white leading-tight">Tu panel financiero <br /> preferido.</h2>
          </div>

          <div className="glass-card p-6 rounded-3xl border border-white/10 shadow-3xl bg-white/5 backdrop-blur-2xl rotate-3 scale-110">
            <div className="flex justify-between items-center mb-8">
              <div className="flex gap-2">
                <div className="w-3 h-3 rounded-full bg-red-400"></div>
                <div className="w-3 h-3 rounded-full bg-yellow-400"></div>
                <div className="w-3 h-3 rounded-full bg-green-400"></div>
              </div>
              <div className="bg-white/10 px-4 py-1.5 rounded-full text-xs text-slate-300">Overview 2026</div>
            </div>

            <div className="space-y-6 text-left">
              <div className="flex justify-between items-end">
                <div>
                  <p className="text-slate-500 text-[10px] font-bold uppercase tracking-wider">Total Balance</p>
                  <p className="text-3xl font-bold text-white mt-1">S/ 28,750.45</p>
                </div>
                <div className="bg-green-500/20 text-green-400 text-[10px] px-2 py-1 rounded-md font-bold">+12.5%</div>
              </div>

              <div className="h-24 flex items-end gap-1.5">
                {[40, 70, 45, 90, 65, 80, 50, 60, 85].map((h, i) => (
                  <div key={i} className="flex-1 bg-gradient-to-t from-orange-600/50 to-orange-400 rounded-t-sm" style={{ height: `${h}%` }}></div>
                ))}
              </div>

              <div className="grid grid-cols-2 gap-4">
                <div className="p-4 bg-white/5 rounded-2xl border border-white/5">
                  <p className="text-[10px] text-slate-500 font-bold uppercase">Ingresos</p>
                  <p className="text-lg font-bold text-white mt-1">S/ 12,800</p>
                </div>
                <div className="p-4 bg-white/5 rounded-2xl border border-white/5">
                  <p className="text-[10px] text-slate-500 font-bold uppercase">Gastos</p>
                  <p className="text-lg font-bold text-white mt-1">S/ 3,140</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  )
}

export default LoginPage
