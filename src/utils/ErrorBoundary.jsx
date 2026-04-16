import { Component } from 'react'

class ErrorBoundary extends Component {
  constructor(props) {
    super(props)
    this.state = { hasError: false, error: null, errorInfo: null }
  }

  static getDerivedStateFromError(error) {
    return { hasError: true, error }
  }

  componentDidCatch(error, errorInfo) {
    console.error('[ErrorBoundary] Caught error:', error, errorInfo)
    this.setState({
      error: error,
      errorInfo: errorInfo
    })
  }

  render() {
    if (this.state.hasError) {
      return (
        <div className="min-h-screen bg-[#010101] flex items-center justify-center p-8">
          <div className="glass-card rounded-2xl p-8 max-w-2xl w-full">
            <h1 className="text-2xl font-bold text-red-400 mb-4">⚠️ Error en la Aplicación</h1>
            <div className="bg-red-500/10 border border-red-500/20 rounded-xl p-4 mb-4">
              <p className="text-red-300 font-mono text-sm mb-2">
                {this.state.error?.toString()}
              </p>
              <details className="text-xs text-slate-400 mt-2">
                <summary>Stack trace (click to expand)</summary>
                <pre className="mt-2 whitespace-pre-wrap font-mono">
                  {this.state.errorInfo?.componentStack}
                </pre>
              </details>
            </div>
            <button
              onClick={() => window.location.reload()}
              className="bg-accent-primary hover:bg-accent-secondary px-6 py-2 rounded-xl text-sm font-semibold transition-all"
            >
              Recargar Aplicación
            </button>
          </div>
        </div>
      )
    }

    return this.props.children
  }
}

export default ErrorBoundary
