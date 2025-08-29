import http from './http'
import type { Transaction, TransactionResponse } from '@/types'

export const transactionApi = {
  async getTransactions(accountId: string, filters: {
    from?: string
    to?: string
    query?: string
    page?: number
  } = {}): Promise<TransactionResponse> {
    const mockTransactions: Transaction[] = [
      {
        id: 'tx_1',
        date: '2025-07-12T09:22:00Z',
        amount: -25000,
        currency: 'XAF',
        description: 'Loyer Juillet',
        status: 'posted'
      },
      {
        id: 'tx_2',
        date: '2025-07-10T14:11:00Z',
        amount: 150000,
        currency: 'XAF',
        description: 'Salaire',
        status: 'posted'
      },
      {
        id: 'tx_3',
        date: '2025-07-08T16:30:00Z',
        amount: -12000,
        currency: 'XAF',
        description: 'Courses Carrefour',
        status: 'posted'
      },
      {
        id: 'tx_4',
        date: '2025-07-05T10:15:00Z',
        amount: -5000,
        currency: 'XAF',
        description: 'Transport',
        status: 'posted'
      }
    ]

    let filteredTransactions = mockTransactions

    // Apply filters
    if (filters.query) {
      filteredTransactions = filteredTransactions.filter(tx =>
        tx.description.toLowerCase().includes(filters.query!.toLowerCase())
      )
    }

    const pageSize = 20
    const page = filters.page || 1
    const startIndex = (page - 1) * pageSize
    const endIndex = startIndex + pageSize

    return {
      items: filteredTransactions.slice(startIndex, endIndex),
      page,
      pageSize,
      total: filteredTransactions.length
    }
  }
}