<template>
  <div class="landing-page">
    <header class="landing-nav">
      <RouterLink to="/" class="brand">
        <span class="brand-icon">
          <GraduationCap :size="21" />
        </span>
        EDUCA
      </RouterLink>

      <nav class="nav-actions">
        <button class="theme-btn" @click="store.toggleTheme()">
          <Sun v-if="isDark" :size="17" />
          <Moon v-else :size="17" />
          {{ isDark ? 'Mode Terang' : 'Mode Gelap' }}
        </button>

        <RouterLink to="/login" class="btn btn-outline">
          Masuk
        </RouterLink>
      </nav>
    </header>

    <main>
      <section class="hero">
        <span class="badge badge-blue">
          Platform Belajar Kelas 12 & Persiapan TKA
        </span>

        <h1>
          Belajar Lebih Mudah,<br class="desktop-break" />
          Bersama EDUCA!
        </h1>

        <p>
          Persiapkan diri menghadapi Tes Kemampuan Akademik (TKA)
          melalui materi kelas 12, latihan soal, simulasi, dan
          forum diskusi dalam satu platform belajar.
        </p>

        <div class="actions">
          <RouterLink to="/login" class="btn btn-primary">
            Mulai Belajar
            <ArrowRight :size="18" />
          </RouterLink>

          <a href="#tentang" class="btn btn-outline">
            Tentang EDUCA
          </a>
        </div>

        <div class="features">
          <article class="card feature">
            <BookOpen :size="24" />
            <h2>Materi Pelajaran</h2>
            <p>
              Pelajari materi kelas 12 dan konsep pendukung TKA
              melalui materi berbentuk teks dan rangkuman yang mudah dipahami.
            </p>
          </article>

          <article class="card feature">
            <ClipboardList :size="24" />
            <h2>Latihan Soal</h2>
            <p>
              Asah kemampuan melalui latihan terarah dan
              simulasi persiapan TKA.
            </p>
          </article>

          <article class="card feature">
            <MessagesSquare :size="24" />
            <h2>Forum Diskusi</h2>
            <p>
              Diskusikan materi dan strategi belajar bersama
              pelajar lainnya.
            </p>
          </article>
        </div>
      </section>

      <section id="tentang" class="about">
        <div>
          <span class="eyebrow">TENTANG EDUCA</span>
          <h2>Persiapan TKA Lebih Terarah Bersama EDUCA.</h2>
        </div>

        <p>
          EDUCA membantu siswa kelas 12 belajar lebih terstruktur
          melalui pustaka materi, latihan dan simulasi TKA,
          pemantauan progres, serta ruang diskusi. Belajar
          menjadi lebih terarah dalam satu platform.
        </p>
      </section>

      <section class="closing">
        <h2>Siap Persiapkan TKA Bersama EDUCA?</h2>

        <p>
          Mulai dari memahami materi, berlatih soal, hingga
          mengevaluasi perkembangan belajarmu.
        </p>

        <RouterLink to="/login" class="btn btn-primary">
          Mulai Belajar
          <ArrowRight :size="18" />
        </RouterLink>
      </section>
    </main>
  </div>
</template>

<script setup>
import { computed } from 'vue';
import { RouterLink } from 'vue-router';
import {
  ArrowRight,
  BookOpen,
  ClipboardList,
  GraduationCap,
  MessagesSquare,
  Moon,
  Sun
} from 'lucide-vue-next';
import { useEducaStore } from '@/stores/educaStore';

const store = useEducaStore();

const isDark = computed(
  () => store.state.user.theme_preference === 'dark'
);
</script>

<style scoped>
.landing-page {
  min-height: 100vh;
  background: var(--bg-app);
  color: var(--text-primary);
}

.landing-nav {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 18px 24px;
  border-bottom: 1px solid var(--border-color);
  background: var(--bg-surface);
}

.brand {
  display: flex;
  align-items: center;
  gap: 9px;
  color: var(--text-primary);
  font-size: 1.2rem;
  font-weight: 800;
  text-decoration: none;
}

.brand-icon {
  display: grid;
  place-items: center;
  width: 36px;
  height: 36px;
  border-radius: 11px;
  background: var(--accent-primary);
  color: white;
}

.nav-actions,
.actions {
  display: flex;
  align-items: center;
  gap: 12px;
}

.theme-btn {
  display: flex;
  align-items: center;
  gap: 7px;
  border: none;
  background: none;
  color: var(--text-secondary);
  font: inherit;
  cursor: pointer;
}

.hero {
  max-width: 1080px;
  margin: auto;
  padding: 70px 24px 58px;
  text-align: center;
}

.hero h1 {
  max-width: 850px;
  margin: 22px auto 16px;
  font-size: clamp(2.1rem, 5vw, 3.55rem);
  line-height: 1.12;
  letter-spacing: -0.04em;
}

.hero > p {
  max-width: 650px;
  margin: 0 auto;
  color: var(--text-secondary);
  font-size: 1.08rem;
  line-height: 1.75;
}

.actions {
  justify-content: center;
  margin: 26px 0 52px;
}

.features {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 18px;
  text-align: left;
}

.feature {
  padding: 24px;
}

.feature > svg {
  color: var(--accent-primary);
}

.feature h2 {
  margin: 18px 0 8px;
  font-size: 1.08rem;
}

.feature p {
  margin: 0;
  color: var(--text-secondary);
  line-height: 1.65;
}

.about {
  display: grid;
  grid-template-columns: 1fr 1fr;
  align-items: center;
  gap: 40px;
  max-width: 1032px;
  margin: 12px auto 54px;
  padding: 38px 42px;
  border: 1px solid var(--border-color);
  border-radius: var(--radius-xl);
  background: linear-gradient(125deg, #10234b 0%, #2455c7 100%);
  border-color: transparent;
}

.eyebrow {
  color: #dbeafe;
  font-size: 0.75rem;
  font-weight: 800;
  letter-spacing: 0.08em;
}

.about h2 {
  color: #ffffff;
  margin: 12px 0 0;
  font-size: 1.8rem;
  line-height: 1.2;
}

.about > p {
  margin: 0;
  color: rgba(255, 255, 255, 0.88);
  line-height: 1.65;
}

.closing {
  padding: 44px 24px 64px;
  background: var(--bg-subtle);
  text-align: center;
}

.closing h2 {
  margin: 0;
  font-size: 1.8rem;
  line-height: 1.2;
}

.closing p {
  margin: 10px 0 22px;
  color: var(--text-secondary);
}

@media (max-width: 900px) {
  .features {
    grid-template-columns: repeat(2, 1fr);
  }

  .about {
    margin: 12px 24px 40px;
  }
}

@media (max-width: 700px) {
  .landing-nav {
    padding: 14px 18px;
  }

  .theme-btn {
    font-size: 0;
  }

  .hero {
    padding: 52px 20px 40px;
  }

  .desktop-break {
    display: none;
  }

  .features {
    grid-template-columns: 1fr;
  }

  .feature {
    padding: 20px;
  }

  .actions {
    margin-bottom: 35px;
  }

  .about {
    grid-template-columns: 1fr;
    gap: 16px;
    margin: 8px 18px 38px;
    padding: 25px;
  }

  .about h2,
  .closing h2 {
    font-size: 1.5rem;
  }
}
</style>