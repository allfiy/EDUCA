<template>
  <div class="forum-page">
    <div class="page-header">
      <div>
        <h2 class="page-title">Forum Diskusi Pelajar</h2>
        <p class="page-subtitle">
          Tanyakan soal yang membingungkan, bagikan pembahasan, dan berdiskusi bersama pelajar lain.
        </p>
      </div>

      <button type="button" class="btn btn-primary" @click="showAskModal = true">
        <Plus :size="17" />
        Buat Pertanyaan
      </button>
    </div>

    <div class="forum-layout">
      <!-- Left Main Column: Question List OR Question Detail -->
      <div class="forum-main">
        <!-- Question Detail View -->
        <template v-if="selectedDiscussion">
          <div class="card detail-card">
            <button type="button" class="btn btn-ghost btn-sm" style="margin-bottom: 12px;" @click="selectedDiscussionId = null">
              <ArrowLeft :size="15" />
              Kembali ke Daftar Pertanyaan
            </button>

            <div class="disc-author-row">
              <img :src="selectedDiscussion.author_avatar" :alt="selectedDiscussion.author_name" class="disc-avatar" />
              <div>
                <strong>{{ selectedDiscussion.author_name }}</strong>
                <div style="font-size: 0.78rem; color: var(--text-muted);">
                  {{ selectedDiscussion.author_level }} • {{ formatDate(selectedDiscussion.created_at) }}
                </div>
              </div>
              <span
                class="badge"
                :class="selectedDiscussion.is_solved ? 'badge-green' : 'badge-amber'"
                style="margin-left: auto;"
              >
                {{ selectedDiscussion.is_solved ? 'Sudah Terjawab' : 'Belum Terjawab' }}
              </span>
            </div>

            <h3 class="detail-title">{{ selectedDiscussion.title }}</h3>
            <p class="detail-body">{{ selectedDiscussion.body }}</p>

            <div class="disc-tags">
              <span class="badge badge-blue">{{ selectedDiscussion.subject }}</span>
              <span class="badge badge-slate">{{ selectedDiscussion.level }}</span>
              <span v-for="tag in selectedDiscussion.tags" :key="tag" class="badge badge-slate">#{{ tag }}</span>
            </div>

            <div class="detail-actions">
              <button
                type="button"
                class="btn btn-sm"
                :class="selectedDiscussion.is_liked ? 'btn-primary' : 'btn-secondary'"
                @click="store.toggleDiscussionLike(selectedDiscussion.id)"
              >
                <ThumbsUp :size="15" />
                Suka ({{ selectedDiscussion.likes_count }})
              </button>
              <span style="font-size: 0.83rem; color: var(--text-muted);">
                {{ selectedDiscussion.replies.length }} Jawaban • {{ selectedDiscussion.views_count }} Dilihat
              </span>
            </div>
          </div>

          <!-- Answers & Comments List -->
          <div class="card">
            <h4 style="font-size: 1rem; margin-bottom: 14px;">
              Jawaban &amp; Komentar ({{ selectedDiscussion.replies.length }})
            </h4>

            <div v-if="selectedDiscussion.replies.length" class="replies-list">
              <div
                v-for="rep in selectedDiscussion.replies"
                :key="rep.id"
                class="reply-item"
                :class="{ best: rep.is_best_answer }"
              >
                <div class="disc-author-row" style="margin-bottom: 8px;">
                  <img :src="rep.author_avatar" :alt="rep.author_name" class="disc-avatar-sm" />
                  <div>
                    <strong style="font-size: 0.88rem;">{{ rep.author_name }}</strong>
                    <span style="font-size: 0.76rem; color: var(--text-muted); margin-left: 6px;">
                      {{ rep.author_level }} • {{ formatDate(rep.created_at) }}
                    </span>
                  </div>
                  <span v-if="rep.is_best_answer" class="badge badge-green" style="margin-left: auto;">
                    <CheckCircle2 :size="12" /> Jawaban Terbaik
                  </span>
                </div>

                <p style="font-size: 0.9rem; line-height: 1.6;">{{ rep.body }}</p>

                <div style="margin-top: 10px;">
                  <button
                    type="button"
                    class="btn btn-ghost btn-sm"
                    :style="{ color: rep.is_liked ? 'var(--accent-primary)' : '' }"
                    @click="store.toggleReplyLike(selectedDiscussion.id, rep.id)"
                  >
                    <ThumbsUp :size="14" />
                    Membantu ({{ rep.likes_count }})
                  </button>
                </div>
              </div>
            </div>
            <div v-else class="empty-state" style="padding: 20px;">
              Belum ada jawaban. Jadilah yang pertama membantu menjawab pertanyaan ini!
            </div>

            <!-- Add Answer Form -->
            <form class="reply-form" @submit.prevent="submitReply">
              <label class="field-label" for="reply-box">Tulis Jawaban atau Komentar Kamu (+15 XP)</label>
              <textarea
                id="reply-box"
                v-model="replyText"
                class="textarea"
                placeholder="Jelaskan langkah penyelesaian atau pendapatmu secara jelas..."
                required
              ></textarea>
              <div style="display: flex; justify-content: flex-end; margin-top: 10px;">
                <button type="submit" class="btn btn-primary btn-sm">
                  <Send :size="14" />
                  Kirim Jawaban
                </button>
              </div>
            </form>
          </div>
        </template>

        <!-- Question List View -->
        <template v-else>
          <section class="card forum-filters">
            <div class="forum-filter-row">
              <div class="search-input-wrap">
                <Search :size="17" class="search-ico" />
                <input
                  v-model="searchQuery"
                  type="search"
                  class="input"
                  style="padding-left: 38px;"
                  placeholder="Cari pertanyaan atau topik diskusi..."
                />
              </div>

              <select v-model="selectedSubject" class="select" aria-label="Filter mata pelajaran">
                <option value="Semua">Semua Mata Pelajaran</option>
                <option v-for="subj in subjects" :key="subj" :value="subj">{{ subj }}</option>
              </select>
            </div>

            <div class="status-chips">
              <button
                v-for="f in statusFilters"
                :key="f.value"
                type="button"
                class="chip"
                :class="{ active: statusFilter === f.value }"
                @click="statusFilter = f.value"
              >
                {{ f.label }}
              </button>

              <button
                v-if="activeTag"
                type="button"
                class="chip active"
                @click="activeTag = ''"
              >
                #{{ activeTag }} ×
              </button>
            </div>
          </section>

          <div v-if="filteredDiscussions.length" class="discussions-list">
            <article
              v-for="d in filteredDiscussions"
              :key="d.id"
              class="card card-interactive disc-card"
              @click="openDiscussion(d)"
            >
              <div class="disc-card-head">
                <div class="disc-author-row">
                  <img :src="d.author_avatar" :alt="d.author_name" class="disc-avatar-sm" />
                  <div>
                    <strong style="font-size: 0.85rem;">{{ d.author_name }}</strong>
                    <span style="font-size: 0.76rem; color: var(--text-muted); margin-left: 6px;">
                      {{ d.author_level }} • {{ formatDate(d.created_at) }}
                    </span>
                  </div>
                </div>
                <span class="badge" :class="d.is_solved ? 'badge-green' : 'badge-amber'">
                  {{ d.is_solved ? 'Sudah Terjawab' : 'Belum Terjawab' }}
                </span>
              </div>

              <h3 class="disc-title">{{ d.title }}</h3>
              <p class="disc-excerpt">{{ d.body }}</p>

              <div class="disc-footer">
                <div class="disc-tags">
                  <span class="badge badge-blue">{{ d.subject }}</span>
                  <span v-for="tag in d.tags" :key="tag" class="badge badge-slate">#{{ tag }}</span>
                </div>

                <div class="disc-metrics">
                  <button
                    type="button"
                    class="metric-btn"
                    :class="{ liked: d.is_liked }"
                    @click.stop="store.toggleDiscussionLike(d.id)"
                  >
                    <ThumbsUp :size="14" /> {{ d.likes_count }}
                  </button>
                  <span><MessageSquare :size="14" /> {{ d.replies.length }}</span>
                  <span><Eye :size="14" /> {{ d.views_count }}</span>
                </div>
              </div>
            </article>
          </div>

          <div v-else class="card empty-state">
            Belum ada diskusi yang cocok dengan filter tersebut.
          </div>
        </template>
      </div>

      <!-- Right Sidebar: Topik Populer & Informasi Kontributor -->
      <aside class="forum-side">
        <section class="card">
          <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 12px;">
            <Flame :size="18" style="color: var(--accent-warning);" />
            <h3 style="font-size: 1rem;">Topik Diskusi Populer</h3>
          </div>
          <div class="popular-topics">
            <button
              v-for="topic in popularTopics"
              :key="topic.tag"
              type="button"
              class="topic-item"
              :class="{ active: activeTag === topic.tag }"
              @click="toggleTag(topic.tag)"
            >
              <span>#{{ topic.tag }}</span>
              <span class="badge badge-slate">{{ topic.count }} diskusi</span>
            </button>
          </div>
        </section>

        <section class="card">
          <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 12px;">
            <Trophy :size="18" style="color: var(--accent-primary);" />
            <h3 style="font-size: 1rem;">Kontributor Teraktif</h3>
          </div>
          <div class="contributors-list">
            <div v-for="(c, idx) in state.contributors" :key="c.id" class="contributor-row">
              <span class="rank-num">#{{ idx + 1 }}</span>
              <img :src="c.avatar_url" :alt="c.name" class="disc-avatar-sm" />
              <div style="flex: 1; min-width: 0;">
                <div style="font-size: 0.85rem; font-weight: 700;">{{ c.name }}</div>
                <div style="font-size: 0.74rem; color: var(--text-muted);">{{ c.answers }} jawaban • {{ c.level }}</div>
              </div>
              <span class="badge badge-blue">{{ c.xp }} XP</span>
            </div>
          </div>
        </section>
      </aside>
    </div>

    <!-- Modal Buat Pertanyaan Baru -->
    <div v-if="showAskModal" class="modal-backdrop" @click.self="showAskModal = false">
      <div class="modal-panel" style="max-width: 560px;">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px;">
          <h3>Buat Pertanyaan Baru</h3>
          <button type="button" class="icon-btn" @click="showAskModal = false"><X :size="18" /></button>
        </div>

        <form class="ask-form" @submit.prevent="submitQuestion">
          <div>
            <label class="field-label" for="ask-title">Judul Pertanyaan</label>
            <input
              id="ask-title"
              v-model="askForm.title"
              type="text"
              class="input"
              placeholder="Contoh: Cara menentukan daerah penyelesaian pertidaksamaan kuadrat"
              required
            />
          </div>

          <div class="ask-row-2">
            <div>
              <label class="field-label" for="ask-subj">Mata Pelajaran</label>
              <select id="ask-subj" v-model="askForm.subject" class="select">
                <option v-for="s in subjectOptions" :key="s" :value="s">{{ s }}</option>
              </select>
            </div>
            <div>
              <label class="field-label" for="ask-lvl">Jenjang</label>
              <select id="ask-lvl" v-model="askForm.level" class="select">
                <option value="SMA Kelas 10">SMA Kelas 10</option>
                <option value="SMA Kelas 11">SMA Kelas 11</option>
                <option value="SMA Kelas 12">SMA Kelas 12</option>
                <option value="UTBK/SNBT">UTBK/SNBT</option>
                <option value="Keterampilan Umum">Keterampilan Umum</option>
              </select>
            </div>
          </div>

          <div>
            <label class="field-label" for="ask-tags">Tag Topik (pisahkan dengan koma)</label>
            <input
              id="ask-tags"
              v-model="askForm.tagsText"
              type="text"
              class="input"
              placeholder="Kalkulus, Turunan, SNBT"
            />
          </div>

          <div>
            <label class="field-label" for="ask-body">Detail Pertanyaan</label>
            <textarea
              id="ask-body"
              v-model="askForm.body"
              class="textarea"
              placeholder="Tuliskan soal atau bagian konsep yang belum kamu pahami..."
              required
            ></textarea>
          </div>

          <div style="display: flex; justify-content: flex-end; gap: 10px;">
            <button type="button" class="btn btn-secondary" @click="showAskModal = false">Batal</button>
            <button type="submit" class="btn btn-primary">Publikasikan (+20 XP)</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue';
import { useRoute } from 'vue-router';
import {
  Plus,
  Search,
  ThumbsUp,
  MessageSquare,
  Eye,
  Flame,
  Trophy,
  ArrowLeft,
  Send,
  CheckCircle2,
  X
} from 'lucide-vue-next';
import { useEducaStore } from '@/stores/educaStore';

const route = useRoute();
const store = useEducaStore();
const { state } = store;

const searchQuery = ref('');
const selectedSubject = ref('Semua');
const statusFilter = ref('all');
const activeTag = ref('');
const selectedDiscussionId = ref(null);
const showAskModal = ref(false);
const replyText = ref('');

const subjectOptions = [
  'Matematika',
  'Fisika',
  'Kimia',
  'Biologi',
  'Bahasa Indonesia',
  'Bahasa Inggris',
  'Penalaran Umum',
  'Keterampilan Umum'
];

const statusFilters = [
  { label: 'Semua Diskusi', value: 'all' },
  { label: 'Belum Terjawab', value: 'unsolved' },
  { label: 'Sudah Terjawab', value: 'solved' },
  { label: 'Paling Ramai', value: 'popular' }
];

const askForm = reactive({
  title: '',
  subject: 'Matematika',
  level: 'UTBK/SNBT',
  tagsText: '',
  body: ''
});

const subjects = computed(() => {
  const set = new Set(state.discussions.map((d) => d.subject));
  return Array.from(set);
});

const popularTopics = computed(() => {
  const counts = new Map();
  state.discussions.forEach((d) => {
    (d.tags || []).forEach((tag) => {
      counts.set(tag, (counts.get(tag) || 0) + 1);
    });
  });
  return Array.from(counts.entries())
    .map(([tag, count]) => ({ tag, count }))
    .sort((a, b) => b.count - a.count)
    .slice(0, 6);
});

const selectedDiscussion = computed(() =>
  state.discussions.find((d) => d.id === selectedDiscussionId.value) || null
);

const filteredDiscussions = computed(() => {
  let list = state.discussions.slice();

  if (selectedSubject.value !== 'Semua') {
    list = list.filter((d) => d.subject === selectedSubject.value);
  }
  if (statusFilter.value === 'unsolved') {
    list = list.filter((d) => !d.is_solved);
  } else if (statusFilter.value === 'solved') {
    list = list.filter((d) => d.is_solved);
  } else if (statusFilter.value === 'popular') {
    list.sort((a, b) => (b.likes_count + b.replies.length * 2) - (a.likes_count + a.replies.length * 2));
  }

  if (activeTag.value) {
    list = list.filter((d) => (d.tags || []).includes(activeTag.value));
  }

  const q = searchQuery.value.trim().toLowerCase();
  if (q) {
    list = list.filter(
      (d) =>
        d.title.toLowerCase().includes(q) ||
        d.body.toLowerCase().includes(q) ||
        d.subject.toLowerCase().includes(q)
    );
  }

  return list;
});

function openDiscussion(d) {
  d.views_count += 1;
  selectedDiscussionId.value = d.id;
}

function toggleTag(tag) {
  selectedDiscussionId.value = null;
  activeTag.value = activeTag.value === tag ? '' : tag;
}

async function submitQuestion() {
  const tags = askForm.tagsText
    .split(',')
    .map((s) => s.trim().replace(/^#/, ''))
    .filter(Boolean);

  const created = await store.createDiscussion({
    title: askForm.title.trim(),
    body: askForm.body.trim(),
    subject: askForm.subject,
    level: askForm.level,
    tags
  });

  askForm.title = '';
  askForm.tagsText = '';
  askForm.body = '';
  showAskModal.value = false;
  selectedDiscussionId.value = created.id;
}

async function submitReply() {
  if (!selectedDiscussion.value || !replyText.value.trim()) return;
  await store.addDiscussionReply(selectedDiscussion.value.id, replyText.value.trim());
  replyText.value = '';
}

function formatDate(iso) {
  return new Date(iso).toLocaleDateString('id-ID', {
    day: 'numeric',
    month: 'short',
    hour: '2-digit',
    minute: '2-digit'
  });
}

onMounted(() => {
  const discId = Number(route.query.disc);
  if (discId) {
    const found = state.discussions.find((d) => d.id === discId);
    if (found) openDiscussion(found);
  }
});
</script>

<style scoped>
.forum-page {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.forum-layout {
  display: grid;
  grid-template-columns: 1.75fr 0.85fr;
  gap: 20px;
  align-items: start;
}

.forum-main,
.forum-side {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.forum-filters {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.forum-filter-row {
  display: grid;
  grid-template-columns: 1.6fr 1fr;
  gap: 12px;
}

.search-input-wrap {
  position: relative;
}

.search-ico {
  position: absolute;
  left: 13px;
  top: 50%;
  transform: translateY(-50%);
  color: var(--text-muted);
}

.status-chips {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.discussions-list {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.disc-card {
  cursor: pointer;
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.disc-card-head,
.disc-author-row {
  display: flex;
  align-items: center;
  gap: 10px;
  justify-content: space-between;
}

.disc-author-row {
  justify-content: flex-start;
}

.disc-avatar {
  width: 42px;
  height: 42px;
  border-radius: 12px;
  object-fit: cover;
}

.disc-avatar-sm {
  width: 30px;
  height: 30px;
  border-radius: 9px;
  object-fit: cover;
}

.disc-title {
  font-size: 1.05rem;
  font-weight: 700;
}

.disc-excerpt {
  font-size: 0.88rem;
  color: var(--text-secondary);
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.disc-footer {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 10px;
  padding-top: 10px;
  border-top: 1px solid var(--border-color);
}

.disc-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
}

.disc-metrics {
  display: flex;
  align-items: center;
  gap: 14px;
  font-size: 0.82rem;
  color: var(--text-muted);
}

.disc-metrics span,
.metric-btn {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  background: transparent;
  border: none;
  padding: 0;
  color: var(--text-muted);
  font-size: 0.82rem;
}

.metric-btn.liked {
  color: var(--accent-primary);
  font-weight: 700;
}

.detail-title {
  font-size: 1.3rem;
  font-weight: 800;
  margin: 14px 0 10px;
}

.detail-body {
  font-size: 0.94rem;
  line-height: 1.7;
  color: var(--text-secondary);
  margin-bottom: 14px;
}

.detail-actions {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-top: 16px;
  padding-top: 14px;
  border-top: 1px solid var(--border-color);
}

.replies-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
  margin-bottom: 18px;
}

.reply-item {
  padding: 14px;
  border-radius: var(--radius-md);
  border: 1px solid var(--border-color);
  background: var(--bg-input);
}

.reply-item.best {
  border-color: var(--accent-success);
  background: var(--accent-success-soft);
}

.popular-topics,
.contributors-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.topic-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 9px 12px;
  border-radius: var(--radius-sm);
  border: 1px solid var(--border-color);
  background: var(--bg-input);
  font-size: 0.85rem;
  font-weight: 600;
}

.topic-item.active,
.topic-item:hover {
  border-color: var(--accent-primary);
  color: var(--accent-primary);
}

.contributor-row {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 8px 10px;
  border-radius: var(--radius-sm);
  background: var(--bg-input);
}

.rank-num {
  font-family: var(--font-display);
  font-weight: 800;
  font-size: 0.85rem;
  color: var(--accent-primary);
  width: 24px;
}

.ask-form {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.ask-row-2 {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 12px;
}

@media (max-width: 980px) {
  .forum-layout {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 640px) {
  .forum-filter-row,
  .ask-row-2 {
    grid-template-columns: 1fr;
  }
}
</style>
