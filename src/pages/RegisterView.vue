<template>
  <div class="halaman-daftar">
    <section class="bagian-intro">
      <RouterLink to="/" class="logo">
        <span class="logo-icon"><GraduationCap :size="23" /></span>
        EDUCA
      </RouterLink>
      <div class="intro-content">
        <span class="label">EDUCA - TEMAN BELAJAR</span>
        <h1>Mulai Belajar Lebih Terarah.</h1>
        <p>Buat akun untuk menyimpan progres belajar dan mengakses seluruh fitur EDUCA.</p>
      </div>
    </section>

    <section class="bagian-form">
      <div class="form-wrapper">
        <RouterLink to="/login" class="kembali"><ArrowLeft :size="16" /> Kembali ke Masuk</RouterLink>
        <div class="judul-form"><h2>Buat akun EDUCA</h2><p>Lengkapi data berikut untuk mulai belajar.</p></div>
        <form @submit.prevent="daftar">
          <label>Nama
            <input v-model.trim="nama" type="text" maxlength="100" autocomplete="name" placeholder="Nama lengkap" />
          </label>
          <label>Email
            <input v-model.trim="email" type="email" autocomplete="email" placeholder="nama@email.com" />
          </label>
          <label>Kata Sandi
            <input v-model="kataSandi" type="password" minlength="6" maxlength="72" autocomplete="new-password" placeholder="Minimal 6 karakter" />
          </label>
          <p v-if="pesanError" class="pesan-error">{{ pesanError }}</p>
          <button type="submit" :disabled="sedangDaftar">{{ sedangDaftar ? 'Memproses...' : 'Daftar dan Mulai Belajar' }} <ArrowRight :size="18" /></button>
        </form>
        <p class="teks-masuk">Sudah punya akun? <RouterLink to="/login">Masuk</RouterLink></p>
      </div>
    </section>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import { RouterLink, useRouter } from 'vue-router';
import { ArrowLeft, ArrowRight, GraduationCap } from 'lucide-vue-next';
import { useEducaStore } from '@/stores/educaStore';

const nama = ref('');
const email = ref('');
const kataSandi = ref('');
const pesanError = ref('');
const sedangDaftar = ref(false);
const router = useRouter();
const store = useEducaStore();

async function daftar() {
  pesanError.value = '';
  if (!nama.value || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email.value) || kataSandi.value.length < 6) {
    pesanError.value = 'Isi nama, email yang valid, dan kata sandi minimal 6 karakter.';
    return;
  }
  sedangDaftar.value = true;
  try {
    await store.register(nama.value, email.value, kataSandi.value);
    store.showToast(`Selamat datang, ${store.state.user.name}!`);
    router.push('/dashboard');
  } catch (error) {
    pesanError.value = error.message;
  } finally {
    sedangDaftar.value = false;
  }
}
</script>

<style scoped>
.halaman-daftar { min-height: 100vh; display: grid; grid-template-columns: 1fr 1fr; background: var(--bg-app); }
.bagian-intro { display: flex; flex-direction: column; justify-content: space-between; padding: 48px 9%; color: white; background: linear-gradient(145deg, #1e40af, #2563eb); }
.logo { display: flex; align-items: center; gap: 12px; color: white; font-size: 1.35rem; font-weight: 800; text-decoration: none; }
.logo-icon { width: 42px; height: 42px; display: grid; place-items: center; background: rgba(255,255,255,.16); border-radius: 12px; }
.intro-content { max-width: 490px; }.label { color: #bfdbfe; font-size: .72rem; font-weight: 700; letter-spacing: 1.5px; }.intro-content h1 { color: white; margin: 20px 0; font-size: clamp(2rem,4vw,3.4rem); line-height: 1.15; }.intro-content p { color: #dbeafe; line-height: 1.8; }
.bagian-form { display: grid; place-items: center; padding: 40px 24px; }.form-wrapper { width: 100%; max-width: 420px; }.kembali { display: inline-flex; align-items: center; gap: 8px; margin-bottom: 45px; color: var(--text-secondary); font-size: .88rem; text-decoration: none; }.judul-form { margin-bottom: 28px; }.judul-form h2 { margin-bottom: 10px; font-size: 2rem; }.judul-form p, .teks-masuk { color: var(--text-secondary); }
label { display: block; margin-bottom: 18px; font-size: .9rem; font-weight: 600; } input { box-sizing: border-box; width: 100%; min-height: 50px; margin-top: 9px; padding: 0 14px; border: 1px solid var(--border-color); border-radius: 10px; outline: none; color: var(--text-primary); background: var(--bg-surface); font: inherit; } input:focus { border-color: var(--accent-primary); } button { width: 100%; min-height: 50px; display: flex; align-items: center; justify-content: center; gap: 10px; border: none; border-radius: 10px; color: white; background: var(--accent-primary); font: inherit; font-weight: 700; cursor: pointer; } button:disabled { cursor: wait; opacity: .7; }.pesan-error { margin: 8px 0 14px; color: #dc2626; font-size: .85rem; }.teks-masuk { margin-top: 25px; text-align: center; font-size: .9rem; }.teks-masuk a { color: var(--accent-primary); font-weight: 700; text-decoration: none; }
@media (max-width: 760px) { .halaman-daftar { grid-template-columns: 1fr; }.bagian-intro { min-height: 220px; padding: 25px; }.bagian-form { padding: 35px 24px; }.kembali { margin-bottom: 32px; } }
</style>
