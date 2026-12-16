<template>
  <div class="dashboard-page">
    <!-- Personal Greeting & Daily Study Target Banner -->
    <section class="hero-welcome card">
      <div class="welcome-left">
        <span class="badge badge-blue">{{ state.user.education_level }} • {{ state.user.study_track }}</span>
        <h2>{{ greetingText }}, {{ state.user.name }}!</h2>
        <p class="welcome-goal">
          Target Fokus: <strong>{{ state.user.target_goal }}</strong>
        </p>
      </div>

      <div class="daily-target-card">
        <div class="daily-target-head">
          <div style="display: flex; align-items: center; gap: 8px;">
            <Target :size="18" style="color: var(--accent-primary);" />
            <strong>Target Belajar Harian</strong>
          </div>
          <span class="badge" :class="dailyPercent >= 100 ? 'badge-green' : 'badge-amber'">
            {{ state.user.daily_completed_minutes }} / {{ state.user.daily_target_minutes }} menit
          </span>
        </div>
        <div class="progress-track" style="height: 10px; margin: 10px 0 8px;">
          <div class="progress-fill" :style="{ width: dailyPercent + '%' }"></div>
        </div>
        <div class="daily-target-foot">
          <span style="font-size: 0.78rem; color: var(--text-muted);">
            {{ dailyPercent >= 100 ? 'Target harian tercapai! Pertahankan konsistensi.' : `Kurang ${Math.max(0, state.user.daily_target_minutes - state.user.daily_completed_minutes)} menit lagi hari ini.` }}
          </span>
          <RouterLink to="/materi" class="btn btn-primary btn-sm">Lanjut Belajar</RouterLink>
        </div>
      </div>
    </section>

    <!-- 4 Key Statistics -->
    <section class="stats-grid">
      <StatCard
        :icon="BookCheck"
        label="Materi Selesai"
        :value="`${stats.materialsCompleted}/${stats.totalMaterials}`"
        subtext="Modul & rangkuman diselesaikan"
        badge="Progres"
        badge-tone="blue"
        tone="blue"
      />
      <StatCard
        :icon="ClipboardCheck"
        label="Latihan Dikerjakan"
        :value="stats.quizzesCompleted"
        :subtext="`Target pekanan: ${state.user.weekly_quiz_target} paket`"
        badge="Aktif"
        badge-tone="green"
        tone="green"
      />
      <StatCard
        :icon="MessagesSquare"
        label="Diskusi Aktif"
        :value="stats.activeDiscussions"
        subtext="Topik tanya jawab pelajar"
        badge="Forum"
        badge-tone="blue"
        tone="sky"
      />
      <StatCard
        :icon="Sparkles"
        label="Total XP"
        :value="stats.totalXp.toLocaleString('id-ID')"
        :subtext="`Level ${Math.floor(stats.totalXp / 500) + 1} • Scholar`"
        badge="XP"
        badge-tone="amber"
        tone="amber"
      />
    </section>

    <!-- Main 2-Column Dashboard Grid -->
    <div class="dashboard-grid">
      <div class="dashboard-col-main">
        <!-- Progress Belajar per Mata Pelajaran -->
        <section class="card">
          <div class="section-head">
            <div>
              <h3>Progress Belajar</h3>
              <p class="section-desc">Ringkasan penguasaan materi per rumpun mata pelajaran</p>
            </div>
            <span class="badge badge-blue">{{ overallProgress }}% Keseluruhan</span>
          </div>

          <div class="subject-progress-list">
            <div v-for="sp in subjectProgress" :key="sp.subject" class="subject-progress-item">
              <div class="sp-row">
                <span class="sp-name">{{ sp.subject }}</span>
                <span class="sp-meta">{{ sp.completed }}/{{ sp.total }} selesai ({{ sp.percent }}%)</span>
              </div>
              <div class="progress-track">
                <div class="progress-fill" :style="{ width: sp.percent + '%' }"></div>
              </div>
            </div>
          </div>
        </section>

        <!-- Materi yang Sedang Dipelajari -->
        <section class="card">
          <div class="section-head">
            <div>
              <h3>Materi yang Sedang Dipelajari</h3>
              <p class="section-desc">Lanjutkan modul terakhir yang belum kamu selesaikan</p>
            </div>
            <RouterLink to="/materi" class="btn btn-ghost btn-sm">Semua Materi</RouterLink>
          </div>

          <div v-if="inProgressMaterials.length" class="in-progress-list">
            <div
              v-for="mat in inProgressMaterials"
              :key="mat.id"
              class="in-progress-item"
            >
              <div style="flex: 1; min-width: 0;">
                <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 4px;">
                  <span class="badge badge-blue">{{ mat.subject }}</span>
                  <span class="badge badge-slate">{{ mat.format }}</span>
                </div>
                <div class="ip-title">{{ mat.title }}</div>
                <div class="progress-track" style="margin-top: 8px;">
                  <div class="progress-fill" :style="{ width: mat.progress_percent + '%' }"></div>
                </div>
              </div>
              <div class="ip-action">
                <strong style="font-size: 0.85rem; color: var(--accent-primary);">{{ mat.progress_percent }}%</strong>
                <button type="button" class="btn btn-primary btn-sm" @click="openMat(mat)">
                  Lanjutkan
                </button>
              </div>
            </div>
          </div>
          <div v-else class="empty-state" style="padding: 24px;">
            Semua materi yang dibuka sudah selesai. Pilih materi baru di Pustaka Materi!
          </div>
        </section>

        <!-- Rekomendasi Materi -->
        <section class="card">
          <div class="section-head">
            <div>
              <h3>Rekomendasi Materi</h3>
              <p class="section-desc">Dipilih sesuai jenjang {{ state.user.education_level }} dan persiapan UTBK</p>
            </div>
            <RouterLink to="/materi" class="btn btn-ghost btn-sm">Jelajahi</RouterLink>
          </div>

          <div class="rec-grid">
            <div
              v-for="mat in recommendedMaterials"
              :key="mat.id"
              class="rec-item"
              @click="openMat(mat)"
            >
              <div style="display: flex; justify-content: space-between; align-items: center; gap: 8px;">
                <span class="badge badge-blue">{{ mat.subject }}</span>
                <span style="font-size: 0.74rem; color: var(--text-muted);">{{ mat.format }}</span>
              </div>
              <div class="rec-title">{{ mat.title }}</div>
              <div class="rec-meta">{{ mat.duration_label }}</div>
            </div>
          </div>
        </section>
      </div>

      <!-- Right Column: Riwayat Skor Tryout & Jadwal Mingguan -->
      <div class="dashboard-col-side">
        <!-- Riwayat Skor Tryout Terakhir -->
        <section class="card">
          <div class="section-head">
            <div>
              <h3>Riwayat Skor Tryout Terakhir</h3>
              <p class="section-desc">Evaluasi performa simulasi ujian</p>
            </div>
            <RouterLink to="/latihan" class="btn btn-ghost btn-sm">Lihat Semua</RouterLink>
          </div>

          <div class="attempt-list">
            <div v-for="att in recentAttempts" :key="att.id" class="attempt-item">
              <div>
                <div class="attempt-title">{{ att.package_title }}</div>
                <div class="attempt-date">{{ formatDate(att.completed_at) }} • Akurasi {{ att.accuracy }}%</div>
              </div>
              <div class="attempt-score" :class="att.score >= 80 ? 'score-high' : 'score-mid'">
                {{ att.score }}
              </div>
            </div>
          </div>
        </section>

        <!-- Jadwal Belajar Mingguan -->
        <section class="card">
          <div class="section-head">
            <div>
              <h3>Jadwal Belajar Mingguan</h3>
              <p class="section-desc">Klik status untuk menandai sesi selesai (+25 XP)</p>
            </div>
            <CalendarDays :size="18" style="color: var(--accent-primary);" />
          </div>

          <div class="schedule-list">
            <button
              v-for="item in state.weeklySchedule"
              :key="item.id"
              type="button"
              class="schedule-item"
              :class="{ completed: item.is_completed }"
              @click="store.toggleScheduleItem(item.id)"
            >
              <div class="schedule-check">
                <CheckCircle2 v-if="item.is_completed" :size="18" style="color: var(--accent-success);" />
                <Circle v-else :size="18" style="color: var(--text-muted);" />
              </div>
              <div class="schedule-body">
                <div class="schedule-top">
                  <strong>{{ item.day_name }}</strong>
                  <span>{{ item.time_range }}</span>
                </div>
                <div class="schedule-topic">{{ item.subject }} — {{ item.topic }}</div>
              </div>
            </button>
          </div>
        </section>
      </div>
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
import { ref, computed } from 'vue';
import { RouterLink } from 'vue-router';
import {
  Target,
  BookCheck,
  ClipboardCheck,
  MessagesSquare,
  Sparkles,
  CalendarDays,
  CheckCircle2,
  Circle
} from 'lucide-vue-next';
import StatCard from '@/components/common/StatCard.vue';
import MaterialDetailModal from '@/components/materials/MaterialDetailModal.vue';
import { useEducaStore } from '@/stores/educaStore';

const store = useEducaStore();
const { state, stats } = store;

const activeMaterial = ref(null);

const greetingText = computed(() => {
  const hour = new Date().getHours();
  if (hour < 11) return 'Selamat Pagi';
  if (hour < 15) return 'Selamat Siang';
  if (hour < 18) return 'Selamat Sore';
  return 'Selamat Malam';
});

const dailyPercent = computed(() => {
  const target = state.user.daily_target_minutes || 90;
  return Math.min(100, Math.round((state.user.daily_completed_minutes / target) * 100));
});

const overallProgress = computed(() => {
  if (!state.materials.length) return 0;
  const sum = state.materials.reduce((acc, m) => acc + (m.progress_percent || 0), 0);
  return Math.round(sum / state.materials.length);
});

const subjectProgress = computed(() => {
  const map = new Map();
  state.materials.forEach((m) => {
    if (!map.has(m.subject)) {
      map.set(m.subject, { subject: m.subject, total: 0, completed: 0, progressSum: 0 });
    }
    const row = map.get(m.subject);
    row.total += 1;
    if (m.is_completed) row.completed += 1;
    row.progressSum += m.progress_percent || 0;
  });
  return Array.from(map.values()).map((r) => ({
    ...r,
    percent: Math.round(r.progressSum / r.total)
  }));
});

const inProgressMaterials = computed(() =>
  state.materials.filter((m) => !m.is_completed && m.progress_percent > 0).slice(0, 4)
);

const recommendedMaterials = computed(() =>
  state.materials.filter((m) => m.is_recommended).slice(0, 4)
);

const recentAttempts = computed(() => state.quizAttempts.slice(0, 4));

function openMat(mat) {
  store.openMaterial(mat.id);
  activeMaterial.value = mat;
}

function formatDate(iso) {
  return new Date(iso).toLocaleDateString('id-ID', {
    day: 'numeric',
    month: 'short',
    year: 'numeric'
  });
}
</script>

<style scoped>
.dashboard-page {
  display: flex;
  flex-direction: column;
  gap: 22px;
}

.hero-welcome {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
  background: linear-gradient(135deg, var(--bg-surface) 0%, var(--bg-subtle) 100%);
}

.welcome-left h2 {
  font-size: 1.5rem;
  font-weight: 800;
  margin-top: 10px;
}

.welcome-goal {
  font-size: 0.9rem;
  color: var(--text-secondary);
  margin-top: 4px;
}

.daily-target-card {
  min-width: 300px;
  flex: 0 1 390px;
  background: var(--bg-surface);
  border: 1px solid var(--border-color);
  border-radius: var(--radius-md);
  padding: 16px;
}

.daily-target-head,
.daily-target-foot {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 10px;
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 16px;
}

.dashboard-grid {
  display: grid;
  grid-template-columns: 1.55fr 1fr;
  gap: 20px;
  align-items: start;
}

.dashboard-col-main,
.dashboard-col-side {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.section-head {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 12px;
  margin-bottom: 16px;
}

.section-head h3 {
  font-size: 1.05rem;
  font-weight: 700;
}

.section-desc {
  font-size: 0.8rem;
  color: var(--text-muted);
  margin-top: 2px;
}

.subject-progress-list {
  display: flex;
  flex-direction: column;
  gap: 13px;
}

.sp-row {
  display: flex;
  justify-content: space-between;
  font-size: 0.83rem;
  margin-bottom: 5px;
}

.sp-name {
  font-weight: 600;
}

.sp-meta {
  color: var(--text-muted);
}

.in-progress-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.in-progress-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  padding: 14px;
  border-radius: var(--radius-md);
  border: 1px solid var(--border-color);
  background: var(--bg-input);
}

.ip-title {
  font-size: 0.92rem;
  font-weight: 600;
}

.ip-action {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 6px;
  flex-shrink: 0;
}

.rec-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 12px;
}

.rec-item {
  padding: 14px;
  border-radius: var(--radius-md);
  border: 1px solid var(--border-color);
  background: var(--bg-input);
  cursor: pointer;
  display: flex;
  flex-direction: column;
  gap: 8px;
  transition: border-color 0.16s ease, transform 0.16s ease;
}

.rec-item:hover {
  border-color: var(--accent-primary);
  transform: translateY(-2px);
}

.rec-title {
  font-size: 0.88rem;
  font-weight: 700;
  line-height: 1.35;
}

.rec-meta {
  font-size: 0.75rem;
  color: var(--text-muted);
}

.attempt-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.attempt-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  padding: 12px;
  border-radius: var(--radius-md);
  background: var(--bg-input);
  border: 1px solid var(--border-color);
}

.attempt-title {
  font-size: 0.85rem;
  font-weight: 600;
}

.attempt-date {
  font-size: 0.75rem;
  color: var(--text-muted);
  margin-top: 2px;
}

.attempt-score {
  min-width: 46px;
  height: 36px;
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-family: var(--font-display);
  font-weight: 800;
  font-size: 0.95rem;
}

.score-high {
  background: var(--accent-success-soft);
  color: var(--accent-success);
}

.score-mid {
  background: var(--accent-primary-soft);
  color: var(--accent-primary);
}

.schedule-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.schedule-item {
  width: 100%;
  text-align: left;
  display: flex;
  align-items: flex-start;
  gap: 11px;
  padding: 11px 12px;
  border-radius: var(--radius-md);
  border: 1px solid var(--border-color);
  background: var(--bg-input);
  transition: border-color 0.15s ease;
}

.schedule-item:hover {
  border-color: var(--accent-primary);
}

.schedule-item.completed .schedule-topic {
  text-decoration: line-through;
  color: var(--text-muted);
}

.schedule-body {
  flex: 1;
}

.schedule-top {
  display: flex;
  justify-content: space-between;
  font-size: 0.82rem;
}

.schedule-top span {
  color: var(--text-muted);
  font-size: 0.75rem;
}

.schedule-topic {
  font-size: 0.81rem;
  color: var(--text-secondary);
  margin-top: 2px;
}

@media (max-width: 1100px) {
  .stats-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
  .dashboard-grid {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 640px) {
  .stats-grid,
  .rec-grid {
    grid-template-columns: 1fr;
  }
  .daily-target-card {
    min-width: 100%;
  }
}
</style>
