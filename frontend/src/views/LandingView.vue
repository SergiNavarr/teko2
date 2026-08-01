<template>
  <div class="bg-background text-on-background font-body antialiased selection:bg-primary-container selection:text-on-primary-container">
    <!-- TopNavBar -->
    <nav class="fixed top-0 w-full z-50 bg-surface/80 backdrop-blur-md border-b border-outline-variant/30 shadow-sm font-body duration-200 ease-in-out">
      <div class="flex justify-between items-center px-6 py-4 max-w-7xl mx-auto">
        <div class="flex items-center gap-3">
          <img
            alt="TekoNex Logo"
            class="h-8 w-8 rounded-md object-cover"
            src="https://lh3.googleusercontent.com/aida-public/AB6AXuAzveL2ZdohaH38hzO1fAkvlAfkWEZQc3VaZEg85yz_kWvNFv-wlXUccRGnQ-gwLqf9ia2DmNMjJrP1BmMFBrIz4bxWhtLl69deXeWaGjx_3pUh12S5HX03mN1ZqVIVlYjx-HHI5oIN7I5jF8eUJtO_eMX5DBQXiLscRMbxlT-1Ofec0EHTkA42Jb9GhhKNNPFDBYzFXQNvNzR5veuosO94NwdbSgVbki2NwgvmR70JukluqFXdszE7HGAPLU0Jft94JJL-y-OENNH3"
          />
          <span class="text-2xl font-headline font-bold text-primary tracking-tight">TekoNex</span>
        </div>
        <div class="hidden md:flex gap-8 items-center">
          <a class="text-primary border-b-2 border-primary pb-1 hover:opacity-80 transition-opacity" href="#inicio">Inicio</a>
          <a class="text-on-surface-variant hover:text-primary transition-colors" href="#caracteristicas">Características</a>
          <a class="text-on-surface-variant hover:text-primary transition-colors" href="#como-funciona">Cómo funciona</a>
        </div>
        <router-link
          class="hidden md:inline-flex items-center justify-center px-5 py-2.5 bg-primary text-on-primary rounded-full font-medium hover:bg-primary-dim transition-colors shadow-sm"
          to="/login"
        >
          Iniciar Sesión
        </router-link>
      </div>
    </nav>

    <main class="pt-24">
      <!-- Hero Section -->
      <section id="inicio" class="relative overflow-hidden bg-gradient-to-br from-surface via-surface to-primary-container/20">
        <div class="absolute -top-24 -right-24 w-96 h-96 bg-primary-fixed blur-3xl opacity-30 rounded-full pointer-events-none"></div>
        <div class="max-w-7xl mx-auto px-6 py-20 lg:py-32 grid grid-cols-1 lg:grid-cols-2 gap-16 items-center relative z-10">
          <div class="flex flex-col items-start space-y-8">
            <div class="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-secondary-container/50 border border-secondary-container text-on-secondary-container text-sm font-medium">
              <span class="material-symbols-outlined text-sm">update</span>
              El futuro de la salud digital
            </div>
            <h1 class="text-5xl lg:text-6xl font-headline font-extrabold text-on-surface leading-[1.1] tracking-tight">
              Historia Clínica Unificada del Paciente
            </h1>
            <p class="text-lg text-on-surface-variant font-body leading-relaxed max-w-xl">
              Un médico diagnostica y prescribe en lenguaje natural. La IA lo estructura. Otro médico, de otra institución, ve el resumen clínico completo en 15 segundos.
            </p>
            <div class="flex flex-wrap gap-4 pt-4">
              <router-link
                class="inline-flex items-center justify-center px-8 py-3.5 bg-primary text-on-primary rounded-full font-semibold hover:bg-primary-dim transition-all shadow-md hover:shadow-lg hover:-translate-y-0.5"
                to="/registro"
              >
                Comenzar ahora
              </router-link>
              <router-link
                class="inline-flex items-center justify-center px-8 py-3.5 bg-transparent border-2 border-primary text-primary rounded-full font-semibold hover:bg-primary/5 transition-all"
                to="/login"
              >
                Ver demo
              </router-link>
            </div>
          </div>
          <div class="relative w-full aspect-square lg:aspect-[4/3] rounded-2xl overflow-hidden shadow-2xl ring-1 ring-outline-variant/20 group">
            <div class="absolute inset-0 bg-primary/10 mix-blend-overlay group-hover:bg-transparent transition-colors duration-500 z-10 pointer-events-none"></div>
            <img
              alt="Profesional médico usando TekoNex"
              class="w-full h-full object-cover transition-transform duration-700 group-hover:scale-105"
              src="https://lh3.googleusercontent.com/aida-public/AB6AXuDDbOYO8vIE6nd_qT5Whq5MEHIFSoXXWl7mIhEnFk2kjf8ioBG4KPa7XBvauKrvnGfjxowTepdd1AAmtemdHsNKF5Ues-wAfPX6_55DwHmvMf7Dsu9qODLGWgE_dVciGaB-ax7Qb_w_AWEN9EpP5hCGNTFkCWpyBcALS6EeFFt854hrAwcWuMyrFbhofZtRAXFu2pkB2Ql0mCbKMoNzQebATCXSpJlhBNpgqd5vIMwCMWBy4XstcYE_IftSRUqnmNHsKHzjuS3m_4Xf"
            />
          </div>
        </div>
      </section>

      <!-- Features Section -->
      <section id="caracteristicas" class="py-24 bg-surface-container-low relative">
        <div class="max-w-7xl mx-auto px-6">
          <div class="text-center max-w-2xl mx-auto mb-16">
            <h2 class="text-3xl lg:text-4xl font-headline font-bold text-on-surface mb-4">Inteligencia y Conectividad</h2>
            <p class="text-on-surface-variant text-lg">Herramientas avanzadas diseñadas para optimizar el flujo de trabajo médico y proteger al paciente.</p>
          </div>
          <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
            <!-- Card 1 -->
            <div class="col-span-1 md:col-span-2 lg:col-span-2 bg-surface/80 backdrop-blur-md border border-outline-variant/30 rounded-3xl p-8 shadow-sm hover:shadow-md transition-shadow flex flex-col justify-between overflow-hidden relative group">
              <div class="absolute top-0 right-0 w-32 h-32 bg-primary-container/40 rounded-bl-full -z-10 group-hover:scale-110 transition-transform duration-500"></div>
              <div>
                <div class="w-14 h-14 rounded-2xl bg-primary flex items-center justify-center mb-6 shadow-sm">
                  <span class="material-symbols-outlined text-on-primary text-3xl">stethoscope</span>
                </div>
                <h3 class="text-2xl font-headline font-bold text-on-surface mb-3">Diagnóstico con IA</h3>
                <p class="text-on-surface-variant leading-relaxed">
                  Describe en texto libre, la IA estructura a FHIR automáticamente. Ahorra tiempo y asegura la precisión de los datos médicos sin cambiar tu forma de trabajar.
                </p>
              </div>
            </div>

            <!-- Card 2 -->
            <div class="col-span-1 bg-surface-container-highest border border-outline-variant/20 rounded-3xl p-8 shadow-sm hover:shadow-md transition-shadow flex flex-col group">
              <div class="w-12 h-12 rounded-xl bg-error-container/20 text-error flex items-center justify-center mb-6">
                <span class="material-symbols-outlined text-2xl">shield</span>
              </div>
              <h3 class="text-xl font-headline font-bold text-on-surface mb-3">Validación de Alergias</h3>
              <p class="text-on-surface-variant text-sm leading-relaxed">
                Alerta automática de conflictos con alergias y medicación activa en tiempo real.
              </p>
            </div>

            <!-- Card 3 -->
            <div class="col-span-1 bg-secondary-container/20 border border-secondary-container/30 rounded-3xl p-8 shadow-sm hover:shadow-md transition-shadow flex flex-col group">
              <div class="w-12 h-12 rounded-xl bg-secondary text-on-secondary flex items-center justify-center mb-6">
                <span class="material-symbols-outlined text-2xl">group</span>
              </div>
              <h3 class="text-xl font-headline font-bold text-on-surface mb-3">Historia Unificada</h3>
              <p class="text-on-surface-variant text-sm leading-relaxed">
                Acceso instantáneo al resumen clínico por DNI desde cualquier institución conectada.
              </p>
            </div>

            <!-- Card 4 (Wide) -->
            <div class="col-span-1 md:col-span-2 lg:col-span-4 bg-primary text-on-primary rounded-3xl p-8 shadow-md overflow-hidden relative flex flex-col md:flex-row items-center gap-8 group">
              <div class="absolute inset-0 bg-gradient-to-r from-primary to-primary-dim opacity-80 z-0"></div>
              <div class="absolute inset-0 opacity-10 bg-[radial-gradient(circle_at_2px_2px,white_1px,transparent_0)] bg-[size:24px_24px] z-0"></div>
              <div class="relative z-10 flex-shrink-0 w-20 h-20 rounded-full bg-on-primary/20 backdrop-blur-sm flex items-center justify-center border border-on-primary/30">
                <span class="material-symbols-outlined text-4xl text-on-primary">chat</span>
              </div>
              <div class="relative z-10 flex-1 text-center md:text-left">
                <h3 class="text-2xl font-headline font-bold mb-2">Receta por WhatsApp</h3>
                <p class="text-on-primary/90 text-lg">
                  La receta le llega al paciente directamente a su celular en formato PDF con un código QR verificable en farmacias.
                </p>
              </div>
            </div>
          </div>
        </div>
      </section>

      <!-- How It Works Section -->
      <section id="como-funciona" class="py-24 bg-surface">
        <div class="max-w-7xl mx-auto px-6">
          <div class="text-center max-w-2xl mx-auto mb-20">
            <h2 class="text-3xl lg:text-4xl font-headline font-bold text-on-surface mb-4">Flujo Integrado</h2>
            <p class="text-on-surface-variant text-lg">Tres simples pasos para una atención más segura y eficiente.</p>
          </div>
          <div class="grid grid-cols-1 md:grid-cols-3 gap-12 relative">
            <div class="hidden md:block absolute top-12 left-[15%] right-[15%] h-0.5 bg-outline-variant/30 z-0"></div>

            <div v-for="(step, index) in steps" :key="index" class="relative z-10 flex flex-col items-center text-center group">
              <div :class="step.hoverBg" class="w-24 h-24 rounded-full bg-surface-container-highest border-4 border-surface shadow-sm flex items-center justify-center mb-6 transition-colors duration-300">
                <span :class="step.textColor" class="text-3xl font-headline font-bold">{{ index + 1 }}</span>
              </div>
              <h4 class="text-xl font-headline font-bold text-on-surface mb-2">{{ step.title }}</h4>
              <p class="text-on-surface-variant">{{ step.description }}</p>
            </div>
          </div>
        </div>
      </section>
    </main>

    <!-- Footer -->
    <footer class="w-full py-12 border-t border-outline-variant/50 bg-surface-container-low font-body transition-all">
      <div class="flex flex-col md:flex-row justify-between items-center px-8 max-w-7xl mx-auto gap-6">
        <div class="flex items-center gap-3">
          <img
            alt="TekoNex"
            class="h-6 w-6 rounded-sm opacity-80"
            src="https://lh3.googleusercontent.com/aida-public/AB6AXuAzveL2ZdohaH38hzO1fAkvlAfkWEZQc3VaZEg85yz_kWvNFv-wlXUccRGnQ-gwLqf9ia2DmNMjJrP1BmMFBrIz4bxWhtLl69deXeWaGjx_3pUh12S5HX03mN1ZqVIVlYjx-HHI5oIN7I5jF8eUJtO_eMX5DBQXiLscRMbxlT-1Ofec0EHTkA42Jb9GhhKNNPFDBYzFXQNvNzR5veuosO94NwdbSgVbki2NwgvmR70JukluqFXdszE7HGAPLU0Jft94JJL-y-OENNH3"
          />
          <span class="text-xl font-headline font-semibold text-on-surface">TekoNex</span>
        </div>
        <div class="text-on-surface-variant text-center md:text-left">© 2026 TekoNex. Todos los derechos reservados.</div>
        <div class="flex gap-6">
          <a class="text-on-surface-variant hover:text-secondary hover:underline transition-all" href="#">Privacidad</a>
          <a class="text-on-surface-variant hover:text-secondary hover:underline transition-all" href="#">Términos</a>
          <a class="text-on-surface-variant hover:text-secondary hover:underline transition-all" href="#">Contacto</a>
        </div>
      </div>
    </footer>
  </div>
</template>

<script setup>
const steps = [
  {
    title: 'Ingresa el DNI',
    description: 'Identifica al paciente de forma segura y unívoca en la red nacional.',
    textColor: 'text-primary group-hover:text-on-primary-container',
    hoverBg: 'group-hover:bg-primary-container',
  },
  {
    title: 'Diagnostica y prescribe',
    description: 'Usa lenguaje natural; nuestra IA estructura los datos médicos al instante.',
    textColor: 'text-secondary group-hover:text-on-secondary-container',
    hoverBg: 'group-hover:bg-secondary-container',
  },
  {
    title: 'Resumen instantáneo',
    description: 'Disponibilidad inmediata para interconsultas o futuras visitas en cualquier centro.',
    textColor: 'text-tertiary group-hover:text-on-tertiary-container',
    hoverBg: 'group-hover:bg-tertiary-container',
  },
]
</script>
