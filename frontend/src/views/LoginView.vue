<template>
  <div class="bg-background min-h-screen flex flex-col text-on-background antialiased">
    <main class="flex-grow flex w-full">
      <!-- Left Panel: Graphic -->
      <div class="hidden lg:flex lg:w-1/2 relative bg-primary-container overflow-hidden items-center justify-center">
        <img
          alt="Ilustración médica"
          class="absolute inset-0 w-full h-full object-cover opacity-90 z-0"
          src="https://lh3.googleusercontent.com/aida-public/AB6AXuCSoU9AAlHbhjUfvHMNxdknZhsxnCXZ68CovOs3sD_GJuzWEvCFGPaDBx5x0j-KJfsEbH1FbiwsaDX6YXm7yEP4Ii5S0gwri7rILgI0YLiigaeU6N03-2zIxfcBzkI12Bwq0Q2-JnGs5eGqlVmugXs9NysV9eJg4xL4pW070LC065uLkSPL49k9fQWoz1FLg3SIBDBrxQ3Vefysbt26qktYHlxqUj84X7w3e3cHliUoSpnAGTLnQ1ruN64DR75yShW6TwY-DpSBy8nB"
        />
        <div class="absolute inset-0 bg-primary/20 mix-blend-multiply z-0"></div>
      </div>

      <!-- Right Panel: Login Form -->
      <div class="w-full lg:w-1/2 flex flex-col justify-center items-center p-8 sm:p-12 lg:p-24 bg-surface-container-lowest relative z-10 shadow-[-20px_0_40px_rgba(0,0,0,0.05)]">
        <div class="w-full max-w-md space-y-10">
          <!-- Logo & Header -->
          <div class="text-center flex flex-col items-center">
            <img
              alt="TekoNex Logo"
              class="h-16 w-auto mb-6 object-contain"
              src="https://lh3.googleusercontent.com/aida-public/AB6AXuAzveL2ZdohaH38hzO1fAkvlAfkWEZQc3VaZEg85yz_kWvNFv-wlXUccRGnQ-gwLqf9ia2DmNMjJrP1BmMFBrIz4bxWhtLl69deXeWaGjx_3pUh12S5HX03mN1ZqVIVlYjx-HHI5oIN7I5jF8eUJtO_eMX5DBQXiLscRMbxlT-1Ofec0EHTkA42Jb9GhhKNNPFDBYzFXQNvNzR5veuosO94NwdbSgVbki2NwgvmR70JukluqFXdszE7HGAPLU0Jft94JJL-y-OENNH3"
            />
            <h1 class="text-3xl font-headline font-bold text-primary tracking-tight">Bienvenido de vuelta</h1>
            <p class="mt-3 text-on-surface-variant font-body text-sm sm:text-base">Ingresa tus credenciales para acceder al sistema</p>
          </div>

          <!-- Form -->
          <form class="space-y-6" @submit.prevent="handleLogin">
            <!-- Email Field -->
            <div class="space-y-2">
              <label class="block text-sm font-medium text-on-surface font-label" for="email">Correo electrónico</label>
              <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <span class="material-symbols-outlined text-outline-variant text-xl">mail</span>
                </div>
                <input
                  id="email"
                  v-model="form.email"
                  autocomplete="email"
                  class="appearance-none block w-full pl-10 pr-3 py-3 border border-outline-variant rounded-md shadow-sm placeholder-outline-variant focus:outline-none focus:ring-primary focus:border-primary sm:text-sm bg-surface text-on-surface transition-colors"
                  placeholder="ejemplo@clinica.com"
                  required
                  type="email"
                />
              </div>
            </div>

            <!-- Password Field -->
            <div class="space-y-2">
              <label class="block text-sm font-medium text-on-surface font-label" for="password">Contraseña</label>
              <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <span class="material-symbols-outlined text-outline-variant text-xl">lock</span>
                </div>
                <input
                  id="password"
                  v-model="form.password"
                  autocomplete="current-password"
                  class="appearance-none block w-full pl-10 pr-10 py-3 border border-outline-variant rounded-md shadow-sm placeholder-outline-variant focus:outline-none focus:ring-primary focus:border-primary sm:text-sm bg-surface text-on-surface transition-colors"
                  placeholder="••••••••"
                  required
                  :type="showPassword ? 'text' : 'password'"
                />
                <div
                  class="absolute inset-y-0 right-0 pr-3 flex items-center cursor-pointer text-outline-variant hover:text-primary transition-colors"
                  @click="showPassword = !showPassword"
                >
                  <span class="material-symbols-outlined text-xl">{{ showPassword ? 'visibility_off' : 'visibility' }}</span>
                </div>
              </div>
            </div>

            <!-- Options -->
            <div class="flex items-center justify-between mt-4">
              <div class="flex items-center">
                <input
                  id="remember-me"
                  v-model="form.rememberMe"
                  class="h-4 w-4 text-primary focus:ring-primary border-outline-variant rounded cursor-pointer transition-colors"
                  type="checkbox"
                />
                <label class="ml-2 block text-sm text-on-surface-variant font-label cursor-pointer" for="remember-me">Recordarme</label>
              </div>
              <div class="text-sm">
                <a class="font-medium text-primary hover:text-primary-dim transition-colors font-label" href="#">¿Olvidaste tu contraseña?</a>
              </div>
            </div>

            <!-- Submit Button -->
            <div class="pt-2">
              <button
                class="w-full flex justify-center py-3 px-4 border border-transparent rounded-md shadow-sm text-sm font-bold font-label text-on-primary bg-primary hover:bg-primary-dim focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-primary transition-all duration-200 transform active:scale-[0.98]"
                type="submit"
              >
                Iniciar Sesión
              </button>
            </div>
          </form>

          <!-- Footer Links -->
          <div class="text-center pt-4">
            <p class="text-sm text-on-surface-variant font-body">
              ¿No tienes cuenta?
              <router-link
                class="font-bold text-primary hover:text-primary-dim transition-colors underline decoration-primary/30 hover:decoration-primary underline-offset-2"
                to="/registro"
              >
                Crear cuenta
              </router-link>
            </p>
          </div>

          <!-- Footer -->
          <div class="text-center mt-8">
            <p class="text-xs text-on-surface-variant font-label tracking-wide">© 2026 TekoNex — Historia Clínica Unificada</p>
          </div>
        </div>
      </div>
    </main>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()
const showPassword = ref(false)
const form = reactive({
  email: '',
  password: '',
  rememberMe: false,
})

function handleLogin() {
  // TODO: integrar con Supabase Auth
  console.log('Login:', form)
  router.push('/dashboard')
}
</script>
