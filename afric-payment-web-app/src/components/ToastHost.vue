<template>
  <div class="fixed inset-0 pointer-events-none flex items-start justify-end p-4 gap-2">
    <div class="w-full max-w-sm space-y-2">
      <div v-for="t in store.toasts" :key="t.id" class="pointer-events-auto rounded-lg border p-3 shadow-sm"
           :class="bgClass(t.type)">
        <div class="flex items-start gap-2">
          <div class="text-sm">{{ t.message }}</div>
          <button class="ml-auto text-xs text-gray-600 hover:text-gray-900" @click="store.dismiss(t.id)">Fermer</button>
        </div>
      </div>
    </div>
  </div>
  
</template>

<script setup lang="ts">
import { useNotificationStore } from '@/stores/notifications'
const store = useNotificationStore()

const bgClass = (type: 'success' | 'error' | 'info' | 'warning') => {
  switch (type) {
    case 'success': return 'bg-green-50 border-green-200 text-green-800'
    case 'error': return 'bg-red-50 border-red-200 text-red-800'
    case 'warning': return 'bg-yellow-50 border-yellow-200 text-yellow-800'
    default: return 'bg-blue-50 border-blue-200 text-blue-800'
  }
}
</script>

<style scoped>
@reference "tailwindcss";
</style>


