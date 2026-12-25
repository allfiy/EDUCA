<template>
  <div
    class="sidebar-backdrop"
    :class="{ open: isOpen }"
    @click="$emit('close')"
  ></div>

  <aside class="sidebar" :class="{ open: isOpen }" aria-label="Navigasi Utama EDUCA">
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
      </div>

      <div class="sidebar-section-label">Menu Belajar</div>

      <nav class="sidebar-nav">
        <RouterLink
          v-for="item in navItems"
          :key="item.to"
          :to="item.to"
          class="sidebar-link"
          :class="{ active: isActive(item.to) }"
          @click="$emit('close')"
        >
          <component :is="item.icon" :size="19" />
          <span>{{ item.label }}</span>
        </RouterLink>
      </nav>
    </div>

    <div class="sidebar-footer">
      <RouterLink
        to="/publik"
        class="sidebar-public-btn"
        @click="$emit('close')"
      >
        <Globe :size="17" />
        <span>Ke Halaman Publik</span>
      </RouterLink>
      <button
        v-if="store.state.isLoggedIn"
        type="button"
        class="btn btn-ghost btn-sm"
        style="width: 100%; margin-top: 8px;"
        @click="keluar"
      >
        <LogOut :size="16" /> Keluar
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
  UserRound,
  Globe,
  LogOut
} from 'lucide-vue-next';
import { useEducaStore } from '@/stores/educaStore';

defineProps({
  isOpen: {
    type: Boolean,
    default: false
  }
});

defineEmits(['close']);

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
  { label: 'Forum Diskusi', to: '/forum', icon: MessagesSquare },
  { label: 'Profil & Catatan', to: '/profil', icon: UserRound }
];

function isActive(path) {
  return route.path === path || route.path.startsWith(path + '/');
}
</script>
