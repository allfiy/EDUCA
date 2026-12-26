<template>
  <div class="materials-page">
    <div class="page-header">
      <div>
        <h2 class="page-title">Pustaka Materi</h2>
        <p class="page-subtitle">
          Pelajari materi SMA kelas 12 dan persiapan Tes Kemampuan Akademik (TKA)
          langsung melalui bacaan teks di EDUCA.
        </p>
      </div>

      <div class="view-tabs">
        <button type="button" class="chip" :class="{ active: activeTab === 'all' }" @click="activeTab = 'all'">
          Semua Materi ({{ state.materials.length }})
        </button>
        <button type="button" class="chip" :class="{ active: activeTab === 'bookmarks' }" @click="activeTab = 'bookmarks'">
          <Bookmark :size="14" /> Bookmark ({{ bookmarkedCount }})
        </button>
        <button type="button" class="chip" :class="{ active: activeTab === 'history' }" @click="activeTab = 'history'">
          <History :size="14" /> Riwayat Dibuka ({{ historyMaterials.length }})
        </button>
      </div>
    </div>

    <section class="card filter-panel">
      <div class="filter-top-row">
        <div class="search-input-wrap">
          <Search :size="17" class="search-ico" />
          <input
            v-model="searchQuery"
            type="search"
            class="input"
            placeholder="Cari judul materi, topik, atau kata kunci..."
            aria-label="Cari materi"
          />
        </div>

        <select v-model="selectedSubject" class="select filter-select" aria-label="Filter mata pelajaran">
          <option value="Semua">Semua Mata Pelajaran</option>
          <option v-for="subject in subjects" :key="subject" :value="subject">{{ subject }}</option>
        </select>
      </div>

      <div class="level-chips">
        <button
          v-for="level in levels"
          :key="level"
          type="button"
          class="chip"
          :class="{ active: selectedLevel === level }"
          @click="selectedLevel = level"
        >
          {{ level }}
        </button>
      </div>
    </section>

    <section
      v-if="showSubjectCatalog"
      class="subject-catalog"
      aria-label="Daftar mata pelajaran kelas 12"
    >
      <button
        v-for="subject in subjects"
        :key="subject"
        type="button"
        class="card subject-tile"
        @click="selectedSubject = subject"
      >
        <span class="subject-icon"><BookOpen :size="20" /></span>
        <strong>{{ subject }}</strong>
        <span class="subject-count">{{ materialCountBySubject(subject) }} submateri tersedia</span>
      </button>
    </section>

    <div v-else-if="selectedSubject !== 'Semua'" class="selected-subject-heading">
      <button type="button" class="btn btn-ghost btn-sm" @click="selectedSubject = 'Semua'">
        <ArrowLeft :size="15" /> Semua Mata Pelajaran
      </button>
      <h3>{{ selectedSubject }}</h3>
      <p class="page-subtitle">Pilih submateri yang ingin kamu pelajari.</p>
    </div>

    <section v-if="activeTab === 'history' && historyMaterials.length" class="card">
      <h3 class="history-heading">Riwayat Materi yang Pernah Dibuka</h3>
      <div class="history-list">
        <div v-for="material in historyMaterials" :key="'history-' + material.id" class="history-row" @click="openMaterialDetail(material)">
          <div class="history-info">
            <div class="history-title">{{ material.title }}</div>
            <div class="history-meta">
              {{ material.subject }} • Terakhir dibuka {{ formatDateTime(material.last_opened_at) }}
            </div>
          </div>
          <div class="history-actions">
            <span class="badge" :class="material.is_completed ? 'badge-green' : 'badge-blue'">
              {{ material.is_completed ? 'Selesai' : material.progress_percent + '%' }}
            </span>
            <button type="button" class="btn btn-secondary btn-sm" @click.stop="openMaterialDetail(material)">Baca Lagi</button>
          </div>
        </div>
      </div>
    </section>

    <section v-if="!showSubjectCatalog && filteredMaterials.length" class="materials-grid">
      <MaterialCard
        v-for="material in filteredMaterials"
        :key="material.id"
        :material="material"
        @open="openMaterialDetail"
        @toggle-bookmark="store.toggleBookmark($event)"
      />
    </section>

    <div v-else-if="!showSubjectCatalog" class="card empty-state">
      <BookOpen :size="36" class="empty-icon" />
      <p class="empty-title">Materi tidak ditemukan</p>
      <p class="empty-description">Coba ubah kategori, mata pelajaran, atau kata kunci pencarianmu.</p>
    </div>

    <MaterialDetailModal
      :material="activeMaterial"
      @close="activeMaterial = null"
      @toggle-bookmark="store.toggleBookmark($event)"
      @complete="store.completeMaterial($event)"
      @read="openFullMaterial"
    />
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { Search, Bookmark, History, BookOpen, ArrowLeft } from 'lucide-vue-next';
import MaterialCard from '@/components/common/MaterialCard.vue';
import MaterialDetailModal from '@/components/materials/MaterialDetailModal.vue';
import { useEducaStore } from '@/stores/educaStore';

const route = useRoute();
const router = useRouter();
const store = useEducaStore();
const { state } = store;

const activeTab = ref('all');
const searchQuery = ref('');
const selectedLevel = ref('Kelas 12');
const selectedSubject = ref('Semua');
const activeMaterial = ref(null);

const levels = ['Semua', 'Kelas 12', 'Persiapan TKA'];

const subjects = ['Akuntansi', 'Bahasa Inggris', 'Bahasa Indonesia', 'Biologi', 'Fisika', 'Geografi', 'Kimia', 'Matematika Peminatan', 'Matematika Wajib', 'PPKn', 'Sejarah', 'Sosiologi'];
const bookmarkedCount = computed(() => state.materials.filter((material) => material.is_bookmarked).length);
const showSubjectCatalog = computed(() => activeTab.value === 'all' && selectedLevel.value === 'Kelas 12' && selectedSubject.value === 'Semua' && !searchQuery.value.trim());

function materialCountBySubject(subject) {
  return state.materials.filter((material) => material.subject === subject && !['Persiapan TKA', 'TKA'].includes(material.level)).length;
}

const historyMaterials = computed(() =>
  state.materials
    .filter((material) => material.last_opened_at)
    .slice()
    .sort((a, b) => new Date(b.last_opened_at) - new Date(a.last_opened_at))
);

const filteredMaterials = computed(() => {
  let list = [...state.materials];

  if (activeTab.value === 'bookmarks') {
    list = list.filter((material) => material.is_bookmarked);
  } else if (activeTab.value === 'history') {
    list = historyMaterials.value;
  }

  if (selectedLevel.value === 'Persiapan TKA') {
    list = list.filter((material) => ['Persiapan TKA', 'TKA'].includes(material.level));
  } else if (selectedLevel.value === 'Kelas 12') {
    list = list.filter((material) => !['Persiapan TKA', 'TKA'].includes(material.level));
  }

  if (selectedSubject.value !== 'Semua') {
    list = list.filter((material) => material.subject === selectedSubject.value);
  }

  const query = searchQuery.value.trim().toLowerCase();
  if (query) {
    list = list.filter((material) =>
      [material.title, material.description, material.subject, material.content_body]
        .some((value) => String(value || '').toLowerCase().includes(query))
    );
  }

  return list;
});

function openMaterialDetail(material) {
  store.openMaterial(material.id);
  activeMaterial.value = material;
}

function openFullMaterial(material) {
  activeMaterial.value = null;
  router.push(`/materi/${material.id}`);
}

function checkRouteOpen() {
  const id = Number(route.query.openMaterialId);
  if (!id) return;
  const found = state.materials.find((material) => material.id === id);
  if (found) openMaterialDetail(found);
}

function formatDateTime(iso) {
  if (!iso) return '-';
  return new Date(iso).toLocaleDateString('id-ID', {
    day: 'numeric',
    month: 'short',
    hour: '2-digit',
    minute: '2-digit'
  });
}

onMounted(checkRouteOpen);
watch(() => route.query.openMaterialId, checkRouteOpen);
</script>

<style scoped>
.materials-page { display: flex; flex-direction: column; gap: 20px; }
.view-tabs, .level-chips { display: flex; flex-wrap: wrap; gap: 8px; }
.filter-panel { display: flex; flex-direction: column; gap: 14px; }
.filter-top-row { display: grid; grid-template-columns: 1.8fr 1fr; gap: 12px; }
.search-input-wrap { position: relative; }
.search-input-wrap .input { width: 100%; padding-left: 38px; }
.search-ico { position: absolute; left: 13px; top: 50%; transform: translateY(-50%); color: var(--text-muted); }
.history-heading { font-size: 1rem; margin-bottom: 12px; }
.history-list { display: flex; flex-direction: column; gap: 10px; }
.history-row { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 12px; padding: 12px 14px; border-radius: var(--radius-md); background: var(--bg-input); border: 1px solid var(--border-color); cursor: pointer; }
.history-row:hover { border-color: var(--accent-primary); }
.history-info { min-width: 0; }
.history-title { font-weight: 600; font-size: .9rem; }
.history-meta { font-size: .78rem; color: var(--text-muted); margin-top: 3px; }
.history-actions { display: flex; align-items: center; gap: 10px; }
.materials-grid, .subject-catalog { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 18px; }
.subject-tile { display: flex; flex-direction: column; align-items: flex-start; gap: 10px; padding: 20px; text-align: left; cursor: pointer; transition: border-color .16s ease, transform .16s ease; }
.subject-tile:hover { border-color: var(--accent-primary); transform: translateY(-2px); }
.subject-icon { display: grid; place-items: center; width: 42px; height: 42px; border-radius: 12px; color: var(--accent-primary); background: var(--accent-primary-soft); }
.subject-count { color: var(--text-muted); font-size: .78rem; }
.selected-subject-heading { display: flex; flex-direction: column; align-items: flex-start; gap: 6px; }
.empty-state { text-align: center; padding: 36px 18px; }
.empty-icon { margin-bottom: 10px; opacity: .5; }
.empty-title { font-weight: 600; color: var(--text-primary); }
.empty-description { font-size: .85rem; margin-top: 4px; color: var(--text-muted); }
@media (max-width: 1120px) { .materials-grid, .subject-catalog { grid-template-columns: repeat(2, minmax(0, 1fr)); } }
@media (max-width: 760px) { .filter-top-row, .materials-grid, .subject-catalog { grid-template-columns: 1fr; } }
</style>
