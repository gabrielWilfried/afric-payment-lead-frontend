import { defineStore } from 'pinia'
import { ref } from 'vue'

export type Toast = {
  id: string
  type: 'success' | 'error' | 'info' | 'warning'
  message: string
  timeoutMs?: number
}

export const useNotificationStore = defineStore('notifications', () => {
  const toasts = ref<Toast[]>([])

  const push = (toast: Omit<Toast, 'id'>) => {
    const id = `${Date.now()}-${Math.random().toString(36).slice(2, 7)}`
    const item: Toast = { id, timeoutMs: 4000, ...toast }
    toasts.value.push(item)
    if (item.timeoutMs) {
      setTimeout(() => dismiss(id), item.timeoutMs)
    }
  }

  const dismiss = (id: string) => {
    toasts.value = toasts.value.filter(t => t.id !== id)
  }

  return { toasts, push, dismiss }
})


