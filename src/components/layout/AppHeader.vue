<template>
  <header class="top-header">
    <div class="header-left">
      <button
        type="button"
        class="mobile-menu-btn"
        aria-label="Buka menu navigasi"
        @click="$emit('toggle-sidebar')"
      >
        <Menu :size="20" />
      </button>

      <div class="global-search" ref="searchBoxRef">
        <Search :size="17" class="global-search-icon" />
        <input
          v-model="searchQuery"
          type="search"
          placeholder="Cari materi, paket latihan, diskusi, atau catatan..."
          aria-label="Pencarian global"
          @focus="showSearch = true"
        />

        <div v-if="showSearch && searchQuery.trim().length > 0" class="search-dropdown">
          <template v-if="hasSearchResults">
            <div v-if="searchResults.materials.length">
              <div class="search-group-title">Pustaka Materi</div>
              <div
                v-for="m in searchResults.materials"
                :key="'m-' + m.id"
                class="search-result-item"
                @click="goTo('/materi', { openMaterialId: m.id })"
              >
                <span>{{ m.title }}</span>
                <span class="badge badge-blue">{{ m.subject }}</span>
              </div>
            </div>

            <div v-if="searchResults.packages.length">
              <div class="search-group-title">Latihan Soal</div>
              <div
                v-for="p in searchResults.packages"
                :key="'p-' + p.id"
                class="search-result-item"
                @click="goTo('/latihan', { pkg: p.id })"
              >
                <span>{{ p.title }}</span>
                <span class="badge badge-amber">{{ p.difficulty }}</span>
              </div>
            </div>

            <div v-if="searchResults.discussions.length">
              <div class="search-group-title">Forum Diskusi</div>
              <div
                v-for="d in searchResults.discussions"
                :key="'d-' + d.id"
                class="search-result-item"
                @click="goTo('/forum', { disc: d.id })"
              >
                <span>{{ d.title }}</span>
                <span class="badge badge-green">{{ d.subject }}</span>
              </div>
            </div>

            <div v-if="searchResults.notes.length">
              <div class="search-group-title">Catatan Pribadi</div>
              <div
                v-for="n in searchResults.notes"
                :key="'n-' + n.id"
                class="search-result-item"
                @click="goTo('/profil', { tab: 'notes' })"
              >
                <span>{{ n.title }}</span>
                <span class="badge badge-slate">{{ n.subject }}</span>
              </div>
            </div>
          </template>
          <div v-else class="empty-state" style="padding: 18px 12px; font-size: 0.85rem;">
            Tidak ada hasil untuk "{{ searchQuery }}"
          </div>
        </div>
      </div>
    </div>

    <div class="header-right">
      <button
        type="button"
        class="icon-btn"
        :title="isDark ? 'Aktifkan Clean Academic Light' : 'Aktifkan Dark Navy Scholastic'"
        :aria-label="isDark ? 'Mode Terang' : 'Mode Gelap'"
        @click="store.toggleTheme()"
      >
        <Sun v-if="isDark" :size="18" />
        <Moon v-else :size="18" />
      </button>

      <div class="notif-wrapper" ref="notifRef">
        <button
          type="button"
          class="icon-btn"
          aria-label="Notifikasi"
          @click="showNotif = !showNotif"
        >
          <Bell :size="18" />
          <span v-if="unreadCount > 0" class="notif-badge">{{ unreadCount }}</span>
        </button>

        <div v-if="showNotif" class="notif-dropdown">
          <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 10px;">
            <strong style="font-size: 0.92rem;">Notifikasi</strong>
            <button
              v-if="unreadCount > 0"
              type="button"
              class="btn btn-ghost btn-sm"
              style="padding: 4px 8px; font-size: 0.75rem;"
              @click="store.markAllNotificationsRead()"
            >
              Tandai dibaca
            </button>
          </div>
          <div style="display: flex; flex-direction: column; gap: 8px; max-height: 290px; overflow-y: auto;">
            <div
              v-for="n in state.notifications"
              :key="n.id"
              style="padding: 10px; border-radius: 10px; border: 1px solid var(--border-color); cursor: pointer;"
              :style="{ background: n.is_read ? 'transparent' : 'var(--accent-primary-soft)' }"
              @click="handleNotifClick(n)"
            >
              <div style="font-size: 0.82rem; font-weight: 700; margin-bottom: 2px;">{{ n.title }}</div>
              <div style="font-size: 0.78rem; color: var(--text-secondary);">{{ n.message }}</div>
            </div>
          </div>
        </div>
      </div>

      <button type="button" class="header-user" @click="router.push('/profil')">
        <img :src="state.user.avatar_url" :alt="state.user.name" class="header-avatar" />
        <div class="header-user-info">
          <span class="header-user-name">{{ state.user.name }}</span>
          <span class="header-user-level">{{ state.user.education_level }}</span>
        </div>
      </button>
    </div>
  </header>
</template>

<script setup>
import { ref, computed, onMounted, onBeforeUnmount } from 'vue';
import { useRouter } from 'vue-router';
import { Menu, Search, Bell, Sun, Moon } from 'lucide-vue-next';
import { useEducaStore } from '@/stores/educaStore';

defineEmits(['toggle-sidebar']);

const router = useRouter();
const store = useEducaStore();
const { state, unreadNotificationsCount: unreadCount } = store;

const searchQuery = ref('');
const showSearch = ref(false);
const showNotif = ref(false);
const searchBoxRef = ref(null);
const notifRef = ref(null);

const isDark = computed(() => state.user.theme_preference === 'dark');

const searchResults = computed(() => store.globalSearch(searchQuery.value));
const hasSearchResults = computed(() => {
  const r = searchResults.value;
  return r.materials.length || r.packages.length || r.discussions.length || r.notes.length;
});

function goTo(path, query = {}) {
  showSearch.value = false;
  searchQuery.value = '';
  router.push({ path, query });
}

function handleNotifClick(n) {
  n.is_read = true;
  showNotif.value = false;
  if (n.target_route) {
    router.push(n.target_route);
  }
}

function handleOutsideClick(e) {
  if (searchBoxRef.value && !searchBoxRef.value.contains(e.target)) {
    showSearch.value = false;
  }
  if (notifRef.value && !notifRef.value.contains(e.target)) {
    showNotif.value = false;
  }
}

onMounted(() => document.addEventListener('click', handleOutsideClick));
onBeforeUnmount(() => document.removeEventListener('click', handleOutsideClick));
</script>
