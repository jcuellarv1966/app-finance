import { createClient } from '@supabase/supabase-js'
import { readFileSync } from 'fs'
import { fileURLToPath } from 'url'
import { dirname, join } from 'path'

const __filename = fileURLToPath(import.meta.url)
const __dirname = dirname(__filename)

// Load environment variables from .env.local
const envPath = join(__dirname, '..', '.env.local')
const envContent = readFileSync(envPath, 'utf-8')

const env = {}
envContent.split('\n').forEach(line => {
  const [key, value] = line.split('=')
  if (key && value) {
    env[key.trim()] = value.trim()
  }
})

const supabaseUrl = env.VITE_SUPABASE_URL
const supabaseAnonKey = env.VITE_SUPABASE_ANON_KEY

if (!supabaseUrl || !supabaseAnonKey) {
  console.error('Error: Missing Supabase configuration in .env.local')
  process.exit(1)
}

console.log('[Info] Conectando a Supabase:', supabaseUrl)

const supabase = createClient(supabaseUrl, supabaseAnonKey)

// Income categories from Excel file (cells A5-A8 of Consolidado sheet)
const incomeCategories = [
  { name: 'Alquileres de Locales', type: 'income' },
  { name: 'TEC DATA - Ingresos x Matriculas y Pensiones', type: 'income' },
  { name: 'Prestamos de Terceros', type: 'income' },
  { name: 'Aportes de Terceros', type: 'income' }
]

async function addCategories() {
  console.log('\n[Categorías de Ingresos a agregar:]')
  incomeCategories.forEach((cat, index) => {
    console.log(`  ${index + 1}. ${cat.name}`)
  })

  console.log('\n[Info] Necesitas tu USER_ID de Supabase para agregar las categorías.')
  console.log('Puedes obtenerlo de la URL del editor de Supabase o de la tabla profiles.\n')

  // Ask for user ID
  const userId = process.argv[2]

  if (!userId) {
    console.log('Uso: node scripts/add-income-categories.js <user_id>')
    console.log('\nEjemplo: node scripts/add-income-categories.js 123e4567-e89b-12d3-a456-426614174000')
    console.log('\nPara obtener tu user_id:')
    console.log('1. Ve a https://app-finance-supabase.educadigital.cloud/project/default/editor')
    console.log('2. Revisa la tabla "profiles" o "auth.users"')
    console.log('3. Copia tu ID y ejecuta este script con ese valor\n')
    process.exit(0)
  }

  console.log(`[Info] User ID: ${userId}`)
  console.log('[Info] Agregando categorías...\n')

  let successCount = 0
  let skipCount = 0

  for (const category of incomeCategories) {
    try {
      // Check if category already exists
      const { data: existing, error: checkError } = await supabase
        .from('categories')
        .select('id')
        .eq('user_id', userId)
        .eq('name', category.name)
        .eq('type', category.type)
        .single()

      if (existing) {
        console.log(`[Skip] "${category.name}" ya existe`)
        skipCount++
        continue
      }

      // Insert category
      const { data, error } = await supabase
        .from('categories')
        .insert([{
          user_id: userId,
          name: category.name,
          type: category.type,
          created_at: new Date().toISOString()
        }])
        .select()
        .single()

      if (error) {
        console.error(`[Error] "${category.name}": ${error.message}`)
        continue
      }

      console.log(`[OK] "${category.name}" agregada (ID: ${data.id})`)
      successCount++
    } catch (err) {
      console.error(`[Error] "${category.name}": ${err.message}`)
    }
  }

  console.log('\n[Resumen]')
  console.log(`  - Agregadas: ${successCount}`)
  console.log(`  - Saltadas (ya existen): ${skipCount}`)
  console.log(`  - Total procesadas: ${incomeCategories.length}`)
}

addCategories().catch(err => {
  console.error('[Error Fatal]:', err)
  process.exit(1)
})
