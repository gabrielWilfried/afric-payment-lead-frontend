<template>
  <div class="min-h-screen bg-gray-50">
    <AppHeader />

    <main class="max-w-2xl mx-auto py-8 px-4 sm:px-6 lg:px-8">
      <div class="mb-8">
        <div class="flex items-center space-x-4 mb-4">
          <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 transition-colors">
            <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18" />
            </svg>
            Retour
          </button>
        </div>
        <h1 class="text-2xl font-bold text-gray-900">Nouveau virement</h1>
      </div>

      <div class="card p-6">
        <form class="space-y-4" @submit.prevent="submit">
          <div>
            <label for="from-account" class="block text-sm font-medium text-gray-700 mb-2">Compte source</label>
            <input id="from-account" v-model="form.fromAccountId" type="text" class="input" placeholder="ID du compte source" required />
          </div>
          <div>
            <label for="to-account" class="block text-sm font-medium text-gray-700 mb-2">Compte destinataire</label>
            <input id="to-account" v-model="form.toAccountId" type="text" class="input" placeholder="ID du compte destinataire" required />
          </div>
          <div>
            <label for="amount" class="block text-sm font-medium text-gray-700 mb-2">Montant (XAF)</label>
            <input id="amount" v-model.number="form.amount" type="number" min="1" step="1" class="input" placeholder="Ex: 5000" required />
          </div>
          <div>
            <label for="note" class="block text-sm font-medium text-gray-700 mb-2">Motif</label>
            <input id="note" v-model="form.note" type="text" class="input" placeholder="Motif (optionnel)" />
          </div>

          <div v-if="error" class="text-sm text-red-600">{{ error }}</div>

          <div class="flex items-center justify-end space-x-3 pt-2">
            <button type="button" class="btn-secondary" @click="reset" :disabled="isLoading">Effacer</button>
            <button type="submit" class="btn-primary" :disabled="isLoading">
              <span v-if="isLoading" class="flex items-center">
                <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
                Envoi...
              </span>
              <span v-else>Envoyer</span>
            </button>
          </div>
        </form>

        <div v-if="success" class="mt-6 rounded-lg border border-green-200 bg-green-50 p-4 text-green-800">
          Virement initié (ID: {{ success.transferId }}). Statut: {{ success.status }}. Estimé: {{ formatDate(success.estimatedCompletion) }}
        </div>
      </div>
    </main>
  </div>
</template>

<script setup lang="ts">
import { reactive, ref } from 'vue'
import { useRoute } from 'vue-router'
import AppHeader from '@/components/AppHeader.vue'
import { transferApi } from '@/api/transfers'

const route = useRoute()

const form = reactive({
  fromAccountId: String(route.query.from || ''),
  toAccountId: '',
  amount: 0,
  note: ''
})

const isLoading = ref(false)
const error = ref('')
const success = ref<{ transferId: string; status: string; estimatedCompletion: string } | null>(null)

const reset = () => {
  form.toAccountId = ''
  form.amount = 0
  form.note = ''
  error.value = ''
  success.value = null
}

const submit = async () => {
  try {
    error.value = ''
    success.value = null
    if (!form.fromAccountId || !form.toAccountId || !form.amount || form.amount <= 0) {
      error.value = 'Veuillez compléter tous les champs requis.'
      return
    }
    isLoading.value = true
    const result = await transferApi.createTransfer({
      fromAccountId: form.fromAccountId,
      toAccountId: form.toAccountId,
      amount: Math.round(form.amount * 100),
      currency: 'XAF',
      note: form.note || undefined
    })
    success.value = result
  } catch (e) {
    console.error(e)
    error.value = 'Échec de l\'initiation du virement'
  } finally {
    isLoading.value = false
  }
}

const formatDate = (iso: string) => {
  const d = new Date(iso)
  return d.toLocaleString('fr-FR')
}
</script>

<style scoped>
@reference "tailwindcss";
.card { @apply bg-white rounded-xl shadow-sm border border-gray-100; }
.input { @apply w-full rounded-lg border border-gray-300; }
.input:focus { @apply outline-none; border-color: var(--color-primary-500); outline: 2px solid var(--color-primary-500); }
.btn-primary { @apply px-4 py-2 rounded-lg text-white disabled:opacity-50 disabled:cursor-not-allowed; }
.btn-primary { background-color: var(--color-primary-600); }
.btn-primary:hover { background-color: var(--color-primary-700); }
.btn-secondary { @apply px-4 py-2 rounded-lg border border-gray-300 text-gray-700 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed; }
</style>

