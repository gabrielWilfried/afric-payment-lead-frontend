import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { transactionApi } from '@/api/transactions'
import type { Transaction } from '@/types'

export const useTransactionStore = defineStore('transactions', () => {
  const transactions = ref<Transaction[]>([])
  const isLoading = ref(false)
  const error = ref('')
  const currentPage = ref(1)
  const totalPages = ref(0)
  const total = ref(0)

  const fetchTransactions = async (accountId: string, filters: {
    from?: string
    to?: string
    query?: string
    page?: number
  } = {}) => {
    try {
      isLoading.value = true
      error.value = ''
      
      const response = await transactionApi.getTransactions(accountId, filters)
      transactions.value = response.items
      currentPage.value = response.page
      totalPages.value = Math.ceil(response.total / response.pageSize)
      total.value = response.total
    } catch (err) {
      error.value = 'Erreur lors du chargement des transactions'
      throw err
    } finally {
      isLoading.value = false
    }
  }

  return {
    transactions,
    isLoading,
    error,
    currentPage,
    totalPages,
    total,
    fetchTransactions
  }
})