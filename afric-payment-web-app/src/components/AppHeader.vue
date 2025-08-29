<template>
  <header class="bg-white border-b border-gray-200">
    <div class="container-page h-14 flex items-center justify-between">
      <router-link to="/dashboard" class="text-lg font-semibold text-gray-900 brand">
        Fric Payment
      </router-link>
      <nav class="flex items-center gap-2">
        <router-link to="/dashboard" class="btn-ghost">Tableau de bord</router-link>
        <router-link to="/transfer" class="btn-ghost">Virement</router-link>
        <button v-if="authStore.isAuthenticated" @click="handleLogout" class="btn-secondary">
          Déconnexion
        </button>
      </nav>
    </div>
  </header>
</template>

<script setup lang="ts">
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'

const router = useRouter()
const authStore = useAuthStore()

const handleLogout = () => {
  authStore.logout()
  router.push('/login')
}
</script>

<style scoped>
@reference "tailwindcss";
.router-link-active { color: var(--color-primary-700); }
.brand:hover { color: var(--color-primary-700); }
</style>


