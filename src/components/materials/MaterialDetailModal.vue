<template>
  <div v-if="material" class="modal-backdrop" @click.self="$emit('close')">
    <div class="modal-panel material-modal">
      <div class="modal-header">
        <div>
          <div style="display: flex; flex-wrap: wrap; gap: 6px; margin-bottom: 8px;">
            <span class="badge badge-blue">{{ material.subject }}</span>
            <span class="badge badge-slate">{{ material.level }}</span>
            <span class="badge badge-amber">{{ material.format }}</span>
          </div>
          <h2 style="font-size: 1.3rem; line-height: 1.3;">{{ material.title }}</h2>
          <p style="font-size: 0.82rem; color: var(--text-muted); margin-top: 4px;">
            Oleh {{ material.author_name }} • {{ material.duration_label }}
          </p>
        </div>
        <button type="button" class="icon-btn" aria-label="Tutup" @click="$emit('close')">
          <X :size="18" />
        </button>
      </div>

      <div class="media-preview-box">
        <div v-if="material.format === 'Video'" class="preview-banner preview-video">
          <PlayCircle :size="36" />
          <div>
            <strong>Pemutar Video Pembelajaran EDUCA</strong>
            <div style="font-size: 0.82rem; opacity: 0.88;">
              Durasi {{ material.duration_label }} • Kualitas HD 1080p • Subtitle Indonesia tersedia
            </div>
          </div>
        </div>
        <div v-else-if="material.format === 'PDF'" class="preview-banner preview-pdf">
          <FileText :size="34" />
          <div>
            <strong>Dokumen Modul PDF Interaktif</strong>
            <div style="font-size: 0.82rem; opacity: 0.88;">
              {{ material.duration_label }} • Dilengkapi contoh soal &amp; pembahasan terstruktur
            </div>
          </div>
        </div>
        <div v-else class="preview-banner preview-summary">
          <BookOpenCheck :size="34" />
          <div>
            <strong>Rangkuman Konsep Cepat</strong>
            <div style="font-size: 0.82rem; opacity: 0.88;">
              {{ material.duration_label }} • Disusun untuk review singkat sebelum ujian
            </div>
          </div>
        </div>
      </div>

      <div class="material-body-box">
        <h4>Ringkasan &amp; Poin Inti Materi</h4>
        <pre class="material-pre">{{ material.content_body }}</pre>
      </div>

      <div class="modal-footer">
        <button
          type="button"
          class="btn btn-secondary"
          @click="$emit('toggle-bookmark', material.id)"
        >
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
      </div>
    </div>
  </div>
</template>

<script setup>
import { X, PlayCircle, FileText, BookOpenCheck, Bookmark, CheckCircle2 } from 'lucide-vue-next';

defineProps({
  material: { type: Object, default: null }
});

defineEmits(['close', 'toggle-bookmark', 'complete']);
</script>

<style scoped>
.modal-header {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 16px;
  margin-bottom: 18px;
}

.media-preview-box {
  margin-bottom: 18px;
}

.preview-banner {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 16px 18px;
  border-radius: var(--radius-md);
  color: #ffffff;
}

.preview-video {
  background: linear-gradient(135deg, #0f172a, #0284c7);
}

.preview-pdf {
  background: linear-gradient(135deg, #1e293b, #2563eb);
}

.preview-summary {
  background: linear-gradient(135deg, #064e3b, #059669);
}

.material-body-box {
  background: var(--bg-subtle);
  border: 1px solid var(--border-color);
  border-radius: var(--radius-md);
  padding: 18px;
  margin-bottom: 20px;
}

.material-body-box h4 {
  font-size: 0.92rem;
  margin-bottom: 10px;
}

.material-pre {
  white-space: pre-wrap;
  font-family: var(--font-sans);
  font-size: 0.9rem;
  line-height: 1.68;
  color: var(--text-primary);
  margin: 0;
}

.modal-footer {
  display: flex;
  flex-wrap: wrap;
  justify-content: flex-end;
  gap: 10px;
}
</style>
