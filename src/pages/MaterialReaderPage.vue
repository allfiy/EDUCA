<template>
  <section class="reader-page">
    <button type="button" class="btn btn-ghost btn-sm back-button" @click="router.push('/materi')">
      <ArrowLeft :size="16" /> Kembali ke Pustaka Materi
    </button>

    <div v-if="material" class="card reader-card">
      <div class="reader-meta">
        <span class="badge badge-blue">{{ material.subject }}</span>
        <span class="badge badge-slate">{{ ['Persiapan TKA', 'TKA'].includes(material.level) ? 'Persiapan TKA' : 'Kelas 12' }}</span>
      </div>
      <h1>{{ material.title }}</h1>
      <p class="reader-description">{{ material.description }}</p>
      <div class="reader-content">{{ material.content_body || 'Isi materi belum tersedia dari server.' }}</div>
      <div class="reader-actions">
        <button type="button" class="btn btn-secondary" @click="store.toggleBookmark(material.id)">
          <Bookmark :size="16" /> {{ material.is_bookmarked ? 'Hapus Bookmark' : 'Simpan Bookmark' }}
        </button>
        <button type="button" class="btn btn-primary" @click="markComplete">
          <CheckCircle2 :size="16" /> {{ material.is_completed ? 'Materi Selesai' : 'Tandai Selesai' }}
        </button>
      </div>
    </div>

    <div v-else class="card reader-empty">
      <BookOpen :size="32" />
      <h2>Materi belum tersedia</h2>
      <p>Materi ini belum ditemukan atau belum dikirim oleh server. Silakan kembali ke pustaka materi.</p>
      <button type="button" class="btn btn-primary" @click="router.push('/materi')">Kembali ke Pustaka</button>
    </div>
  </section>
</template>

<script setup>
import { computed, onMounted } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { ArrowLeft, Bookmark, BookOpen, CheckCircle2 } from 'lucide-vue-next';
import { useEducaStore } from '@/stores/educaStore';

const route = useRoute();
const router = useRouter();
const store = useEducaStore();
const material = computed(() => store.state.materials.find((item) => String(item.id) === String(route.params.id)) || null);

onMounted(async () => {
  if (!material.value) await store.loadMaterials();
  if (material.value) store.openMaterial(material.value.id);
});

function markComplete() {
  if (material.value) store.completeMaterial(material.value.id);
}
</script>

<style scoped>
.reader-page { display: flex; flex-direction: column; gap: 16px; max-width: 980px; margin: 0 auto; width: 100%; }
.back-button { align-self: flex-start; }
.reader-card { padding: clamp(20px, 4vw, 40px); }
.reader-meta { display: flex; flex-wrap: wrap; gap: 8px; margin-bottom: 16px; }
.reader-card h1 { font-size: clamp(1.5rem, 3vw, 2.2rem); line-height: 1.25; }
.reader-description { color: var(--text-secondary); line-height: 1.7; margin-top: 12px; }
.reader-content { margin-top: 28px; padding-top: 24px; border-top: 1px solid var(--border-color); white-space: pre-wrap; overflow-wrap: anywhere; color: var(--text-primary); font-size: 1rem; line-height: 1.9; }
.reader-actions { display: flex; flex-wrap: wrap; justify-content: flex-end; gap: 10px; margin-top: 28px; }
.reader-empty { display: grid; justify-items: center; gap: 12px; padding: 48px 24px; text-align: center; }
.reader-empty p { max-width: 520px; color: var(--text-secondary); }
@media (max-width: 600px) { .reader-actions { flex-direction: column; } .reader-actions .btn { width: 100%; } }
</style>
