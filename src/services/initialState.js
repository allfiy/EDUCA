export const initialState = {
  user: {
    id: null,
    name: '',
    username: '',
    email: '',
    avatar_url: '',
    education_level: 'SMA Kelas 12',
    study_track: 'Persiapan TKA',
    target_goal: '',
    daily_target_minutes: 90,
    daily_completed_minutes: 0,
    weekly_quiz_target: 5,
    theme_preference: 'light',
    notify_daily: true,
    notify_forum: true
  },
  weeklySchedule: [],
  materials: [],
  practicePackages: [],
  questionsByPackage: {},
  quizAttempts: [],
  discussions: [],
  notes: [],
  notifications: []
};
