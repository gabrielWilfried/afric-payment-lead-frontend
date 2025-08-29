<script setup lang="ts">
// App component - main entry point
import ToastHost from '@/components/ToastHost.vue'
</script>
<template>
  <div id="app" class="min-h-screen bg-gray-50">
    <router-view />
    <ToastHost />
  </div>
</template>
