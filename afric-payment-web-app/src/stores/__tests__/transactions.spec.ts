import { describe, it, expect, beforeEach, vi } from 'vitest'
import { setActivePinia, createPinia } from 'pinia'
import { useTransactionStore } from '@/stores/transactions'
import { transactionApi } from '@/api/transactions'

vi.mock('@/api/transactions', async () => {
  const mod = await vi.importActual<any>('@/api/transactions')
  return {
    transactionApi: {
      ...mod.transactionApi,
      getTransactions: vi.fn().mockResolvedValue({
        items: [
          { id: '1', date: '2025-01-01T00:00:00Z', amount: 10000, currency: 'XAF', description: 'Test A', status: 'posted' },
          { id: '2', date: '2025-01-02T00:00:00Z', amount: -5000, currency: 'XAF', description: 'Test B', status: 'posted' },
        ],
        page: 1,
        pageSize: 20,
        total: 2,
      }),
    },
  }
})

describe('transactions store', () => {
  beforeEach(() => {
    setActivePinia(createPinia())
  })

  it('fetches and stores transactions', async () => {
    const store = useTransactionStore()
    await store.fetchTransactions('acc_1')
    expect(store.transactions.length).toBe(2)
    expect(store.total).toBe(2)
    expect(store.currentPage).toBe(1)
  })

  it('sets loading state while fetching', async () => {
    const store = useTransactionStore()
    const p = store.fetchTransactions('acc_1')
    expect(store.isLoading).toBe(true)
    await p
    expect(store.isLoading).toBe(false)
  })

  it('handles API errors', async () => {
    ;(transactionApi.getTransactions as any).mockRejectedValueOnce(new Error('network'))
    const store = useTransactionStore()
    await expect(store.fetchTransactions('acc_1')).rejects.toThrow()
    expect(store.error).toBeTruthy()
  })
})


