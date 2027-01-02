<template>
  <div class="app-shell" :class="{ 'sidebar-collapsed': sidebarCollapsed }">
    <AppSidebar
      :is-open="sidebarOpen"
      :collapsed="sidebarCollapsed"
      @close="sidebarOpen = false"
      @toggle-collapsed="sidebarCollapsed = !sidebarCollapsed"
    />

    <div class="main-wrapper">
      <AppHeader @toggle-sidebar="sidebarOpen = !sidebarOpen" />

      <main class="page-content">
        <RouterView />
      </main>
    </div>

    <div class="toast-container" aria-live="polite">
      <div v-for="t in state.toasts" :key="t.id" class="toast-item">
        <CheckCircle2 :size="17" style="color: #38bdf8; flex-shrink: 0;" />
        <span>{{ t.message }}</span>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { RouterView } from 'vue-router';
import { CheckCircle2 } from 'lucide-vue-next';
import AppSidebar from './AppSidebar.vue';
import AppHeader from './AppHeader.vue';
import { useEducaStore } from '@/stores/educaStore';

const sidebarOpen = ref(false);
const sidebarCollapsed = ref(false);
const store = useEducaStore();
const { state } = store;

onMounted(() => {
  store.initBackendCheck();
});
</script>
