<template>
  <div class="bg-[#F8FAF9] text-slate-800 font-body antialiased flex h-screen overflow-hidden relative">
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
        <router-link to="/patient/history" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-bold bg-[#6bfe9c]/40 text-[#005f2f] shadow-sm">
          <span class="material-symbols-outlined text-[22px] filled">medical_information</span>
          Historia Clínica
        </router-link>
        <router-link to="/patient/prescriptions" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium text-slate-600 hover:bg-slate-50 transition-colors">
          <span class="material-symbols-outlined text-[22px]">prescriptions</span>
          Recetas
        </router-link>
        <router-link to="/patient/files" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium text-slate-600 hover:bg-slate-50 transition-colors">
          <span class="material-symbols-outlined text-[22px]">folder_open</span>
          Archivos
        </router-link>
        <router-link to="/patient/profile" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium text-slate-600 hover:bg-slate-50 transition-colors">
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
    <main class="md:ml-64 flex-1 flex flex-col h-screen overflow-y-auto bg-[#F8FAF9]">
      <!-- Header -->
      <header class="h-auto min-h-[4rem] bg-white border-b border-slate-200 px-4 md:px-8 py-3 flex items-center justify-between sticky top-0 z-30 gap-4">
        <div class="flex items-center gap-3">
          <button class="md:hidden p-2 text-slate-500 hover:bg-slate-100 rounded-full" @click="sidebarOpen = !sidebarOpen">
            <span class="material-symbols-outlined">menu</span>
          </button>
          <h2 class="text-lg md:text-xl font-bold text-[#005681] font-headline">MediRecord</h2>
        </div>

        <div class="flex items-center gap-6">
          <nav class="hidden md:flex gap-6 text-xs font-semibold">
            <router-link to="/patient/portal" class="text-slate-500 hover:text-slate-800">Dashboard</router-link>
            <router-link to="/patient/history" class="text-[#005681] border-b-2 border-[#005681] pb-1">Medical History</router-link>
            <router-link to="/patient/prescriptions" class="text-slate-500 hover:text-slate-800">Prescriptions</router-link>
          </nav>

          <div class="flex items-center gap-3">
            <button class="p-2 text-slate-500 hover:bg-slate-100 rounded-full"><span class="material-symbols-outlined">notifications</span></button>
            <router-link to="/patient/profile" class="w-8 h-8 rounded-full bg-[#005681] text-white flex items-center justify-center text-xs font-bold">
              CM
            </router-link>
          </div>
        </div>
      </header>

      <!-- Container -->
      <div class="p-4 md:p-8 max-w-7xl mx-auto w-full space-y-6">
        <!-- Title bar -->
        <div class="flex flex-col sm:flex-row justify-between items-start sm:items-end gap-4">
          <div>
            <h1 class="text-3xl font-bold text-slate-900 font-headline">Historia Clínica</h1>
            <p class="text-xs text-slate-500 mt-1">A clear and traceable view of all medical studies performed.</p>
          </div>
          <div class="flex flex-wrap gap-3">
            <button class="px-4 py-2 border border-slate-300 rounded-xl text-xs font-bold text-slate-700 bg-white hover:bg-slate-50 flex items-center gap-1.5 shadow-xs">
              <span class="material-symbols-outlined text-[16px]">filter_list</span> Filtrar
            </button>
            <button class="px-4 py-2 bg-[#005681] text-white rounded-xl text-xs font-bold hover:bg-[#0B6FA4] flex items-center gap-1.5 shadow-xs">
              <span class="material-symbols-outlined text-[16px]">add</span> Subir Estudio
            </button>
          </div>
        </div>

        <!-- Content Grid (2 cols for studies + 1 right sidebar) -->
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6 md:gap-8">
          <!-- Studies Cards Grid (2 cols) -->
          <div class="lg:col-span-2 grid grid-cols-1 sm:grid-cols-2 gap-4">
            <!-- Study 1 -->
            <div class="bg-white border border-slate-200 p-5 rounded-2xl space-y-4 shadow-xs hover:border-emerald-400 transition-colors flex flex-col justify-between">
              <div class="space-y-3">
                <div class="flex justify-between items-start">
                  <div class="flex items-center gap-3">
                    <div class="w-10 h-10 rounded-xl bg-cyan-50 text-[#005681] flex items-center justify-center">
                      <span class="material-symbols-outlined">radiology</span>
                    </div>
                    <div>
                      <h3 class="font-bold text-sm text-slate-800 leading-tight">Resonancia Magnética Lumbar</h3>
                      <p class="text-[11px] text-slate-400">15 Oct 2023</p>
                    </div>
                  </div>
                  <span class="bg-emerald-100/80 text-emerald-800 text-[10px] font-bold px-2 py-0.5 rounded-full">Validado</span>
                </div>

                <div class="grid grid-cols-2 gap-2 text-[11px] bg-slate-50 p-2.5 rounded-xl border border-slate-100">
                  <div>
                    <span class="text-slate-400 font-bold uppercase block text-[9px]">INSTITUCIÓN</span>
                    <span class="font-semibold text-slate-700">Hospital Metropolitano</span>
                  </div>
                  <div>
                    <span class="text-slate-400 font-bold uppercase block text-[9px]">PROFESIONAL</span>
                    <span class="font-semibold text-slate-700">Dr. Alejandro Santos</span>
                  </div>
                </div>

                <div>
                  <span class="text-slate-400 font-bold uppercase text-[9px] block mb-0.5">RESUMEN DE RESULTADOS</span>
                  <p class="text-xs text-slate-600 italic">"Deshidratación discal L4-L5 sin compromiso radicular evidente. Estenosis leve de canal..."</p>
                </div>
              </div>

              <div class="pt-3 border-t border-slate-100 flex justify-end">
                <button class="text-xs font-bold text-[#005681] hover:underline flex items-center gap-1"><span class="material-symbols-outlined text-[16px]">download</span> Descargar PDF</button>
              </div>
            </div>

            <!-- Study 2 -->
            <div class="bg-white border border-slate-200 p-5 rounded-2xl space-y-4 shadow-xs flex flex-col justify-between">
              <div class="space-y-3">
                <div class="flex justify-between items-start">
                  <div class="flex items-center gap-3">
                    <div class="w-10 h-10 rounded-xl bg-amber-50 text-amber-700 flex items-center justify-center">
                      <span class="material-symbols-outlined">lab_research</span>
                    </div>
                    <div>
                      <h3 class="font-bold text-sm text-slate-800 leading-tight">Análisis de Sangre Completo</h3>
                      <p class="text-[11px] text-slate-400">22 Nov 2023</p>
                    </div>
                  </div>
                  <span class="bg-amber-100/80 text-amber-800 text-[10px] font-bold px-2 py-0.5 rounded-full">Pendiente</span>
                </div>

                <div class="grid grid-cols-2 gap-2 text-[11px] bg-slate-50 p-2.5 rounded-xl border border-slate-100">
                  <div>
                    <span class="text-slate-400 font-bold uppercase block text-[9px]">INSTITUCIÓN</span>
                    <span class="font-semibold text-slate-700">Laboratorio Central Bio</span>
                  </div>
                  <div>
                    <span class="text-slate-400 font-bold uppercase block text-[9px]">PROFESIONAL</span>
                    <span class="font-semibold text-slate-700">Dra. Marta Jiménez</span>
                  </div>
                </div>

                <div>
                  <span class="text-slate-400 font-bold uppercase text-[9px] block mb-0.5">RESUMEN DE RESULTADOS</span>
                  <p class="text-xs text-slate-600 italic">"Resultados parciales disponibles. Pendiente validación de marcadores tumorales específicos..."</p>
                </div>
              </div>

              <div class="pt-3 border-t border-slate-100 flex justify-end">
                <span class="text-xs font-semibold text-slate-400 flex items-center gap-1"><span class="material-symbols-outlined text-[16px]">lock</span> No Disponible</span>
              </div>
            </div>

            <!-- Study 3 (Conflict) -->
            <div class="bg-white border border-rose-200 p-5 rounded-2xl space-y-4 shadow-xs flex flex-col justify-between">
              <div class="space-y-3">
                <div class="flex justify-between items-start">
                  <div class="flex items-center gap-3">
                    <div class="w-10 h-10 rounded-xl bg-rose-50 text-rose-600 flex items-center justify-center">
                      <span class="material-symbols-outlined">favorite</span>
                    </div>
                    <div>
                      <h3 class="font-bold text-sm text-slate-800 leading-tight">Ecocardiograma Doppler</h3>
                      <p class="text-[11px] text-slate-400">02 Dic 2023</p>
                    </div>
                  </div>
                  <span class="bg-rose-100 text-rose-700 text-[10px] font-bold px-2 py-0.5 rounded-full">Conflicto</span>
                </div>

                <div class="grid grid-cols-2 gap-2 text-[11px] bg-slate-50 p-2.5 rounded-xl border border-slate-100">
                  <div>
                    <span class="text-slate-400 font-bold uppercase block text-[9px]">INSTITUCIÓN</span>
                    <span class="font-semibold text-slate-700">Clínica Sanitas</span>
                  </div>
                  <div>
                    <span class="text-slate-400 font-bold uppercase block text-[9px]">PROFESIONAL</span>
                    <span class="font-semibold text-slate-700">Dr. Sergio Valdés</span>
                  </div>
                </div>

                <div>
                  <span class="text-slate-400 font-bold uppercase text-[9px] block mb-0.5">RESUMEN DE RESULTADOS</span>
                  <p class="text-xs text-rose-700 font-medium">"Inconsistencia en los datos de presión sistólica registrados vs. reportados en el estudio..."</p>
                </div>
              </div>

              <div class="pt-3 border-t border-slate-100 flex justify-between items-center">
                <span class="text-xs font-bold text-rose-600 flex items-center gap-1"><span class="material-symbols-outlined text-[16px]">info</span> Requiere acción</span>
                <button class="text-xs font-bold text-[#005681] hover:underline flex items-center gap-1"><span class="material-symbols-outlined text-[16px]">download</span> Descargar PDF</button>
              </div>
            </div>

            <!-- Study 4 -->
            <div class="bg-white border border-slate-200 p-5 rounded-2xl space-y-4 shadow-xs flex flex-col justify-between">
              <div class="space-y-3">
                <div class="flex justify-between items-start">
                  <div class="flex items-center gap-3">
                    <div class="w-10 h-10 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center">
                      <span class="material-symbols-outlined">ecg</span>
                    </div>
                    <div>
                      <h3 class="font-bold text-sm text-slate-800 leading-tight">Ecografía Abdominal</h3>
                      <p class="text-[11px] text-slate-400">10 Ene 2024</p>
                    </div>
                  </div>
                  <span class="bg-emerald-100/80 text-emerald-800 text-[10px] font-bold px-2 py-0.5 rounded-full">Validado</span>
                </div>

                <div class="grid grid-cols-2 gap-2 text-[11px] bg-slate-50 p-2.5 rounded-xl border border-slate-100">
                  <div>
                    <span class="text-slate-400 font-bold uppercase block text-[9px]">INSTITUCIÓN</span>
                    <span class="font-semibold text-slate-700">Instituto de Diagnóstico</span>
                  </div>
                  <div>
                    <span class="text-slate-400 font-bold uppercase block text-[9px]">PROFESIONAL</span>
                    <span class="font-semibold text-slate-700">Dra. Elena Ruiz</span>
                  </div>
                </div>

                <div>
                  <span class="text-slate-400 font-bold uppercase text-[9px] block mb-0.5">RESUMEN DE RESULTADOS</span>
                  <p class="text-xs text-slate-600 italic">"Hígado de tamaño y morfología normal. Vesícula biliar sin litiasis visible. Páncreas y..."</p>
                </div>
              </div>

              <div class="pt-3 border-t border-slate-100 flex justify-end">
                <button class="text-xs font-bold text-[#005681] hover:underline flex items-center gap-1"><span class="material-symbols-outlined text-[16px]">download</span> Descargar PDF</button>
              </div>
            </div>
          </div>

          <!-- Right Sidebar -->
          <div class="space-y-6">
            <!-- Estudios Recientes Timeline -->
            <div class="bg-white border border-slate-200 p-6 rounded-2xl shadow-xs space-y-4">
              <h3 class="font-bold text-sm text-slate-800 flex items-center gap-2">
                <span class="material-symbols-outlined text-[#005681] text-[20px]">history</span>
                Estudios Recientes
              </h3>

              <div class="space-y-4 text-xs border-l-2 border-slate-200 pl-4 relative">
                <div>
                  <h4 class="font-bold text-slate-800">Ecografía Abdominal</h4>
                  <p class="text-[11px] text-slate-400">Hace 2 días • <span class="text-emerald-700 font-semibold">Validado</span></p>
                </div>
                <div>
                  <h4 class="font-bold text-slate-800">Análisis Bioquímico</h4>
                  <p class="text-[11px] text-slate-400">Hace 1 semana • <span class="text-amber-600 font-semibold">En proceso</span></p>
                </div>
                <div>
                  <h4 class="font-bold text-slate-800">Resonancia Lumbar</h4>
                  <p class="text-[11px] text-slate-400">Octubre 2023 • Archivado</p>
                </div>
              </div>

              <button class="w-full py-2 border border-slate-300 rounded-xl text-xs font-bold text-slate-700 hover:bg-slate-50 transition-colors">
                Ver todo el historial
              </button>
            </div>

            <!-- Health Tip Box -->
            <div class="bg-gradient-to-br from-[#005681] to-[#003d5c] text-white p-6 rounded-2xl shadow-md space-y-3">
              <h4 class="font-bold text-xs uppercase tracking-wider text-cyan-200">Consejo de Salud</h4>
              <p class="text-xs text-slate-100 leading-relaxed">
                Mantener tus estudios organizados ayuda a tu médico a tomar mejores decisiones terapéuticas.
              </p>
              <a href="#" class="inline-flex items-center gap-1 text-xs font-bold text-emerald-300 hover:underline">Aprender más →</a>
            </div>
          </div>
        </div>
      </div>
    </main>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const sidebarOpen = ref(false)
</script>
