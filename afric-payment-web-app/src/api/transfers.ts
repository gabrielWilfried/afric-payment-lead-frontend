import http from './http'
import type { TransferRequest, TransferResponse } from '@/types'

export const transferApi = {
  async createTransfer(transferData: TransferRequest): Promise<TransferResponse> {
    await new Promise(resolve => setTimeout(resolve, 1000)) // Simulate network delay
    
    return {
      transferId: `tr_${Date.now()}`,
      status: 'pending',
      estimatedCompletion: new Date(Date.now() + 24 * 60 * 60 * 1000).toISOString()
    }
  }
}