import { createRouter, createWebHistory } from 'vue-router'

const routes = [
  {
    path: '/',
    redirect: '/patient'
  },
  {
    path: '/patient',
    name: 'Patient',
    component: () => import('@/views/Patient.vue')
  },
  {
    path: '/registration',
    name: 'Registration',
    component: () => import('@/views/Registration.vue')
  },
  {
    path: '/medicine',
    name: 'Medicine',
    component: () => import('@/views/Medicine.vue')
  },
  {
    path: '/supplier',
    name: 'Supplier',
    component: () => import('@/views/Supplier.vue')
  },
  {
    path: '/medicine-sale',
    name: 'MedicineSale',
    component: () => import('@/views/MedicineSale.vue')
  },
  {
    path: '/hospitalization-fee',
    name: 'HospitalizationFee',
    component: () => import('@/views/HospitalizationFee.vue')
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

export default router
