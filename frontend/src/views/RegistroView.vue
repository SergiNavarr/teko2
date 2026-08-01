<template>
  <div class="bg-background text-on-background font-body min-h-screen flex flex-col">
    <main class="flex-grow flex flex-col md:flex-row">
      <!-- Left Side: Image / Branding -->
      <div class="hidden md:flex md:w-1/2 lg:w-5/12 bg-primary-container items-center justify-center relative overflow-hidden">
        <div
          class="absolute inset-0 w-full h-full bg-cover bg-center"
          :style="{ backgroundImage: `url('https://lh3.googleusercontent.com/aida-public/AB6AXuCSoU9AAlHbhjUfvHMNxdknZhsxnCXZ68CovOs3sD_GJuzWEvCFGPaDBx5x0j-KJfsEbH1FbiwsaDX6YXm7yEP4Ii5S0gwri7rILgI0YLiigaeU6N03-2zIxfcBzkI12Bwq0Q2-JnGs5eGqlVmugXs9NysV9eJg4xL4pW070LC065uLkSPL49k9fQWoz1FLg3SIBDBrxQ3Vefysbt26qktYHlxqUj84X7w3e3cHliUoSpnAGTLnQ1ruN64DR75yShW6TwY-DpSBy8nB')` }"
        ></div>
        <div class="absolute inset-0 bg-primary/20 backdrop-blur-[2px]"></div>
      </div>

      <!-- Right Side: Registration Form -->
      <div class="w-full md:w-1/2 lg:w-7/12 flex items-center justify-center p-6 md:p-12 lg:p-24 bg-surface-container-lowest">
        <div class="max-w-md w-full space-y-8">
          <!-- Header / Logo -->
          <div class="text-center sm:text-left flex flex-col items-center sm:items-start">
            <img
              alt="TekoNex Logo"
              class="h-16 w-auto mb-6 object-contain"
              src="https://lh3.googleusercontent.com/aida-public/AB6AXuAzveL2ZdohaH38hzO1fAkvlAfkWEZQc3VaZEg85yz_kWvNFv-wlXUccRGnQ-gwLqf9ia2DmNMjJrP1BmMFBrIz4bxWhtLl69deXeWaGjx_3pUh12S5HX03mN1ZqVIVlYjx-HHI5oIN7I5jF8eUJtO_eMX5DBQXiLscRMbxlT-1Ofec0EHTkA42Jb9GhhKNNPFDBYzFXQNvNzR5veuosO94NwdbSgVbki2NwgvmR70JukluqFXdszE7HGAPLU0Jft94JJL-y-OENNH3"
            />
            <h2 class="font-headline font-bold text-3xl md:text-4xl text-on-surface mb-2 tracking-tight">Crear Cuenta</h2>
            <p class="font-body text-on-surface-variant text-base">Regístrate como profesional de salud</p>
          </div>

          <!-- Form -->
          <form class="mt-8 space-y-5" @submit.prevent="handleRegistro">
            <!-- Nombre Completo -->
            <div>
              <label class="block text-sm font-medium text-on-surface mb-1" for="name">Nombre completo</label>
              <div class="relative rounded-md shadow-sm">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <span class="material-symbols-outlined text-outline-variant text-sm">person</span>
                </div>
                <input
                  id="name"
                  v-model="form.name"
                  class="focus:ring-primary focus:border-primary block w-full pl-10 sm:text-sm border-outline-variant rounded-lg bg-surface-container-lowest text-on-surface py-3 px-4 transition-colors"
                  placeholder="Dr. Juan Pérez"
                  required
                  type="text"
                />
              </div>
            </div>

            <!-- Email -->
            <div>
              <label class="block text-sm font-medium text-on-surface mb-1" for="email">Email institucional</label>
              <div class="relative rounded-md shadow-sm">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <span class="material-symbols-outlined text-outline-variant text-sm">mail</span>
                </div>
                <input
                  id="email"
                  v-model="form.email"
                  class="focus:ring-primary focus:border-primary block w-full pl-10 sm:text-sm border-outline-variant rounded-lg bg-surface-container-lowest text-on-surface py-3 px-4 transition-colors"
                  placeholder="juan.perez@hospital.com"
                  required
                  type="email"
                />
              </div>
            </div>

            <!-- Grid: Matrícula & Especialidad -->
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-5">
              <div>
                <label class="block text-sm font-medium text-on-surface mb-1" for="license">Matrícula profesional</label>
                <div class="relative rounded-md shadow-sm">
                  <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <span class="material-symbols-outlined text-outline-variant text-sm">badge</span>
                  </div>
                  <input
                    id="license"
                    v-model="form.license"
                    class="focus:ring-primary focus:border-primary block w-full pl-10 sm:text-sm border-outline-variant rounded-lg bg-surface-container-lowest text-on-surface py-3 px-4 transition-colors"
                    placeholder="MN 123456"
                    required
                    type="text"
                  />
                </div>
              </div>
              <div>
                <label class="block text-sm font-medium text-on-surface mb-1" for="specialty">Especialidad</label>
                <div class="relative rounded-md shadow-sm">
                  <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <span class="material-symbols-outlined text-outline-variant text-sm">stethoscope</span>
                  </div>
                  <select
                    id="specialty"
                    v-model="form.specialty"
                    class="focus:ring-primary focus:border-primary block w-full pl-10 sm:text-sm border-outline-variant rounded-lg bg-surface-container-lowest text-on-surface py-3 px-4 transition-colors"
                  >
                    <option disabled value="">Seleccione...</option>
                    <option value="medicina_general">Medicina General</option>
                    <option value="pediatria">Pediatría</option>
                    <option value="cardiologia">Cardiología</option>
                    <option value="dermatologia">Dermatología</option>
                    <option value="neurologia">Neurología</option>
                    <option value="clinica_medica">Clínica Médica</option>
                  </select>
                </div>
              </div>
            </div>

            <!-- Contraseña -->
            <div>
              <label class="block text-sm font-medium text-on-surface mb-1" for="password">Contraseña</label>
              <div class="relative rounded-md shadow-sm">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <span class="material-symbols-outlined text-outline-variant text-sm">lock</span>
                </div>
                <input
                  id="password"
                  v-model="form.password"
                  class="focus:ring-primary focus:border-primary block w-full pl-10 sm:text-sm border-outline-variant rounded-lg bg-surface-container-lowest text-on-surface py-3 px-4 transition-colors"
                  placeholder="••••••••"
                  required
                  type="password"
                />
              </div>
            </div>

            <!-- Confirmar Contraseña -->
            <div>
              <label class="block text-sm font-medium text-on-surface mb-1" for="confirm_password">Confirmar contraseña</label>
              <div class="relative rounded-md shadow-sm">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <span class="material-symbols-outlined text-outline-variant text-sm">lock_reset</span>
                </div>
                <input
                  id="confirm_password"
                  v-model="form.confirmPassword"
                  class="focus:ring-primary focus:border-primary block w-full pl-10 sm:text-sm border-outline-variant rounded-lg bg-surface-container-lowest text-on-surface py-3 px-4 transition-colors"
                  placeholder="••••••••"
                  required
                  type="password"
                />
              </div>
            </div>

            <!-- T&C Checkbox -->
            <div class="flex items-center mt-6">
              <input
                id="terms"
                v-model="form.acceptTerms"
                class="h-5 w-5 text-primary focus:ring-primary border-outline-variant rounded bg-surface-container-lowest"
                required
                type="checkbox"
              />
              <label class="ml-3 block text-sm text-on-surface-variant" for="terms">
                Acepto los <a class="text-primary hover:text-primary-dim underline transition-colors" href="#">términos y condiciones</a> y la política de privacidad
              </label>
            </div>

            <!-- Submit Button -->
            <div class="pt-4">
              <button
                class="w-full flex justify-center py-3.5 px-4 border border-transparent rounded-full shadow-sm text-sm font-semibold text-on-primary bg-primary hover:bg-primary-dim focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-primary transition-all active:scale-[0.98]"
                type="submit"
              >
                Crear Cuenta
              </button>
            </div>

            <!-- Login Link -->
            <div class="text-center mt-6">
              <p class="text-sm text-on-surface-variant">
                ¿Ya tienes cuenta?
                <router-link class="font-medium text-primary hover:text-primary-dim transition-colors" to="/login">Iniciar sesión</router-link>
              </p>
            </div>
          </form>
        </div>
      </div>
    </main>

    <!-- Footer -->
    <footer class="bg-surface-container-low w-full py-8 px-12 flex flex-col md:flex-row justify-between items-center gap-4 border-t border-outline-variant">
      <div class="flex items-center gap-2">
        <span class="font-headline font-bold text-on-surface text-lg">TekoNex</span>
        <span class="font-body text-sm text-on-surface-variant">© 2026 TekoNex — Historia Clínica Unificada</span>
      </div>
    </footer>
  </div>
</template>

<script setup>
import { reactive } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()
const form = reactive({
  name: '',
  email: '',
  license: '',
  specialty: '',
  password: '',
  confirmPassword: '',
  acceptTerms: false,
})

function handleRegistro() {
  if (form.password !== form.confirmPassword) {
    alert('Las contraseñas no coinciden')
    return
  }
  // TODO: integrar con Supabase Auth
  console.log('Registro:', form)
  router.push('/login')
}
</script>
