<template>
  <div class="min-h-screen bg-gray-50">
    <AppHeader />
    
    <main class="max-w-7xl mx-auto py-6 px-4 sm:px-6 lg:px-8">
      <div class="mb-8">
        <h1 class="text-2xl font-bold text-gray-900">
          Tableau de bord
        </h1>
        <p class="mt-1 text-sm text-gray-600">
          Bienvenue, {{ authStore.user?.name }}
        </p>
      </div>

      <div v-if="accountStore.isLoading" class="flex justify-center items-center h-64">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-primary-600"></div>
      </div>

      <div v-else-if="accountStore.error" class="text-center py-12">
        <div class="text-red-600 mb-4">{{ accountStore.error }}</div>
        <button
          @click="loadAccounts"
          class="btn-primary"
        >
          Réessayer
        </button>
      </div>

      <div v-else class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <AccountCard
          v-for="account in accountStore.accounts"
          :key="account.id"
          :account="account"
          @view-transactions="viewTransactions"
          @initiate-transfer="initiateTransfer"
        />
      </div>
    </main>
  </div>
</template>

<script setup lang="ts">
import { onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { useAccountStore } from '@/stores/accounts'
import AppHeader from '@/components/AppHeader.vue'
import AccountCard from '@/components/AccountCard.vue'

const router = useRouter()
const authStore = useAuthStore()
const accountStore = useAccountStore()

const loadAccounts = async () => {
  try {
    await accountStore.fetchAccounts()
  } catch (error) {
    console.error('Failed to load accounts:', error)
  }
}

const viewTransactions = (accountId: string) => {
  router.push(`/accounts/${accountId}/transactions`)
}

const initiateTransfer = (accountId?: string) => {
  router.push({
    path: '/transfer',
    query: accountId ? { from: accountId } : {}
  })
}

onMounted(() => {
  authStore.initialize()
  loadAccounts()
})
</script>