<template>
  <div class="card card-interactive material-card">
    <div class="material-top">
      <div class="material-badges">
        <span class="badge badge-blue">{{ material.subject }}</span>
        <span class="badge badge-slate">{{ material.level }}</span>
      </div>
      <button
        type="button"
        class="bookmark-btn"
        :class="{ active: material.is_bookmarked }"
        :aria-label="material.is_bookmarked ? 'Hapus bookmark' : 'Simpan bookmark'"
        @click.stop="$emit('toggle-bookmark', material.id)"
      >
        <Bookmark :size="17" :fill="material.is_bookmarked ? 'currentColor' : 'none'" />
      </button>
    </div>

    <div class="material-format-row">
      <span class="format-pill" :class="'fmt-' + material.format.toLowerCase()">
        <FileText v-if="material.format === 'PDF'" :size="13" />
        <BookOpenCheck v-else-if="material.format === 'Rangkuman'" :size="13" />
        <PlayCircle v-else :size="13" />
        {{ material.format }}
      </span>
      <span class="material-duration">{{ material.duration_label }}</span>
    </div>

    <h3 class="material-title">{{ material.title }}</h3>
    <p class="material-desc">{{ material.description }}</p>

    <div v-if="material.progress_percent > 0" class="material-progress">
      <div style="display: flex; justify-content: space-between; font-size: 0.75rem; margin-bottom: 5px;">
        <span style="color: var(--text-muted);">Progress</span>
        <strong :style="{ color: material.is_completed ? 'var(--accent-success)' : 'var(--accent-primary)' }">
          {{ material.is_completed ? 'Selesai' : material.progress_percent + '%' }}
        </strong>
      </div>
      <div class="progress-track">
        <div class="progress-fill" :style="{ width: material.progress_percent + '%' }"></div>
      </div>
    </div>

    <div class="material-footer">
      <span class="material-author">{{ material.author_name }}</span>
      <button type="button" class="btn btn-primary btn-sm" @click="$emit('open', material)">
        Buka Materi
        <ArrowRight :size="14" />
      </button>
    </div>
  </div>
</template>

<script setup>
import { Bookmark, FileText, BookOpenCheck, PlayCircle, ArrowRight } from 'lucide-vue-next';

defineProps({
  material: { type: Object, required: true }
});

defineEmits(['open', 'toggle-bookmark']);
</script>

<style scoped>
.material-card {
  display: flex;
  flex-direction: column;
  gap: 12px;
  height: 100%;
}

.material-top {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 8px;
}

.material-badges {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
}

.bookmark-btn {
  width: 34px;
  height: 34px;
  border-radius: 10px;
  border: 1px solid var(--border-color);
  background: var(--bg-input);
  color: var(--text-muted);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  transition: all 0.16s ease;
}

.bookmark-btn:hover,
.bookmark-btn.active {
  color: var(--accent-primary);
  border-color: var(--accent-primary);
  background: var(--accent-primary-soft);
}

.material-format-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 0.78rem;
}

.format-pill {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  font-weight: 600;
  padding: 3px 9px;
  border-radius: 6px;
}

.fmt-pdf {
  background: rgba(239, 68, 68, 0.12);
  color: #ef4444;
}

.fmt-rangkuman {
  background: rgba(16, 185, 129, 0.12);
  color: #10b981;
}

.fmt-video {
  background: rgba(14, 165, 233, 0.14);
  color: #0284c7;
}

.material-duration {
  color: var(--text-muted);
}

.material-title {
  font-size: 1rem;
  font-weight: 700;
  line-height: 1.35;
}

.material-desc {
  font-size: 0.84rem;
  color: var(--text-secondary);
  line-height: 1.5;
  flex: 1;
}

.material-footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 10px;
  padding-top: 10px;
  border-top: 1px solid var(--border-color);
}

.material-author {
  font-size: 0.77rem;
  color: var(--text-muted);
  font-weight: 500;
}
</style>
