import { initialState } from './initialState';
const API_BASE = import.meta.env.VITE_API_BASE_URL || '/api';

function clone(val) {
  return JSON.parse(JSON.stringify(val));
}

export function loadLocalState() {
  return clone(initialState);
}

// Data persistence belongs to the PHP API and database, not browser storage.
export function saveLocalState() {
  // Intentionally empty: no localStorage or simulated persistence.
}

async function requestPhpApi(endpoint, options = {}) {
  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), 1600);
  try {
    const response = await fetch(`${API_BASE}${endpoint}`, {
      headers: {
        'Content-Type': 'application/json',
        ...(options.headers || {})
      },
      signal: controller.signal,
      ...options
    });
    clearTimeout(timeout);
    if (!response.ok) {
      throw new Error(`HTTP ${response.status}`);
    }
    const contentType = response.headers.get('content-type') || '';
    if (!contentType.includes('application/json')) {
      throw new Error('Non-JSON response');
    }
    return await response.json();
  } catch (err) {
    clearTimeout(timeout);
    throw err;
  }
}

async function kirimAkun(endpoint, payload) {
  let response;
  try {
    response = await fetch(`${API_BASE}${endpoint}`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(payload)
    });
  } catch {
    throw new Error('Server tidak bisa dihubungi. Pastikan Docker sudah berjalan.');
  }
  const res = await response.json().catch(() => null);
  if (!response.ok || !res) {
    throw new Error(res?.message || 'Server sedang bermasalah. Pastikan backend sudah berjalan.');
  }
  return res.data;
}

export const educaApi = {
  login(email, kataSandi) {
    return kirimAkun('/login', { email, kata_sandi: kataSandi });
  },

  register(nama, email, kataSandi) {
    return kirimAkun('/register', { nama, email, kata_sandi: kataSandi });
  },

  logout() {
    return kirimAkun('/logout', {});
  },

  async getMe() {
    try {
      return (await requestPhpApi('/me')).data;
    } catch {
      return null;
    }
  },

  async getMaterials() {
    try {
      return (await requestPhpApi('/materials')).data;
    } catch {
      return null;
    }
  },

  async getMaterial(materialId) {
    try {
      return (await requestPhpApi(`/materials/${materialId}`)).data;
    } catch {
      return null;
    }
  },

  async checkBackendHealth() {
    try {
      const res = await requestPhpApi('/health');
      return res?.status === 'ok';
    } catch {
      return false;
    }
  },

  async getDiscussions() {
    try {
      return (await requestPhpApi('/forum/discussions')).data;
    } catch {
      return null;
    }
  },

  async updateUser(payload) {
    try {
      const res = await requestPhpApi('/user', {
        method: 'PUT',
        body: JSON.stringify(payload)
      });
      return { fromBackend: true, data: res.data };
    } catch {
      return { fromBackend: false, data: payload };
    }
  },

  async toggleSchedule(scheduleId) {
    try {
      const res = await requestPhpApi(`/schedule/${scheduleId}/toggle`, { method: 'PATCH' });
      return { fromBackend: true, data: res.data };
    } catch {
      return { fromBackend: false };
    }
  },

  async openMaterial(materialId, complete = false) {
    try {
      await requestPhpApi(`/materials/${materialId}/open`, {
        method: 'POST',
        body: JSON.stringify({ complete, progress_percent: complete ? 100 : 50 })
      });
      return true;
    } catch {
      return false;
    }
  },

  async toggleBookmark(materialId) {
    try {
      await requestPhpApi(`/materials/${materialId}/bookmark`, { method: 'POST' });
      return true;
    } catch {
      return false;
    }
  },

  async getPracticePackages() {
    try {
      return (await requestPhpApi('/practice/packages')).data;
    } catch {
      return null;
    }
  },

  async getPracticeQuestions(packageId) {
    try {
      return (await requestPhpApi(`/practice/packages/${packageId}`)).data.questions;
    } catch {
      return null;
    }
  },

  async getPracticeAttempts() {
    try {
      return (await requestPhpApi('/practice/attempts')).data;
    } catch {
      return null;
    }
  },

  async getPracticeAttempt(attemptId) {
    try {
      return (await requestPhpApi(`/practice/attempts/${attemptId}`)).data;
    } catch {
      return null;
    }
  },

  // Melempar error bila gagal, supaya jawaban pelajar tidak dianggap tersimpan.
  submitAttempt(payload) {
    return kirimAkun('/practice/attempts', payload);
  },

  async createDiscussion(payload) {
    try {
      const res = await requestPhpApi('/forum/discussions', {
        method: 'POST',
        body: JSON.stringify(payload)
      });
      return { fromBackend: true, data: res.data };
    } catch {
      return { fromBackend: false };
    }
  },

  async replyDiscussion(discussionId, payload) {
    try {
      const res = await requestPhpApi(`/forum/discussions/${discussionId}/replies`, {
        method: 'POST',
        body: JSON.stringify(payload)
      });
      return { fromBackend: true, data: res.data };
    } catch {
      return { fromBackend: false };
    }
  },

  async toggleDiscussionLike(discussionId) {
    try {
      await requestPhpApi(`/forum/discussions/${discussionId}/like`, { method: 'POST' });
      return true;
    } catch {
      return false;
    }
  },

  async createNote(payload) {
    try {
      const res = await requestPhpApi('/notes', {
        method: 'POST',
        body: JSON.stringify(payload)
      });
      return { fromBackend: true, data: res.data };
    } catch {
      return { fromBackend: false };
    }
  },

  async updateNote(noteId, payload) {
    try {
      const res = await requestPhpApi(`/notes/${noteId}`, {
        method: 'PUT',
        body: JSON.stringify(payload)
      });
      return { fromBackend: true, data: res.data };
    } catch {
      return { fromBackend: false };
    }
  },

  async deleteNote(noteId) {
    try {
      await requestPhpApi(`/notes/${noteId}`, { method: 'DELETE' });
      return true;
    } catch {
      return false;
    }
  },

  async markNotificationsRead() {
    try {
      await requestPhpApi('/notifications/read', { method: 'POST' });
      return true;
    } catch {
      return false;
    }
  }
};
