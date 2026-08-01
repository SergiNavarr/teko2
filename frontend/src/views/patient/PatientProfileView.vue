<template>
  <div class="bg-[#F8FAF9] text-slate-800 font-body antialiased min-h-screen flex flex-col relative">
    <!-- Mobile Overlay -->
    <div v-if="sidebarOpen" class="sidebar-overlay md:hidden" @click="sidebarOpen = false"></div>

    <!-- Patient Sidebar Navigation -->
    <aside class="w-64 bg-white border-r border-slate-200 h-screen fixed left-0 top-0 flex flex-col py-6 z-50 shadow-sm transition-transform duration-300" :class="sidebarOpen ? 'translate-x-0' : '-translate-x-full md:translate-x-0'">
      <div class="px-6 mb-8 flex items-center gap-3">
        <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-[#005681] to-[#0B6FA4] flex items-center justify-center text-white shadow-sm">
          <span class="material-symbols-outlined text-[24px]">health_and_safety</span>
        </div>
        <div>
          <h1 class="font-bold text-lg text-[#005681] leading-none">TekoNex</h1>
          <span class="text-[10px] font-semibold text-slate-400 uppercase tracking-wider">Portal Clínico</span>
        </div>
      </div>

      <nav class="flex-1 px-4 space-y-1">
        <router-link to="/patient/portal" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium text-slate-600 hover:bg-slate-50 transition-colors">
          <span class="material-symbols-outlined text-[22px]">home</span>
          Inicio
        </router-link>
        <router-link to="/patient/history" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium text-slate-600 hover:bg-slate-50 transition-colors">
          <span class="material-symbols-outlined text-[22px]">medical_information</span>
          Historia Clínica
        </router-link>
        <router-link to="/patient/prescriptions" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium text-slate-600 hover:bg-slate-50 transition-colors">
          <span class="material-symbols-outlined text-[22px] filled">prescriptions</span>
          Recetas
        </router-link>
        <router-link to="/patient/files" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium text-slate-600 hover:bg-slate-50 transition-colors">
          <span class="material-symbols-outlined text-[22px]">folder_open</span>
          Archivos
        </router-link>
        <router-link to="/patient/profile" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-bold bg-[#6bfe9c]/40 text-[#005f2f] shadow-sm">
          <span class="material-symbols-outlined text-[22px]">account_circle</span>
          Mi Perfil
        </router-link>
      </nav>

      <div class="px-4 mt-auto">
        <button class="w-full bg-[#005681] text-white py-3 rounded-xl text-sm font-bold hover:bg-[#0B6FA4] transition-colors flex items-center justify-center gap-2 shadow-sm">
          <span class="material-symbols-outlined text-[20px]">add_circle</span>
          Nueva Consulta
        </button>
      </div>
    </aside>

    <!-- Main Content Canvas -->
    <main class="md:ml-64 flex-1 flex flex-col min-h-screen overflow-y-auto bg-[#F8FAF9]">
      <!-- Header -->
      <header class="h-auto min-h-[4rem] bg-white border-b border-slate-200 px-4 md:px-8 py-3 flex items-center justify-between sticky top-0 z-30 gap-4">
        <div class="flex items-center gap-3">
          <button class="md:hidden p-2 text-slate-500 hover:bg-slate-100 rounded-full" @click="sidebarOpen = !sidebarOpen">
            <span class="material-symbols-outlined">menu</span>
          </button>
          <div class="flex items-center gap-3">
            <div class="w-8 h-8 rounded-lg bg-[#005681] text-white flex items-center justify-center font-bold text-sm">
              TN
            </div>
            <span class="font-bold text-lg md:text-xl text-[#005681] font-headline">TekoNex</span>
          </div>
        </div>

        <div class="flex items-center gap-4 md:gap-6">
          <nav class="hidden md:flex gap-6 text-xs font-semibold">
            <router-link to="/patient/portal" class="text-slate-500 hover:text-slate-800">Inicio</router-link>
            <router-link to="/patient/history" class="text-slate-500 hover:text-slate-800">Mis Turnos</router-link>
            <router-link to="/patient/profile" class="text-[#005681] border-b-2 border-[#005681] pb-1">Mi Perfil</router-link>
          </nav>

          <div class="flex items-center gap-3">
            <button class="p-2 text-slate-500 hover:bg-slate-100 rounded-full"><span class="material-symbols-outlined">notifications</span></button>
            <button class="p-2 text-slate-500 hover:bg-slate-100 rounded-full"><span class="material-symbols-outlined">settings</span></button>
            <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&auto=format&fit=crop&q=80" alt="Carlos Martínez" class="w-8 h-8 rounded-full object-cover border border-slate-200" />
          </div>
        </div>
      </header>

      <!-- Main Container Layout -->
      <div class="p-4 md:p-8 max-w-6xl mx-auto w-full grid grid-cols-1 md:grid-cols-3 gap-6 md:gap-8">
      <!-- Left Profile Identity Card -->
      <div class="md:col-span-1 space-y-6">
        <div class="bg-white border border-slate-200 rounded-2xl p-6 shadow-xs text-center space-y-4">
          <div class="relative inline-block">
            <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&auto=format&fit=crop&q=80" alt="Carlos G. Martínez" class="w-32 h-32 rounded-2xl object-cover mx-auto shadow-sm border-2 border-white" />
            <button class="absolute -bottom-2 -right-2 p-2 bg-[#005681] text-white rounded-full shadow hover:bg-[#0B6FA4] transition-colors">
              <span class="material-symbols-outlined text-[16px]">edit</span>
            </button>
          </div>

          <div>
            <h3 class="font-bold text-xl text-slate-900 font-headline">Carlos G. Martínez</h3>
            <p class="text-xs text-slate-400 font-mono mt-0.5">PACIENTE #TK-2930</p>
          </div>

          <div class="pt-4 border-t border-slate-100 flex justify-between text-xs font-semibold">
            <span class="text-slate-400">Estado de cuenta</span>
            <span class="bg-emerald-100 text-emerald-800 text-[10px] font-bold px-2 py-0.5 rounded-full">ACTIVA</span>
          </div>
          <div class="flex justify-between text-xs">
            <span class="text-slate-400">Último acceso</span>
            <span class="text-slate-700 font-medium">Hoy, 09:45</span>
          </div>
        </div>
      </div>

      <!-- Right Form Sections (2 cols width) -->
      <div class="md:col-span-2 space-y-6">
        <!-- Section 1: Información General -->
        <div class="bg-white border border-slate-200 rounded-2xl p-6 shadow-xs space-y-4">
          <div class="flex items-center gap-2 text-[#005681] border-b border-slate-100 pb-3">
            <span class="material-symbols-outlined">person</span>
            <h3 class="font-bold text-base text-slate-800">Información General</h3>
          </div>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 text-xs font-semibold">
            <div>
              <label class="block text-slate-500 mb-1">Nombre Completo</label>
              <input v-model="profile.fullName" type="text" class="w-full p-3 bg-slate-50 border border-slate-200 rounded-xl text-slate-800 focus:outline-none focus:ring-2 focus:ring-[#005681]/20 font-body" />
            </div>
            <div>
              <label class="block text-slate-500 mb-1">DNI / Documento</label>
              <input v-model="profile.dni" type="text" class="w-full p-3 bg-slate-50 border border-slate-200 rounded-xl text-slate-800 focus:outline-none focus:ring-2 focus:ring-[#005681]/20 font-body" />
            </div>
            <div>
              <label class="block text-slate-500 mb-1">Fecha de Nacimiento</label>
              <input v-model="profile.dob" type="date" class="w-full p-3 bg-slate-50 border border-slate-200 rounded-xl text-slate-800 focus:outline-none focus:ring-2 focus:ring-[#005681]/20 font-body" />
            </div>
            <div>
              <label class="block text-slate-500 mb-1">Obra Social / Prepaga</label>
              <select v-model="profile.insurance" class="w-full p-3 bg-slate-50 border border-slate-200 rounded-xl text-slate-800 focus:outline-none focus:ring-2 focus:ring-[#005681]/20 font-body">
                <option value="OSDE 310">OSDE 310</option>
                <option value="Swiss Medical">Swiss Medical</option>
                <option value="Galeno">Galeno</option>
              </select>
            </div>
            <div class="sm:col-span-2">
              <label class="block text-slate-500 mb-1">Dirección de Residencia</label>
              <input v-model="profile.address" type="text" class="w-full p-3 bg-slate-50 border border-slate-200 rounded-xl text-slate-800 focus:outline-none focus:ring-2 focus:ring-[#005681]/20 font-body" />
            </div>
          </div>
        </div>

        <!-- Section 2: Detalles Clínicos -->
        <div class="bg-white border border-slate-200 rounded-2xl p-6 shadow-xs space-y-4">
          <div class="flex items-center gap-2 text-[#005681] border-b border-slate-100 pb-3">
            <span class="material-symbols-outlined">medical_information</span>
            <h3 class="font-bold text-base text-slate-800">Detalles Clínicos</h3>
          </div>

          <div class="space-y-4">
            <div>
              <label class="block text-xs font-semibold text-slate-500 mb-2">Tipo de Sangre</label>
              <div class="flex gap-3">
                <button
                  v-for="type in bloodTypes"
                  :key="type"
                  @click="profile.bloodType = type"
                  class="px-5 py-2 rounded-xl text-xs font-bold transition-all border"
                  :class="profile.bloodType === type ? 'bg-[#005681] text-white border-[#005681] shadow-xs' : 'bg-slate-50 text-slate-600 border-slate-200 hover:bg-slate-100'"
                >
                  {{ type }}
                </button>
              </div>
            </div>

            <!-- Critical Allergy Input Box -->
            <div>
              <div class="flex justify-between items-center mb-1">
                <label class="block text-xs font-semibold text-slate-500">Alergias Conocidas</label>
                <span class="bg-rose-100 text-rose-700 text-[10px] font-extrabold px-2 py-0.5 rounded uppercase">A Alerta Crítica</span>
              </div>
              <textarea
                v-model="profile.allergies"
                rows="3"
                class="w-full p-3 bg-rose-50/50 border border-rose-200 rounded-xl text-rose-900 text-xs font-medium focus:outline-none focus:ring-2 focus:ring-rose-400"
              ></textarea>
              <p class="text-[10px] text-slate-400 mt-1">Este campo es de alta relevancia para emergencias médicas.</p>
            </div>
          </div>
        </div>

        <!-- Section 3: Contactos de Emergencia -->
        <div class="bg-white border border-slate-200 rounded-2xl p-6 shadow-xs space-y-4">
          <div class="flex items-center gap-2 text-[#005681] border-b border-slate-100 pb-3">
            <span class="material-symbols-outlined">contact_phone</span>
            <h3 class="font-bold text-base text-slate-800">Contactos de Emergencia</h3>
          </div>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div class="bg-slate-50 p-4 rounded-xl border border-slate-200 space-y-2 text-xs">
              <span class="text-[10px] font-bold uppercase text-[#005681]">Contacto Principal</span>
              <input v-model="contact.name" type="text" class="w-full p-2 bg-white border border-slate-200 rounded-lg text-slate-800 font-semibold" placeholder="Nombre" />
              <input v-model="contact.relation" type="text" class="w-full p-2 bg-white border border-slate-200 rounded-lg text-slate-800" placeholder="Relación" />
              <input v-model="contact.phone" type="text" class="w-full p-2 bg-white border border-slate-200 rounded-lg text-slate-800 font-mono" placeholder="Teléfono" />
            </div>

            <div class="border-2 border-dashed border-slate-200 rounded-xl p-4 flex flex-col items-center justify-center text-center text-slate-400 hover:border-slate-300 transition-colors cursor-pointer min-h-[140px]">
              <span class="material-symbols-outlined text-2xl mb-1 text-slate-400">add_circle</span>
              <span class="text-xs font-bold text-slate-600">Agregar Contacto</span>
            </div>
          </div>
        </div>

        <!-- Form Actions -->
        <div class="flex justify-end gap-4 pt-4">
          <button class="px-6 py-3 border border-slate-300 rounded-xl text-xs font-bold text-slate-700 hover:bg-slate-50 transition-colors">Cancelar</button>
          <button @click="saveProfile" class="px-6 py-3 bg-emerald-600 hover:bg-emerald-700 text-white rounded-xl text-xs font-bold shadow-sm transition-colors flex items-center gap-1.5">
            <span class="material-symbols-outlined text-[16px]">check</span> Guardar cambios
          </button>
        </div>
      </div>
      </div>
    </main>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { reactive } from 'vue'

const sidebarOpen = ref(false)

const profile = reactive({
  fullName: 'Carlos Gustavo Martínez',
  dni: '32.445.192',
  dob: '1983-05-14',
  insurance: 'OSDE 310',
  address: 'Av. del Libertador 4500, Piso 12B, CABA',
  bloodType: 'O+',
  allergies: 'Penicilina (Reacción anafiláctica severa documentada en 2015). Alergia estacional leve al polen. Sensibilidad a los AINEs (Ibuprofeno causa rash cutáneo).',
})

const bloodTypes = ['O+', 'A-', 'B+', 'AB+']

const contact = reactive({
  name: 'Elena Martínez',
  relation: 'Esposa',
  phone: '+54 11 4455-6677',
})

function saveProfile() {
  alert('¡Perfil actualizado con éxito!')
}
</script>
