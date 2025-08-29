<template>
  <div class="min-h-screen flex items-center justify-center bg-gray-50">
    <div class="w-full max-w-md">
      <div class="card">
        <div class="card-body space-y-6">
          <div class="text-center">
            <h2 class="mt-6 text-3xl font-bold text-gray-900">
              Connexion
            </h2>
            <p class="mt-2 text-sm text-gray-600">
              Accédez à votre compte Fric Payment
            </p>
          </div>
          
          <form class="space-y-6" @submit.prevent="handleLogin">
            <div class="space-y-4">
              <div>
                <label for="username" class="sr-only">Nom d'utilisateur</label>
                <input
                  id="username"
                  v-model="credentials.username"
                  type="text"
                  required
                  class="input"
                  placeholder="Nom d'utilisateur"
                />
              </div>
              <div>
                <label for="password" class="sr-only">Mot de passe</label>
                <input
                  id="password"
                  v-model="credentials.password"
                  type="password"
                  required
                  class="input"
                  placeholder="Mot de passe"
                />
              </div>
            </div>

            <div v-if="authStore.error" class="text-red-600 text-sm text-center">
              {{ authStore.error }}
            </div>

            <div>
              <button
                type="submit"
                :disabled="authStore.isLoading"
                class="btn-primary w-full"
              >
                <span v-if="authStore.isLoading" class="flex items-center">
                  <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                    <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                    <path class="opacity-75" fill="currentColor" d="M4 12a 8 8 0 0 1 8-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A 7.962 7.962 0 0 1 4 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                  </svg>
                  Connexion...
                </span>
                <span v-else>Se connecter</span>
              </button>
            </div>

            <div class="text-center text-sm text-gray-600">
              <p>Compte de test:</p>
              <p class="font-mono text-xs mt-1">
                alice / password123
              </p>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'

const router = useRouter()
const authStore = useAuthStore()

const credentials = ref({
  username: '',
  password: ''
})

const handleLogin = async () => {
  try {
    await authStore.login(credentials.value)
    router.push('/dashboard')
  } catch (error) {
    // handle errors
  }
}
</script>