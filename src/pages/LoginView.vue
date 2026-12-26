
<template>
  <div class="halaman-login">
    <section class="bagian-intro">
      <RouterLink to="/" class="logo">
        <span class="logo-icon">
          <GraduationCap :size="23" />
        </span>
        EDUCA
      </RouterLink>

      <div class="intro-content">
        <span class="label">EDUCA - TEMAN BELAJAR</span>
        <h1>Persiapkan TKA Lebih Terarah Bersama EDUCA.</h1>
        <p>
          Cari materi pelajaran, latihan soal, dan tempat
          berdiskusi untuk membantu kegiatan belajarmu.
        </p>
      </div>

      <div class="intro-footer">
        <BookOpenCheck :size="18" />
        <span>Yuk, mulai belajar bersama EDUCA.</span>
      </div>
    </section>

    <section class="bagian-form">
      <div class="form-wrapper">
        <RouterLink to="/" class="kembali">
          <ArrowLeft :size="16" />
          Kembali ke Beranda
        </RouterLink>

        <div class="judul-form">
          <h2>Masuk ke EDUCA</h2>
          <p>Masukkan email dan kata sandi akunmu.</p>
        </div>

        <form @submit.prevent="masuk">
          <div class="form-group">
            <label for="email">Email</label>
            <div class="input-wrapper">
              <Mail :size="18" />
              <input
                id="email"
                v-model="email"
                type="email"
                placeholder="Masukkan email"
                autocomplete="email"
                @blur="emailDicek = true"
              />
            </div>
          </div>

          <div class="form-group">
            <label for="password">Kata Sandi</label>
            <div class="input-wrapper">
              <LockKeyhole :size="18" />
              <input
                id="password"
                v-model="kataSandi"
                :type="lihatSandi ? 'text' : 'password'"
                placeholder="Masukkan kata sandi"
                autocomplete="current-password"
                @blur="sandiDicek = true"
              />
              <button
                type="button"
                class="tombol-lihat"
                @click="lihatSandi = !lihatSandi"
                :aria-label="lihatSandi ? 'Sembunyikan kata sandi' : 'Lihat kata sandi'"
              >
                <EyeOff v-if="lihatSandi" :size="18" />
                <Eye v-else :size="18" />
              </button>
            </div>
          </div>

          <p v-if="emailDicek && email && !emailValid" class="pesan-error">
            Format email belum benar.
          </p>

          <p v-if="sandiDicek && kataSandi && kataSandi.length < 6" class="pesan-error">
            Kata sandi minimal 6 karakter.
          </p>

          <p v-if="pesanError" class="pesan-error">
            {{ pesanError }}
          </p>

          <button type="submit" class="tombol-masuk" :disabled="sedangMasuk">
            {{ sedangMasuk ? 'Memproses...' : 'Masuk' }}
            <ArrowRight :size="18" />
          </button>
        </form>

        <p class="teks-daftar">
          Belum punya akun?
          <RouterLink to="/register">Daftar sekarang</RouterLink>
        </p>

        <p class="copyright">© 2026 EDUCA</p>
      </div>
    </section>
  </div>
</template>

<script setup>
import { computed, ref } from 'vue'
import { RouterLink, useRouter } from 'vue-router'
import {
  GraduationCap,
  BookOpenCheck,
  ArrowLeft,
  ArrowRight,
  Mail,
  LockKeyhole,
  Eye,
  EyeOff
} from 'lucide-vue-next'
import { useEducaStore } from '@/stores/educaStore'

const store = useEducaStore()
const router = useRouter()

const email = ref('')
const kataSandi = ref('')
const lihatSandi = ref(false)
const emailDicek = ref(false)
const sandiDicek = ref(false)
const pesanError = ref('')
const sedangMasuk = ref(false)

const emailValid = computed(() =>
  /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email.value.trim())
)

async function masuk() {
  pesanError.value = ''
  emailDicek.value = true
  sandiDicek.value = true

  if (!emailValid.value || kataSandi.value.length < 6) {
    pesanError.value = 'Periksa kembali email dan kata sandimu.'
    return
  }

  sedangMasuk.value = true
  try {
    await store.login(email.value.trim(), kataSandi.value)
    store.showToast(`Selamat datang, ${store.state.user.name}!`)
    router.push('/dashboard')
  } catch (error) {
    pesanError.value = error.message
  } finally {
    sedangMasuk.value = false
  }
}
</script>

<style scoped>
.halaman-login {
  min-height: 100vh;
  display: grid;
  grid-template-columns: 1fr 1fr;
  background: var(--bg-app);
}

.bagian-intro {
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  padding: 48px 9%;
  color: white;
  background: linear-gradient(145deg, #1e40af, #2563eb);
}

.logo {
  display: flex;
  align-items: center;
  gap: 12px;
  color: white;
  font-size: 1.35rem;
  font-weight: 800;
  text-decoration: none;
}

.logo-icon {
  width: 42px;
  height: 42px;
  display: grid;
  place-items: center;
  background: rgba(255, 255, 255, 0.16);
  border-radius: 12px;
}

.intro-content {
  max-width: 490px;
}

.label {
  color: #bfdbfe;
  font-size: 0.72rem;
  font-weight: 700;
  letter-spacing: 1.5px;
}

.intro-content h1 {
  color: #ffffff;
  margin: 20px 0;
  font-size: clamp(2rem, 4vw, 3.4rem);
  line-height: 1.15;
}

.intro-content p,
.intro-footer {
  color: #dbeafe;
  line-height: 1.8;
}

.intro-footer {
  display: flex;
  align-items: center;
  gap: 10px;
  font-size: 0.85rem;
}

.bagian-form {
  display: grid;
  place-items: center;
  padding: 40px 24px;
}

.form-wrapper {
  width: 100%;
  max-width: 420px;
}

.kembali {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 55px;
  color: var(--text-secondary);
  font-size: 0.88rem;
  text-decoration: none;
}

.judul-form {
  margin-bottom: 32px;
}

.judul-form h2 {
  margin-bottom: 10px;
  font-size: 2rem;
}

.judul-form p {
  color: var(--text-secondary);
}

.form-group {
  margin-bottom: 22px;
}

.form-group label {
  display: block;
  margin-bottom: 9px;
  font-size: 0.9rem;
  font-weight: 600;
}

.input-wrapper {
  display: flex;
  align-items: center;
  gap: 12px;
  min-height: 50px;
  padding: 0 14px;
  color: var(--text-secondary);
  background: var(--bg-surface);
  border: 1px solid var(--border-color);
  border-radius: 10px;
}

.input-wrapper:focus-within {
  border-color: var(--accent-primary);
}

.input-wrapper input {
  flex: 1;
  min-width: 0;
  border: none;
  outline: none;
  color: var(--text-primary);
  background: transparent;
  font: inherit;
}

.tombol-lihat {
  border: none;
  color: var(--text-secondary);
  background: transparent;
  cursor: pointer;
}

.pesan-error {
  margin: 8px 0;
  color: #dc2626;
  font-size: 0.85rem;
}

.tombol-masuk {
  width: 100%;
  min-height: 50px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  margin-top: 12px;
  color: white;
  background: var(--accent-primary);
  border: none;
  border-radius: 10px;
  font-weight: 700;
  cursor: pointer;
}

.teks-daftar {
  margin-top: 25px;
  color: var(--text-secondary);
  font-size: 0.9rem;
  text-align: center;
}

.teks-daftar a {
  color: var(--accent-primary);
  font-weight: 700;
  text-decoration: none;
}

.copyright {
  margin-top: 55px;
  color: var(--text-secondary);
  font-size: 0.75rem;
  text-align: center;
}

@media (max-width: 760px) {
  .halaman-login {
    grid-template-columns: 1fr;
  }

  .bagian-intro {
    min-height: 240px;
    gap: 30px;
    padding: 25px;
  }

  .intro-content h1 {
    font-size: 1.8rem;
  }

  .intro-footer {
    display: none;
  }

  .bagian-form {
    padding: 35px 24px;
  }

  .kembali {
    margin-bottom: 35px;
  }

  .copyright {
    margin-top: 40px;
  }
}
</style>
