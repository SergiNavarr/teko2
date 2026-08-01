import { createClient } from '@supabase/supabase-js'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL || ''
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY || ''

if (!supabaseUrl || !supabaseAnonKey) {
  console.warn(
    '[TekoNex Supabase Warning]: Falta configurar VITE_SUPABASE_URL o VITE_SUPABASE_ANON_KEY en .env.local'
  )
}

export const supabase = createClient(
  supabaseUrl || 'https://placeholder.supabase.co',
  supabaseAnonKey || 'placeholder-anon-key'
)

/**
 * Helper para llamar a Edge Functions de Supabase de manera estandarizada.
 * @param {string} functionName - Nombre de la Edge Function en /supabase/functions/
 * @param {object} payload - Cuerpo de la solicitud
 */
export async function invokeEdgeFunction(functionName, payload) {
  try {
    const { data, error } = await supabase.functions.invoke(functionName, {
      body: payload
    })
    if (error) throw error
    return { data, error: null }
  } catch (err) {
    console.error(`[EdgeFunction Error - ${functionName}]:`, err)
    return { data: null, error: err }
  }
}
