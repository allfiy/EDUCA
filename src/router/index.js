import { createRouter, createWebHistory } from 'vue-router';
import DashboardLayout from '@/components/layout/DashboardLayout.vue';
import DashboardPage from '@/pages/DashboardPage.vue';
import MaterialsPage from '@/pages/MaterialsPage.vue';
import PracticePage from '@/pages/PracticePage.vue';
import ForumPage from '@/pages/ForumPage.vue';
import ProfileNotesPage from '@/pages/ProfileNotesPage.vue';
import PublicLandingPage from '@/pages/PublicLandingPage.vue';

const routes = [
  {
    path: '/',
    redirect: '/dashboard'
  },
  {
    path: '/publik',
    name: 'PublicLanding',
    component: PublicLandingPage,
    meta: { title: 'EDUCA — Halaman Publik' }
  },
  {
    path: '/',
    component: DashboardLayout,
    children: [
      {
        path: 'dashboard',
        name: 'Dashboard',
        component: DashboardPage,
        meta: { title: 'Dashboard Siswa — EDUCA' }
      },
      {
        path: 'materi',
        name: 'Materials',
        component: MaterialsPage,
        meta: { title: 'Pustaka Materi — EDUCA' }
      },
      {
        path: 'latihan',
        name: 'Practice',
        component: PracticePage,
        meta: { title: 'Latihan Soal — EDUCA' }
      },
      {
        path: 'forum',
        name: 'Forum',
        component: ForumPage,
        meta: { title: 'Forum Diskusi — EDUCA' }
      },
      {
        path: 'profil',
        name: 'Profile',
        component: ProfileNotesPage,
        meta: { title: 'Profil & Catatan — EDUCA' }
      }
    ]
  },
  {
    path: '/:pathMatch(.*)*',
    redirect: '/dashboard'
  }
];

const router = createRouter({
  history: createWebHistory(),
  routes
});

router.afterEach((to) => {
  if (to.meta?.title) {
    document.title = to.meta.title;
  }
});

export default router;
