import { createClient } from '@supabase/supabase-js'

// Production values - hardcoded for Dokploy/Nixpacks build
const supabaseUrl = import.meta.env.VITE_SUPABASE_URL || 'http://appfinance-supabase-557108-62-72-8-25.traefik.me'
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY || 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3NzQ3NTE5NDcsImV4cCI6MTg5MzQ1NjAwMCwicm9sZSI6ImFub24iLCJpc3MiOiJzdXBhYmFzZSJ9.BJ2e2_ImPM-UmQ1-4ZFNQbFqwnPKUp0_Cf5ov6QXz0o'

export const supabase = createClient(supabaseUrl, supabaseAnonKey)
