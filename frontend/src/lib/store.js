import { reactive } from 'vue'

/**
 * Sin Auth real todavia (decision del equipo para el hackathon): el
 * profesional se elige de una lista hardcodeada con los practitioners
 * ya seedeados en la base. Ver
 * supabase/migrations/20260801151213_seed_demo_organizations_and_practitioners.sql
 */
export const PRACTITIONERS = [
  { id: 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', name: 'Dra. Ana Gomez', organization: 'Hospital Central' },
  { id: 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', name: 'Dr. Bruno Silva', organization: 'Clinica del Parque' },
]

/**
 * Estado compartido minimo entre vistas (sin Pinia). `patient` es el
 * paciente identificado/dado de alta en Dashboard, que viaja a
 * Diagnostico+Prescripcion. `practitioner` es el doctor "logueado"
 * hardcodeado.
 */
export const session = reactive({
  practitioner: PRACTITIONERS[0],
  patient: null,
})

export function setPractitioner(practitioner) {
  session.practitioner = practitioner
}

export function setCurrentPatient(patient) {
  session.patient = patient
}
