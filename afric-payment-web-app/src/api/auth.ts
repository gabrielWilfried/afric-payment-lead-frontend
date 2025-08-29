import http from './http'
import type { LoginCredentials, AuthResponse } from '@/types'

export const authApi = {
  async login(credentials: LoginCredentials): Promise<AuthResponse> {
    if (credentials.username === 'alice' && credentials.password === 'password123') {
      return {
        token: 'ey.mock.token',
        user: {
          id: 'u_1',
          name: 'Alice T.',
          role: 'user'
        }
      }
    }
    throw new Error('Invalid credentials')
  }
}