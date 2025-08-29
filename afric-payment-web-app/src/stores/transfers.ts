import { defineStore } from 'pinia'
import { ref } from 'vue'
import { transferApi } from '@/api/transfers'
import type { TransferRequest, TransferResponse } from '@/types'

export const useTransferStore = defineStore('transfers', () => {
  const isLoading = ref(false)
  const error = ref('')
  const lastTransfer = ref<TransferResponse | null>(null)

  const createTransfer = async (transferData: TransferRequest) => {
    try {
      isLoading.value = true
      error.value = ''
      
      lastTransfer.value = await transferApi.createTransfer(transferData)
      return lastTransfer.value
    } catch (err) {
      error.value = 'Erreur lors de la création du virement'
      throw err
    } finally {
      isLoading.value = false
    }
  }

  return {
    isLoading,
    error,
    lastTransfer,
    createTransfer
  }
})