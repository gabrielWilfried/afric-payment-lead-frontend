import http from './http'
import type { Account } from '@/types'

export const accountApi = {
  async getAccounts(): Promise<Account[]> {
    // Mock data - replace with actual API call
    return [
      {
        id: 'acc_1',
        type: 'current',
        currency: 'XAF',
        balance: 542300
      },
      {
        id: 'acc_2',
        type: 'savings',
        currency: 'XAF',
        balance: 1200000
      }
    ]
  }
}