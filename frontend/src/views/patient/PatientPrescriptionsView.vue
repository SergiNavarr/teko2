<template>
  <div class="bg-[#F8FAF9] text-slate-800 font-body antialiased flex h-screen overflow-hidden relative">
    <!-- Mobile Overlay -->
    <div v-if="sidebarOpen" class="sidebar-overlay md:hidden" @click="sidebarOpen = false"></div>

    <!-- Patient Sidebar Navigation -->
    <aside class="w-64 bg-white border-r border-slate-200 h-screen fixed left-0 top-0 flex flex-col py-6 z-50 shadow-sm transition-transform duration-300" :class="sidebarOpen ? 'translate-x-0' : '-translate-x-full md:translate-x-0'">
      <!-- Brand Logo -->
      <div class="px-6 mb-8 flex items-center gap-3">
        <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-[#005681] to-[#0B6FA4] flex items-center justify-center text-white shadow-sm">
          <span class="material-symbols-outlined text-[24px]">health_and_safety</span>
        </div>
        <div>
          <h1 class="font-bold text-lg text-[#005681] leading-none">TekoNex</h1>
          <span class="text-[10px] font-semibold text-slate-400 uppercase tracking-wider">Portal Clínico</span>
        </div>
      </div>

      <!-- Navigation Links -->
      <nav class="flex-1 px-4 space-y-1">
        <router-link to="/patient/portal" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium text-slate-600 hover:bg-slate-50 transition-colors">
          <span class="material-symbols-outlined text-[22px]">home</span>
          Inicio
        </router-link>
        <router-link to="/patient/history" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium text-slate-600 hover:bg-slate-50 transition-colors">
          <span class="material-symbols-outlined text-[22px]">medical_information</span>
          Historia Clínica
        </router-link>
        <router-link to="/patient/prescriptions" class="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-bold bg-[#6bfe9c]/40 text-[#005f2f] shadow-sm">
          <span class="material-symbols-outlined text-[22px] filled">prescriptions</span>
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

      <!-- CTA -->
      <div class="px-4 mt-auto">
        <button class="w-full bg-[#005681] text-white py-3 rounded-xl text-sm font-bold hover:bg-[#0B6FA4] transition-colors flex items-center justify-center gap-2 shadow-sm">
          <span class="material-symbols-outlined text-[20px]">add_circle</span>
          Nueva Consulta
        </button>
      </div>
    </aside>

    <!-- Main Content Canvas -->
    <main class="md:ml-64 flex-1 flex flex-col h-screen overflow-y-auto bg-[#F8FAF9]">
      <!-- Header Bar -->
      <header class="h-auto min-h-[4rem] bg-white border-b border-slate-200 px-4 md:px-8 py-3 flex items-center justify-between sticky top-0 z-30 gap-4">
        <div class="flex items-center gap-3">
          <button class="md:hidden p-2 text-slate-500 hover:bg-slate-100 rounded-full" @click="sidebarOpen = !sidebarOpen">
            <span class="material-symbols-outlined">menu</span>
          </button>
          <h2 class="text-lg md:text-xl font-bold text-slate-800 font-headline">Recetas Médicas</h2>
        </div>

        <div class="flex items-center gap-4">
          <div class="relative w-full max-w-xs md:w-72">
            <span class="material-symbols-outlined absolute left-3 top-2.5 text-slate-400 text-[18px]">search</span>
            <input type="text" placeholder="Buscar medicamento o doctor..." class="w-full bg-slate-50 border border-slate-200 rounded-full py-2 pl-9 pr-4 text-xs focus:outline-none focus:ring-2 focus:ring-[#005681]/20" />
          </div>
          <button class="p-2 text-slate-500 hover:bg-slate-100 rounded-full"><span class="material-symbols-outlined">notifications</span></button>
          <router-link to="/patient/profile" class="flex items-center gap-2">
            <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&auto=format&fit=crop&q=80" alt="Carlos Martínez" class="w-9 h-9 rounded-full object-cover border border-slate-200" />
          </router-link>
        </div>
      </header>

      <!-- Main Container Grid -->
      <div class="p-4 md:p-8 max-w-7xl mx-auto w-full grid grid-cols-1 lg:grid-cols-3 gap-6 md:gap-8">
        <!-- Main Left Column (2/3 width) -->
        <div class="lg:col-span-2 space-y-6">
          <!-- Filter Tabs -->
          <div class="flex items-center gap-8 border-b border-slate-200 pb-2">
            <button
              v-for="tab in tabs"
              :key="tab.id"
              @click="activeTab = tab.id"
              class="text-sm font-semibold pb-2 border-b-2 transition-all flex items-center gap-1.5"
              :class="activeTab === tab.id ? 'border-[#005681] text-[#005681]' : 'border-transparent text-slate-500 hover:text-slate-700'"
            >
              {{ tab.label }}
              <span v-if="tab.count" class="bg-emerald-100 text-emerald-800 text-[10px] font-bold px-2 py-0.5 rounded-full">{{ tab.count }}</span>
            </button>
          </div>

          <!-- Prescription Cards Grid -->
          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <!-- Card 1 -->
            <div class="bg-white border border-slate-200 p-5 rounded-2xl shadow-xs space-y-4 hover:border-emerald-400 transition-colors">
              <div class="flex justify-between items-start">
                <div>
                  <h3 class="font-bold text-base text-slate-800">Losartán 50mg</h3>
                  <p class="text-[10px] font-bold text-slate-400 uppercase tracking-wider">Antitensión Arterial</p>
                </div>
                <span class="bg-emerald-50 text-emerald-700 border border-emerald-200 text-xs font-bold px-2.5 py-0.5 rounded-md">Activa</span>
              </div>
              <div class="space-y-1.5 text-xs text-slate-600">
                <p class="flex items-center gap-2"><span class="material-symbols-outlined text-[16px] text-slate-400">schedule</span> Dosis: 1 tableta cada 12 horas</p>
                <p class="flex items-center gap-2"><span class="material-symbols-outlined text-[16px] text-slate-400">person</span> Dr: Carlos Mendivil - Cardiología</p>
                <p class="flex items-center gap-2"><span class="material-symbols-outlined text-[16px] text-slate-400">domain</span> Inst: Centro Médico Internacional</p>
                <p class="flex items-center gap-2"><span class="material-symbols-outlined text-[16px] text-slate-400">calendar_today</span> Prescrito: 12 Oct, 2023</p>
              </div>
              <div class="flex gap-2 pt-2">
                <button class="flex-1 bg-[#005681] text-white py-2 rounded-lg text-xs font-bold hover:bg-[#0B6FA4] transition-colors">Ver Detalles</button>
                <button class="px-3 border border-slate-300 rounded-lg text-xs font-bold text-slate-700 hover:bg-slate-50 flex items-center gap-1"><span class="material-symbols-outlined text-[16px]">picture_as_pdf</span> PDF</button>
              </div>
            </div>

            <!-- Card 2 -->
            <div class="bg-white border border-slate-200 p-5 rounded-2xl shadow-xs space-y-4 hover:border-emerald-400 transition-colors">
              <div class="flex justify-between items-start">
                <div>
                  <h3 class="font-bold text-base text-slate-800">Metformina 850mg</h3>
                  <p class="text-[10px] font-bold text-slate-400 uppercase tracking-wider">Hipoglucemiante</p>
                </div>
                <span class="bg-emerald-50 text-emerald-700 border border-emerald-200 text-xs font-bold px-2.5 py-0.5 rounded-md">Activa</span>
              </div>
              <div class="space-y-1.5 text-xs text-slate-600">
                <p class="flex items-center gap-2"><span class="material-symbols-outlined text-[16px] text-slate-400">schedule</span> Dosis: 1 tableta con la cena</p>
                <p class="flex items-center gap-2"><span class="material-symbols-outlined text-[16px] text-slate-400">person</span> Dra: Ana Sofía Ruiz - Endocrinología</p>
                <p class="flex items-center gap-2"><span class="material-symbols-outlined text-[16px] text-slate-400">domain</span> Inst: Hospital Santa María</p>
                <p class="flex items-center gap-2"><span class="material-symbols-outlined text-[16px] text-slate-400">calendar_today</span> Prescrito: 05 Nov, 2023</p>
              </div>
              <div class="flex gap-2 pt-2">
                <button class="flex-1 bg-[#005681] text-white py-2 rounded-lg text-xs font-bold hover:bg-[#0B6FA4] transition-colors">Ver Detalles</button>
                <button class="px-3 border border-slate-300 rounded-lg text-xs font-bold text-slate-700 hover:bg-slate-50 flex items-center gap-1"><span class="material-symbols-outlined text-[16px]">picture_as_pdf</span> PDF</button>
              </div>
            </div>

            <!-- Card 3 (Inactive) -->
            <div class="bg-slate-100/70 border border-slate-200 p-5 rounded-2xl space-y-4 opacity-85">
              <div class="flex justify-between items-start">
                <div>
                  <h3 class="font-bold text-base text-slate-700">Amoxicilina 500mg</h3>
                  <p class="text-[10px] font-bold text-slate-400 uppercase tracking-wider">Antibiótico</p>
                </div>
                <span class="bg-slate-200 text-slate-600 text-xs font-bold px-2.5 py-0.5 rounded-md">Inactiva</span>
              </div>
              <div class="space-y-1.5 text-xs text-slate-500">
                <p class="flex items-center gap-2 font-semibold text-slate-700"><span class="material-symbols-outlined text-[16px]">check_circle</span> Tratamiento Terminado</p>
                <p class="flex items-center gap-2"><span class="material-symbols-outlined text-[16px]">person</span> Dr: Juan Pérez - General</p>
              </div>
              <div class="flex gap-2 pt-2">
                <button class="flex-1 bg-slate-300 text-slate-600 py-2 rounded-lg text-xs font-bold cursor-default">Tratamiento Finalizado</button>
                <button class="px-3 border border-slate-300 rounded-lg text-xs font-bold text-slate-700 hover:bg-slate-200 flex items-center gap-1"><span class="material-symbols-outlined text-[16px]">history</span> Historial</button>
              </div>
            </div>
          </div>
        </div>

        <!-- Right Column (1/3 width) -->
        <div class="space-y-6">
          <!-- Resumen de Vigencia Card -->
          <div class="bg-white border border-slate-200 p-6 rounded-2xl shadow-xs space-y-4">
            <h4 class="font-bold text-xs uppercase tracking-wider text-slate-500">Resumen de Vigencia</h4>
            <div class="space-y-3 text-xs font-semibold">
              <div>
                <div class="flex justify-between mb-1"><span>Vigentes</span><span>75%</span></div>
                <div class="w-full bg-slate-100 h-2.5 rounded-full overflow-hidden">
                  <div class="bg-emerald-600 h-full w-[75%] rounded-full"></div>
                </div>
              </div>
              <div>
                <div class="flex justify-between mb-1"><span>Próximos a Vencer (30 días)</span><span>25%</span></div>
                <div class="w-full bg-slate-100 h-2.5 rounded-full overflow-hidden">
                  <div class="bg-amber-500 h-full w-[25%] rounded-full"></div>
                </div>
              </div>
            </div>

            <!-- Warning Box -->
            <div class="bg-amber-50 border border-amber-200/80 p-3.5 rounded-xl flex items-start gap-2.5 text-xs text-amber-900">
              <span class="material-symbols-outlined text-amber-600 text-[18px]">warning</span>
              <p>La receta de <strong>Metformina</strong> vence en 12 días. Solicite renovación pronto.</p>
            </div>
          </div>

          <!-- IA Insights Card (Dark Teal Box) -->
          <div class="bg-gradient-to-b from-[#005681] to-[#003d5c] text-white p-6 rounded-2xl shadow-md space-y-4 relative overflow-hidden">
            <div class="flex items-center gap-2">
              <span class="material-symbols-outlined text-emerald-300">auto_awesome</span>
              <h4 class="font-bold text-lg font-headline">IA Insights</h4>
            </div>

            <p class="text-xs text-slate-200 leading-relaxed">
              Basado en su tratamiento con <strong>Losartán</strong> y su historial de presión arterial:
            </p>

            <div class="space-y-3 text-xs">
              <div class="flex items-start gap-2">
                <span class="material-symbols-outlined text-emerald-400 text-[18px]">check_circle</span>
                <p class="text-slate-100">Reducir el consumo de sodio ayuda a optimizar el efecto del medicamento.</p>
              </div>
              <div class="flex items-start gap-2">
                <span class="material-symbols-outlined text-cyan-300 text-[18px]">info</span>
                <p class="text-slate-100">Se recomienda un control de urea y creatinina en su próxima cita de control.</p>
              </div>
              <div class="flex items-start gap-2">
                <span class="material-symbols-outlined text-emerald-400 text-[18px]">lightbulb</span>
                <p class="text-slate-100">Caminar 30 minutos al día mejora la respuesta cardiovascular al tratamiento.</p>
              </div>
            </div>

            <button class="w-full bg-[#6bfe9c] hover:bg-[#5bef90] text-[#004a23] py-2.5 rounded-xl font-bold text-xs transition-colors mt-2">
              Ver Recomendación Completa
            </button>
          </div>
        </div>
      </div>
    </main>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const sidebarOpen = ref(false)
const activeTab = ref('todas')
const tabs = [
  { id: 'todas', label: 'Todas' },
  { id: 'activas', label: 'Activas', count: 3 },
  { id: 'archivadas', label: 'Archivadas' },
]
</script>
