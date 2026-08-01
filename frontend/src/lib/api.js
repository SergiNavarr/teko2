import { FunctionsHttpError } from '@supabase/supabase-js'
import { supabase } from './supabase'

/**
 * Llama a una Edge Function y devuelve siempre { status, body }, sea
 * 2xx o no (ej: create-patient responde 409 a proposito cuando el DNI
 * ya existe). Las vistas deciden que hacer segun el status.
 */
async function invoke(functionName, payload) {
  const { data, error } = await supabase.functions.invoke(functionName, { body: payload })

  if (error) {
    if (error instanceof FunctionsHttpError) {
      const body = await error.context.json()
      return { status: error.context.status, body }
    }
    return { status: 0, body: { error: error.message } }
  }

  return { status: 200, body: data }
}

/**
 * Busca un paciente existente por DNI. Lectura simple: SELECT directo
 * a la tabla (tiene policy authenticated_read), sin pasar por Edge
 * Function. Devuelve null si no existe.
 */
export async function findPatientByDni(dni) {
  const { data, error } = await supabase
    .from('patients')
    .select('id, dni, resource')
    .eq('dni', dni)
    .maybeSingle()
  if (error) throw error
  return data
}

/**
 * Trae conditions, medication_requests (activas) y allergy_intolerances
 * de un paciente. Lectura simple, directo a las tablas (no gasta
 * llamada de IA) -- pensado para paneles tipo dashboard, no para el
 * resumen sintetizado (eso es getPatientSummary).
 */
export async function getPatientClinicalData(patientId) {
  const [conditions, medicationRequests, allergies] = await Promise.all([
    supabase.from('conditions').select('resource, clinical_status').eq('patient_id', patientId),
    supabase.from('medication_requests').select('resource, status').eq('patient_id', patientId).eq('status', 'active'),
    supabase.from('allergy_intolerances').select('resource, criticality').eq('patient_id', patientId),
  ])
  if (conditions.error) throw conditions.error
  if (medicationRequests.error) throw medicationRequests.error
  if (allergies.error) throw allergies.error

  return {
    conditions: conditions.data ?? [],
    medicationRequests: medicationRequests.data ?? [],
    allergies: allergies.data ?? [],
  }
}

/**
 * Da de alta un paciente nuevo.
 * status 201 -> { patient, created: true }
 * status 409 -> { patient, created: false } (el DNI ya existia)
 */
export async function createPatient({ dni, name, birthDate, gender, phone }) {
  return invoke('create-patient', { dni, name, birth_date: birthDate, gender, phone })
}

/**
 * Estructura diagnostico/prescripcion en lenguaje natural con IA a
 * Condition/MedicationRequest, valida contra alergias y medicacion
 * activa, y guarda los recursos.
 * body -> { condition, medication_request, alert: { has_conflict, message } }
 */
export async function createPrescription({ patientId, practitionerId, diagnosisText, prescriptionText }) {
  return invoke('create-prescription', {
    patient_id: patientId,
    practitioner_id: practitionerId,
    diagnosis_text: diagnosisText,
    prescription_text: prescriptionText,
  })
}

/**
 * El "salto de institucion": resumen generado por IA de TODA la
 * historia del paciente (cruza instituciones a proposito), buscando
 * por DNI. Cada item de `raw.*` es { resource, institution } -- el
 * nombre de la institucion de origen, solo para mostrar, nunca se usa
 * para filtrar.
 * body -> { patient, ai_summary: { summary_text, active_conditions, active_medications, allergies, recent_studies }, raw }
 */
export async function getPatientSummary(dni) {
  return invoke('get-patient-summary', { dni })
}
