import { createClient } from '@supabase/supabase-js'

// ─────────────────────────────────────────────────────────────────────────────
// Cliente secundario de Supabase apuntando a app-infraestructura
// Se usa para insertar registros automáticamente cuando la categoría del gasto
// es "Habilitación de Infraestructura"
// ─────────────────────────────────────────────────────────────────────────────
const infraUrl = import.meta.env.VITE_INFRA_SUPABASE_URL
const infraKey = import.meta.env.VITE_INFRA_SUPABASE_ANON_KEY

let infraSupabase = null
if (infraUrl && infraKey) {
  infraSupabase = createClient(infraUrl, infraKey)
} else {
  console.warn('[InfraSync] ⚠️ VITE_INFRA_SUPABASE_URL o KEY no definidos. Sincronización deshabilitada.')
}

// UUID del usuario propietario en app-infraestructura.
// Necesario porque las tablas tienen RLS con check (auth.uid() = user_id).
// Al insertar desde app-finance con la clave anon, no hay sesión autenticada,
// por lo que debemos pasar el user_id explícitamente.
const INFRA_OWNER_USER_ID = 'aaacc905-515a-47c5-abb4-08731a5dee26'

const CATEGORIA_TRIGGER = 'Habilitacion de Infraestructura'

/**
 * Sincroniza automáticamente un gasto de app-finance con app-infraestructura.
 *
 * Si la categoría del gasto es "Habilitacion de Infraestructura", inserta un
 * registro en la tabla correspondiente de app-infraestructura según el subtipo:
 *   - 'materiales' → tabla compras_materiales
 *   - 'mano_obra'  → tabla mano_de_obra
 *
 * @param {Object} gasto   - La transacción recién creada en app-finance
 * @param {string} subtipo - 'materiales' | 'mano_obra'
 */
export async function sincronizarConInfraestructura(gasto, subtipo) {
  // Guardia: solo actuar si la categoría coincide
  if (gasto.category !== CATEGORIA_TRIGGER) {
    console.log('[InfraSync] Categoría no requiere sincronización:', gasto.category)
    return
  }

  if (!subtipo) {
    console.warn('[InfraSync] Subtipo no definido, sincronización omitida')
    return
  }

  if (!infraSupabase) {
    console.warn('[InfraSync] ⚠️ Cliente no inicializado (faltan variables de entorno). Sincronización omitida.')
    return
  }

  console.log(`[InfraSync] 🔄 Iniciando sincronización → ${subtipo} | gasto_id: ${gasto.id}`)

  try {
    if (subtipo === 'materiales') {
      // Insertar en compras_materiales
      // campos: fecha, articulo, cantidad, unidad, costo_unitario, subtotal
      const { error } = await infraSupabase
        .from('compras_materiales')
        .insert({
          fecha:          gasto.date,
          articulo:       gasto.name,
          cantidad:       1,
          unidad:         'und',
          costo_unitario: gasto.amount,
          subtotal:       gasto.amount,
          partida_id:     null,
          nivel_id:       null,
          detalle_id:     null,
          user_id:        INFRA_OWNER_USER_ID,
        })

      if (error) throw error
      console.log('[InfraSync] ✅ Compra de materiales registrada en app-infraestructura')

    } else if (subtipo === 'mano_obra') {
      // Insertar en mano_de_obra
      // campos: fecha, concepto, importe
      const { error } = await infraSupabase
        .from('mano_de_obra')
        .insert({
          fecha:      gasto.date,
          concepto:   gasto.name,
          importe:    gasto.amount,
          partida_id: null,
          nivel_id:   null,
          detalle_id: null,
          user_id:    INFRA_OWNER_USER_ID,
        })

      if (error) throw error
      console.log('[InfraSync] ✅ Pago de mano de obra registrado en app-infraestructura')

    } else {
      console.warn('[InfraSync] Subtipo desconocido:', subtipo)
    }

  } catch (err) {
    // ⚠️ El error se registra pero NO se propaga para no bloquear el flujo
    // principal de app-finance. El gasto ya fue guardado exitosamente.
    console.error('[InfraSync] ❌ Error al sincronizar con app-infraestructura:', err.message)
    // Puedes agregar aquí notificación visual si lo deseas (ej. toast de advertencia)
  }
}
