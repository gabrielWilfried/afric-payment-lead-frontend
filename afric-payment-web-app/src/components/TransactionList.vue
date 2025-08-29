<template>
  <div class="min-h-screen bg-gray-50">
    <AppHeader />
    
    <main class="max-w-7xl mx-auto py-6 px-4 sm:px-6 lg:px-8">
      <div class="mb-8">
        <div class="flex items-center space-x-4 mb-4">
          <button
            @click="$router.back()"
            class="flex items-center text-gray-600 hover:text-gray-900 transition-colors"
          >
            <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18" />
            </svg>
            Retour
          </button>
        </div>
        
        <h1 class="text-2xl font-bold text-gray-900">
          Transactions
        </h1>
        <p class="mt-1 text-sm text-gray-600">
          Compte: {{ accountId }}
        </p>
      </div>

      <div class="card p-6">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
          <div>
            <label for="tx-search" class="block text-sm font-medium text-gray-700 mb-2">Recherche</label>
            <input id="tx-search" v-model="searchQuery" type="text" class="input" placeholder="Rechercher..." />
          </div>
          <div>
            <label for="tx-type" class="block text-sm font-medium text-gray-700 mb-2">Type</label>
            <select id="tx-type" v-model="typeFilter" class="input">
              <option value="">Tous types</option>
              <option value="credit">Crédits</option>
              <option value="debit">Débits</option>
            </select>
          </div>
          <div>
            <label for="tx-from" class="block text-sm font-medium text-gray-700 mb-2">Du</label>
            <input id="tx-from" v-model="dateFrom" type="date" class="input" />
          </div>
          <div>
            <label for="tx-to" class="block text-sm font-medium text-gray-700 mb-2">Au</label>
            <input id="tx-to" v-model="dateTo" type="date" class="input" />
          </div>
        </div>

        <div v-if="transactionStore.isLoading" class="text-center py-8">
          <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-primary-600 mx-auto"></div>
        </div>

        <div v-else-if="transactionStore.error" class="text-center py-8">
          <div class="text-red-600">{{ transactionStore.error }}</div>
        </div>

        <div v-else>
          <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Date</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Description</th>
                  <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Montant</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Statut</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="tx in visibleTransactions" :key="tx.id">
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ formatDate(tx.date) }}</td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">{{ tx.description }}</td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-right" :class="tx.amount < 0 ? 'text-red-600' : 'text-green-600'">
                    {{ formatCurrency(tx.amount, tx.currency) }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">
                    <span class="inline-flex items-center px-2.5 py-0.5 rounded text-xs font-medium bg-gray-100 text-gray-800">
                      {{ tx.status }}
                    </span>
                  </td>
                </tr>
                <tr v-if="visibleTransactions.length === 0">
                  <td colspan="4" class="px-6 py-6 text-center text-sm text-gray-500">Aucune transaction trouvée</td>
                </tr>
              </tbody>
            </table>
          </div>

          <div class="mt-6 flex items-center justify-between">
            <div class="text-sm text-gray-600">
              Page {{ transactionStore.currentPage }} / {{ transactionStore.totalPages }} — {{ transactionStore.total }} transactions
            </div>
            <div class="space-x-2">
              <button class="btn-secondary" :disabled="transactionStore.currentPage <= 1" @click="goToPage(transactionStore.currentPage - 1)">Précédent</button>
              <button class="btn-secondary" :disabled="transactionStore.currentPage >= transactionStore.totalPages" @click="goToPage(transactionStore.currentPage + 1)">Suivant</button>
            </div>
          </div>
        </div>
      </div>
    </main>
  </div>
</template>

<script setup lang="ts">
import { onMounted, ref, computed, watch } from 'vue'
import { useRoute } from 'vue-router'
import AppHeader from '@/components/AppHeader.vue'
import { useTransactionStore } from '@/stores/transactions'

const route = useRoute()
const transactionStore = useTransactionStore()

const accountId = computed(() => String(route.params.accountId || 'inconnu'))

const searchQuery = ref('')
const typeFilter = ref('')
const dateFrom = ref('')
const dateTo = ref('')

const visibleTransactions = computed(() => {
  let items = transactionStore.transactions

  if (typeFilter.value) {
    items = items.filter(tx => typeFilter.value === 'credit' ? tx.amount >= 0 : tx.amount < 0)
  }
  if (dateFrom.value) {
    const from = new Date(dateFrom.value)
    items = items.filter(tx => new Date(tx.date) >= from)
  }
  if (dateTo.value) {
    const to = new Date(dateTo.value)
    to.setHours(23, 59, 59, 999)
    items = items.filter(tx => new Date(tx.date) <= to)
  }
  if (searchQuery.value) {
    const q = searchQuery.value.toLowerCase()
    items = items.filter(tx => tx.description.toLowerCase().includes(q))
  }
  return items
})

const load = async (page?: number) => {
  await transactionStore.fetchTransactions(accountId.value, {
    query: searchQuery.value || undefined,
    from: dateFrom.value || undefined,
    to: dateTo.value || undefined,
    page
  })
}

const goToPage = (page: number) => {
  load(page)
}

const formatCurrency = (amount: number, currency = 'XAF') => {
  return new Intl.NumberFormat('fr-FR', { style: 'currency', currency }).format(amount / 100)
}

const formatDate = (iso: string) => {
  const d = new Date(iso)
  return d.toLocaleDateString('fr-FR', { year: 'numeric', month: 'short', day: '2-digit' })
}

onMounted(() => {
  load(1)
})

watch([searchQuery, dateFrom, dateTo], () => {
  load(1)
})
</script>

<style scoped>
@reference "tailwindcss";
.card { @apply bg-white rounded-xl shadow-sm border border-gray-100; }
.input { @apply w-full rounded-lg border border-gray-300; }
.input:focus { @apply outline-none; border-color: var(--color-primary-500); outline: 2px solid var(--color-primary-500); }
.btn-secondary { @apply px-4 py-2 rounded-lg border border-gray-300 text-gray-700 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed; }
</style>