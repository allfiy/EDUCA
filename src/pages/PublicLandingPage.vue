<template>
  <div class="landing-page">
    <header class="landing-nav">
      <div class="landing-nav-inner">
        <div class="landing-brand">
          <div class="brand-badge">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none">
              <path d="M12 3L2 8.5L12 14L22 8.5L12 3Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
              <path d="M6 11.2V16.5C6 18.4 8.7 20 12 20C15.3 20 18 18.4 18 16.5V11.2" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
            </svg>
          </div>
          <span>EDUCA</span>
        </div>

        <div class="landing-actions">
          <button type="button" class="btn btn-ghost btn-sm" @click="store.toggleTheme()">
            <Sun v-if="isDark" :size="16" />
            <Moon v-else :size="16" />
            {{ isDark ? 'Mode Terang' : 'Mode Gelap' }}
          </button>
          <RouterLink to="/dashboard" class="btn btn-primary btn-sm">
            Masuk Dashboard Siswa
            <ArrowRight :size="15" />
          </RouterLink>
        </div>
      </div>
    </header>

    <section class="hero-section">
      <div class="hero-inner">
        <span class="badge badge-blue" style="margin-bottom: 14px;">Platform Pembelajaran Akademik &amp; Persiapan UTBK-SNBT</span>
        <h1>Belajar Terstruktur, Simulasi Ujian Akurat, Diskusi Aktif.</h1>
        <p class="hero-subtitle">
          EDUCA membantu pelajar SMA kelas 10–12 dan pejuang UTBK/SNBT menguasai konsep inti melalui pustaka materi terkurasi, simulator tryout interaktif dengan papan coretan, forum tanya-jawab, dan catatan belajar pribadi.
        </p>
        <div class="hero-cta-group">
          <RouterLink to="/dashboard" class="btn btn-primary">
            <LayoutDashboard :size="18" />
            Buka Dashboard Siswa
          </RouterLink>
          <RouterLink to="/latihan" class="btn btn-outline">
            <ClipboardList :size="18" />
            Coba Tryout Akbar Nasional
          </RouterLink>
        </div>

        <div class="hero-highlights">
          <div class="card highlight-box">
            <BookOpen :size="22" class="hl-icon" />
            <h3>Pustaka Materi Lengkap</h3>
            <p>Filter SMA Kelas 10–12, UTBK/SNBT, dan Keterampilan Umum dalam format PDF, Rangkuman, &amp; Video.</p>
          </div>
          <div class="card highlight-box">
            <ClipboardList :size="22" class="hl-icon" />
            <h3>Simulator Ujian 1–25 Soal</h3>
            <p>Lengkap dengan timer otomatis, palet nomor, tanda ragu-ragu, papan coretan virtual, dan pembahasan detail.</p>
          </div>
          <div class="card highlight-box">
            <MessagesSquare :size="22" class="hl-icon" />
            <h3>Forum &amp; Catatan Pribadi</h3>
            <p>Diskusikan soal sulit bersama pelajar lain dan simpan rangkuman pribadi per mata pelajaran.</p>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
import { computed } from 'vue';
import { RouterLink } from 'vue-router';
import {
  ArrowRight,
  Sun,
  Moon,
  LayoutDashboard,
  ClipboardList,
  BookOpen,
  MessagesSquare
} from 'lucide-vue-next';
import { useEducaStore } from '@/stores/educaStore';

const store = useEducaStore();
const isDark = computed(() => store.state.user.theme_preference === 'dark');
</script>

<style scoped>
.landing-page {
  min-height: 100vh;
  background: var(--bg-app);
}

.landing-nav {
  border-bottom: 1px solid var(--border-color);
  background: var(--bg-surface);
}

.landing-nav-inner {
  max-width: 1180px;
  margin: 0 auto;
  padding: 14px 24px;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.landing-brand {
  display: flex;
  align-items: center;
  gap: 10px;
  font-family: var(--font-display);
  font-weight: 800;
  font-size: 1.2rem;
}

.brand-badge {
  width: 36px;
  height: 36px;
  border-radius: 10px;
  background: linear-gradient(135deg, #2563eb, #38bdf8);
  color: #ffffff;
  display: flex;
  align-items: center;
  justify-content: center;
}

.landing-actions {
  display: flex;
  align-items: center;
  gap: 10px;
}

.hero-section {
  padding: 64px 24px 80px;
}

.hero-inner {
  max-width: 1080px;
  margin: 0 auto;
  text-align: center;
}

.hero-inner h1 {
  font-size: clamp(2rem, 4vw, 3rem);
  font-weight: 800;
  line-height: 1.15;
  max-width: 780px;
  margin: 0 auto 18px;
}

.hero-subtitle {
  max-width: 680px;
  margin: 0 auto 28px;
  color: var(--text-secondary);
  font-size: 1.05rem;
}

.hero-cta-group {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 14px;
  margin-bottom: 48px;
}

.hero-highlights {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
  gap: 20px;
  text-align: left;
}

.highlight-box {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.hl-icon {
  color: var(--accent-primary);
}

.highlight-box h3 {
  font-size: 1.05rem;
  font-weight: 700;
}

.highlight-box p {
  font-size: 0.88rem;
  color: var(--text-secondary);
}
</style>
