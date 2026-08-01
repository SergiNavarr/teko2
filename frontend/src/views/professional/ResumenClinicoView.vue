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
          class="flex items-center gap-3 text-on-surface-variant hover:bg-surface-container-high rounded-lg px-4 py-3 mx-2"
        >
          <span class="material-symbols-outlined icon-unfilled">medical_services</span>
          <span class="font-body text-sm font-medium">Nueva Consulta</span>
        </router-link>
        <router-link
          to="/resumen-clinico"
          class="flex items-center gap-3 bg-primary-container text-on-primary-container rounded-lg px-4 py-3 mx-2"
        >
          <span class="material-symbols-outlined">summarize</span>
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

    <!-- Main Content Canvas -->
    <main class="ml-64 flex-1 flex flex-col h-screen overflow-y-auto bg-surface relative">
      <header class="flex justify-between items-center h-16 px-8 w-full sticky top-0 z-40 bg-surface/90 backdrop-blur-sm border-b border-outline-variant/20">
        <div class="flex items-center gap-3">
          <span class="bg-secondary-container text-on-secondary-container font-headline font-bold text-xs px-3 py-1 rounded-full border border-secondary/20">
            {{ session.practitioner.organization }}
          </span>
          <h2 class="font-headline text-lg font-bold text-on-surface">Resumen Clínico Unificado</h2>
        </div>
        <span v-if="summary" class="bg-tertiary-container text-on-tertiary-container text-xs font-bold px-3 py-1 rounded-full flex items-center gap-1">
          <span class="material-symbols-outlined text-[14px]">bolt</span> Sintetizado por IA
        </span>
      </header>

      <div class="p-8 max-w-7xl mx-auto w-full space-y-6">
        <!-- Búsqueda por DNI: "el segundo médico sin acceso previo" -->
        <section class="bg-surface-container-lowest p-6 rounded-2xl border border-outline-variant/30 shadow-sm">
          <p class="text-sm text-on-surface-variant mb-3">
            Ingresá el DNI del paciente para ver su historia clínica completa, generada por otras instituciones.
          </p>
          <div class="flex gap-3 max-w-xl">
            <input
              v-model="searchDni"
              class="flex-1 px-4 py-3 bg-surface-container-low border-none rounded-xl text-on-surface focus:ring-2 focus:ring-primary font-body"
              placeholder="Ingrese DNI del paciente"
              type="text"
              @keyup.enter="buscar"
            />
            <button
              class="bg-primary text-on-primary px-6 py-3 rounded-xl font-body font-medium hover:bg-primary-dim transition-colors shadow-sm whitespace-nowrap"
              :disabled="isLoading"
              @click="buscar"
            >
              {{ isLoading ? 'Buscando...' : 'Buscar' }}
            </button>
          </div>
          <p v-if="errorMessage" class="text-sm text-error mt-3">{{ errorMessage }}</p>
        </section>

        <template v-if="summary">
          <!-- Patient Context Bar -->
          <div class="bg-surface-container-lowest p-6 rounded-2xl border border-outline-variant/30 flex justify-between items-center shadow-sm">
            <div class="flex items-center gap-4">
              <div class="w-12 h-12 rounded-full bg-primary-container text-on-primary-container flex items-center justify-center font-bold font-headline text-lg">
                {{ initials }}
              </div>
              <div>
                <h3 class="font-headline text-xl font-bold text-on-surface">{{ patientName }}</h3>
                <p class="text-xs text-on-surface-variant">DNI: {{ summary.patient.dni }}</p>
              </div>
            </div>
            <div class="flex gap-2 flex-wrap">
              <span
                v-for="a in summary.ai_summary.allergies"
                :key="a"
                class="bg-error-container text-on-error-container text-xs font-bold px-3 py-1 rounded-full flex items-center gap-1"
              >
                <span class="material-symbols-outlined text-[14px]">warning</span> {{ a }}
              </span>
            </div>
          </div>

          <!-- AI Clinical Summary Card (WOW Moment Banner) -->
          <div class="bg-gradient-to-r from-primary-container/60 via-surface-container-lowest to-tertiary-container/40 p-6 rounded-2xl border border-primary/30 shadow-md relative overflow-hidden">
            <div class="flex items-center gap-2 mb-3">
              <span class="material-symbols-outlined text-primary text-2xl">auto_awesome</span>
              <h4 class="font-headline font-extrabold text-lg text-primary">Síntesis Inteligente TekoNex IA</h4>
              <span class="text-[11px] text-on-surface-variant bg-white/80 px-2 py-0.5 rounded border border-outline-variant/30 ml-auto">
                Consolidación unificada desde {{ institutionsCount }} institución(es)
              </span>
            </div>
            <p class="text-on-surface font-body text-sm leading-relaxed bg-white/60 backdrop-blur-sm p-4 rounded-xl border border-white/80">
              "{{ summary.ai_summary.summary_text }}"
            </p>
          </div>

          <!-- Two Column Breakdown -->
          <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
            <div class="bg-surface-container-lowest p-6 rounded-2xl border border-outline-variant/30 shadow-sm space-y-4">
              <div class="flex items-center justify-between border-b border-outline-variant/20 pb-3">
                <div class="flex items-center gap-2">
                  <span class="material-symbols-outlined text-secondary">clinical_notes</span>
                  <h4 class="font-headline font-bold text-base text-on-surface">Historial Unificado de Diagnósticos</h4>
                </div>
                <span class="text-xs font-medium text-on-surface-variant">FHIR Condition</span>
              </div>
              <div class="space-y-3">
                <p v-if="!summary.raw.conditions.length" class="text-sm text-on-surface-variant">Sin diagnósticos registrados.</p>
                <div v-for="(diag, i) in summary.raw.conditions" :key="i" class="p-4 bg-surface-container-low rounded-xl flex justify-between items-center border border-outline-variant/20">
                  <div>
                    <h5 class="font-bold text-sm text-on-surface">{{ diag.resource?.code?.text || diag.resource?.code?.coding?.[0]?.display }}</h5>
                    <p class="text-xs text-on-surface-variant mt-0.5">
                      {{ formatDate(diag.created_at) }} • <span class="text-primary font-semibold">{{ diag.institution || 'Institución desconocida' }}</span>
                    </p>
                  </div>
                </div>
              </div>
            </div>

            <div class="bg-surface-container-lowest p-6 rounded-2xl border border-outline-variant/30 shadow-sm space-y-4">
              <div class="flex items-center justify-between border-b border-outline-variant/20 pb-3">
                <div class="flex items-center gap-2">
                  <span class="material-symbols-outlined text-tertiary">medication</span>
                  <h4 class="font-headline font-bold text-base text-on-surface">Medicación Activa</h4>
                </div>
                <span class="text-xs font-medium text-on-surface-variant">FHIR MedicationRequest</span>
              </div>
              <div class="space-y-3">
                <p v-if="!summary.raw.medication_requests.length" class="text-sm text-on-surface-variant">Sin medicación activa.</p>
                <div v-for="(med, i) in summary.raw.medication_requests" :key="i" class="p-4 bg-surface-container-low rounded-xl flex justify-between items-center border border-outline-variant/20">
                  <div>
                    <h5 class="font-bold text-sm text-on-surface">{{ med.resource?.medicationCodeableConcept?.text }}</h5>
                    <p class="text-xs text-on-surface-variant mt-0.5">{{ med.resource?.dosageInstruction?.[0]?.text }} • {{ med.institution || 'Institución desconocida' }}</p>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Inter-Institutional Timeline -->
          <div class="bg-surface-container-lowest p-6 rounded-2xl border border-outline-variant/30 shadow-sm space-y-4">
            <h4 class="font-headline font-bold text-base text-on-surface flex items-center gap-2">
              <span class="material-symbols-outlined text-primary">timeline</span>
              Línea de Tiempo de Atención Inter-Institucional
            </h4>
            <p v-if="!timeline.length" class="text-sm text-on-surface-variant">Sin eventos registrados.</p>
            <div v-else class="relative pl-6 border-l-2 border-primary/30 space-y-6">
              <div v-for="(event, i) in timeline" :key="i" class="relative">
                <div class="absolute -left-[31px] top-0 w-4 h-4 rounded-full bg-primary border-4 border-white shadow"></div>
                <div class="flex justify-between items-start">
                  <div>
                    <h5 class="font-bold text-sm text-on-surface">{{ event.titulo }}</h5>
                    <p class="text-xs text-on-surface-variant">{{ event.descripcion }}</p>
                  </div>
                  <div class="text-right">
                    <span class="text-xs font-bold text-primary bg-primary-container/40 px-2 py-0.5 rounded">{{ event.institucion }}</span>
                    <p class="text-[11px] text-on-surface-variant mt-0.5">{{ formatDate(event.fecha) }}</p>
                  </div>
                </div>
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
import { useRoute } from 'vue-router'
import { getPatientSummary } from '@/lib/api'
import { session } from '@/lib/store'

const route = useRoute()
const searchDni = ref(route.query.dni || '')
const summary = ref(null)
const isLoading = ref(false)
const errorMessage = ref('')

const patientName = computed(() => summary.value?.patient?.resource?.name?.[0]?.text || 'Paciente')
const initials = computed(() =>
  patientName.value.split(' ').filter(Boolean).slice(0, 2).map((w) => w[0]).join('').toUpperCase()
)
const institutionsCount = computed(() => {
  if (!summary.value) return 0
  const all = [...summary.value.raw.conditions, ...summary.value.raw.medication_requests]
  return new Set(all.map((r) => r.institution).filter(Boolean)).size
})
const timeline = computed(() => {
  if (!summary.value) return []
  const conditionEvents = summary.value.raw.conditions.map((c) => ({
    titulo: 'Diagnóstico registrado',
    descripcion: c.resource?.code?.text || c.resource?.code?.coding?.[0]?.display || 'Condición',
    institucion: c.institution || 'Institución desconocida',
    fecha: c.created_at,
  }))
  const medEvents = summary.value.raw.medication_requests.map((m) => ({
    titulo: 'Prescripción emitida',
    descripcion: m.resource?.medicationCodeableConcept?.text || 'Medicación',
    institucion: m.institution || 'Institución desconocida',
    fecha: m.created_at,
  }))
  return [...conditionEvents, ...medEvents].sort((a, b) => new Date(b.fecha) - new Date(a.fecha))
})

function formatDate(iso) {
  if (!iso) return ''
  return new Date(iso).toLocaleDateString('es-AR')
}

async function buscar() {
  const dni = searchDni.value.trim()
  if (!dni) return
  isLoading.value = true
  errorMessage.value = ''
  summary.value = null

  const { status, body } = await getPatientSummary(dni)
  isLoading.value = false

  if (status !== 200) {
    errorMessage.value = body?.error || 'No se pudo obtener el resumen del paciente.'
    return
  }
  summary.value = body
}

onMounted(() => {
  if (searchDni.value) buscar()
})
</script>
