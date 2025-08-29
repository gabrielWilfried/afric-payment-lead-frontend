import { defineStore } from 'pinia'
import { ref } from 'vue'
import { accountApi } from '@/api/accounts'
import type { Account } from '@/types'

export const useAccountStore = defineStore('accounts', () => {
  const accounts = ref<Account[]>([])
  const isLoading = ref(false)
  const error = ref('')

  const fetchAccounts = async () => {
    try {
      isLoading.value = true
      error.value = ''
      accounts.value = await accountApi.getAccounts()
    } catch (err) {
      error.value = 'Erreur lors du chargement des comptes'
      throw err
    } finally {
      isLoading.value = false
    }
  }

  const getAccountById = (id: string) => {
    return accounts.value.find(account => account.id === id)
  }

  return {
    accounts,
    isLoading,
    error,
    fetchAccounts,
    getAccountById
  }
})