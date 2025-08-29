import { describe, it, expect, beforeEach, vi } from 'vitest'
import { setActivePinia, createPinia } from 'pinia'
import { useAuthStore } from '@/stores/auth'
import { authApi } from '@/api/auth'

vi.mock('@/api/auth', () => ({
  authApi: {
    login: vi.fn(async (creds: { username: string; password: string }) => {
      if (creds.username === 'alice' && creds.password === 'password123') {
        return { token: 't_mock', user: { id: 'u1', name: 'Alice' } }
      }
      throw new Error('Invalid credentials')
    }),
  },
}))

describe('auth store', () => {
  beforeEach(() => {
    localStorage.clear()
    setActivePinia(createPinia())
  })

  it('logs in successfully and persists token/user', async () => {
    const store = useAuthStore()
    await store.login({ username: 'alice', password: 'password123' })
    expect(store.isAuthenticated).toBe(true)
    expect(store.user?.name).toBe('Alice')
    expect(localStorage.getItem('token')).toBe('t_mock')
  })

  it('sets error on failed login', async () => {
    const store = useAuthStore()
    await expect(store.login({ username: 'bob', password: 'nope' })).rejects.toThrow()
    expect(store.error).toBeTruthy()
    expect(store.isAuthenticated).toBe(false)
  })

  it('logout clears token and user', () => {
    const store = useAuthStore()
    store.logout()
    expect(store.isAuthenticated).toBe(false)
    expect(store.user).toBeNull()
    expect(localStorage.getItem('token')).toBeNull()
  })
})


