<template>
  <div class="materials-page">
    <div class="page-header">
      <div>
        <h2 class="page-title">Pustaka Materi</h2>
        <p class="page-subtitle">
          Akses modul PDF, rangkuman konsep, dan video pembelajaran untuk SMA Kelas 10–12 hingga UTBK/SNBT.
        </p>
      </div>

      <div class="view-tabs">
        <button
          type="button"
          class="chip"
          :class="{ active: activeTab === 'all' }"
          @click="activeTab = 'all'"
        >
          Semua Materi ({{ state.materials.length }})
        </button>
        <button
          type="button"
          class="chip"
          :class="{ active: activeTab === 'bookmarks' }"
          @click="activeTab = 'bookmarks'"
        >
          <Bookmark :size="14" />
          Bookmark ({{ bookmarkedCount }})
        </button>
        <button
          type="button"
          class="chip"
          :class="{ active: activeTab === 'history' }"
          @click="activeTab = 'history'"
        >
          <History :size="14" />
          Riwayat Dibuka ({{ historyMaterials.length }})
        </button>
      </div>
    </div>

    <!-- Search & Filter Bar -->
    <section class="card filter-panel">
      <div class="filter-top-row">
        <div class="search-input-wrap">
          <Search :size="17" class="search-ico" />
          <input
            v-model="searchQuery"
            type="search"
            class="input"
            style="padding-left: 38px;"
            placeholder="Cari judul materi, topik, atau kata kunci..."
          />
        </div>

        <select v-model="selectedSubject" class="select filter-select" aria-label="Filter mata pelajaran">
          <option value="Semua">Semua Mata Pelajaran</option>
          <option v-for="subj in subjects" :key="subj" :value="subj">{{ subj }}</option>
        </select>

        <select v-model="selectedFormat" class="select filter-select" aria-label="Filter format materi">
          <option value="Semua">Semua Format</option>
          <option value="PDF">Format PDF</option>
          <option value="Rangkuman">Rangkuman</option>
          <option value="Video">Video</option>
        </select>
      </div>

      <!-- Level Chips (SMA 10, 11, 12, UTBK/SNBT, Keterampilan Umum) -->
      <div class="level-chips">
        <button
          v-for="lvl in levels"
          :key="lvl"
          type="button"
          class="chip"
          :class="{ active: selectedLevel === lvl }"
          @click="selectedLevel = lvl"
        >
          {{ lvl }}
        </button>
      </div>
    </section>

    <!-- Material History Strip when viewing All or History -->
    <section v-if="activeTab === 'history' && historyMaterials.length" class="card">
      <h3 style="font-size: 1rem; margin-bottom: 12px;">Riwayat Materi yang Pernah Dibuka</h3>
      <div class="history-list">
        <div
          v-for="mat in historyMaterials"
          :key="'hist-' + mat.id"
          class="history-row"
          @click="openMaterialDetail(mat)"
        >
          <div>
            <div style="font-weight: 600; font-size: 0.9rem;">{{ mat.title }}</div>
            <div style="font-size: 0.78rem; color: var(--text-muted);">
              {{ mat.subject }} • {{ mat.format }} • Terakhir dibuka {{ formatDateTime(mat.last_opened_at) }}
            </div>
          </div>
          <div style="display: flex; align-items: center; gap: 10px;">
            <span class="badge" :class="mat.is_completed ? 'badge-green' : 'badge-blue'">
              {{ mat.is_completed ? 'Selesai' : mat.progress_percent + '%' }}
            </span>
            <button type="button" class="btn btn-secondary btn-sm">Buka Lagi</button>
          </div>
        </div>
      </div>
    </section>

    <!-- Materials Grid -->
    <section v-if="filteredMaterials.length" class="materials-grid">
      <MaterialCard
        v-for="mat in filteredMaterials"
        :key="mat.id"
        :material="mat"
        @open="openMaterialDetail"
        @toggle-bookmark="store.toggleBookmark($event)"
      />
    </section>

    <div v-else class="card empty-state">
      <BookOpen :size="36" style="margin-bottom: 10px; opacity: 0.5;" />
      <p style="font-weight: 600; color: var(--text-primary);">Materi tidak ditemukan</p>
      <p style="font-size: 0.85rem; margin-top: 4px;">
        Coba ubah filter jenjang, mata pelajaran, atau kata kunci pencarianmu.
      </p>
    </div>

    <MaterialDetailModal
      :material="activeMaterial"
      @close="activeMaterial = null"
      @toggle-bookmark="store.toggleBookmark($event)"
      @complete="store.completeMaterial($event)"
    />
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue';
import { useRoute } from 'vue-router';
import { Search, Bookmark, History, BookOpen } from 'lucide-vue-next';
import MaterialCard from '@/components/common/MaterialCard.vue';
import MaterialDetailModal from '@/components/materials/MaterialDetailModal.vue';
import { useEducaStore } from '@/stores/educaStore';

const route = useRoute();
const store = useEducaStore();
const { state } = store;

const activeTab = ref('all');
const searchQuery = ref('');
const selectedLevel = ref('Semua');
const selectedSubject = ref('Semua');
const selectedFormat = ref('Semua');
const activeMaterial = ref(null);

const levels = ['Semua', 'SMA Kelas 10', 'SMA Kelas 11', 'SMA Kelas 12', 'UTBK/SNBT', 'Keterampilan Umum'];

const subjects = computed(() => {
  const set = new Set(state.materials.map((m) => m.subject));
  return Array.from(set);
});

const bookmarkedCount = computed(() => state.materials.filter((m) => m.is_bookmarked).length);

const historyMaterials = computed(() =>
  state.materials
    .filter((m) => m.last_opened_at)
    .slice()
    .sort((a, b) => new Date(b.last_opened_at) - new Date(a.last_opened_at))
);

const filteredMaterials = computed(() => {
  let list = state.materials;

  if (activeTab.value === 'bookmarks') {
    list = list.filter((m) => m.is_bookmarked);
  } else if (activeTab.value === 'history') {
    list = historyMaterials.value;
  }

  if (selectedLevel.value !== 'Semua') {
    list = list.filter((m) => m.level === selectedLevel.value);
  }

  if (selectedSubject.value !== 'Semua') {
    list = list.filter((m) => m.subject === selectedSubject.value);
  }

  if (selectedFormat.value !== 'Semua') {
    list = list.filter((m) => m.format === selectedFormat.value);
  }

  const q = searchQuery.value.trim().toLowerCase();
  if (q) {
    list = list.filter(
      (m) =>
        m.title.toLowerCase().includes(q) ||
        m.description.toLowerCase().includes(q) ||
        m.subject.toLowerCase().includes(q)
    );
  }

  return list;
});

function openMaterialDetail(mat) {
  store.openMaterial(mat.id);
  activeMaterial.value = mat;
}

function checkRouteOpen() {
  const id = Number(route.query.openMaterialId);
  if (id) {
    const found = state.materials.find((m) => m.id === id);
    if (found) openMaterialDetail(found);
  }
}

onMounted(checkRouteOpen);
watch(() => route.query.openMaterialId, checkRouteOpen);

function formatDateTime(iso) {
  return new Date(iso).toLocaleDateString('id-ID', {
    day: 'numeric',
    month: 'short',
    hour: '2-digit',
    minute: '2-digit'
  });
}
</script>

<style scoped>
.materials-page {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.view-tabs {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.filter-panel {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.filter-top-row {
  display: grid;
  grid-template-columns: 1.8fr 1fr 1fr;
  gap: 12px;
}

.search-input-wrap {
  position: relative;
}

.search-ico {
  position: absolute;
  left: 13px;
  top: 50%;
  transform: translateY(-50%);
  color: var(--text-muted);
}

.level-chips {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.materials-grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 18px;
}

.history-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.history-row {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  padding: 12px 14px;
  border-radius: var(--radius-md);
  background: var(--bg-input);
  border: 1px solid var(--border-color);
  cursor: pointer;
}

.history-row:hover {
  border-color: var(--accent-primary);
}

@media (max-width: 1120px) {
  .materials-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 760px) {
  .filter-top-row,
  .materials-grid {
    grid-template-columns: 1fr;
  }
}
</style>
