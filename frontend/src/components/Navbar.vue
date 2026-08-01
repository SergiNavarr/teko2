<template>
  <header class="fixed top-0 left-72 right-0 h-16 bg-white/90 backdrop-blur-md border-b border-[#E6EEF6] z-40 px-8 flex items-center justify-between shadow-xs">
    <!-- Search Bar -->
    <div class="flex-1 max-w-xl">
      <div class="relative flex items-center w-full">
        <span class="material-symbols-outlined absolute left-3.5 text-slate-400 text-[20px]">search</span>
        <input
          v-model="searchQuery"
          @keyup.enter="handleSearch"
          type="text"
          placeholder="Buscar paciente por DNI (ej: 20345678)..."
          class="w-full bg-slate-50 border border-[#E6EEF6] rounded-full py-2 pl-10 pr-4 text-xs text-slate-800 placeholder-slate-400 focus:outline-none focus:ring-2 focus:ring-[#0B6FA4]/30 focus:border-[#0B6FA4] transition-all"
        />
        <button
          @click="handleSearch"
          class="absolute right-2 px-3 py-1 bg-[#005681] text-white text-[11px] font-semibold rounded-full hover:bg-[#0B6FA4] transition-colors"
        >
          Buscar
        </button>
      </div>
    </div>

    <!-- Right Header Utilities -->
    <div class="flex items-center gap-4 ml-6">
      <!-- Demo Institution Switcher -->
      <div class="flex items-center gap-2 bg-amber-50 border border-amber-200 px-3 py-1.5 rounded-lg text-amber-800 text-xs">
        <span class="material-symbols-outlined text-[16px] text-amber-600">published_with_changes</span>
        <span class="font-medium text-[11px]">Demostración Salto de Institución</span>
      </div>

      <!-- Status Indicator -->
      <div class="flex items-center gap-2">
        <span class="w-2 h-2 rounded-full bg-emerald-500 animate-pulse"></span>
        <span class="text-xs font-semibold text-slate-600">FHIR Engine Activo</span>
      </div>
    </div>
  </header>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()
const searchQuery = ref('')

const handleSearch = () => {
  if (searchQuery.value.trim()) {
    router.push({
      path: '/professional/search',
      query: { dni: searchQuery.value.trim() }
    })
  }
}
</script>
