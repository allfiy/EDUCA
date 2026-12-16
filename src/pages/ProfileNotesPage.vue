<template>
  <div class="profile-notes-page">
    <div class="page-header">
      <div>
        <h2 class="page-title">Profil &amp; Catatan Belajar</h2>
        <p class="page-subtitle">
          Kelola identitas akademik, target belajar, preferensi tema, serta catatan pribadimu.
        </p>
      </div>

      <div class="tab-switcher">
        <button
          type="button"
          class="chip"
          :class="{ active: activeSection === 'all' }"
          @click="activeSection = 'all'"
        >
          Semua
        </button>
        <button
          type="button"
          class="chip"
          :class="{ active: activeSection === 'profile' }"
          @click="activeSection = 'profile'"
        >
          Profil &amp; Pengaturan
        </button>
        <button
          type="button"
          class="chip"
          :class="{ active: activeSection === 'notes' }"
          @click="activeSection = 'notes'"
        >
          Catatan Belajar ({{ state.notes.length }})
        </button>
      </div>
    </div>

    <!-- Top Identity Summary Banner -->
    <section v-if="activeSection !== 'notes'" class="card identity-card">
      <div class="identity-left">
        <img :src="state.user.avatar_url" :alt="state.user.name" class="profile-avatar-lg" />
        <div>
          <div style="display: flex; flex-wrap: wrap; align-items: center; gap: 8px;">
            <h3 style="font-size: 1.35rem;">{{ state.user.name }}</h3>
            <span class="badge badge-blue">{{ state.user.education_level }}</span>
            <span class="badge badge-amber">{{ state.user.total_xp }} XP</span>
          </div>
          <p style="font-size: 0.88rem; color: var(--text-secondary); margin-top: 4px;">
            {{ state.user.email }} • @{{ state.user.username }}
          </p>
          <p style="font-size: 0.85rem; color: var(--text-muted); margin-top: 4px;">
            Target Belajar: <strong>{{ state.user.target_goal }}</strong>
          </p>
        </div>
      </div>

      <div class="account-meta-box">
        <div>
          <span>Lintasan Belajar</span>
          <strong>{{ state.user.study_track }}</strong>
        </div>
        <div>
          <span>Target Harian / Pekanan</span>
          <strong>{{ state.user.daily_target_minutes }} mnt/hari • {{ state.user.weekly_quiz_target }} paket/pekan</strong>
        </div>
        <div>
          <span>Koneksi Penyimpanan</span>
          <strong :style="{ color: state.backendConnected ? 'var(--accent-success)' : 'var(--accent-primary)' }">
            {{ state.backendConnected ? 'Terhubung PHP Native & MySQL' : 'Mode Lokal (Siap Sinkron PHP/MySQL)' }}
          </strong>
        </div>
      </div>
    </section>

    <!-- Profile Edit, Account Settings & Theme Preferences -->
    <section v-if="activeSection !== 'notes'" class="profile-grid">
      <form class="card form-card" @submit.prevent="saveProfile">
        <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 14px;">
          <UserCog :size="18" style="color: var(--accent-primary);" />
          <h3>Edit Profil &amp; Target Belajar</h3>
        </div>

        <div class="avatar-picker">
          <span class="field-label" style="margin-bottom: 6px;">Pilih Foto Profil</span>
          <div class="avatar-options">
            <button
              v-for="av in avatarPresets"
              :key="av"
              type="button"
              class="avatar-choice"
              :class="{ active: profileForm.avatar_url === av }"
              @click="profileForm.avatar_url = av"
            >
              <img :src="av" alt="Avatar pilihan" />
            </button>
          </div>
        </div>

        <div class="form-row-2">
          <div>
            <label class="field-label" for="prof-name">Nama Lengkap</label>
            <input id="prof-name" v-model="profileForm.name" type="text" class="input" required />
          </div>
          <div>
            <label class="field-label" for="prof-email">Email</label>
            <input id="prof-email" v-model="profileForm.email" type="email" class="input" required />
          </div>
        </div>

        <div class="form-row-2">
          <div>
            <label class="field-label" for="prof-level">Jenjang Pendidikan</label>
            <select id="prof-level" v-model="profileForm.education_level" class="select">
              <option value="SMA Kelas 10">SMA Kelas 10</option>
              <option value="SMA Kelas 11">SMA Kelas 11</option>
              <option value="SMA Kelas 12">SMA Kelas 12</option>
              <option value="Gap Year / Alumni">Gap Year / Alumni</option>
            </select>
          </div>
          <div>
            <label class="field-label" for="prof-track">Fokus / Peminatan</label>
            <input id="prof-track" v-model="profileForm.study_track" type="text" class="input" />
          </div>
        </div>

        <div>
          <label class="field-label" for="prof-goal">Target Belajar &amp; Impian Akademik</label>
          <input id="prof-goal" v-model="profileForm.target_goal" type="text" class="input" />
        </div>

        <div class="form-row-2">
          <div>
            <label class="field-label" for="prof-daily">Target Harian (Menit)</label>
            <input id="prof-daily" v-model.number="profileForm.daily_target_minutes" type="number" min="15" max="360" class="input" />
          </div>
          <div>
            <label class="field-label" for="prof-weekly">Target Latihan Pekanan (Paket)</label>
            <input id="prof-weekly" v-model.number="profileForm.weekly_quiz_target" type="number" min="1" max="30" class="input" />
          </div>
        </div>

        <div style="display: flex; justify-content: flex-end;">
          <button type="submit" class="btn btn-primary">
            <Save :size="16" />
            Simpan Profil
          </button>
        </div>
      </form>

      <div class="settings-col">
        <!-- Preferensi Tema -->
        <section class="card">
          <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 12px;">
            <Palette :size="18" style="color: var(--accent-primary);" />
            <h3>Preferensi Tema</h3>
          </div>
          <div class="theme-cards">
            <button
              type="button"
              class="theme-option"
              :class="{ active: state.user.theme_preference === 'light' }"
              @click="store.setTheme('light')"
            >
              <Sun :size="20" />
              <div>
                <strong>Clean Academic Light</strong>
                <span>Latar terang bersih dengan sidebar navy</span>
              </div>
            </button>

            <button
              type="button"
              class="theme-option"
              :class="{ active: state.user.theme_preference === 'dark' }"
              @click="store.setTheme('dark')"
            >
              <Moon :size="20" />
              <div>
                <strong>Dark Navy Scholastic</strong>
                <span>Nuansa navy gelap nyaman untuk belajar malam</span>
              </div>
            </button>
          </div>
        </section>

        <!-- Pengaturan Akun -->
        <section class="card">
          <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 12px;">
            <ShieldCheck :size="18" style="color: var(--accent-primary);" />
            <h3>Pengaturan Akun</h3>
          </div>

          <div class="settings-toggles">
            <label class="toggle-row">
              <div>
                <strong>Pengingat Target Harian</strong>
                <span>Notifikasi jika target belajar harian belum tercapai</span>
              </div>
              <input v-model="profileForm.notify_daily" type="checkbox" @change="saveAccountSettings" />
            </label>

            <label class="toggle-row">
              <div>
                <strong>Notifikasi Balasan Forum</strong>
                <span>Pemberitahuan saat ada jawaban baru di diskusimu</span>
              </div>
              <input v-model="profileForm.notify_forum" type="checkbox" @change="saveAccountSettings" />
            </label>
          </div>
        </section>
      </div>
    </section>

    <!-- Catatan Belajar Pribadi Section -->
    <section v-if="activeSection !== 'profile'" class="card notes-section">
      <div class="notes-header">
        <div>
          <h3>Catatan Belajar Pribadi</h3>
          <p class="section-desc">
            Catat rumus, poin penting, dan rangkuman per mata pelajaran (tersimpan ke database).
          </p>
        </div>

        <button type="button" class="btn btn-primary" @click="openNewNote">
          <Plus :size="16" />
          Buat Catatan Baru
        </button>
      </div>

      <!-- Filter by Subject & Search -->
      <div class="notes-controls">
        <div class="notes-subject-chips">
          <button
            type="button"
            class="chip"
            :class="{ active: selectedNoteSubject === 'Semua' }"
            @click="selectedNoteSubject = 'Semua'"
          >
            Semua Mapel ({{ state.notes.length }})
          </button>
          <button
            v-for="subj in noteSubjects"
            :key="subj"
            type="button"
            class="chip"
            :class="{ active: selectedNoteSubject === subj }"
            @click="selectedNoteSubject = subj"
          >
            {{ subj }} ({{ countBySubject(subj) }})
          </button>
        </div>

        <div class="notes-search">
          <input
            v-model="noteSearch"
            type="search"
            class="input"
            placeholder="Cari catatan..."
          />
        </div>
      </div>

      <!-- Grouped Notes Display -->
      <div v-if="groupedNotes.length" class="notes-groups">
        <div v-for="group in groupedNotes" :key="group.subject" class="note-group">
          <div class="group-title-bar">
            <span class="badge badge-blue">{{ group.subject }}</span>
            <span style="font-size: 0.78rem; color: var(--text-muted);">{{ group.items.length }} catatan</span>
          </div>

          <div class="notes-grid">
            <article v-for="note in group.items" :key="note.id" class="note-card">
              <div class="note-card-top">
                <h4>{{ note.title }}</h4>
                <div class="note-actions">
                  <button type="button" class="icon-btn" style="width: 32px; height: 32px;" title="Edit catatan" @click="editNote(note)">
                    <Pencil :size="14" />
                  </button>
                  <button type="button" class="icon-btn" style="width: 32px; height: 32px; color: var(--accent-danger);" title="Hapus catatan" @click="confirmDeleteNote(note)">
                    <Trash2 :size="14" />
                  </button>
                </div>
              </div>
              <pre class="note-content">{{ note.content }}</pre>
              <div class="note-date">Diperbarui {{ formatDate(note.updated_at) }}</div>
            </article>
          </div>
        </div>
      </div>

      <div v-else class="empty-state">
        Belum ada catatan pada kategori ini. Klik "Buat Catatan Baru" untuk mulai mencatat.
      </div>
    </section>

    <!-- Create / Edit Note Modal -->
    <div v-if="showNoteModal" class="modal-backdrop" @click.self="showNoteModal = false">
      <div class="modal-panel" style="max-width: 540px;">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 14px;">
          <h3>{{ editingNoteId ? 'Edit Catatan Belajar' : 'Buat Catatan Belajar Baru' }}</h3>
          <button type="button" class="icon-btn" @click="showNoteModal = false"><X :size="18" /></button>
        </div>

        <form class="form-card" @submit.prevent="submitNote">
          <div>
            <label class="field-label" for="note-title">Judul Catatan</label>
            <input
              id="note-title"
              v-model="noteForm.title"
              type="text"
              class="input"
              placeholder="Contoh: Rumus Cepat Integral Parsial"
              required
            />
          </div>

          <div>
            <label class="field-label" for="note-subject">Mata Pelajaran</label>
            <select id="note-subject" v-model="noteForm.subject" class="select">
              <option v-for="s in allSubjects" :key="s" :value="s">{{ s }}</option>
            </select>
          </div>

          <div>
            <label class="field-label" for="note-content">Isi Catatan</label>
            <textarea
              id="note-content"
              v-model="noteForm.content"
              class="textarea"
              style="min-height: 150px;"
              placeholder="Tuliskan rangkuman materi, rumus, atau catatan penting..."
              required
            ></textarea>
          </div>

          <div style="display: flex; justify-content: flex-end; gap: 10px;">
            <button type="button" class="btn btn-secondary" @click="showNoteModal = false">Batal</button>
            <button type="submit" class="btn btn-primary">
              {{ editingNoteId ? 'Simpan Perubahan' : 'Simpan Catatan' }}
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted, watch } from 'vue';
import { useRoute } from 'vue-router';
import {
  UserCog,
  Save,
  Palette,
  Sun,
  Moon,
  ShieldCheck,
  Plus,
  Pencil,
  Trash2,
  X
} from 'lucide-vue-next';
import { useEducaStore } from '@/stores/educaStore';

const route = useRoute();
const store = useEducaStore();
const { state } = store;

const activeSection = ref('all');
const selectedNoteSubject = ref('Semua');
const noteSearch = ref('');
const showNoteModal = ref(false);
const editingNoteId = ref(null);

const avatarPresets = [
  'https://api.dicebear.com/9.x/avataaars/svg?seed=RafiPratama&backgroundColor=b6e3f4',
  'https://api.dicebear.com/9.x/avataaars/svg?seed=NadiaKusuma&backgroundColor=ffd5dc',
  'https://api.dicebear.com/9.x/avataaars/svg?seed=BagasWijaya&backgroundColor=c0aede',
  'https://api.dicebear.com/9.x/avataaars/svg?seed=AuliaRahma&backgroundColor=d1d4f9',
  'https://api.dicebear.com/9.x/avataaars/svg?seed=EducaScholar&backgroundColor=c1f4c5'
];

const allSubjects = [
  'Matematika',
  'Fisika',
  'Kimia',
  'Biologi',
  'Bahasa Indonesia',
  'Bahasa Inggris',
  'Penalaran Umum',
  'Keterampilan Umum'
];

const profileForm = reactive({
  name: state.user.name,
  email: state.user.email,
  avatar_url: state.user.avatar_url,
  education_level: state.user.education_level,
  study_track: state.user.study_track,
  target_goal: state.user.target_goal,
  daily_target_minutes: state.user.daily_target_minutes,
  weekly_quiz_target: state.user.weekly_quiz_target,
  notify_daily: state.user.notify_daily,
  notify_forum: state.user.notify_forum
});

const noteForm = reactive({
  title: '',
  subject: 'Matematika',
  content: ''
});

const noteSubjects = computed(() => {
  const set = new Set(state.notes.map((n) => n.subject));
  return Array.from(set);
});

function countBySubject(subj) {
  return state.notes.filter((n) => n.subject === subj).length;
}

const groupedNotes = computed(() => {
  const q = noteSearch.value.trim().toLowerCase();
  const filtered = state.notes.filter((n) => {
    if (selectedNoteSubject.value !== 'Semua' && n.subject !== selectedNoteSubject.value) {
      return false;
    }
    if (q && !n.title.toLowerCase().includes(q) && !n.content.toLowerCase().includes(q)) {
      return false;
    }
    return true;
  });

  const groups = new Map();
  filtered.forEach((n) => {
    if (!groups.has(n.subject)) groups.set(n.subject, []);
    groups.get(n.subject).push(n);
  });

  return Array.from(groups.entries()).map(([subject, items]) => ({ subject, items }));
});

async function saveProfile() {
  await store.updateUserProfile({
    name: profileForm.name.trim(),
    email: profileForm.email.trim(),
    avatar_url: profileForm.avatar_url,
    education_level: profileForm.education_level,
    study_track: profileForm.study_track.trim(),
    target_goal: profileForm.target_goal.trim(),
    daily_target_minutes: Number(profileForm.daily_target_minutes) || 90,
    weekly_quiz_target: Number(profileForm.weekly_quiz_target) || 5
  });
}

async function saveAccountSettings() {
  await store.updateUserProfile({
    notify_daily: profileForm.notify_daily,
    notify_forum: profileForm.notify_forum
  });
}

function openNewNote() {
  editingNoteId.value = null;
  noteForm.title = '';
  noteForm.subject = 'Matematika';
  noteForm.content = '';
  showNoteModal.value = true;
}

function editNote(note) {
  editingNoteId.value = note.id;
  noteForm.title = note.title;
  noteForm.subject = note.subject;
  noteForm.content = note.content;
  showNoteModal.value = true;
}

async function submitNote() {
  if (editingNoteId.value) {
    await store.updateNote(editingNoteId.value, {
      title: noteForm.title.trim(),
      subject: noteForm.subject,
      content: noteForm.content.trim()
    });
  } else {
    await store.addNote({
      title: noteForm.title.trim(),
      subject: noteForm.subject,
      content: noteForm.content.trim()
    });
  }
  showNoteModal.value = false;
}

async function confirmDeleteNote(note) {
  await store.deleteNote(note.id);
}

function formatDate(iso) {
  return new Date(iso).toLocaleDateString('id-ID', {
    day: 'numeric',
    month: 'short',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  });
}

function checkTabQuery() {
  if (route.query.tab === 'notes') activeSection.value = 'notes';
}

onMounted(checkTabQuery);
watch(() => route.query.tab, checkTabQuery);
</script>

<style scoped>
.profile-notes-page {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.tab-switcher {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.identity-card {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
}

.identity-left {
  display: flex;
  align-items: center;
  gap: 16px;
}

.profile-avatar-lg {
  width: 72px;
  height: 72px;
  border-radius: 18px;
  object-fit: cover;
  border: 2px solid var(--accent-primary);
}

.account-meta-box {
  display: grid;
  grid-template-columns: repeat(3, minmax(150px, 1fr));
  gap: 14px;
  background: var(--bg-input);
  border: 1px solid var(--border-color);
  border-radius: var(--radius-md);
  padding: 14px 16px;
}

.account-meta-box > div {
  display: flex;
  flex-direction: column;
  gap: 3px;
}

.account-meta-box span {
  font-size: 0.75rem;
  color: var(--text-muted);
}

.account-meta-box strong {
  font-size: 0.85rem;
}

.profile-grid {
  display: grid;
  grid-template-columns: 1.45fr 1fr;
  gap: 20px;
  align-items: start;
}

.form-card {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.form-row-2 {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 12px;
}

.avatar-options {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.avatar-choice {
  width: 48px;
  height: 48px;
  padding: 2px;
  border-radius: 12px;
  border: 2px solid var(--border-color);
  background: var(--bg-input);
}

.avatar-choice.active {
  border-color: var(--accent-primary);
}

.avatar-choice img {
  width: 100%;
  height: 100%;
  border-radius: 9px;
}

.settings-col {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.theme-cards {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.theme-option {
  display: flex;
  align-items: center;
  gap: 12px;
  text-align: left;
  padding: 12px 14px;
  border-radius: var(--radius-md);
  border: 1px solid var(--border-color);
  background: var(--bg-input);
}

.theme-option.active {
  border-color: var(--accent-primary);
  background: var(--accent-primary-soft);
}

.theme-option strong {
  display: block;
  font-size: 0.9rem;
}

.theme-option span {
  font-size: 0.78rem;
  color: var(--text-muted);
}

.settings-toggles {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.toggle-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  padding: 10px 12px;
  border-radius: var(--radius-md);
  background: var(--bg-input);
  border: 1px solid var(--border-color);
  cursor: pointer;
}

.toggle-row strong {
  display: block;
  font-size: 0.86rem;
}

.toggle-row span {
  font-size: 0.76rem;
  color: var(--text-muted);
}

.toggle-row input {
  width: 18px;
  height: 18px;
  accent-color: var(--accent-primary);
}

.notes-header {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  margin-bottom: 16px;
}

.section-desc {
  font-size: 0.82rem;
  color: var(--text-muted);
  margin-top: 2px;
}

.notes-controls {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  margin-bottom: 18px;
}

.notes-subject-chips {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.notes-search {
  min-width: 240px;
}

.notes-groups {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.group-title-bar {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 10px;
}

.notes-grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 14px;
}

.note-card {
  background: var(--bg-input);
  border: 1px solid var(--border-color);
  border-radius: var(--radius-md);
  padding: 14px;
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.note-card-top {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 8px;
}

.note-card-top h4 {
  font-size: 0.95rem;
  font-weight: 700;
}

.note-actions {
  display: flex;
  gap: 6px;
}

.note-content {
  white-space: pre-wrap;
  font-family: var(--font-sans);
  font-size: 0.84rem;
  color: var(--text-secondary);
  line-height: 1.55;
  flex: 1;
  margin: 0;
}

.note-date {
  font-size: 0.74rem;
  color: var(--text-muted);
  padding-top: 8px;
  border-top: 1px solid var(--border-color);
}

@media (max-width: 1040px) {
  .profile-grid,
  .account-meta-box {
    grid-template-columns: 1fr;
  }
  .notes-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 640px) {
  .form-row-2,
  .notes-grid {
    grid-template-columns: 1fr;
  }
}
</style>
