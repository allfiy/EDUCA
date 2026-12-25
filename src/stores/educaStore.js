import { reactive, computed } from 'vue';
import { loadLocalState, saveLocalState, educaApi } from '@/services/api';

const initialState = loadLocalState();

const state = reactive({
  ...initialState,
  backendConnected: false,
  isLoggedIn: false,
  toasts: []
});

function persist() {
  saveLocalState({
    user: state.user,
    weeklySchedule: state.weeklySchedule,
    materials: state.materials,
    practicePackages: state.practicePackages,
    questionsByPackage: state.questionsByPackage,
    quizAttempts: state.quizAttempts,
    discussions: state.discussions,
    contributors: state.contributors,
    notes: state.notes,
    notifications: state.notifications
  });
}

export function applyTheme(theme) {
  const valid = theme === 'dark' ? 'dark' : 'light';
  document.documentElement.setAttribute('data-theme', valid);
}

applyTheme(state.user.theme_preference);

export function useEducaStore() {
  function showToast(message) {
    const id = Date.now() + Math.random();
    state.toasts.push({ id, message });
    setTimeout(() => {
      const idx = state.toasts.findIndex((t) => t.id === id);
      if (idx !== -1) state.toasts.splice(idx, 1);
    }, 3200);
  }

  async function initBackendCheck() {
    state.backendConnected = await educaApi.checkBackendHealth();
    if (!state.backendConnected) return;
    const [user] = await Promise.all([educaApi.getMe(), loadMaterials()]);
    if (user) setLoggedInUser(user);
  }

  function setLoggedInUser({ id, name, email }) {
    if (state.user.email !== email) {
      state.user.avatar_url = `https://api.dicebear.com/9.x/avataaars/svg?seed=${encodeURIComponent(name)}`;
      state.user.username = email.split('@')[0];
    }
    Object.assign(state.user, { id, name, email });
    state.isLoggedIn = true;
    persist();
  }

  async function login(email, kataSandi) {
    setLoggedInUser(await educaApi.login(email, kataSandi));
  }

  async function register(nama, email, kataSandi) {
    setLoggedInUser(await educaApi.register(nama, email, kataSandi));
  }

  async function logout() {
    await educaApi.logout();
    state.isLoggedIn = false;
  }

  // Mengganti materi contoh dengan materi dari database.
  // Progres dan bookmark belum punya tabel, jadi masih disimpan di browser.
  async function loadMaterials() {
    const materials = await educaApi.getMaterials();
    if (!materials) return;
    state.materials = materials.map((m, index) => {
      const lama = state.materials.find((x) => x.id === m.id && x.title === m.title);
      return {
        ...m,
        format: 'Teks',
        is_recommended: index < 4,
        is_bookmarked: lama?.is_bookmarked ?? false,
        progress_percent: lama?.progress_percent ?? 0,
        is_completed: lama?.is_completed ?? false,
        last_opened_at: lama?.last_opened_at ?? null
      };
    });
    persist();
  }

  async function toggleTheme() {
    const next = state.user.theme_preference === 'dark' ? 'light' : 'dark';
    state.user.theme_preference = next;
    applyTheme(next);
    persist();
    await educaApi.updateUser({ theme_preference: next });
    showToast(next === 'dark' ? 'Tema Dark Navy Scholastic diaktifkan' : 'Tema Clean Academic Light diaktifkan');
  }

  async function setTheme(theme) {
    state.user.theme_preference = theme === 'dark' ? 'dark' : 'light';
    applyTheme(state.user.theme_preference);
    persist();
    await educaApi.updateUser({ theme_preference: state.user.theme_preference });
  }

  async function updateUserProfile(updates) {
    Object.assign(state.user, updates);
    if (updates.theme_preference) {
      applyTheme(updates.theme_preference);
    }
    persist();
    await educaApi.updateUser(updates);
    showToast('Profil & pengaturan akun berhasil disimpan');
  }

  async function toggleScheduleItem(scheduleId) {
    const item = state.weeklySchedule.find((s) => s.id === scheduleId);
    if (!item) return;
    item.is_completed = !item.is_completed;
    if (item.is_completed) {
      state.user.total_xp += 25;
      state.user.daily_completed_minutes = Math.min(
        state.user.daily_target_minutes + 60,
        state.user.daily_completed_minutes + 20
      );
      showToast(`Jadwal "${item.topic}" selesai! +25 XP`);
    }
    persist();
    await educaApi.toggleSchedule(scheduleId);
  }

  async function openMaterial(materialId) {
    const mat = state.materials.find((m) => m.id === materialId);
    if (!mat) return;
    mat.last_opened_at = new Date().toISOString();
    if (mat.progress_percent === 0) {
      mat.progress_percent = 35;
    }
    persist();
    await educaApi.openMaterial(materialId, false);
  }

  async function completeMaterial(materialId) {
    const mat = state.materials.find((m) => m.id === materialId);
    if (!mat) return;
    const wasCompleted = mat.is_completed;
    mat.is_completed = true;
    mat.progress_percent = 100;
    mat.last_opened_at = new Date().toISOString();
    if (!wasCompleted) {
      state.user.total_xp += 40;
      state.user.daily_completed_minutes += 15;
      showToast(`Materi "${mat.title}" ditandai selesai! +40 XP`);
    } else {
      showToast('Materi sudah ditandai selesai');
    }
    persist();
    await educaApi.openMaterial(materialId, true);
  }

  async function toggleBookmark(materialId) {
    const mat = state.materials.find((m) => m.id === materialId);
    if (!mat) return;
    mat.is_bookmarked = !mat.is_bookmarked;
    persist();
    await educaApi.toggleBookmark(materialId);
    showToast(mat.is_bookmarked ? 'Ditambahkan ke Bookmark' : 'Dihapus dari Bookmark');
  }

  async function submitQuizAttempt({ packageId, answers, flagged, durationSeconds }) {
    const pkg = state.practicePackages.find((p) => p.id === packageId);
    const questions = state.questionsByPackage[packageId] || [];
    let correct = 0;
    let wrong = 0;
    let blank = 0;

    questions.forEach((q) => {
      const sel = answers[q.id];
      if (!sel) blank += 1;
      else if (sel === q.correct_option) correct += 1;
      else wrong += 1;
    });

    const total = questions.length || 1;
    const accuracy = Math.round((correct / total) * 100);
    const score = accuracy;
    const xpEarned = Math.max(25, Math.round(correct * 14));

    const attempt = {
      id: Date.now(),
      package_id: packageId,
      package_title: pkg?.title || 'Paket Latihan',
      jenjang: pkg?.jenjang || 'Persiapan TKA',
      subject_group: pkg?.subject_group || 'Umum',
      difficulty: pkg?.difficulty || 'Sedang',
      score,
      accuracy,
      correct_count: correct,
      wrong_count: wrong,
      blank_count: blank,
      duration_seconds: durationSeconds,
      xp_earned: xpEarned,
      completed_at: new Date().toISOString(),
      answers: { ...answers },
      flagged: { ...flagged }
    };

    state.quizAttempts.unshift(attempt);
    state.user.total_xp += xpEarned;
    state.user.daily_completed_minutes += Math.max(10, Math.round(durationSeconds / 60));
    persist();

    await educaApi.submitAttempt({
      package_id: packageId,
      answers,
      flagged,
      duration_seconds: durationSeconds
    });

    showToast(`Simulasi selesai! Skor ${score} (+${xpEarned} XP)`);
    return attempt;
  }

  async function createDiscussion({ title, body, subject, level, tags }) {
    const newDisc = {
      id: Date.now(),
      user_id: state.user.id,
      author_name: state.user.name,
      author_avatar: state.user.avatar_url,
      author_level: state.user.education_level,
      author_xp: state.user.total_xp,
      title,
      body,
      subject,
      level,
      tags: tags.length ? tags : [subject],
      likes_count: 0,
      is_liked: false,
      views_count: 1,
      is_solved: false,
      created_at: new Date().toISOString(),
      replies: []
    };
    state.discussions.unshift(newDisc);
    state.user.total_xp += 20;
    persist();
    await educaApi.createDiscussion({ title, body, subject, level, tags });
    showToast('Pertanyaan berhasil dipublikasikan! +20 XP');
    return newDisc;
  }

  async function addDiscussionReply(discussionId, body) {
    const disc = state.discussions.find((d) => d.id === discussionId);
    if (!disc) return;
    const reply = {
      id: Date.now(),
      user_id: state.user.id,
      author_name: state.user.name,
      author_avatar: state.user.avatar_url,
      author_level: state.user.education_level,
      body,
      likes_count: 0,
      is_liked: false,
      is_best_answer: false,
      created_at: new Date().toISOString()
    };
    disc.replies.push(reply);
    disc.is_solved = true;
    state.user.total_xp += 15;
    persist();
    await educaApi.replyDiscussion(discussionId, { body });
    showToast('Jawaban terkirim! +15 XP');
  }

  async function toggleDiscussionLike(discussionId) {
    const disc = state.discussions.find((d) => d.id === discussionId);
    if (!disc) return;
    disc.is_liked = !disc.is_liked;
    disc.likes_count += disc.is_liked ? 1 : -1;
    persist();
    await educaApi.toggleDiscussionLike(discussionId);
  }

  function toggleReplyLike(discussionId, replyId) {
    const disc = state.discussions.find((d) => d.id === discussionId);
    if (!disc) return;
    const rep = disc.replies.find((r) => r.id === replyId);
    if (!rep) return;
    rep.is_liked = !rep.is_liked;
    rep.likes_count += rep.is_liked ? 1 : -1;
    persist();
  }

  async function addNote({ title, subject, content }) {
    const now = new Date().toISOString();
    const note = {
      id: Date.now(),
      title,
      subject,
      content,
      created_at: now,
      updated_at: now
    };
    state.notes.unshift(note);
    persist();
    await educaApi.createNote({ title, subject, content });
    showToast('Catatan belajar berhasil disimpan');
    return note;
  }

  async function updateNote(noteId, { title, subject, content }) {
    const note = state.notes.find((n) => n.id === noteId);
    if (!note) return;
    note.title = title;
    note.subject = subject;
    note.content = content;
    note.updated_at = new Date().toISOString();
    persist();
    await educaApi.updateNote(noteId, { title, subject, content });
    showToast('Catatan berhasil diperbarui');
  }

  async function deleteNote(noteId) {
    const idx = state.notes.findIndex((n) => n.id === noteId);
    if (idx === -1) return;
    state.notes.splice(idx, 1);
    persist();
    await educaApi.deleteNote(noteId);
    showToast('Catatan dihapus');
  }

  async function markAllNotificationsRead() {
    state.notifications.forEach((n) => {
      n.is_read = true;
    });
    persist();
    await educaApi.markNotificationsRead();
  }

  const unreadNotificationsCount = computed(
    () => state.notifications.filter((n) => !n.is_read).length
  );

  const stats = computed(() => {
    const materialsCompleted = state.materials.filter((m) => m.is_completed).length;
    const quizzesCompleted = state.quizAttempts.length;
    const activeDiscussions = state.discussions.length;
    const avgScore = quizzesCompleted
      ? Math.round(
          state.quizAttempts.reduce((sum, a) => sum + Number(a.score), 0) / quizzesCompleted
        )
      : 0;
    const highestAccuracy = quizzesCompleted
      ? Math.max(...state.quizAttempts.map((a) => Number(a.accuracy)))
      : 0;
    return {
      materialsCompleted,
      totalMaterials: state.materials.length,
      quizzesCompleted,
      activeDiscussions,
      totalXp: state.user.total_xp,
      avgScore,
      highestAccuracy
    };
  });

  function globalSearch(query) {
    const q = query.trim().toLowerCase();
    if (!q) return { materials: [], packages: [], discussions: [], notes: [] };
    return {
      materials: state.materials
        .filter((m) => m.title.toLowerCase().includes(q) || m.subject.toLowerCase().includes(q))
        .slice(0, 4),
      packages: state.practicePackages
        .filter((p) => p.title.toLowerCase().includes(q) || p.subject_group.toLowerCase().includes(q))
        .slice(0, 4),
      discussions: state.discussions
        .filter((d) => d.title.toLowerCase().includes(q) || d.subject.toLowerCase().includes(q))
        .slice(0, 4),
      notes: state.notes
        .filter((n) => n.title.toLowerCase().includes(q) || n.content.toLowerCase().includes(q))
        .slice(0, 4)
    };
  }

  return {
    state,
    stats,
    unreadNotificationsCount,
    initBackendCheck,
    login,
    register,
    logout,
    loadMaterials,
    toggleTheme,
    setTheme,
    updateUserProfile,
    toggleScheduleItem,
    openMaterial,
    completeMaterial,
    toggleBookmark,
    submitQuizAttempt,
    createDiscussion,
    addDiscussionReply,
    toggleDiscussionLike,
    toggleReplyLike,
    addNote,
    updateNote,
    deleteNote,
    markAllNotificationsRead,
    globalSearch,
    showToast
  };
}
