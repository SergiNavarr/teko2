<template>
  <div class="bg-background text-on-background font-body antialiased flex h-screen overflow-hidden">
    <!-- SideNavBar -->
    <nav class="bg-surface-container h-screen w-64 fixed left-0 top-0 shadow-sm flex flex-col py-4 space-y-2 z-50">
      <!-- Brand / Header -->
      <div class="px-6 mb-6 flex flex-col items-center">
        <img
          alt="TekoNex EHR Logo"
          class="h-16 w-16 mb-4 object-contain rounded-lg"
          src="https://lh3.googleusercontent.com/aida-public/AB6AXuAzveL2ZdohaH38hzO1fAkvlAfkWEZQc3VaZEg85yz_kWvNFv-wlXUccRGnQ-gwLqf9ia2DmNMjJrP1BmMFBrIz4bxWhtLl69deXeWaGjx_3pUh12S5HX03mN1ZqVIVlYjx-HHI5oIN7I5jF8eUJtO_eMX5DBQXiLscRMbxlT-1Ofec0EHTkA42Jb9GhhKNNPFDBYzFXQNvNzR5veuosO94NwdbSgVbki2NwgvmR70JukluqFXdszE7HGAPLU0Jft94JJL-y-OENNH3"
        />
        <h1 class="font-headline text-lg font-black text-on-surface text-center">TekoNex</h1>
        <p class="text-xs text-on-surface-variant text-center mt-1">Vista Profesional</p>
      </div>

      <!-- Navigation Links -->
      <div class="flex-grow space-y-1">
        <router-link
          to="/dashboard"
          class="flex items-center gap-3 bg-primary-container text-on-primary-container rounded-lg px-4 py-3 mx-2 active:scale-95 duration-150"
        >
          <span class="material-symbols-outlined">person_search</span>
          <span class="font-body text-sm font-medium">Buscar Paciente</span>
        </router-link>

        <router-link
          to="/diagnostico"
          class="flex items-center gap-3 text-on-surface-variant px-4 py-3 mx-2 hover:bg-surface-container-high rounded-lg transition-all active:scale-95 duration-150"
        >
          <span class="material-symbols-outlined icon-unfilled">medical_services</span>
          <span class="font-body text-sm font-medium">Nuevo Diagnóstico</span>
        </router-link>

        <router-link
          to="/prescripcion"
          class="flex items-center gap-3 text-on-surface-variant px-4 py-3 mx-2 hover:bg-surface-container-high rounded-lg transition-all active:scale-95 duration-150"
        >
          <span class="material-symbols-outlined icon-unfilled">prescriptions</span>
          <span class="font-body text-sm font-medium">Nueva Prescripción</span>
        </router-link>

        <router-link
          to="/resumen-clinico"
          class="flex items-center gap-3 text-on-surface-variant px-4 py-3 mx-2 hover:bg-surface-container-high rounded-lg transition-all active:scale-95 duration-150"
        >
          <span class="material-symbols-outlined icon-unfilled">summarize</span>
          <span class="font-body text-sm font-medium">Resumen Clínico</span>
        </router-link>
      </div>

      <!-- CTA -->
      <div class="px-4 mt-auto mb-4">
        <button
          @click="router.push('/diagnostico')"
          class="w-full bg-primary text-on-primary py-2.5 rounded-full font-body text-sm font-medium hover:bg-primary-dim transition-colors shadow-sm flex items-center justify-center gap-2"
        >
          <span class="material-symbols-outlined text-[20px]">add</span>
          Nueva Consulta
        </button>
      </div>

      <!-- Footer / Profile: selector de doctor (sin Auth real todavia) -->
      <div class="px-2 pb-2">
        <div class="p-3 rounded-xl bg-surface-container-high space-y-1">
          <label class="text-[10px] uppercase tracking-wider text-on-surface-variant font-bold">Profesional (demo)</label>
          <select
            v-model="session.practitioner"
            class="w-full bg-transparent text-sm font-medium text-on-surface font-headline border-none focus:ring-0 p-0"
          >
            <option v-for="p in PRACTITIONERS" :key="p.id" :value="p">{{ p.name }}</option>
          </select>
          <p class="text-xs text-on-surface-variant truncate">{{ session.practitioner.organization }}</p>
        </div>
      </div>
    </nav>

    <PatientRegisterModal
      :is-open="showRegisterModal"
      :initial-dni="searchDni"
      @close="showRegisterModal = false"
      @registered="onPatientRegistered"
    />

    <!-- Main Content Area -->
    <main class="ml-64 flex-1 flex flex-col h-screen overflow-y-auto bg-surface relative">
      <!-- Top App Bar -->
      <header class="flex justify-between items-center h-16 px-8 w-full sticky top-0 z-40 bg-surface/90 backdrop-blur-sm">
        <h2 class="font-headline text-xl font-bold text-on-surface">Buscar Paciente</h2>
        <div class="flex items-center gap-4">
          <p class="text-sm font-medium text-on-surface-variant hidden md:block">{{ currentDate }}</p>
          <button class="relative p-2 text-on-surface-variant hover:bg-surface-container-low rounded-full transition-colors">
            <span class="material-symbols-outlined">notifications</span>
            <span class="absolute top-1.5 right-1.5 w-2.5 h-2.5 bg-error rounded-full border-2 border-surface"></span>
          </button>
        </div>
      </header>

      <!-- Content Canvas -->
      <div class="p-8 max-w-7xl mx-auto w-full space-y-8">
        <!-- Search Section -->
        <section class="bg-surface-container-lowest p-8 rounded-2xl shadow-sm border border-outline-variant/30 text-center space-y-4">
          <div class="inline-flex items-center justify-center w-12 h-12 bg-primary-container text-on-primary-container rounded-full mb-2">
            <span class="material-symbols-outlined text-[24px]">badge</span>
          </div>
          <div>
            <p class="text-on-surface-variant text-sm font-medium mb-6">Ingresa el DNI para identificar al paciente o darlo de alta</p>
          </div>
          <div class="max-w-xl mx-auto flex gap-3">
            <div class="relative flex-1">
              <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                <span class="material-symbols-outlined text-outline">search</span>
              </div>
              <input
                v-model="searchDni"
                class="w-full pl-11 pr-4 py-3.5 bg-surface-container-low border-none rounded-xl text-on-surface focus:ring-2 focus:ring-primary placeholder-outline-variant font-body"
                placeholder="Ingrese DNI del paciente"
                type="text"
                @keyup.enter="buscarPaciente"
              />
            </div>
            <button
              class="bg-primary text-on-primary px-6 py-3.5 rounded-xl font-body font-medium hover:bg-primary-dim transition-colors shadow-sm whitespace-nowrap"
              @click="buscarPaciente"
            >
              Buscar
            </button>
          </div>
        </section>

        <!-- Patient Profile Card (Result) -->
        <template v-if="patient">
          <section class="bg-surface-container-lowest rounded-2xl shadow-sm border border-outline-variant/30 overflow-hidden">
            <!-- Header / Identity -->
            <div class="p-6 md:p-8 flex flex-col md:flex-row justify-between items-start md:items-center gap-6 border-b border-surface-container">
              <div class="flex items-center gap-5">
                <div class="relative">
                  <img
                    :alt="patient.name"
                    class="w-20 h-20 rounded-full object-cover border-4 border-surface-container shadow-sm"
                    src="https://lh3.googleusercontent.com/aida-public/AB6AXuA4PhNclgeX1ubUqivFsNTn2VPBDx9yVtxIsXfyVRHa0bv2z5CTtkXbKES9N5mjTkU4_xaZHEx1VcsfVyfGMmczazQT2i2f2JJqyrLZnQ9mV7c8qv7EGE1fBnXkYU6Bi-TEPFQcxbdiREpxD_y122zkRUbWrUvt9FXD-q_C3ii_8yt8InRy9B201lOXT1kli8-b2ZLb7hQBbUL_132bT4KmyIpJzwz8iD3RoMIzTxXNIRku2UbO-FToy7RJLGgZngvaCG9H3V6xhWkK"
                  />
                  <div class="absolute -bottom-1 -right-1 bg-tertiary-container text-on-tertiary-container p-1 rounded-full border-2 border-surface-container-lowest">
                    <span class="material-symbols-outlined text-[14px]">verified</span>
                  </div>
                </div>
                <div>
                  <h3 class="font-headline text-2xl font-bold text-on-surface">{{ patient.name }}</h3>
                  <div class="flex flex-wrap items-center gap-x-4 gap-y-1 mt-1 text-sm font-medium text-on-surface-variant">
                    <span class="flex items-center gap-1"><span class="material-symbols-outlined text-[16px]">badge</span> DNI: {{ patient.dni }}</span>
                    <span v-if="patient.gender" class="flex items-center gap-1"><span class="material-symbols-outlined text-[16px]">wc</span> {{ patient.gender }}</span>
                  </div>
                </div>
              </div>

              <!-- Global Actions -->
              <div class="flex flex-wrap gap-3 w-full md:w-auto">
                <router-link
                  :to="{ path: '/resumen-clinico', query: { dni: patient.dni } }"
                  class="flex-1 md:flex-none border border-outline px-4 py-2 rounded-lg font-body text-sm font-medium text-on-surface hover:bg-surface-container transition-colors flex items-center justify-center gap-2"
                >
                  <span class="material-symbols-outlined text-[18px]">summarize</span>
                  Ver Resumen
                </router-link>
                <router-link
                  to="/consulta"
                  class="flex-1 md:flex-none bg-primary text-on-primary px-4 py-2 rounded-lg font-body text-sm font-medium hover:bg-primary-dim transition-colors shadow-sm flex items-center justify-center gap-2"
                >
                  <span class="material-symbols-outlined text-[18px]">medical_services</span>
                  Nueva Consulta
                </router-link>
              </div>
            </div>

            <!-- Alerts / Badges Bar -->
            <div v-if="clinicalData.allergies.length" class="bg-surface-container-low px-6 md:px-8 py-3 flex flex-wrap gap-3 items-center">
              <span class="text-xs font-bold text-on-surface-variant uppercase tracking-wider mr-2">Alertas:</span>
              <span
                v-for="allergy in clinicalData.allergies"
                :key="allergy.resource?.code?.text"
                class="inline-flex items-center gap-1.5 bg-error-container text-on-error-container px-3 py-1 rounded-full text-xs font-bold border border-error/20"
              >
                <span class="material-symbols-outlined text-[14px]">warning</span>
                Alergia: {{ allergy.resource?.code?.text || 'Sin especificar' }}
              </span>
            </div>
          </section>

          <!-- Two-Column Bento Details Grid -->
          <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 pb-12">
            <!-- Diagnósticos Recientes -->
            <section class="bg-surface-container-lowest rounded-2xl p-6 shadow-sm border border-outline-variant/30 flex flex-col">
              <div class="flex items-center justify-between mb-6">
                <div class="flex items-center gap-3">
                  <div class="p-2 bg-secondary-container rounded-lg text-on-secondary-container">
                    <span class="material-symbols-outlined">clinical_notes</span>
                  </div>
                  <h4 class="font-headline text-lg font-bold text-on-surface">Diagnósticos Recientes</h4>
                </div>
                <router-link to="/consulta" class="text-primary hover:text-primary-dim font-medium text-sm flex items-center gap-1">
                  Nueva consulta <span class="material-symbols-outlined text-[18px]">chevron_right</span>
                </router-link>
              </div>
              <div class="space-y-4 flex-1">
                <p v-if="!clinicalData.conditions.length" class="text-sm text-on-surface-variant">Sin diagnósticos registrados.</p>
                <div
                  v-for="diag in clinicalData.conditions"
                  :key="diag.resource?.id ?? diag.resource?.code?.text"
                  class="group p-4 rounded-xl border border-surface-container hover:border-outline-variant/50 hover:bg-surface-container-lowest transition-all"
                >
                  <div class="flex justify-between items-start mb-2">
                    <h5 class="font-bold text-on-surface text-base">{{ diag.resource?.code?.text || 'Diagnóstico' }}</h5>
                    <span class="bg-surface-container text-on-surface-variant px-2 py-0.5 rounded text-xs font-medium border border-outline-variant/30">{{ diag.clinical_status }}</span>
                  </div>
                  <div v-if="diag.resource?.onsetDateTime" class="flex items-center gap-4 text-xs text-on-surface-variant mt-3">
                    <span class="flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">calendar_today</span> {{ diag.resource.onsetDateTime.split('T')[0] }}</span>
                  </div>
                </div>
              </div>
            </section>

            <!-- Medicación Activa -->
            <section class="bg-surface-container-lowest rounded-2xl p-6 shadow-sm border border-outline-variant/30 flex flex-col">
              <div class="flex items-center justify-between mb-6">
                <div class="flex items-center gap-3">
                  <div class="p-2 bg-tertiary-container rounded-lg text-on-tertiary-container">
                    <span class="material-symbols-outlined">medication</span>
                  </div>
                  <h4 class="font-headline text-lg font-bold text-on-surface">Medicación Activa</h4>
                </div>
                <router-link to="/consulta" class="text-primary hover:text-primary-dim font-medium text-sm flex items-center gap-1">
                  Nueva consulta <span class="material-symbols-outlined text-[18px]">chevron_right</span>
                </router-link>
              </div>
              <div class="space-y-4 flex-1">
                <p v-if="!clinicalData.medicationRequests.length" class="text-sm text-on-surface-variant">Sin medicación activa.</p>
                <div
                  v-for="med in clinicalData.medicationRequests"
                  :key="med.resource?.id ?? med.resource?.medicationCodeableConcept?.text"
                  class="flex items-center p-4 rounded-xl border border-surface-container bg-surface-container-low/50"
                >
                  <div class="w-10 h-10 rounded-full bg-white flex items-center justify-center border border-outline-variant/20 mr-4 shadow-sm text-primary">
                    <span class="material-symbols-outlined">pill</span>
                  </div>
                  <div class="flex-1">
                    <h5 class="font-bold text-on-surface text-sm">{{ med.resource?.medicationCodeableConcept?.text || 'Medicación' }}</h5>
                    <p class="text-xs text-on-surface-variant mt-0.5">{{ med.resource?.dosageInstruction?.[0]?.text || '' }}</p>
                  </div>
                </div>
              </div>
            </section>
          </div>
        </template>
        <p v-else-if="searched" class="text-center text-on-surface-variant">No se encontró ningún paciente con ese DNI.</p>
      </div>
    </main>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import PatientRegisterModal from '@/components/PatientRegisterModal.vue'
import { findPatientByDni, getPatientClinicalData } from '@/lib/api'
import { session, setCurrentPatient, PRACTITIONERS } from '@/lib/store'

const router = useRouter()
const route = useRoute()
const searchDni = ref(route.query.dni || '')

const currentDate = computed(() => {
  const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' }
  return new Date().toLocaleDateString('es-ES', options).replace(/^\w/, (c) => c.toUpperCase())
})

const patient = ref(null)
const searched = ref(false)
const showRegisterModal = ref(false)
const clinicalData = ref({ conditions: [], medicationRequests: [], allergies: [] })

async function buscarPaciente() {
  const dni = searchDni.value.trim()
  if (!dni) return
  searched.value = false
  patient.value = null

  const found = await findPatientByDni(dni)
  searched.value = true

  if (!found) {
    showRegisterModal.value = true
    return
  }

  await cargarPaciente(found)
}

async function cargarPaciente(found) {
  patient.value = {
    id: found.id,
    dni: found.dni,
    name: found.resource?.name?.[0]?.text || 'Paciente',
    gender: found.resource?.gender || '',
  }
  setCurrentPatient(patient.value)
  clinicalData.value = await getPatientClinicalData(found.id)
}

async function onPatientRegistered(created) {
  await cargarPaciente(created)
}

function handleLogout() {
  router.push('/login')
}

onMounted(() => {
  if (searchDni.value) buscarPaciente()
})
</script>
