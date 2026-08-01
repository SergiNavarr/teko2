<template>
  <div class="max-w-4xl mx-auto space-y-6">
    <!-- Header Patient Profile -->
    <div class="bg-gradient-to-r from-emerald-700 to-teal-800 text-white p-6 rounded-2xl shadow-md flex items-center justify-between">
      <div class="flex items-center gap-4">
        <div class="w-16 h-16 rounded-full bg-white/20 text-white font-bold text-2xl flex items-center justify-center border border-white/30">
          JG
        </div>
        <div>
          <span class="px-2.5 py-0.5 rounded-full text-[10px] font-bold bg-emerald-900/60 text-emerald-200 uppercase tracking-wider">
            Portal del Paciente
          </span>
          <h2 class="text-2xl font-bold tracking-tight mt-0.5">Juan García</h2>
          <p class="text-xs text-emerald-100">DNI: 20.345.678 • Obra Social: OSDE 210</p>
        </div>
      </div>

      <div class="text-right">
        <router-link
          to="/professional/search"
          class="px-4 py-2 bg-white text-emerald-800 hover:bg-emerald-50 rounded-xl font-bold text-xs shadow-sm transition-all inline-flex items-center gap-1.5"
        >
          <span class="material-symbols-outlined text-[16px]">logout</span>
          Volver a Modo Médico
        </router-link>
      </div>
    </div>

    <!-- WhatsApp Prescriptions Alert Banner -->
    <div class="bg-emerald-50 border border-emerald-200 rounded-2xl p-5 flex items-center justify-between">
      <div class="flex items-center gap-3">
        <div class="w-10 h-10 rounded-full bg-emerald-600 text-white flex items-center justify-center">
          <span class="material-symbols-outlined text-[24px]">chat</span>
        </div>
        <div>
          <h4 class="text-xs font-bold text-emerald-900 uppercase">Notificaciones WhatsApp Activas</h4>
          <p class="text-xs text-emerald-700">
            Tus recetas te llegan automáticamente en formato PDF por WhatsApp sin necesidad de instalar apps adicionales.
          </p>
        </div>
      </div>
      <span class="px-3 py-1 bg-emerald-600 text-white font-bold text-xs rounded-full">Vinculado</span>
    </div>

    <!-- Active Prescriptions Grid -->
    <div class="bg-white border border-[#E6EEF6] rounded-2xl p-6 shadow-xs space-y-4">
      <div class="flex items-center justify-between border-b border-[#E6EEF6] pb-3">
        <div class="flex items-center gap-2 text-slate-800">
          <span class="material-symbols-outlined text-emerald-600 text-[22px]">receipt</span>
          <h3 class="font-bold text-base">Mis Recetas Digitales Vigentes</h3>
        </div>
        <span class="text-xs text-slate-400 font-mono">Actualizado hoy</span>
      </div>

      <div class="space-y-3">
        <div class="border border-[#E6EEF6] p-4 rounded-xl hover:border-emerald-300 transition-colors bg-slate-50/50 flex items-center justify-between">
          <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-xl bg-emerald-100 text-emerald-700 flex items-center justify-center font-bold">
              <span class="material-symbols-outlined text-[20px]">pill</span>
            </div>
            <div>
              <p class="text-sm font-bold text-slate-800">Azitromicina 500 mg (Comprimidos)</p>
              <p class="text-xs text-slate-500">1 comprimido cada 24hs por 3 días • Dr. Alejandro Pérez</p>
            </div>
          </div>
          <button class="px-3 py-1.5 bg-[#005681] hover:bg-[#0B6FA4] text-white text-xs font-semibold rounded-lg transition-colors flex items-center gap-1">
            <span class="material-symbols-outlined text-[16px]">download</span>
            Descargar PDF QR
          </button>
        </div>

        <div class="border border-[#E6EEF6] p-4 rounded-xl hover:border-emerald-300 transition-colors bg-slate-50/50 flex items-center justify-between">
          <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-xl bg-blue-100 text-[#005681] flex items-center justify-center font-bold">
              <span class="material-symbols-outlined text-[20px]">favorite</span>
            </div>
            <div>
              <p class="text-sm font-bold text-slate-800">Enalapril 10 mg (Uso Crónico)</p>
              <p class="text-xs text-slate-500">1 comprimido cada 12hs • Hospital Italiano</p>
            </div>
          </div>
          <button class="px-3 py-1.5 bg-slate-200 hover:bg-slate-300 text-slate-700 text-xs font-semibold rounded-lg transition-colors flex items-center gap-1">
            <span class="material-symbols-outlined text-[16px]">visibility</span>
            Ver Detalle
          </button>
        </div>
      </div>
    </div>

    <!-- Active Allergies Card for Patient -->
    <div class="bg-white border border-[#E6EEF6] rounded-2xl p-6 shadow-xs space-y-3">
      <div class="flex items-center gap-2 text-red-600">
        <span class="material-symbols-outlined text-[22px]">warning</span>
        <h3 class="font-bold text-base text-slate-800">Alergias Registradas en Tu Historia Clínica</h3>
      </div>
      <div class="bg-red-50 border border-red-200 p-4 rounded-xl flex items-center justify-between">
        <div>
          <p class="text-sm font-bold text-red-900">Alergia Severa a Penicilina</p>
          <p class="text-xs text-red-700">Cualquier profesional que te atienda en la red TekoNex recibirá una alerta automática.</p>
        </div>
        <span class="px-2.5 py-1 bg-red-600 text-white font-extrabold text-[10px] rounded uppercase">Severo</span>
      </div>
    </div>
  </div>
</template>

<script setup>
</script>
