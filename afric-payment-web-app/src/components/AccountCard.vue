<template>
  <div class="card p-6">
    <div class="flex items-center justify-between">
      <div>
        <h3 class="text-lg font-semibold text-gray-900">{{ account.name || 'Compte' }}</h3>
        <p class="text-sm text-gray-600">{{ account.type }}</p>
      </div>
      <div class="text-right">
        <div class="text-2xl font-bold">{{ formatCurrency(account.balance, account.currency || 'XAF') }}</div>
      </div>
    </div>

    <div class="mt-4 flex items-center gap-3">
      <button class="btn-secondary" @click="$emit('view-transactions', account.id)">Transactions</button>
      <button class="btn-primary" @click="$emit('initiate-transfer', account.id)">Virement</button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { defineProps } from 'vue'

const props = defineProps<{ account: { id: string; name?: string; type?: string; balance: number; currency?: string } }>()

const formatCurrency = (amount: number, currency: string) => {
  return new Intl.NumberFormat('fr-FR', { style: 'currency', currency }).format((amount || 0) / 100)
}
</script>

<style scoped>
@reference "tailwindcss";
.card { @apply bg-white rounded-xl shadow-sm border border-gray-100; }
.btn-primary { @apply px-3 py-2 rounded-lg text-white; }
.btn-primary { background-color: var(--color-primary-600); }
.btn-primary:hover { background-color: var(--color-primary-700); }
.btn-secondary { @apply px-3 py-2 rounded-lg border border-gray-300 text-gray-700 hover:bg-gray-50; }
</style>


