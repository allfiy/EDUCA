<template>
  <div v-if="material" class="modal-backdrop" @click.self="$emit('close')">
    <article class="modal-panel material-modal" role="dialog" aria-modal="true" :aria-label="material.title">
      <header class="modal-header">
        <div class="modal-heading">
          <div class="material-badges">
            <span class="badge badge-blue">{{ material.subject }}</span>
            <span class="badge badge-slate">{{ material.level }}</span>
          </div>
          <h2 class="material-title">{{ material.title }}</h2>
          <p class="material-meta">{{ material.level === 'Persiapan TKA' || material.level === 'TKA' ? 'Persiapan TKA' : 'Materi Kelas 12' }}</p>
          <p class="material-description">
            Materi tersedia dalam teks terstruktur. Klik “Buka Materi” untuk membaca isi lengkapnya.
          </p>
        </div>
        <button type="button" class="icon-btn close-btn" aria-label="Tutup materi" @click="$emit('close')">
          <X :size="18" />
        </button>
      </header>

      <section class="reading-content">
        <div class="reading-heading">
          <BookOpenText :size="20" />
          <h3>Isi Materi</h3>
        </div>
        <div class="material-content">
          Tekan tombol “Buka Materi” untuk membaca teks lengkap yang sudah dibagi per bagian.
        </div>
      </section>

      <footer class="modal-footer">
        <a
          v-if="material.pdf_url"
          class="btn btn-secondary"
          :href="material.pdf_url"
          target="_blank"
          rel="noopener"
        >
          <FileText :size="16" /> Buka PDF Sumber
        </a>
        <button type="button" class="btn btn-secondary" @click="$emit('toggle-bookmark', material.id)">
          <Bookmark :size="16" :fill="material.is_bookmarked ? 'currentColor' : 'none'" />
          {{ material.is_bookmarked ? 'Tersimpan di Bookmark' : 'Simpan Bookmark' }}
        </button>
        <button type="button" class="btn btn-primary" @click="$emit('read', material)">
          Buka Materi
        </button>
        <button
          type="button"
          class="btn"
          :class="material.is_completed ? 'btn-outline' : 'btn-secondary'"
          @click="$emit('complete', material.id)"
        >
          <CheckCircle2 :size="17" />
          {{ material.is_completed ? 'Sudah Selesai Dipelajari' : 'Tandai Selesai' }}
        </button>
      </footer>
    </article>
  </div>
</template>

<script setup>
import { X, BookOpenText, Bookmark, CheckCircle2, FileText } from 'lucide-vue-next';

defineProps({
  material: { type: Object, default: null }
});

defineEmits(['close', 'toggle-bookmark', 'complete', 'read']);
</script>

<style scoped>
.modal-header { display: flex; align-items: flex-start; justify-content: space-between; gap: 16px; margin-bottom: 18px; }
.modal-heading { min-width: 0; }
.material-badges { display: flex; flex-wrap: wrap; gap: 6px; margin-bottom: 9px; }
.material-title { font-size: 1.3rem; line-height: 1.35; }
.material-meta { font-size: .82rem; color: var(--text-muted); margin-top: 5px; }
.material-description { color: var(--text-secondary); font-size: .9rem; line-height: 1.6; margin-top: 12px; }
.close-btn { flex-shrink: 0; }
.reading-content { background: var(--bg-subtle); border: 1px solid var(--border-color); border-radius: var(--radius-md); padding: 20px; margin-bottom: 20px; }
.reading-heading { display: flex; align-items: center; gap: 9px; margin-bottom: 14px; color: var(--accent-primary); }
.reading-heading h3 { color: var(--text-primary); font-size: 1rem; }
.material-content { white-space: pre-wrap; overflow-wrap: anywhere; font-family: var(--font-sans); font-size: .92rem; line-height: 1.8; color: var(--text-primary); }
.modal-footer { display: flex; flex-wrap: wrap; justify-content: flex-end; gap: 10px; }

@media (max-width: 600px) { .reading-content { padding: 14px; } .modal-footer { justify-content: stretch; } .modal-footer .btn { flex: 1 1 100%; } }
</style>
