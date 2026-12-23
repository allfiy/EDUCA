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

    <div class="material-reading-row">
      <span class="reading-pill"><BookOpenText :size="14" /> Materi Teks</span>
      <span class="material-duration">{{ material.duration_label }}</span>
    </div>

    <h3 class="material-title">{{ material.title }}</h3>
    <p class="material-desc">{{ material.description }}</p>

    <div v-if="material.progress_percent > 0" class="material-progress">
      <div class="progress-label">
        <span>Progress Membaca</span>
        <strong :class="{ completed: material.is_completed }">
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
        Baca Materi <ArrowRight :size="14" />
      </button>
    </div>
  </div>
</template>

<script setup>
import { Bookmark, BookOpenText, ArrowRight } from 'lucide-vue-next';

defineProps({
  material: { type: Object, required: true }
});

defineEmits(['open', 'toggle-bookmark']);
</script>

<style scoped>
.material-card { display: flex; flex-direction: column; gap: 12px; height: 100%; }
.material-top { display: flex; align-items: flex-start; justify-content: space-between; gap: 8px; }
.material-badges { display: flex; flex-wrap: wrap; gap: 6px; }
.bookmark-btn { width: 34px; height: 34px; border-radius: 10px; border: 1px solid var(--border-color); background: var(--bg-input); color: var(--text-muted); display: flex; align-items: center; justify-content: center; flex-shrink: 0; transition: all .16s ease; }
.bookmark-btn:hover, .bookmark-btn.active { color: var(--accent-primary); border-color: var(--accent-primary); background: var(--accent-primary-soft); }
.material-reading-row { display: flex; align-items: center; justify-content: space-between; gap: 8px; font-size: .78rem; }
.reading-pill { display: inline-flex; align-items: center; gap: 5px; font-weight: 600; padding: 4px 9px; border-radius: 6px; background: rgba(16,185,129,.12); color: #059669; }
.material-duration { color: var(--text-muted); }
.material-title { font-size: 1rem; font-weight: 700; line-height: 1.4; }
.material-desc { font-size: .84rem; color: var(--text-secondary); line-height: 1.55; flex: 1; }
.material-progress .progress-label { display: flex; justify-content: space-between; font-size: .75rem; margin-bottom: 5px; color: var(--text-muted); }
.material-progress strong { color: var(--accent-primary); }
.material-progress strong.completed { color: var(--accent-success); }
.material-footer { display: flex; align-items: center; justify-content: space-between; gap: 10px; padding-top: 10px; border-top: 1px solid var(--border-color); }
.material-author { font-size: .77rem; color: var(--text-muted); font-weight: 500; }
</style>
