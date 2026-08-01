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
        <router-link to="/patient/history" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium text-slate-600 hover:bg-slate-50 transition-colors">
          <span class="material-symbols-outlined text-[22px]">medical_information</span>
          Historia Clínica
        </router-link>
        <router-link to="/patient/prescriptions" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium text-slate-600 hover:bg-slate-50 transition-colors">
          <span class="material-symbols-outlined text-[22px]">prescriptions</span>
          Recetas
        </router-link>
        <router-link to="/patient/files" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-bold bg-[#6bfe9c]/40 text-[#005f2f] shadow-sm">
          <span class="material-symbols-outlined text-[22px] filled">folder_open</span>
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
        <div class="flex items-center gap-3 flex-1 min-w-0">
          <button class="md:hidden p-2 text-slate-500 hover:bg-slate-100 rounded-full flex-shrink-0" @click="sidebarOpen = !sidebarOpen">
            <span class="material-symbols-outlined">menu</span>
          </button>
          <div class="relative w-full max-w-xs md:max-w-sm">
            <span class="material-symbols-outlined absolute left-3 top-2.5 text-slate-400 text-[18px]">search</span>
            <input type="text" placeholder="Buscar documentos, médicos o fechas..." class="w-full bg-slate-50 border border-slate-200 rounded-full py-2 pl-9 pr-4 text-xs focus:outline-none focus:ring-2 focus:ring-[#005681]/20" />
          </div>
        </div>

        <div class="flex items-center gap-4">
          <button class="p-2 text-slate-500 hover:bg-slate-100 rounded-full"><span class="material-symbols-outlined">notifications</span></button>
          <button class="p-2 text-slate-500 hover:bg-slate-100 rounded-full"><span class="material-symbols-outlined">settings</span></button>
          <router-link to="/patient/profile">
            <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&auto=format&fit=crop&q=80" alt="Carlos Martínez" class="w-8 h-8 rounded-full object-cover border border-slate-200" />
          </router-link>
        </div>
      </header>

      <!-- Main Container Grid -->
      <div class="p-4 md:p-8 max-w-7xl mx-auto w-full space-y-6">
        <!-- Title area -->
        <div>
          <h1 class="text-3xl font-bold text-slate-900 font-headline">Mis Archivos</h1>
          <p class="text-xs text-slate-500 mt-1">Gestione y acceda a su documentación clínica centralizada.</p>
        </div>

        <!-- Filter Dropdowns Bar -->
        <div class="flex flex-wrap items-center justify-between gap-4">
          <div class="flex flex-wrap gap-3 text-xs">
            <select class="bg-white border border-slate-200 px-4 py-2.5 rounded-xl text-slate-700 font-medium shadow-xs focus:outline-none">
              <option>Últimos 6 meses</option>
              <option>Último año</option>
              <option>Todos</option>
            </select>
            <select class="bg-white border border-slate-200 px-4 py-2.5 rounded-xl text-slate-700 font-medium shadow-xs focus:outline-none">
              <option>Tipo de documento</option>
              <option>Recetas</option>
              <option>Análisis</option>
              <option>Certificados</option>
            </select>
            <select class="bg-white border border-slate-200 px-4 py-2.5 rounded-xl text-slate-700 font-medium shadow-xs focus:outline-none">
              <option>Institución</option>
              <option>Centro Médico Teko</option>
              <option>Laboratorio Central</option>
            </select>
          </div>

          <button class="text-xs font-bold text-[#005681] hover:underline flex items-center gap-1">
            <span class="material-symbols-outlined text-[16px]">tune</span> Filtros Avanzados
          </button>
        </div>

        <!-- Content Grid (Cards Grid + Right Storage Sidebar) -->
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6 md:gap-8">
          <!-- Files Cards Grid (2 cols) -->
          <div class="lg:col-span-2 grid grid-cols-1 sm:grid-cols-2 gap-4">
            <!-- File Card 1 -->
            <div class="bg-white border border-slate-200 p-5 rounded-2xl space-y-4 shadow-xs hover:border-[#005681] transition-colors flex flex-col justify-between">
              <div class="space-y-3">
                <div class="flex justify-between items-start">
                  <div class="w-10 h-10 rounded-xl bg-cyan-50 text-[#005681] flex items-center justify-center">
                    <span class="material-symbols-outlined">description</span>
                  </div>
                  <span class="bg-emerald-50 text-emerald-700 text-[10px] font-bold px-2 py-0.5 rounded border border-emerald-200">CONFIRMADO</span>
                </div>
                <div>
                  <h3 class="font-bold text-sm text-slate-800 leading-snug">Receta: Amoxicilina 500mg</h3>
                  <p class="text-xs text-slate-500 mt-1 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">person</span> Dra. Elena Rodríguez</p>
                  <p class="text-xs text-slate-500 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">domain</span> Centro Médico Teko</p>
                  <p class="text-xs text-slate-400 mt-1 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">calendar_today</span> 12 de Mayo, 2024</p>
                </div>
              </div>
              <button class="w-full bg-[#005681] text-white py-2.5 rounded-xl text-xs font-bold hover:bg-[#0B6FA4] transition-colors flex items-center justify-center gap-1.5 shadow-xs">
                <span class="material-symbols-outlined text-[16px]">download</span> Descargar PDF
              </button>
            </div>

            <!-- File Card 2 -->
            <div class="bg-white border border-slate-200 p-5 rounded-2xl space-y-4 shadow-xs hover:border-[#005681] transition-colors flex flex-col justify-between">
              <div class="space-y-3">
                <div class="flex justify-between items-start">
                  <div class="w-10 h-10 rounded-xl bg-amber-50 text-amber-700 flex items-center justify-center">
                    <span class="material-symbols-outlined">science</span>
                  </div>
                  <span class="bg-amber-50 text-amber-800 text-[10px] font-bold px-2 py-0.5 rounded border border-amber-200">PROVISIONAL</span>
                </div>
                <div>
                  <h3 class="font-bold text-sm text-slate-800 leading-snug">Análisis de Sangre: Hemograma</h3>
                  <p class="text-xs text-slate-500 mt-1 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">person</span> Dr. Javier Milei</p>
                  <p class="text-xs text-slate-500 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">domain</span> Laboratorio Clínico Central</p>
                  <p class="text-xs text-slate-400 mt-1 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">calendar_today</span> 08 de Mayo, 2024</p>
                </div>
              </div>
              <button class="w-full bg-[#005681] text-white py-2.5 rounded-xl text-xs font-bold hover:bg-[#0B6FA4] transition-colors flex items-center justify-center gap-1.5 shadow-xs">
                <span class="material-symbols-outlined text-[16px]">download</span> Descargar PDF
              </button>
            </div>

            <!-- File Card 3 -->
            <div class="bg-white border border-slate-200 p-5 rounded-2xl space-y-4 shadow-xs hover:border-[#005681] transition-colors flex flex-col justify-between">
              <div class="space-y-3">
                <div class="flex justify-between items-start">
                  <div class="w-10 h-10 rounded-xl bg-emerald-50 text-emerald-700 flex items-center justify-center">
                    <span class="material-symbols-outlined">verified</span>
                  </div>
                  <span class="bg-emerald-50 text-emerald-700 text-[10px] font-bold px-2 py-0.5 rounded border border-emerald-200">CONFIRMADO</span>
                </div>
                <div>
                  <h3 class="font-bold text-sm text-slate-800 leading-snug">Certificado Médico Aptitud</h3>
                  <p class="text-xs text-slate-500 mt-1 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">person</span> Dra. Sofía Martínez</p>
                  <p class="text-xs text-slate-500 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">domain</span> Clínica San José</p>
                  <p class="text-xs text-slate-400 mt-1 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">calendar_today</span> 25 de Abril, 2024</p>
                </div>
              </div>
              <button class="w-full bg-[#005681] text-white py-2.5 rounded-xl text-xs font-bold hover:bg-[#0B6FA4] transition-colors flex items-center justify-center gap-1.5 shadow-xs">
                <span class="material-symbols-outlined text-[16px]">download</span> Descargar PDF
              </button>
            </div>

            <!-- File Card 4 -->
            <div class="bg-white border border-slate-200 p-5 rounded-2xl space-y-4 shadow-xs hover:border-[#005681] transition-colors flex flex-col justify-between">
              <div class="space-y-3">
                <div class="flex justify-between items-start">
                  <div class="w-10 h-10 rounded-xl bg-blue-50 text-blue-700 flex items-center justify-center">
                    <span class="material-symbols-outlined">monitor_heart</span>
                  </div>
                  <span class="bg-emerald-50 text-emerald-700 text-[10px] font-bold px-2 py-0.5 rounded border border-emerald-200">CONFIRMADO</span>
                </div>
                <div>
                  <h3 class="font-bold text-sm text-slate-800 leading-snug">Informe Radiológico: Tórax</h3>
                  <p class="text-xs text-slate-500 mt-1 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">person</span> Dr. Roberto Sánchez</p>
                  <p class="text-xs text-slate-500 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">domain</span> Hospital Metropolitano</p>
                  <p class="text-xs text-slate-400 mt-1 flex items-center gap-1"><span class="material-symbols-outlined text-[14px]">calendar_today</span> 15 de Abril, 2024</p>
                </div>
              </div>
              <button class="w-full bg-[#005681] text-white py-2.5 rounded-xl text-xs font-bold hover:bg-[#0B6FA4] transition-colors flex items-center justify-center gap-1.5 shadow-xs">
                <span class="material-symbols-outlined text-[16px]">download</span> Descargar PDF
              </button>
            </div>
          </div>

          <!-- Right Sidebar (Storage & Logs) -->
          <div class="space-y-6">
            <!-- Storage Card -->
            <div class="bg-white border border-slate-200 p-6 rounded-2xl shadow-xs space-y-4">
              <div class="flex justify-between items-center">
                <span class="text-xs font-bold text-slate-500 uppercase tracking-wider">ALMACENAMIENTO</span>
                <span class="material-symbols-outlined text-[#005681]">cloud</span>
              </div>

              <div class="flex items-baseline gap-2">
                <span class="text-3xl font-bold font-headline text-slate-900">1.2 GB</span>
                <span class="text-xs text-slate-400 font-semibold">de 5 GB</span>
              </div>

              <p class="text-[11px] text-slate-500 leading-relaxed">
                Quedan 3.8 GB disponibles. Tus archivos se guardan con encriptación de grado médico.
              </p>

              <button class="w-full py-2 border border-slate-300 rounded-xl text-xs font-bold text-slate-700 hover:bg-slate-50 transition-colors">
                Gestionar Plan
              </button>
            </div>

            <!-- Distribution Stats Card -->
            <div class="bg-white border border-slate-200 p-6 rounded-2xl shadow-xs space-y-3">
              <span class="text-xs font-bold text-slate-500 uppercase tracking-wider">DISTRIBUCIÓN</span>
              <div class="space-y-2 text-xs">
                <div class="flex justify-between items-center"><span class="flex items-center gap-2"><span class="w-2 h-2 rounded-full bg-[#005681]"></span> Recetas</span><span class="font-bold font-mono">12</span></div>
                <div class="flex justify-between items-center"><span class="flex items-center gap-2"><span class="w-2 h-2 rounded-full bg-emerald-500"></span> Análisis</span><span class="font-bold font-mono">08</span></div>
                <div class="flex justify-between items-center"><span class="flex items-center gap-2"><span class="w-2 h-2 rounded-full bg-amber-500"></span> Certificados</span><span class="font-bold font-mono">04</span></div>
                <div class="flex justify-between items-center"><span class="flex items-center gap-2"><span class="w-2 h-2 rounded-full bg-slate-400"></span> Otros</span><span class="font-bold font-mono">02</span></div>
              </div>
            </div>

            <!-- Recientes Log -->
            <div class="bg-white border border-slate-200 p-6 rounded-2xl shadow-xs space-y-4">
              <span class="text-xs font-bold text-slate-500 uppercase tracking-wider">RECIENTES</span>
              <div class="space-y-3 text-xs border-l-2 border-slate-200 pl-4 relative">
                <div>
                  <h5 class="font-bold text-slate-800">Subida: Análisis de Sangre</h5>
                  <p class="text-[11px] text-slate-400">Hace 2 horas</p>
                </div>
                <div>
                  <h5 class="font-bold text-slate-800">Descarga: Receta Amoxicilina</h5>
                  <p class="text-[11px] text-slate-400">Ayer, 18:45</p>
                </div>
                <div>
                  <h5 class="font-bold text-slate-800">Firma: Certificado Médico</h5>
                  <p class="text-[11px] text-slate-400">15 May, 2024</p>
                </div>
              </div>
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
