<template>
  <div class="bg-background text-on-background font-body antialiased flex h-screen overflow-hidden">
    <!-- SideNavBar -->
    <nav class="bg-surface-container h-screen w-64 fixed left-0 top-0 shadow-sm flex flex-col py-4 space-y-2 z-50">
      <div class="px-6 mb-6 flex flex-col items-center">
        <h1 class="font-headline text-lg font-black text-on-surface text-center">TekoNex</h1>
        <p class="text-xs text-on-surface-variant text-center mt-1">Vista Profesional</p>
      </div>

      <div class="flex-grow space-y-1">
        <router-link
          to="/dashboard"
          class="flex items-center gap-3 text-on-surface-variant hover:bg-surface-container-high rounded-lg px-4 py-3 mx-2 transition-all"
        >
          <span class="material-symbols-outlined icon-unfilled">arrow_back</span>
          <span class="font-body text-sm font-medium">Volver al Dashboard</span>
        </router-link>
        <router-link
          to="/consulta"
          class="flex items-center gap-3 bg-primary-container text-on-primary-container rounded-lg px-4 py-3 mx-2"
        >
          <span class="material-symbols-outlined">medical_services</span>
          <span class="font-body text-sm font-medium">Nueva Consulta</span>
        </router-link>
        <router-link
          to="/resumen-clinico"
          class="flex items-center gap-3 text-on-surface-variant hover:bg-surface-container-high rounded-lg px-4 py-3 mx-2"
        >
          <span class="material-symbols-outlined icon-unfilled">summarize</span>
          <span class="font-body text-sm font-medium">Resumen Clínico</span>
        </router-link>
      </div>

      <div class="px-2 pb-2">
        <div class="flex items-center p-3 rounded-xl bg-surface-container-high">
          <div class="flex-1 min-w-0">
            <p class="text-sm font-medium text-on-surface truncate font-headline">{{ session.practitioner.name }}</p>
            <p class="text-xs text-on-surface-variant truncate">{{ session.practitioner.organization }}</p>
          </div>
        </div>
      </div>
    </nav>

    <!-- Main Content -->
    <main class="ml-64 flex-1 flex flex-col h-screen overflow-y-auto bg-surface relative">
      <header class="flex justify-between items-center h-16 px-8 w-full sticky top-0 z-40 bg-surface/90 backdrop-blur-sm border-b border-outline-variant/20">
        <h2 class="font-headline text-xl font-bold text-on-surface">Nueva Consulta</h2>
        <span class="text-sm text-on-surface-variant">Diagnóstico + Prescripción en un paso</span>
      </header>

      <div class="p-8 max-w-7xl mx-auto w-full space-y-6">
        <!-- Sin paciente seleccionado -->
        <div v-if="!session.patient" class="bg-surface-container-lowest p-8 rounded-2xl border border-outline-variant/30 text-center space-y-3">
          <p class="text-on-surface-variant">No hay ningún paciente seleccionado.</p>
          <router-link to="/dashboard" class="text-primary font-medium hover:text-primary-dim">Buscar un paciente primero</router-link>
        </div>

        <template v-else>
          <!-- Patient Context Banner -->
          <div class="bg-surface-container-lowest p-6 rounded-2xl border border-outline-variant/30 flex justify-between items-center shadow-sm">
            <div class="flex items-center gap-4">
              <div class="w-12 h-12 rounded-full bg-primary-container text-on-primary-container flex items-center justify-center font-bold font-headline text-lg">
                {{ initials }}
              </div>
              <div>
                <h3 class="font-headline text-lg font-bold text-on-surface">{{ session.patient.name }}</h3>
                <p class="text-xs text-on-surface-variant">DNI: {{ session.patient.dni }}</p>
              </div>
            </div>
            <div class="flex gap-2">
              <span
                v-for="allergy in allergies"
                :key="allergy"
                class="bg-error-container text-on-error-container text-xs font-bold px-3 py-1 rounded-full flex items-center gap-1"
              >
                <span class="material-symbols-outlined text-[14px]">warning</span> Alergia: {{ allergy }}
              </span>
            </div>
          </div>

          <!-- Conflict Warning Banner -->
          <div v-if="result?.alert?.has_conflict" class="bg-error-container/30 border-2 border-error text-error p-5 rounded-2xl flex items-start gap-4 shadow-sm">
            <span class="material-symbols-outlined text-3xl text-error">gpp_bad</span>
            <div class="flex-1">
              <h4 class="font-headline font-bold text-base text-error-dim">ALERTA DE SEGURIDAD CLÍNICA</h4>
              <p class="text-sm text-on-error-container mt-1 font-body">{{ result.alert.message }}</p>
              <p class="text-xs text-on-error-container mt-2">La prescripción ya quedó guardada; corregila con una nueva consulta si hace falta cambiar el medicamento.</p>
            </div>
          </div>

          <!-- Success Banner -->
          <div v-else-if="result" class="bg-tertiary-container/40 border border-tertiary text-on-tertiary-container p-4 rounded-2xl flex items-center gap-3">
            <span class="material-symbols-outlined text-2xl text-tertiary">check_circle</span>
            <div>
              <h4 class="font-headline font-bold text-sm text-tertiary-dim">Consulta guardada correctamente</h4>
              <p class="text-xs text-on-tertiary-container">
                {{ result.whatsapp?.sent ? 'Receta enviada por WhatsApp al paciente.' : `WhatsApp no enviado: ${result.whatsapp?.error || 'sin teléfono registrado'}` }}
              </p>
            </div>
          </div>

          <!-- Form -->
          <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
            <div class="bg-surface-container-lowest p-6 rounded-2xl border border-outline-variant/30 shadow-sm flex flex-col justify-between">
              <div class="space-y-4">
                <div>
                  <div class="flex items-center gap-2 mb-2">
                    <span class="material-symbols-outlined text-primary">edit_note</span>
                    <h4 class="font-headline font-bold text-lg text-on-surface">Diagnóstico (opcional)</h4>
                  </div>
                  <textarea
                    v-model="diagnosisText"
                    rows="4"
                    class="w-full p-4 bg-surface-container-low border border-outline-variant/30 rounded-xl text-on-surface focus:ring-2 focus:ring-primary focus:outline-none text-sm font-body leading-relaxed"
                    placeholder="Ej: Paciente con cefalea pulsátil y presión 150/95. Se diagnostica Hipertensión Arterial."
                  ></textarea>
                </div>
                <div>
                  <div class="flex items-center gap-2 mb-2">
                    <span class="material-symbols-outlined text-secondary">prescriptions</span>
                    <h4 class="font-headline font-bold text-lg text-on-surface">Prescripción</h4>
                  </div>
                  <textarea
                    v-model="prescriptionText"
                    rows="4"
                    class="w-full p-4 bg-surface-container-low border border-outline-variant/30 rounded-xl text-on-surface focus:ring-2 focus:ring-primary focus:outline-none text-sm font-body leading-relaxed"
                    placeholder="Ej: Amoxicilina 500 mg cada 8 horas por 7 días vía oral."
                  ></textarea>
                </div>
              </div>

              <div class="mt-6">
                <button
                  @click="guardarConsulta"
                  :disabled="isProcessing || !prescriptionText.trim()"
                  class="w-full bg-primary text-on-primary py-3.5 px-6 rounded-xl font-body font-semibold text-sm hover:bg-primary-dim transition-all flex items-center justify-center gap-2 shadow-sm disabled:opacity-50"
                >
                  <span class="material-symbols-outlined">{{ isProcessing ? 'sync' : 'auto_awesome' }}</span>
                  {{ isProcessing ? 'Estructurando con IA y guardando...' : 'Estructurar y Guardar' }}
                </button>
                <p v-if="errorMessage" class="text-xs text-error mt-2">{{ errorMessage }}</p>
              </div>
            </div>

            <!-- FHIR Preview -->
            <div class="bg-surface-container-lowest p-6 rounded-2xl border border-outline-variant/30 shadow-sm">
              <div v-if="!result" class="h-64 flex flex-col items-center justify-center text-center p-6 border-2 border-dashed border-outline-variant/30 rounded-xl text-on-surface-variant">
                <span class="material-symbols-outlined text-4xl mb-2 text-outline">psychology</span>
                <p class="text-sm">Completá la prescripción y presioná <strong>"Estructurar y Guardar"</strong> para ver los recursos FHIR generados.</p>
              </div>
              <div v-else class="space-y-4 text-xs font-body">
                <div v-if="result.condition" class="p-4 bg-surface-container-low rounded-xl space-y-2">
                  <p class="font-bold text-on-surface">Condition</p>
                  <p>{{ result.condition.code?.text || result.condition.code?.coding?.[0]?.display }}</p>
                </div>
                <div class="p-4 bg-surface-container-low rounded-xl space-y-2">
                  <p class="font-bold text-on-surface">MedicationRequest</p>
                  <p>{{ result.medication_request.medicationCodeableConcept?.text }}</p>
                  <p class="text-on-surface-variant">{{ result.medication_request.dosageInstruction?.[0]?.text }}</p>
                </div>
                <router-link
                  :to="{ path: '/resumen-clinico', query: { dni: session.patient.dni } }"
                  class="inline-flex items-center gap-1 text-primary font-medium hover:text-primary-dim"
                >
                  Ver resumen clínico <span class="material-symbols-outlined text-[18px]">chevron_right</span>
                </router-link>
              </div>
            </div>
          </div>
        </template>
      </div>
    </main>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { createPrescription, getPatientClinicalData } from '@/lib/api'
import { session } from '@/lib/store'

const diagnosisText = ref('')
const prescriptionText = ref('')
const isProcessing = ref(false)
const result = ref(null)
const errorMessage = ref('')
const allergies = ref([])

const initials = computed(() => {
  const name = session.patient?.name || ''
  return name.split(' ').filter(Boolean).slice(0, 2).map((w) => w[0]).join('').toUpperCase()
})

async function guardarConsulta() {
  if (!prescriptionText.value.trim() || !session.patient) return
  isProcessing.value = true
  errorMessage.value = ''
  result.value = null

  const { status, body } = await createPrescription({
    patientId: session.patient.id,
    practitionerId: session.practitioner.id,
    diagnosisText: diagnosisText.value.trim() || undefined,
    prescriptionText: prescriptionText.value.trim(),
  })

  isProcessing.value = false

  if (status !== 200) {
    errorMessage.value = body?.error || 'No se pudo procesar la consulta.'
    return
  }

  result.value = body
}

onMounted(async () => {
  if (!session.patient) return
  const data = await getPatientClinicalData(session.patient.id)
  allergies.value = data.allergies.map((a) => a.resource?.code?.text).filter(Boolean)
})
</script>
