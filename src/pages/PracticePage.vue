<template>
  <div class="practice-page">
    <!-- Active Exam Simulator Mode -->
    <ExamSimulator
      v-if="activePackage"
      ref="simRef"
      :key="simulatorKey"
      :pkg="activePackage"
      :questions="activeQuestions"
      :submitting="submitting"
      :initial-attempt="reviewAttempt"
      @submit="handleSubmitAttempt"
      @exit="closeSimulator"
      @retry="startPackage"
    />

    <!-- Catalog & Overview Mode -->
    <template v-else>
      <div class="page-header">
        <div>
          <h2 class="page-title">Latihan Soal &amp; Simulasi Ujian</h2>
          <p class="page-subtitle">
            Latih kemampuan akademik kelas 12 melalui latihan terarah dan simulasi persiapan Tes Kemampuan Akademik (TKA).
          </p>
        </div>
      </div>

      <!-- Top 4 Stats -->
      <section class="stats-grid">
        <StatCard
          :icon="ClipboardCheck"
          label="Latihan Dikerjakan"
          :value="stats.quizzesCompleted"
          subtext="Total simulasi terselesaikan"
          tone="blue"
        />
        <StatCard
          :icon="BarChart3"
          label="Rata-rata Skor"
          :value="stats.avgScore"
          subtext="Skala evaluasi 0–100"
          tone="sky"
        />
        <StatCard
          :icon="Award"
          label="Akurasi Tertinggi"
          :value="stats.highestAccuracy + '%'"
          subtext="Rekor terbaik saat ini"
          tone="green"
        />
        <StatCard
          :icon="Target"
          label="Target Pekanan"
          :value="`${Math.min(stats.quizzesCompleted, state.user.weekly_quiz_target)} / ${state.user.weekly_quiz_target}`"
          subtext="Paket latihan minggu ini"
          tone="amber"
        />
      </section>

      <!-- Tryout Akbar Nasional Banner -->
      <section v-if="tryoutAkbar" class="tryout-banner">
        <div class="tryout-content">
          <div class="tryout-badges">
            <span class="tryout-tag">SIMULASI PERSIAPAN TKA</span>
            <span class="tryout-level">{{ tryoutAkbar.jenjang }} • {{ tryoutAkbar.difficulty }}</span>
          </div>
          <h3>{{ tryoutAkbar.title }}</h3>
          <p>{{ tryoutAkbar.description }}</p>

          <div class="tryout-meta">
            <div><FileQuestion :size="16" /> <strong>{{ tryoutAkbar.question_count }} Soal</strong> Pilihan Ganda A–E</div>
            <div><Clock :size="16" /> <strong>{{ tryoutAkbar.duration_minutes }} Menit</strong> Durasi Pengerjaan</div>
          </div>
        </div>

        <div class="tryout-actions">
          <button type="button" class="btn btn-primary" style="background: #ffffff; color: #0f172a;" @click="startPackage(tryoutAkbar)">
            <Play :size="16" />
            Mulai Kerjakan
          </button>
          <button type="button" class="btn btn-outline" style="border-color: rgba(255,255,255,0.55); color: #ffffff;" @click="showBlueprint = true">
            <ListChecks :size="16" />
            Lihat Cakupan Materi &amp; Komposisi
          </button>
        </div>
      </section>

      <!-- Catalog Filters & Packages -->
      <section class="card">
        <div class="section-head" style="margin-bottom: 14px;">
          <div>
            <h3>Katalog Paket Latihan</h3>
            <p class="section-desc">Pilih paket latihan kelas 12 berdasarkan materi dan mata pelajaran</p>
          </div>
        </div>

        <div class="catalog-filters">
          <div class="search-input-wrap">
            <Search :size="17" class="search-ico" />
            <input
              v-model="searchQuery"
              type="search"
              class="input"
              style="padding-left: 38px;"
              placeholder="Cari paket latihan..."
            />
          </div>

          <select v-model="filterJenjang" class="select" aria-label="Filter jenjang">
            <option value="Semua">Semua Jenjang</option>
            <option value="SMA Kelas 12">SMA Kelas 12</option>
            <option value="Persiapan TKA">Persiapan TKA</option>
          </select>

          <select v-model="filterMapel" class="select" aria-label="Filter mata pelajaran">
            <option value="Semua">Semua Mata Pelajaran</option>
            <option v-for="mapel in daftarMapel" :key="mapel" :value="mapel">{{ mapel }}</option>
          </select>
        </div>

        <p v-if="!filteredPackages.length" class="section-desc">
          {{ state.practicePackages.length ? 'Tidak ada paket yang cocok dengan pencarianmu.' : 'Paket latihan belum tersedia.' }}
        </p>

        <div class="packages-grid">
          <div v-for="pkg in filteredPackages" :key="pkg.id" class="pkg-card">
            <div style="display: flex; justify-content: space-between; align-items: center; gap: 8px;">
              <span class="badge badge-blue">{{ pkg.subject }}</span>
              <span class="badge badge-slate">{{ pkg.jenjang }}</span>
            </div>

            <h4>{{ pkg.title }}</h4>
            <p class="pkg-desc">{{ pkg.description }}</p>

            <div class="pkg-info">
              <span>{{ pkg.question_count }} Soal</span>
              <span>•</span>
              <span>{{ pkg.duration_minutes }} Menit</span>
            </div>

            <button type="button" class="btn btn-primary btn-sm" style="width: 100%;" :disabled="loadingId === pkg.id" @click="startPackage(pkg)">
              <Play :size="14" />
              {{ loadingId === pkg.id ? 'Memuat soal...' : 'Mulai Latihan' }}
            </button>
          </div>
        </div>
      </section>

      <!-- Riwayat dan Nilai -->
      <section class="card">
        <div class="section-head" style="margin-bottom: 14px;">
          <div>
            <h3>Riwayat dan Nilai</h3>
            <p class="section-desc">Buka kembali pembahasan soal dari latihan yang telah kamu selesaikan</p>
          </div>
        </div>

        <div class="history-table-wrap">
          <table class="history-table">
            <thead>
              <tr>
                <th>Paket Latihan</th>
                <th>Tanggal</th>
                <th>Benar / Salah</th>
                <th>Akurasi</th>
                <th>Skor</th>
                <th>Aksi</th>
              </tr>
            </thead>
            <tbody>
              <tr v-if="!state.quizAttempts.length">
                <td colspan="6">{{ state.isLoggedIn ? 'Belum ada latihan yang diselesaikan.' : 'Masuk untuk melihat riwayat latihanmu.' }}</td>
              </tr>
              <tr v-for="att in state.quizAttempts" :key="att.id">
                <td>
                  <strong>{{ att.package_title }}</strong>
                  <div style="font-size: 0.76rem; color: var(--text-muted);">{{ att.subject }} • {{ att.jenjang }}</div>
                </td>
                <td>{{ formatDate(att.completed_at) }}</td>
                <td>{{ att.correct_count }} Benar / {{ att.wrong_count }} Salah<span v-if="att.blank_count"> / {{ att.blank_count }} Kosong</span></td>
                <td>{{ att.accuracy }}%</td>
                <td>
                  <span class="badge" :class="att.score >= 80 ? 'badge-green' : 'badge-blue'">
                    {{ att.score }}
                  </span>
                </td>
                <td>
                  <button type="button" class="btn btn-secondary btn-sm" @click="openAttemptReview(att)">
                    Pembahasan
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </section>
    </template>

    <!-- Kisi-kisi & Komposisi Modal -->
    <div v-if="showBlueprint && tryoutAkbar" class="modal-backdrop" @click.self="showBlueprint = false">
      <div class="modal-panel" style="max-width: 580px;">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 14px;">
          <h3>Cakupan Materi &amp; Komposisi {{ tryoutAkbar.title }}</h3>
          <button type="button" class="icon-btn" @click="showBlueprint = false">
            <X :size="18" />
          </button>
        </div>

        <p style="font-size: 0.88rem; color: var(--text-secondary); margin-bottom: 14px;">
          Contoh cakupan latihan ini meliputi kemampuan penalaran, literasi, dan pemahaman konsep. Sesuaikan jumlah soal dan durasi dengan paket yang dipilih:
        </p>

        <table class="history-table" style="margin-bottom: 18px;">
          <thead>
            <tr>
              <th>Subtes / Topik</th>
              <th>Jumlah Soal</th>
              <th>Bobot</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="row in tryoutAkbar.blueprint" :key="row.subtes">
              <td><strong>{{ row.subtes }}</strong></td>
              <td>{{ row.jumlah }} Soal</td>
              <td><span class="badge badge-blue">{{ row.bobot }}</span></td>
            </tr>
          </tbody>
        </table>

        <div style="display: flex; justify-content: flex-end; gap: 10px;">
          <button type="button" class="btn btn-secondary" @click="showBlueprint = false">Tutup</button>
          <button
            type="button"
            class="btn btn-primary"
            @click="showBlueprint = false; startPackage(tryoutAkbar)"
          >
            Mulai Kerjakan Sekarang
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import {
  ClipboardCheck,
  BarChart3,
  Award,
  Target,
  FileQuestion,
  Clock,
  Play,
  ListChecks,
  Search,
  X
} from 'lucide-vue-next';
import StatCard from '@/components/common/StatCard.vue';
import ExamSimulator from '@/components/practice/ExamSimulator.vue';
import { useEducaStore } from '@/stores/educaStore';

const route = useRoute();
const router = useRouter();
const store = useEducaStore();
const { state, stats } = store;

const searchQuery = ref('');
const filterJenjang = ref('Semua');
const filterMapel = ref('Semua');
const loadingId = ref(null);
const submitting = ref(false);
const showBlueprint = ref(false);

const activePackage = ref(null);
const reviewAttempt = ref(null);
const simulatorKey = ref(0);
const simRef = ref(null);

const tryoutAkbar = computed(() => state.practicePackages.find((p) => p.is_featured_tryout));

const daftarMapel = computed(() => [...new Set(state.practicePackages.map((p) => p.subject))]);

const activeQuestions = computed(() => {
  if (reviewAttempt.value) return reviewAttempt.value.questions;
  if (!activePackage.value) return [];
  return state.questionsByPackage[activePackage.value.id] || [];
});

const filteredPackages = computed(() => {
  return state.practicePackages.filter((p) => {
    if (filterJenjang.value !== 'Semua' && p.jenjang !== filterJenjang.value) return false;
    if (filterMapel.value !== 'Semua' && p.subject !== filterMapel.value) return false;
    const q = searchQuery.value.trim().toLowerCase();
    if (q && !p.title.toLowerCase().includes(q) && !p.description.toLowerCase().includes(q)) {
      return false;
    }
    return true;
  });
});

async function startPackage(pkg) {
  if (loadingId.value) return;
  if (!state.isLoggedIn) {
    store.showToast('Masuk dulu supaya nilai latihanmu tersimpan');
    router.push('/login');
    return;
  }
  loadingId.value = pkg.id;
  const questions = await store.loadPracticeQuestions(pkg.id);
  loadingId.value = null;
  if (!questions?.length) {
    store.showToast('Soal belum bisa dimuat. Coba lagi.');
    return;
  }
  reviewAttempt.value = null;
  activePackage.value = pkg;
  simulatorKey.value += 1;
}

async function openAttemptReview(attempt) {
  const pkg = state.practicePackages.find((p) => p.id === attempt.package_id);
  const detail = pkg && (await store.getQuizAttemptReview(attempt.id));
  if (!detail) {
    store.showToast('Pembahasan belum bisa dimuat. Coba lagi.');
    return;
  }
  reviewAttempt.value = detail;
  activePackage.value = pkg;
  simulatorKey.value += 1;
}

async function handleSubmitAttempt(payload) {
  if (submitting.value) return;
  submitting.value = true;
  try {
    const result = await store.submitQuizAttempt(payload);
    reviewAttempt.value = result;
    simRef.value?.setAttemptResult(result);
  } catch (error) {
    store.showToast(`Jawaban belum terkirim: ${error.message}`);
  } finally {
    submitting.value = false;
  }
}

function closeSimulator() {
  activePackage.value = null;
  reviewAttempt.value = null;
}

function formatDate(iso) {
  return new Date(iso).toLocaleDateString('id-ID', {
    day: 'numeric',
    month: 'short',
    year: 'numeric'
  });
}

// Paket dimuat dari server, jadi ?pkg=... dibuka setelah datanya tersedia.
watch(
  () => [route.query.pkg, state.practicePackages.length],
  ([pkg, jumlah]) => {
    if (!pkg || !jumlah) return;
    const found = state.practicePackages.find((p) => p.id === Number(pkg));
    if (!found) return;
    filterJenjang.value = 'Semua';
    filterMapel.value = 'Semua';
    searchQuery.value = found.title;
  },
  { immediate: true }
);
</script>

<style scoped>
.practice-page {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 16px;
}

.tryout-banner {
  border-radius: var(--radius-xl);
  padding: 26px 28px;
  background: linear-gradient(125deg, #0b1633 0%, #1d4ed8 65%, #0ea5e9 100%);
  color: #ffffff;
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 22px;
  box-shadow: var(--shadow-md);
}

.tryout-content {
  flex: 1 1 520px;
}

.tryout-badges {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 10px;
  margin-bottom: 10px;
}

.tryout-tag {
  background: rgba(255, 255, 255, 0.2);
  padding: 4px 10px;
  border-radius: 999px;
  font-size: 0.72rem;
  font-weight: 800;
  letter-spacing: 0.06em;
}

.tryout-level {
  font-size: 0.82rem;
  opacity: 0.9;
  font-weight: 600;
}

.tryout-content h3 {
  color: #ffffff;
  font-size: 1.45rem;
  font-weight: 800;
  margin-bottom: 6px;
}

.tryout-content p {
  font-size: 0.9rem;
  color: rgba(255, 255, 255, 0.88);
  max-width: 660px;
}

.tryout-meta {
  display: flex;
  flex-wrap: wrap;
  gap: 18px;
  margin-top: 16px;
  font-size: 0.85rem;
}

.tryout-meta > div {
  display: flex;
  align-items: center;
  gap: 6px;
}

.tryout-actions {
  display: flex;
  flex-direction: column;
  gap: 10px;
  min-width: 220px;
}

.catalog-filters {
  display: grid;
  grid-template-columns: 1.6fr 1fr 1fr;
  gap: 12px;
  margin-bottom: 18px;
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

.packages-grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 16px;
}

.pkg-card {
  border: 1px solid var(--border-color);
  background: var(--bg-input);
  border-radius: var(--radius-md);
  padding: 16px;
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.pkg-card h4 {
  font-size: 0.98rem;
  font-weight: 700;
  line-height: 1.35;
}

.pkg-desc {
  font-size: 0.83rem;
  color: var(--text-secondary);
  flex: 1;
}

.pkg-info {
  display: flex;
  flex-wrap: wrap;
  gap: 7px;
  font-size: 0.77rem;
  color: var(--text-muted);
  font-weight: 600;
}

.history-table-wrap {
  overflow-x: auto;
}

.history-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 0.86rem;
}

.history-table th,
.history-table td {
  text-align: left;
  padding: 12px 10px;
  border-bottom: 1px solid var(--border-color);
}

.history-table th {
  font-size: 0.78rem;
  text-transform: uppercase;
  letter-spacing: 0.04em;
  color: var(--text-muted);
}

@media (max-width: 1120px) {
  .stats-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
  .packages-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
  .catalog-filters {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 640px) {
  .stats-grid,
  .packages-grid,
  .catalog-filters {
    grid-template-columns: 1fr;
  }
}
</style>
