import { describe, it, expect, vi } from 'vitest'
import { transferApi } from '@/api/transfers'

describe('transferApi', () => {
  it('returns a transfer response with pending status', async () => {
    const res = await transferApi.createTransfer({
      fromAccountId: 'a1',
      toAccountId: 'a2',
      amount: 1000,
      currency: 'XAF',
    })
    expect(res.transferId).toMatch(/^tr_/) 
    expect(res.status).toBe('pending')
  })

  it('simulates network latency (~1s)', async () => {
    const now = Date.now()
    const res = await transferApi.createTransfer({ fromAccountId: 'a1', toAccountId: 'a2', amount: 1, currency: 'XAF' })
    const elapsed = Date.now() - now
    expect(elapsed).toBeGreaterThanOrEqual(950)
  })

  it('sets estimated completion within 24-25h window', async () => {
    const res = await transferApi.createTransfer({ fromAccountId: 'a1', toAccountId: 'a2', amount: 1, currency: 'XAF' })
    const eta = new Date(res.estimatedCompletion).getTime()
    const deltaHrs = (eta - Date.now()) / (1000 * 60 * 60)
    expect(deltaHrs).toBeGreaterThan(23)
    expect(deltaHrs).toBeLessThan(25)
  })
})


