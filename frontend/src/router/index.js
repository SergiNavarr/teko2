import { createRouter, createWebHistory } from 'vue-router'

import LandingView from '@/views/LandingView.vue'
import LoginView from '@/views/LoginView.vue'
import RegistroView from '@/views/RegistroView.vue'
import DashboardView from '@/views/professional/DashboardView.vue'
import ConsultaView from '@/views/professional/ConsultaView.vue'
import ResumenClinicoView from '@/views/professional/ResumenClinicoView.vue'

// Vistas del Paciente (Patient Portal)
import PatientPortal from '@/views/patient/PatientPortal.vue'
import PatientPrescriptionsView from '@/views/patient/PatientPrescriptionsView.vue'
import PatientHistoryView from '@/views/patient/PatientHistoryView.vue'
import PatientProfileView from '@/views/patient/PatientProfileView.vue'
import PatientFilesView from '@/views/patient/PatientFilesView.vue'

const routes = [
  // Landing & Autenticación
  { path: '/', name: 'Landing', component: LandingView },
  { path: '/login', name: 'Login', component: LoginView },
  { path: '/registro', name: 'Registro', component: RegistroView },

  // Flujo del Médico (Professional Views)
  { path: '/dashboard', name: 'Dashboard', component: DashboardView },
  { path: '/consulta', name: 'Consulta', component: ConsultaView },
  { path: '/diagnostico', redirect: '/consulta' },
  { path: '/prescripcion', redirect: '/consulta' },
  { path: '/resumen-clinico', name: 'ResumenClinico', component: ResumenClinicoView },

  // Rutas de compatibilidad /professional/*
  { path: '/professional', redirect: '/dashboard' },
  { path: '/professional/search', name: 'PatientSearch', component: DashboardView },
  { path: '/professional/new-consultation', redirect: '/consulta' },
  { path: '/professional/review', redirect: '/consulta' },
  { path: '/professional/success', redirect: '/consulta' },
  { path: '/professional/summary', name: 'ClinicalSummary', component: ResumenClinicoView },

  // Flujo del Paciente (Patient Portal Views)
  { path: '/paciente', redirect: '/patient/portal' },
  { path: '/patient', redirect: '/patient/portal' },
  { path: '/patient/portal', name: 'PatientPortal', component: PatientPortal },
  { path: '/patient/prescriptions', name: 'PatientPrescriptions', component: PatientPrescriptionsView },
  { path: '/patient/recetas', redirect: '/patient/prescriptions' },
  { path: '/patient/history', name: 'PatientHistory', component: PatientHistoryView },
  { path: '/patient/historia-clinica', redirect: '/patient/history' },
  { path: '/patient/profile', name: 'PatientProfile', component: PatientProfileView },
  { path: '/patient/perfil', redirect: '/patient/profile' },
  { path: '/patient/files', name: 'PatientFiles', component: PatientFilesView },
  { path: '/patient/archivos', redirect: '/patient/files' },

  // Redirección 404 por defecto
  { path: '/:pathMatch(.*)*', redirect: '/' }
]

const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior(to) {
    if (to.hash) {
      return { el: to.hash, behavior: 'smooth' }
    }
    return { top: 0 }
  },
})

export default router
