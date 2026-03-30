import { defineConfig, loadEnv } from 'vite'
import react from '@vitejs/plugin-react'

// https://vite.dev/config/
export default defineConfig(({ mode }) => {
  process.env = { ...process.env, ...loadEnv(mode, process.cwd()) }
  
  return {
    plugins: [
      react(),
      {
        name: 'favicon-handler',
        configureServer(server) {
          return () => {
            server.middlewares.use((req, res, next) => {
              if (req.url === '/favicon.ico') {
                res.writeHead(204, { 'Content-Type': 'image/x-icon' })
                res.end()
                return
              }
              next()
            })
          }
        }
      }
    ],
    define: {
      'import.meta.env.VITE_SUPABASE_URL': JSON.stringify(process.env.VITE_SUPABASE_URL || ''),
      'import.meta.env.VITE_SUPABASE_ANON_KEY': JSON.stringify(process.env.VITE_SUPABASE_ANON_KEY || ''),
    },
  }
})
