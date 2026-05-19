// Script para crear políticas RLS que permitan INSERT desde app-finance
// Ejecutar con: node scripts/setup_rls_for_finance_sync.js

import { createClient } from '@supabase/supabase-js'

const INFRA_URL = 'https://app-infraestructura-supabase.educadigital.cloud'
const INFRA_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3Nzg2NTgzNzIsImV4cCI6MTg5MzQ1NjAwMCwicm9sZSI6ImFub24iLCJpc3MiOiJzdXBhYmFzZSJ9.hepf-TXaMUdDfxeEXd1P0YSLb9oKqN5p4uQRdRGkCOE'

// UUID del usuario propietario de app-infraestructura
const OWNER_USER_ID = 'aaacc905-515a-47c5-abb4-08731a5dee26'

const supabase = createClient(INFRA_URL, INFRA_ANON_KEY)

async function testInsertCompras() {
  console.log('\\n🧪 Probando INSERT en compras_materiales...')
  const { data, error } = await supabase
    .from('compras_materiales')
    .insert({
      fecha: '2026-05-18',
      articulo: '🧪 TEST - Prueba desde app-finance',
      cantidad: 1,
      unidad: 'und',
      costo_unitario: 0.01,
      subtotal: 0.01,
      user_id: OWNER_USER_ID,
      partida_id: null,
      nivel_id: null,
      detalle_id: null,
    })

  if (error) {
    console.error('❌ Error en compras_materiales:', error.message)
    console.error('   Código:', error.code)
    console.error('   Detalles:', error.details)
    return null
  }

  console.log('✅ INSERT exitoso en compras_materiales')
  return true
}

async function testInsertManoObra() {
  console.log('\\n🧪 Probando INSERT en mano_de_obra...')
  const { data, error } = await supabase
    .from('mano_de_obra')
    .insert({
      fecha: '2026-05-18',
      concepto: '🧪 TEST - Prueba desde app-finance',
      importe: 0.01,
      user_id: OWNER_USER_ID,
      partida_id: null,
      nivel_id: null,
      detalle_id: null,
    })

  if (error) {
    console.error('❌ Error en mano_de_obra:', error.message)
    console.error('   Código:', error.code)
    console.error('   Detalles:', error.details)
    return null
  }

  console.log('✅ INSERT exitoso en mano_de_obra')
  return true
}

async function cleanup(compraId, moId) {
  console.log('\\n🧹 Limpiando registros de prueba...')
  if (compraId) {
    const { error } = await supabase.from('compras_materiales').delete().eq('id', compraId)
    if (error) console.error('  No se pudo limpiar compra:', error.message)
    else console.log('  ✅ Compra de prueba eliminada')
  }
  if (moId) {
    const { error } = await supabase.from('mano_de_obra').delete().eq('id', moId)
    if (error) console.error('  No se pudo limpiar mano_obra:', error.message)
    else console.log('  ✅ Mano de obra de prueba eliminada')
  }
}

async function main() {
  console.log('='.repeat(60))
  console.log('🔌 Test de conectividad: app-finance → app-infraestructura')
  console.log('   URL:', INFRA_URL)
  console.log('   User ID propietario:', OWNER_USER_ID)
  console.log('='.repeat(60))

  const compraId = await testInsertCompras()
  const moId = await testInsertManoObra()

  if (compraId && moId) {
    console.log('\n✅✅ AMBOS INSERT EXITOSOS - La integración funciona correctamente')
    await cleanup(compraId, moId)
  } else {
    console.log('\n⚠️  Uno o más INSERT fallaron.')
    console.log('   Posible causa: RLS bloquea INSERT sin auth.uid().')
    console.log('   Solución: Ejecutar el siguiente SQL en el panel de Supabase de app-infraestructura:')
    console.log('')
    console.log('   -- Permitir INSERT desde anon key con user_id fijo:')
    console.log('   DROP POLICY IF EXISTS "finance_sync_insert_compras" ON compras_materiales;')
    console.log('   CREATE POLICY "finance_sync_insert_compras" ON compras_materiales')
    console.log('     FOR INSERT TO anon WITH CHECK (user_id = \'aaacc905-515a-47c5-abb4-08731a5dee26\');')
    console.log('')
    console.log('   DROP POLICY IF EXISTS "finance_sync_insert_mano_obra" ON mano_de_obra;')
    console.log('   CREATE POLICY "finance_sync_insert_mano_obra" ON mano_de_obra')
    console.log('     FOR INSERT TO anon WITH CHECK (user_id = \'aaacc905-515a-47c5-abb4-08731a5dee26\');')
  }

  console.log('\n' + '='.repeat(60))
  console.log('🏁 Test completado')
  console.log('='.repeat(60))
}

main()
