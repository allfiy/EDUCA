<template>
  <div
    class="sidebar-backdrop"
    :class="{ open: isOpen }"
    @click="$emit('close')"
  ></div>

  <aside class="sidebar" :class="{ open: isOpen, collapsed }" aria-label="Navigasi Utama EDUCA">
    <div>
      <div class="sidebar-brand">
        <div class="sidebar-brand-logo" aria-hidden="true">
          <svg width="22" height="22" viewBox="0 0 24 24" fill="none">
            <path
              d="M12 3L2 8.5L12 14L22 8.5L12 3Z"
              stroke="currentColor"
              stroke-width="2"
              stroke-linecap="round"
              stroke-linejoin="round"
            />
            <path
              d="M6 11.2V16.5C6 18.4 8.7 20 12 20C15.3 20 18 18.4 18 16.5V11.2"
              stroke="currentColor"
              stroke-width="2"
              stroke-linecap="round"
              stroke-linejoin="round"
            />
          </svg>
        </div>
        <div class="sidebar-brand-text">
          <h1>EDUCA</h1>
          <span>Academic Portal</span>
        </div>
        <button
          type="button"
          class="sidebar-toggle"
          :aria-label="collapsed ? 'Perbesar sidebar' : 'Ringkas sidebar'"
          :title="collapsed ? 'Perbesar sidebar' : 'Ringkas sidebar'"
          @click="$emit('toggle-collapsed')"
        >
          <ChevronRight v-if="collapsed" :size="18" />
          <ChevronLeft v-else :size="18" />
        </button>
      </div>

      <div class="sidebar-section-label">Menu Belajar</div>

      <nav class="sidebar-nav">
        <RouterLink
          v-for="item in navItems"
          :key="item.to"
          :to="item.to"
          class="sidebar-link"
          :class="{ active: isActive(item.to) }"
          :title="collapsed ? item.label : undefined"
          :aria-label="item.label"
          @click="$emit('close')"
        >
          <component :is="item.icon" :size="19" />
          <span>{{ item.label }}</span>
        </RouterLink>
      </nav>
    </div>

    <div class="sidebar-footer">
      <button
        v-if="store.state.isLoggedIn"
        type="button"
        class="btn btn-ghost btn-sm"
        style="width: 100%; margin-top: 8px;"
        :title="collapsed ? 'Keluar' : undefined"
        :aria-label="collapsed ? 'Keluar' : undefined"
        @click="keluar"
      >
        <LogOut :size="16" /><span class="sidebar-logout-label">Keluar</span>
      </button>
    </div>
  </aside>
</template>

<script setup>
import { useRoute, useRouter, RouterLink } from 'vue-router';
import {
  LayoutDashboard,
  BookOpen,
  ClipboardList,
  MessagesSquare,
  LogOut,
  ChevronLeft,
  ChevronRight
} from 'lucide-vue-next';
import { useEducaStore } from '@/stores/educaStore';

defineProps({
  isOpen: {
    type: Boolean,
    default: false
  },
  collapsed: {
    type: Boolean,
    default: false
  }
});

defineEmits(['close', 'toggle-collapsed']);

const route = useRoute();
const router = useRouter();
const store = useEducaStore();

async function keluar() {
  try {
    await store.logout();
    router.push('/login');
  } catch (error) {
    store.showToast(error.message);
  }
}

const navItems = [
  { label: 'Dashboard Siswa', to: '/dashboard', icon: LayoutDashboard },
  { label: 'Pustaka Materi', to: '/materi', icon: BookOpen },
  { label: 'Latihan Soal', to: '/latihan', icon: ClipboardList },
  { label: 'Forum Diskusi', to: '/forum', icon: MessagesSquare }
];

function isActive(path) {
  return route.path === path || route.path.startsWith(path + '/');
}
</script>
