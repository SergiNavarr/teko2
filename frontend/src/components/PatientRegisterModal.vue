<template>
  <div v-if="isOpen" class="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4">
    <div class="bg-white rounded-2xl border border-[#E6EEF6] shadow-2xl max-w-xl w-full overflow-hidden transform transition-all animate-in fade-in zoom-in-95 duration-200">
      <!-- Modal Header -->
      <div class="bg-slate-50 border-b border-[#E6EEF6] px-6 py-4 flex items-center justify-between">
        <div class="flex items-center gap-3">
          <div class="w-10 h-10 rounded-full bg-[#005681]/10 flex items-center justify-center text-[#005681]">
            <span class="material-symbols-outlined text-[24px]">person_add</span>
          </div>
          <div>
            <h3 class="font-bold text-lg text-slate-800 leading-tight">Alta de Paciente Rápida</h3>
            <p class="text-xs text-slate-500">Registro unificado para historia clínica FHIR</p>
          </div>
        </div>
        <button @click="close" class="text-slate-400 hover:text-slate-600 p-1 rounded-lg hover:bg-slate-200/50 transition-colors">
          <span class="material-symbols-outlined text-[20px]">close</span>
        </button>
      </div>

      <!-- Form Body -->
      <form @submit.prevent="handleSubmit" class="p-6 space-y-4">
        <div class="grid grid-cols-2 gap-4">
          <div>
            <label class="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-1">Nombre *</label>
            <input
              v-model="form.givenName"
              type="text"
              required
              placeholder="Ej: Carlos Gustavo"
              class="w-full border border-[#E6EEF6] rounded-lg px-3 py-2 text-sm text-slate-800 focus:outline-none focus:ring-2 focus:ring-[#0B6FA4]/30 focus:border-[#0B6FA4]"
            />
          </div>
          <div>
            <label class="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-1">Apellido *</label>
            <input
              v-model="form.familyName"
              type="text"
              required
              placeholder="Ej: Martínez"
              class="w-full border border-[#E6EEF6] rounded-lg px-3 py-2 text-sm text-slate-800 focus:outline-none focus:ring-2 focus:ring-[#0B6FA4]/30 focus:border-[#0B6FA4]"
            />
          </div>
        </div>

        <div class="grid grid-cols-2 gap-4">
          <div>
            <label class="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-1">DNI / Documento *</label>
            <input
              v-model="form.dni"
              type="text"
              required
              placeholder="Ej: 20345678"
              class="w-full border border-[#E6EEF6] rounded-lg px-3 py-2 text-sm text-slate-800 font-mono focus:outline-none focus:ring-2 focus:ring-[#0B6FA4]/30 focus:border-[#0B6FA4]"
            />
          </div>
          <div>
            <label class="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-1">Fecha de Nacimiento *</label>
            <input
              v-model="form.birthDate"
              type="date"
              required
              class="w-full border border-[#E6EEF6] rounded-lg px-3 py-2 text-sm text-slate-800 focus:outline-none focus:ring-2 focus:ring-[#0B6FA4]/30 focus:border-[#0B6FA4]"
            />
          </div>
        </div>

        <div class="grid grid-cols-2 gap-4">
          <div>
            <label class="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-1">Obra Social / Prepaga</label>
            <select
              v-model="form.insurance"
              class="w-full border border-[#E6EEF6] rounded-lg px-3 py-2 text-sm text-slate-800 focus:outline-none focus:ring-2 focus:ring-[#0B6FA4]/30 focus:border-[#0B6FA4]"
            >
              <option value="OSDE 310">OSDE 310</option>
              <option value="Swiss Medical">Swiss Medical</option>
              <option value="Galeno">Galeno</option>
              <option value="PAMI">PAMI</option>
              <option value="Particular">Particular</option>
            </select>
          </div>
          <div>
            <label class="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-1">Teléfono / WhatsApp *</label>
            <input
              v-model="form.phone"
              type="tel"
              required
              placeholder="Ej: +5491155551234"
              class="w-full border border-[#E6EEF6] rounded-lg px-3 py-2 text-sm text-slate-800 focus:outline-none focus:ring-2 focus:ring-[#0B6FA4]/30 focus:border-[#0B6FA4]"
            />
          </div>
        </div>

        <p class="text-[11px] text-slate-500 flex items-center gap-1">
          <span class="material-symbols-outlined text-[14px]">info</span>
          Las alergias se registran durante la consulta (se validan automáticamente al prescribir), no en el alta.
        </p>
        <p v-if="errorMessage" class="text-xs text-red-600 font-medium">{{ errorMessage }}</p>

        <!-- Form Actions -->
        <div class="pt-4 border-t border-[#E6EEF6] flex items-center justify-end gap-3">
          <button
            type="button"
            @click="close"
            class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-slate-100 transition-colors"
          >
            Cancelar
          </button>
          <button
            type="submit"
            :disabled="isSubmitting"
            class="px-5 py-2 rounded-xl text-sm font-semibold text-white bg-[#2E9A6A] hover:bg-emerald-700 transition-all shadow-md flex items-center gap-2"
          >
            <span v-if="isSubmitting" class="w-4 h-4 border-2 border-white border-t-transparent rounded-full animate-spin"></span>
            <span class="material-symbols-outlined text-[18px]">check_circle</span>
            Confirmar Registro Paciente
          </button>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, watch } from 'vue'
import { createPatient } from '@/lib/api'

const props = defineProps({
  isOpen: Boolean,
  initialDni: String
})

const emit = defineEmits(['close', 'registered'])

const isSubmitting = ref(false)
const errorMessage = ref('')
const form = reactive({
  givenName: '',
  familyName: '',
  dni: props.initialDni || '',
  birthDate: '',
  insurance: 'OSDE 310',
  phone: '',
})

watch(() => props.initialDni, (dni) => {
  form.dni = dni || ''
})

const close = () => {
  errorMessage.value = ''
  emit('close')
}

const handleSubmit = async () => {
  isSubmitting.value = true
  errorMessage.value = ''

  const { status, body } = await createPatient({
    dni: form.dni,
    name: `${form.givenName} ${form.familyName}`.trim(),
    birthDate: form.birthDate || undefined,
    phone: form.phone || undefined,
  })

  isSubmitting.value = false

  if (status !== 201 && status !== 409) {
    errorMessage.value = body?.error || 'No se pudo registrar el paciente.'
    return
  }

  emit('registered', body.patient)
  close()
}
</script>
