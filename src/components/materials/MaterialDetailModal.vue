<template>
  <div v-if="material" class="modal-backdrop" @click.self="$emit('close')">
    <article class="modal-panel material-modal" role="dialog" aria-modal="true" :aria-label="material.title">
      <header class="modal-header">
        <div class="modal-heading">
          <div class="material-badges">
            <span class="badge badge-blue">{{ material.subject }}</span>
            <span class="badge badge-slate">{{ material.level }}</span>
            <span class="badge badge-green">Materi Teks</span>
          </div>
          <h2 class="material-title">{{ material.title }}</h2>
          <p class="material-meta">Oleh {{ material.author_name }} • {{ material.duration_label }}</p>
          <p class="material-description">{{ material.description }}</p>
        </div>
        <button type="button" class="icon-btn close-btn" aria-label="Tutup materi" @click="$emit('close')">
          <X :size="18" />
        </button>
      </header>

      <section class="reading-content">
        <div class="reading-heading">
          <BookOpenText :size="20" />
          <h3>Materi Pembelajaran</h3>
        </div>
        <div class="material-content">{{ material.content_body || 'Konten materi belum tersedia.' }}</div>
      </section>

      <footer class="modal-footer">
        <a v-if="material.pdf_url" :href="material.pdf_url" target="_blank" rel="noopener" class="btn btn-secondary">
          <FileText :size="16" /> Buka PDF
        </a>
        <span v-else class="pdf-kosong">PDF belum tersedia</span>
        <button type="button" class="btn btn-secondary" @click="$emit('toggle-bookmark', material.id)">
          <Bookmark :size="16" :fill="material.is_bookmarked ? 'currentColor' : 'none'" />
          {{ material.is_bookmarked ? 'Tersimpan di Bookmark' : 'Simpan Bookmark' }}
        </button>
        <button
          type="button"
          class="btn"
          :class="material.is_completed ? 'btn-outline' : 'btn-primary'"
          @click="$emit('complete', material.id)"
        >
          <CheckCircle2 :size="17" />
          {{ material.is_completed ? 'Sudah Selesai Dipelajari' : 'Tandai Selesai (+40 XP)' }}
        </button>
      </footer>
    </article>
  </div>
</template>

<script setup>
import { X, BookOpenText, Bookmark, FileText, CheckCircle2 } from 'lucide-vue-next';

defineProps({
  material: { type: Object, default: null }
});

defineEmits(['close', 'toggle-bookmark', 'complete']);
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
.pdf-kosong { align-self: center; font-size: .85rem; color: var(--text-muted); }
@media (max-width: 600px) { .reading-content { padding: 14px; } .modal-footer { justify-content: stretch; } .modal-footer .btn { flex: 1 1 100%; } }
</style>
