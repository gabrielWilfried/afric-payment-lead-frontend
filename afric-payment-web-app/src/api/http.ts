import axios from 'axios'
import { useAuthStore } from '@/stores/auth'
import { useNotificationStore } from '@/stores/notifications'
import { normalizeError } from '@/api/errors'

const http = axios.create({
  baseURL: 'http://localhost:3001',
  timeout: 10000,
})

// Request interceptor to add auth token
http.interceptors.request.use(
  (config) => {
    const authStore = useAuthStore()
    if (authStore.token) {
      config.headers.Authorization = `Bearer ${authStore.token}`
    }
    return config
  },
  (error) => {
    return Promise.reject(error)
  }
)

// Response interceptor for error handling
http.interceptors.response.use(
  (response) => response,
  (error) => {
    const notif = useNotificationStore()
    const normalized = normalizeError(error)
    if (error.response?.status === 401) {
      const authStore = useAuthStore()
      authStore.logout()
      window.location.href = '/login'
    }
    notif.push({ type: 'error', message: normalized.message })
    return Promise.reject(normalized)
  }
)

export default http