<template>
  <aside class="fixed left-0 top-0 h-full w-72 bg-white border-r border-[#E6EEF6] z-50 flex flex-col py-6 shadow-sm">
    <!-- Brand Logo -->
    <div class="px-6 mb-8 flex items-center gap-3">
      <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-[#005681] to-[#0B6FA4] flex items-center justify-center text-white shadow-md">
        <span class="material-symbols-outlined text-[24px]">health_and_safety</span>
      </div>
      <div>
        <h1 class="font-bold text-xl text-[#005681] tracking-tight leading-none">TekoNex</h1>
        <span class="text-[11px] font-semibold tracking-wider text-slate-400 uppercase">Historia Clínica Unificada</span>
      </div>
    </div>

    <!-- Active Institution Badge -->
    <div class="px-6 mb-4">
      <div class="bg-slate-50 border border-[#E6EEF6] rounded-lg p-3 flex items-center gap-2">
        <span class="material-symbols-outlined text-[#0B6FA4] text-[20px]">local_hospital</span>
        <div class="truncate">
          <p class="text-xs font-bold text-slate-700 truncate">{{ activeInstitution }}</p>
          <p class="text-[10px] text-slate-400">Red Salud Conectada</p>
        </div>
      </div>
    </div>

    <!-- Navigation Section: Professional -->
    <div class="px-6 mb-2">
      <p class="text-[11px] font-bold text-slate-400 uppercase tracking-widest px-2">Perfil Médico</p>
    </div>

    <nav class="flex-1 px-4 flex flex-col gap-1">
      <router-link
        to="/professional/search"
        class="flex items-center gap-3 px-4 py-2.5 rounded-xl font-medium text-slate-600 hover:bg-slate-50 hover:text-[#005681] transition-all"
        active-class="bg-[#0B6FA4]/10 text-[#005681] font-semibold"
      >
        <span class="material-symbols-outlined text-[22px]">person_search</span>
        <span class="text-sm">Búsqueda / Alta DNI</span>
      </router-link>

      <router-link
        to="/professional/new-consultation"
        class="flex items-center gap-3 px-4 py-2.5 rounded-xl font-medium text-slate-600 hover:bg-slate-50 hover:text-[#005681] transition-all"
        active-class="bg-[#0B6FA4]/10 text-[#005681] font-semibold"
      >
        <span class="material-symbols-outlined text-[22px]">add_circle</span>
        <span class="text-sm">Nueva Consulta IA</span>
      </router-link>

      <router-link
        to="/professional/summary"
        class="flex items-center gap-3 px-4 py-2.5 rounded-xl font-medium text-slate-600 hover:bg-slate-50 hover:text-[#005681] transition-all"
        active-class="bg-[#0B6FA4]/10 text-[#005681] font-semibold"
      >
        <span class="material-symbols-outlined text-[22px]">quick_reference_all</span>
        <span class="text-sm">Resumen Unificado</span>
      </router-link>
    </nav>

    <!-- Patient Access Portal Link -->
    <div class="px-6 mt-6 pt-4 border-t border-[#E6EEF6] flex flex-col gap-1">
      <p class="text-[11px] font-bold text-slate-400 uppercase tracking-widest px-2 mb-1">Modo Demo</p>
      <router-link
        to="/patient/portal"
        class="flex items-center gap-3 px-4 py-2.5 rounded-xl font-medium text-emerald-700 bg-emerald-50 hover:bg-emerald-100 transition-all border border-emerald-200/60"
      >
        <span class="material-symbols-outlined text-[20px]">patient_list</span>
        <span class="text-xs font-semibold">Ver Vista Paciente</span>
      </router-link>
    </div>

    <!-- Doctor Profile Footer -->
    <div class="px-6 mt-4 pt-4 border-t border-[#E6EEF6]">
      <div class="flex items-center gap-3">
        <div class="w-9 h-9 rounded-full bg-[#005681] text-white font-bold text-sm flex items-center justify-center shadow-sm">
          AP
        </div>
        <div class="truncate">
          <p class="text-xs font-bold text-slate-800 truncate">Dr. Alejandro Pérez</p>
          <p class="text-[11px] text-slate-400">MP 12.345 • Cardiología</p>
        </div>
      </div>
    </div>
  </aside>
</template>

<script setup>
import { ref } from 'vue'

const activeInstitution = ref('Hospital Central (Inst. A)')
</script>
