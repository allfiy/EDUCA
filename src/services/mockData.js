// Seed data mirroring backend/database/seed.sql for seamless offline/local development fallback

export const initialSeedState = {
  user: {
    id: 1,
    name: 'Rafi Pratama',
    username: 'rafipratama',
    email: 'rafi.pratama@educa.id',
    avatar_url: 'https://api.dicebear.com/9.x/avataaars/svg?seed=RafiPratama&backgroundColor=b6e3f4',
    education_level: 'SMA Kelas 12',
    study_track: 'Persiapan TKA - Matematika dan Sains',
    target_goal: 'Meningkatkan kesiapan TKA dan menyelesaikan evaluasi akademik kelas 12',
    daily_target_minutes: 90,
    daily_completed_minutes: 65,
    weekly_quiz_target: 5,
    total_xp: 2480,
    theme_preference: 'light',
    notify_daily: true,
    notify_forum: true,
    created_at: '2026-01-12T08:00:00Z'
  },

  weeklySchedule: [
    { id: 1, day_name: 'Senin', day_order: 1, subject: 'Matematika', topic: 'Penalaran matematika dan pemecahan masalah', time_range: '16:00 - 17:30', is_completed: true },
    { id: 2, day_name: 'Selasa', day_order: 2, subject: 'Matematika', topic: 'Limit, Turunan & Integral Aplikasi', time_range: '16:30 - 18:00', is_completed: true },
    { id: 3, day_name: 'Rabu', day_order: 3, subject: 'Fisika', topic: 'Dinamika Rotasi & Fluida Statis', time_range: '19:00 - 20:30', is_completed: true },
    { id: 4, day_name: 'Kamis', day_order: 4, subject: 'Bahasa Inggris', topic: 'Reading Comprehension & Main Idea', time_range: '16:00 - 17:30', is_completed: false },
    { id: 5, day_name: 'Jumat', day_order: 5, subject: 'Kimia', topic: 'Kesetimbangan Kimia & Asam Basa', time_range: '15:30 - 17:00', is_completed: false },
    { id: 6, day_name: 'Sabtu', day_order: 6, subject: 'Persiapan TKA', topic: 'Latihan dan evaluasi persiapan TKA', time_range: '09:00 - 11:00', is_completed: false },
    { id: 7, day_name: 'Minggu', day_order: 7, subject: 'Evaluasi', topic: 'Review Pembahasan & Catatan Ringkas', time_range: '10:00 - 11:30', is_completed: false }
  ],

  materials: [
    {
      id: 1,
      title: 'Penalaran Kuantitatif: Aljabar, Fungsi & Pertidaksamaan HOTS',
      description: 'Bedah konsep cepat penyelesaian soal aljabar, nilai mutlak, dan fungsi komposisi untuk memperkuat pemahaman matematika kelas 12 dan persiapan TKA.',
      content_body:
        'Ringkasan Konsep Inti:\n1. Fungsi Komposisi (f ∘ g)(x) = f(g(x)) dan sifat invers (f ∘ g)⁻¹ = g⁻¹ ∘ f⁻¹.\n2. Strategi uji nilai batas untuk pertidaksamaan kuadrat dan rasional.\n3. Strategi memahami informasi, menentukan hubungan antarkuantitas, dan memeriksa syarat domain: periksa syarat domain dan kemungkinan bilangan negatif/nol sebelum menyimpulkan hubungan.\n\nContoh Soal Terpadu:\nJika f(x) = 2x - 3 dan (g ∘ f)(x) = 4x² - 12x + 11, maka g(x) = x² + 2. Teknik substitusi u = 2x - 3 mempercepat pengerjaan di bawah 45 detik.',
      subject: 'Matematika',
      level: 'Persiapan TKA',
      format: 'Teks',
      duration_label: '25 Menit Baca',
      author_name: 'Dr. Hendra Kusuma',
      is_recommended: true,
      is_bookmarked: true,
      progress_percent: 75,
      is_completed: false,
      last_opened_at: '2026-12-06T14:20:00Z'
    },
    {
      id: 2,
      title: 'Dinamika Gerak Lurus, Hukum Newton & Usaha Energi',
      description: 'Materi teks tentang penguasaan analisis diagram gaya bebas (Free Body Diagram) dan kekekalan energi mekanik.',
      content_body:
        'Konsep Utama:\n• Hukum I Newton (Inersia): ΣF = 0 saat benda diam atau GLB.\n• Hukum II Newton: ΣF = m · a, uraikan gaya pada bidang miring (mg sin θ dan mg cos θ).\n• Teorema Usaha-Energi: W_total = ΔEk = ½m(v₂² - v₁²).\n\nTips Ujian: Selalu gambar sumbu koordinat sejajar bidang miring untuk meminimalkan kesalahan tanda trigonometri.',
      subject: 'Fisika',
      level: 'SMA Kelas 12',
      format: 'Teks',
      duration_label: '18 Menit Baca',
      author_name: 'Kak Dimas Pradipta',
      is_recommended: true,
      is_bookmarked: false,
      progress_percent: 100,
      is_completed: true,
      last_opened_at: '2026-12-02T10:15:00Z'
    },
    {
      id: 3,
      title: 'Stoikiometri Larutan, Mol & Pereaksi Pembatas',
      description: 'Rangkuman sistematis perhitungan mol, kadar zat, rumus empiris, serta penentuan pereaksi pembatas.',
      content_body:
        'Rumus Kunci Stoikiometri:\n1. n = massa / Mr = V(STP) / 22,4 = M × V(liter) = N / (6,02 × 10²³).\n2. Pereaksi pembatas ditentukan dari nilai (mol mula-mula / koefisien reaksi) paling kecil.\n3. Pengenceran larutan: M₁ · V₁ = M₂ · V₂.\n\nLatihan Mental: Biasakan menyetarakan koefisien reaksi sebelum menghitung perbandingan mol.',
      subject: 'Kimia',
      level: 'SMA Kelas 12',
      format: 'Teks',
      duration_label: '12 Menit Baca',
      author_name: 'Tim Kimia EDUCA',
      is_recommended: false,
      is_bookmarked: false,
      progress_percent: 0,
      is_completed: false,
      last_opened_at: null
    },
    {
      id: 4,
      title: 'Turunan Fungsi Aljabar, Nilai Stasioner & Optimasi',
      description: 'Pembahasan lengkap aturan rantai, gradien garis singgung kurva, titik belok, dan soal cerita optimasi.',
      content_body:
        'Poin Penting:\n• Jika y = uⁿ maka y\' = n · uⁿ⁻¹ · u\'.\n• Fungsi naik saat f\'(x) > 0, turun saat f\'(x) < 0.\n• Nilai maksimum/minimum lokal terjadi pada titik stasioner f\'(x) = 0; uji dengan turunan kedua f\'\'(x).\n\nAplikasi: Luas maksimum bidang tanah berpagar keliling tetap selalu berbentuk persegi jika tanpa batas tambahan.',
      subject: 'Matematika',
      level: 'SMA Kelas 12',
      format: 'Teks',
      duration_label: '20 Menit Baca',
      author_name: 'Dr. Hendra Kusuma',
      is_recommended: true,
      is_bookmarked: false,
      progress_percent: 60,
      is_completed: false,
      last_opened_at: '2026-12-05T19:30:00Z'
    },
    {
      id: 5,
      title: 'Sintesis Protein & Pewarisan Sifat Hukum Mendel',
      description: 'Materi teks tentang proses transkripsi, translasi, kodon start/stop, serta penyimpangan semu hukum Mendel.',
      content_body:
        'Tahapan Sintesis Protein:\n1. Transkripsi (di nukleus): DNA sense → mRNA oleh RNA polimerase.\n2. Translasi (di ribosom): mRNA dibaca per 3 basa (kodon) oleh tRNA pembawa asam amino.\n\nKodon Start: AUG (Metionin). Kodon Stop: UAA, UAG, UGA.\nPenyimpangan Semu: Kriptomeri (9:3:4), Epistasis-Hipostasis (12:3:1), Polimeri (15:1).',
      subject: 'Biologi',
      level: 'SMA Kelas 12',
      format: 'Teks',
      duration_label: '24 Menit Baca',
      author_name: 'dr. Sinta Maharani',
      is_recommended: false,
      is_bookmarked: false,
      progress_percent: 0,
      is_completed: false,
      last_opened_at: null
    },
    {
      id: 6,
      title: 'Literasi Bahasa Indonesia: Kalimat Efektif & Penalaran Wacana',
      description: 'Teknik menemukan gagasan utama, simpulan logis, koherensi paragraf, serta kaidah PUEBI/EYD V.',
      content_body:
        'Checklist Kalimat Efektif:\n• Kesepadanan struktur (memiliki Subjek dan Predikat yang jelas, tidak diawali preposisi di depan subjek).\n• Kehematan kata (hindari pleonasme seperti "agar supaya", "para siswa-siswa").\n• Kesejajaran bentuk imbuhan dalam perincian.\n\nStrategi Literasi Akademik: Baca pertanyaan terlebih dahulu, lalu lakukan scanning pada kalimat pertama dan terakhir paragraf.',
      subject: 'Bahasa Indonesia',
      level: 'Persiapan TKA',
      format: 'Teks',
      duration_label: '15 Menit Baca',
      author_name: 'Ratna Dewi, M.Pd.',
      is_recommended: true,
      is_bookmarked: true,
      progress_percent: 0,
      is_completed: false,
      last_opened_at: null
    },
    {
      id: 7,
      title: 'Reading Comprehension: Inference, Tone & Author Purpose',
      description: 'Panduan menguasai bacaan akademik berbahasa Inggris tingkat lanjut untuk memperkuat literasi Bahasa Inggris tingkat SMA.',
      content_body:
        'Strategi Membaca Cepat:\n• Main Idea: Gabungkan topik kalimat awal dengan kesimpulan paragraf akhir.\n• Inference: Pilih opsi yang didukung fakta implisit teks, hindari klaim ekstrem ("always", "never", "all").\n• Author Tone: Perhatikan kata sifat evaluatif (skeptical, objective, optimistic, cautionary).',
      subject: 'Bahasa Inggris',
      level: 'SMA Kelas 12',
      format: 'Teks',
      duration_label: '20 Menit Baca',
      author_name: 'Kevin Tanuwijaya, M.A.',
      is_recommended: false,
      is_bookmarked: false,
      progress_percent: 0,
      is_completed: false,
      last_opened_at: null
    },
    {
      id: 8,
      title: 'Berpikir Kritis, Manajemen Waktu & Teknik Belajar Feynman',
      description: 'Keterampilan umum mahasiswa & pelajar SMA: metode Pomodoro adaptif, active recall, dan spaced repetition.',
      content_body:
        'Metode Feynman 4 Langkah:\n1. Pilih konsep dan tulis di kertas kosong.\n2. Jelaskan dengan bahasa sederhana seolah mengajari siswa SMP.\n3. Identifikasi celah pemahaman dan kembali ke sumber materi.\n4. Sederhanakan analogi dan buat catatan ringkas.\n\nGabungkan dengan Spaced Repetition (hari ke-1, 3, 7, 21) untuk retensi jangka panjang.',
      subject: 'Keterampilan Umum',
      level: 'Keterampilan Umum',
      format: 'Teks',
      duration_label: '10 Menit Baca',
      author_name: 'Tim Psikologi Belajar EDUCA',
      is_recommended: true,
      is_bookmarked: false,
      progress_percent: 100,
      is_completed: true,
      last_opened_at: '2026-11-30T16:00:00Z'
    },
    {
      id: 9,
      title: 'Induksi Elektromagnetik & Rangkaian Arus Bolak-Balik (RLC)',
      description: 'Materi teks tentang fluks magnetik, hukum Faraday-Lenz, impedansi rangkaian RLC, dan frekuensi resonansi.',
      content_body:
        'Rumus Inti:\n• GGL Induksi: E = -N (dΦ / dt).\n• Reaktansi Induktif: XL = ω · L.\n• Reaktansi Kapasitif: XC = 1 / (ω · C).\n• Impedansi: Z = √(R² + (XL - XC)²). Resonansi terjadi saat XL = XC.',
      subject: 'Fisika',
      level: 'SMA Kelas 12',
      format: 'Teks',
      duration_label: '21 Menit Baca',
      author_name: 'Kak Dimas Pradipta',
      is_recommended: false,
      is_bookmarked: false,
      progress_percent: 0,
      is_completed: false,
      last_opened_at: null
    },
    {
      id: 10,
      title: 'Dasar Logika Penalaran Umum: Deduksi, Induksi & Ekuivalensi',
      description: 'Rangkuman lengkap aturan modus ponens, modus tollens, silogisme, serta negasi pernyataan berkuantor.',
      content_body:
        'Aturan Penarikan Kesimpulan:\n• Modus Ponens: P → Q, P, maka Q.\n• Modus Tollens: P → Q, ~Q, maka ~P.\n• Silogisme: P → Q, Q → R, maka P → R.\n• Ekuivalensi Implikasi: (P → Q) ≡ (~P ∨ Q) ≡ (~Q → ~P).\n• Negasi: ~(P → Q) ≡ P ∧ ~Q.',
      subject: 'Penalaran Umum',
      level: 'Persiapan TKA',
      format: 'Teks',
      duration_label: '15 Menit Baca',
      author_name: 'Tim Akademik EDUCA',
      is_recommended: true,
      is_bookmarked: true,
      progress_percent: 100,
      is_completed: true,
      last_opened_at: '2026-12-04T11:45:00Z'
    }
  ],

  practicePackages: [
    {
      id: 1,
      title: 'Simulasi Persiapan TKA — Paket Terpadu #1',
      description: 'Paket latihan terpadu untuk mengukur kemampuan numerasi, literasi, penalaran, dan pemahaman konsep akademik siswa kelas 12. Paket ini merupakan latihan pengayaan, bukan kisi-kisi resmi TKA.',
      jenjang: 'Persiapan TKA',
      subject_group: 'Literasi & Penalaran',
      difficulty: 'HOTS',
      duration_minutes: 45,
      question_count: 25,
      is_featured_tryout: true,
      xp_reward: 350,
      blueprint: [
        { subtes: 'Penalaran dan Pemecahan Masalah', jumlah: 6, bobot: '24%' },
        { subtes: 'Numerasi dan Matematika', jumlah: 6, bobot: '24%' },
        { subtes: 'Literasi Bahasa Indonesia', jumlah: 5, bobot: '20%' },
        { subtes: 'Literasi Bahasa Inggris', jumlah: 4, bobot: '16%' },
        { subtes: 'Pemahaman Konsep Sains', jumlah: 4, bobot: '16%' }
      ]
    },
    {
      id: 2,
      title: 'Latihan Intensif Matematika: Turunan, Integral & Peluang',
      description: 'Paket soal latihan terarah untuk memantapkan kalkulus diferensial, integral tentu, dan kombinatorika kelas 11–12.',
      jenjang: 'SMA Kelas 12',
      subject_group: 'Matematika & Sains',
      difficulty: 'Sedang',
      duration_minutes: 25,
      question_count: 5,
      is_featured_tryout: false,
      xp_reward: 150,
      blueprint: [
        { subtes: 'Turunan & Nilai Ekstrem', jumlah: 2, bobot: '40%' },
        { subtes: 'Integral Tentu & Luas', jumlah: 2, bobot: '40%' },
        { subtes: 'Kaidah Pencacahan & Peluang', jumlah: 1, bobot: '20%' }
      ]
    },
    {
      id: 3,
      title: 'Latihan Fisika: Mekanika, Usaha & Momentum',
      description: 'Latihan soal konseptual dan hitungan cepat mekanika Newton, impuls, serta tumbukan lenting.',
      jenjang: 'SMA Kelas 12',
      subject_group: 'Matematika & Sains',
      difficulty: 'Mudah',
      duration_minutes: 20,
      question_count: 5,
      is_featured_tryout: false,
      xp_reward: 120,
      blueprint: [
        { subtes: 'Kinematika & Hukum Newton', jumlah: 3, bobot: '60%' },
        { subtes: 'Usaha, Energi & Momentum', jumlah: 2, bobot: '40%' }
      ]
    },
    {
      id: 4,
      title: 'Pengayaan Penalaran Logis dan Silogisme',
      description: 'Latihan pengayaan untuk melatih logika deduktif, penarikan kesimpulan, dan pola bilangan.',
      jenjang: 'SMA Kelas 12',
      subject_group: 'Literasi & Penalaran',
      difficulty: 'Sulit',
      duration_minutes: 20,
      question_count: 5,
      is_featured_tryout: false,
      xp_reward: 180,
      blueprint: [
        { subtes: 'Logika Deduktif', jumlah: 3, bobot: '60%' },
        { subtes: 'Pola Bilangan & Analitik', jumlah: 2, bobot: '40%' }
      ]
    },
    {
      id: 5,
      title: 'Evaluasi Kimia: Larutan, Asam-Basa & Kesetimbangan',
      description: 'Paket soal pilihan ganda mencakup perhitungan pH, larutan penyangga, dan pergeseran kesetimbangan.',
      jenjang: 'SMA Kelas 12',
      subject_group: 'Matematika & Sains',
      difficulty: 'Sedang',
      duration_minutes: 25,
      question_count: 5,
      is_featured_tryout: false,
      xp_reward: 150,
      blueprint: [
        { subtes: 'Asam-Basa & Buffer', jumlah: 3, bobot: '60%' },
        { subtes: 'Kesetimbangan Kimia', jumlah: 2, bobot: '40%' }
      ]
    },
    {
      id: 6,
      title: 'Keterampilan Umum: Literasi Digital & Berpikir Kritis',
      description: 'Latihan analisis informasi kredibel, bias data, dan pengambilan keputusan berbasis bukti.',
      jenjang: 'Keterampilan Umum',
      subject_group: 'Keterampilan Umum',
      difficulty: 'Mudah',
      duration_minutes: 15,
      question_count: 5,
      is_featured_tryout: false,
      xp_reward: 100,
      blueprint: [
        { subtes: 'Literasi Data & Fakta', jumlah: 3, bobot: '60%' },
        { subtes: 'Berpikir Kritis', jumlah: 2, bobot: '40%' }
      ]
    }
  ],

  questionsByPackage: {
    1: [
      { id: 101, package_id: 1, question_number: 1, topic: 'Penalaran Umum', question_text: 'Jika seorang siswa wajib mengikuti tahap verifikasi, maka siswa tersebut dinyatakan lolos seleksi akademik. Sebagian siswa kelas XII mengikuti seleksi akademik tetapi tidak dinyatakan lolos. Simpulan yang paling tepat adalah...', option_a: 'Semua siswa kelas XII wajib mengikuti tahap verifikasi.', option_b: 'Sebagian siswa kelas XII yang mengikuti seleksi akademik tidak wajib mengikuti tahap verifikasi.', option_c: 'Tidak ada siswa kelas XII yang lolos seleksi akademik.', option_d: 'Semua siswa yang mengikuti tahap verifikasi adalah siswa kelas XII.', option_e: 'Sebagian siswa kelas XII yang lolos tidak mengikuti tahap verifikasi.', correct_option: 'B', explanation: 'Aturannya menyatakan bahwa siswa yang wajib mengikuti verifikasi pasti lolos seleksi akademik. Dengan kontraposisi, siswa yang tidak lolos seleksi akademik tidak wajib mengikuti verifikasi.' },
      { id: 102, package_id: 1, question_number: 2, topic: 'Penalaran Umum', question_text: 'Jika Rafi menyelesaikan modul kalkulus malam ini, maka ia dapat mengikuti simulasi besok pagi. Ternyata Rafi tidak dapat mengikuti simulasi besok pagi. Kesimpulan yang sah adalah...', option_a: 'Rafi menyelesaikan modul kalkulus malam ini.', option_b: 'Rafi terlambat bangun besok pagi.', option_c: 'Rafi tidak menyelesaikan modul kalkulus malam ini.', option_d: 'Jika Rafi tidak ikut simulasi, ia tidak belajar.', option_e: 'Rafi mengikuti simulasi pada sesi siang.', correct_option: 'C', explanation: 'Berdasarkan Modus Tollens: P → Q dan ~Q menghasilkan kesimpulan ~P, yaitu Rafi tidak menyelesaikan modul kalkulus malam ini.' },
      { id: 103, package_id: 1, question_number: 3, topic: 'Penalaran Umum', question_text: 'Perhatikan barisan bilangan berikut: 3, 7, 15, 31, 63, ... Angka berikutnya yang tepat adalah...', option_a: '95', option_b: '111', option_c: '125', option_d: '127', option_e: '131', correct_option: 'D', explanation: 'Pola barisan adalah ×2 + 1 (atau selisih +4, +8, +16, +32, +64). Jadi 63 × 2 + 1 = 127.' },
      { id: 104, package_id: 1, question_number: 4, topic: 'Penalaran Umum', question_text: 'Lima siswa (A, B, C, D, E) duduk berderet. B duduk di sebelah A tetapi tidak di sebelah C. D duduk di ujung paling kiri. E duduk di antara A dan C. Urutan duduk dari kiri ke kanan adalah...', option_a: 'D - B - A - E - C', option_b: 'D - A - B - E - C', option_c: 'D - E - A - B - C', option_d: 'D - B - E - A - C', option_e: 'D - C - E - A - B', correct_option: 'A', explanation: 'D di paling kiri (posisi 1). E di antara A dan C, sedangkan B di sebelah A tapi bukan C. Susunan D - B - A - E - C memenuhi semua syarat.' },
      { id: 105, package_id: 1, question_number: 5, topic: 'Penalaran Umum', question_text: 'Negasi dari pernyataan "Semua pelajar SMA rajin membaca buku atau aktif berdiskusi di forum" adalah...', option_a: 'Semua pelajar SMA tidak rajin membaca buku dan tidak aktif berdiskusi di forum.', option_b: 'Ada pelajar SMA yang tidak rajin membaca buku atau tidak aktif berdiskusi di forum.', option_c: 'Ada pelajar SMA yang tidak rajin membaca buku dan tidak aktif berdiskusi di forum.', option_d: 'Sebagian pelajar SMA rajin membaca buku dan tidak aktif berdiskusi.', option_e: 'Tidak ada pelajar SMA yang rajin membaca buku.', correct_option: 'C', explanation: 'Negasi dari kuantor universal (Semua) menjadi eksistensial (Ada/Sebagian), dan hukum De Morgan ~(P ∨ Q) = ~P ∧ ~Q.' },
      { id: 106, package_id: 1, question_number: 6, topic: 'Penalaran Umum', question_text: 'Dalam sebuah penelitian, siswa yang tidur 7–8 jam sebelum ujian memperoleh skor rata-rata 14% lebih tinggi dibandingkan siswa yang begadang. Manakah pernyataan yang PALING MEMPERLEMAH simpulan bahwa tidur cukup meningkatkan skor?', option_a: 'Siswa yang tidur cukup umumnya sudah mempersiapkan materi jauh hari sebelum ujian.', option_b: 'Kafein dapat membuat seseorang tetap terjaga di malam hari.', option_c: 'Beberapa siswa tetap mendapat nilai baik meski belajar singkat.', option_d: 'Ruang ujian ber-AC membantu konsentrasi siswa.', option_e: 'Durasi ujian berlangsung selama 120 menit.', correct_option: 'A', explanation: 'Jika siswa yang tidur cukup memang sudah siap belajar jauh hari, maka skor tinggi bisa disebabkan oleh kesiapan belajarnya (variabel perancu), bukan semata-mata durasi tidurnya.' },
      { id: 107, package_id: 1, question_number: 7, topic: 'Pengetahuan Kuantitatif', question_text: 'Diketahui fungsi f(x) = 3x - 2 dan g(x) = x² + 1. Nilai dari (g ∘ f)(2) adalah...', option_a: '13', option_b: '15', option_c: '17', option_d: '25', option_e: '37', correct_option: 'C', explanation: 'Hitung f(2) = 3(2) - 2 = 4. Lalu g(f(2)) = g(4) = 4² + 1 = 17.' },
      { id: 108, package_id: 1, question_number: 8, topic: 'Pengetahuan Kuantitatif', question_text: 'Jika rata-rata 5 bilangan bulat positif berbeda adalah 14 dan mediannya 15, maka nilai maksimum yang mungkin untuk bilangan terbesar adalah...', option_a: '36', option_b: '37', option_c: '38', option_d: '39', option_e: '40', correct_option: 'A', explanation: 'Jumlah total = 5 × 14 = 70. Agar bilangan ke-5 maksimum, buat bilangan lainnya sekecil mungkin dengan syarat berbeda dan bilangan ke-3 (median) = 15: yaitu 1, 2, 15, 16. Maka bilangan ke-5 = 70 - (1 + 2 + 15 + 16) = 36.' },
      { id: 109, package_id: 1, question_number: 9, topic: 'Pengetahuan Kuantitatif', question_text: 'Harga sebuah buku paket TKA setelah mendapat diskon 20% adalah Rp24.000. Harga buku tersebut sebelum diskon adalah...', option_a: 'Rp28.800', option_b: 'Rp29.000', option_c: 'Rp30.000', option_d: 'Rp32.000', option_e: 'Rp36.000', correct_option: 'C', explanation: '80% × Harga Awal = 24.000 → Harga Awal = 24.000 / 0,8 = Rp30.000.' },
      { id: 110, package_id: 1, question_number: 10, topic: 'Pengetahuan Kuantitatif', question_text: 'Jika 2ˣ = 5, maka nilai dari 4ˣ⁺¹ adalah...', option_a: '20', option_b: '40', option_c: '80', option_d: '100', option_e: '125', correct_option: 'D', explanation: '4ˣ⁺¹ = 4ˣ · 4 = (2ˣ)² · 4 = 5² · 4 = 25 × 4 = 100.' },
      { id: 111, package_id: 1, question_number: 11, topic: 'Pengetahuan Kuantitatif', question_text: 'Sebuah segitiga siku-siku memiliki panjang sisi miring 13 cm dan salah satu sisi siku-sikunya 5 cm. Luas segitiga tersebut adalah...', option_a: '24 cm²', option_b: '30 cm²', option_c: '32,5 cm²', option_d: '60 cm²', option_e: '65 cm²', correct_option: 'B', explanation: 'Dengan tripel Pythagoras (5, 12, 13), sisi siku-siku lainnya adalah 12 cm. Luas = ½ × 5 × 12 = 30 cm².' },
      { id: 112, package_id: 1, question_number: 12, topic: 'Pengetahuan Kuantitatif', question_text: 'Dari 6 siswa putra dan 4 siswa putri akan dipilih tim cerdas cermat beranggotakan 3 orang yang terdiri atas 2 putra dan 1 putri. Banyak cara pemilihan adalah...', option_a: '45', option_b: '60', option_c: '72', option_d: '90', option_e: '120', correct_option: 'B', explanation: 'C(6,2) × C(4,1) = (6×5/2) × 4 = 15 × 4 = 60 cara.' },
      { id: 113, package_id: 1, question_number: 13, topic: 'Literasi Bahasa Indonesia', question_text: 'Manakah kalimat berikut yang memenuhi kaidah kalimat efektif sesuai EYD V?', option_a: 'Bagi seluruh peserta ujian dimohon segera memasuki ruangan.', option_b: 'Para hadirin sekalian dipersilakan duduk di kursi masing-masing.', option_c: 'Penelitian itu bertujuan untuk menganalisis dampak literasi digital terhadap prestasi belajar.', option_d: 'Meskipun hujan deras, namun Rafi tetap datang tepat waktu.', option_e: 'Di sekolah kami menyelenggarakan seminar pendidikan nasional.', correct_option: 'C', explanation: 'Opsi A, E salah karena subjek didahului preposisi ("Bagi", "Di"). Opsi B pleonasme ("Para hadirin sekalian"). Opsi D konjungsi ganda ("Meskipun ... namun"). Opsi C tepat dan efektif.' },
      { id: 114, package_id: 1, question_number: 14, topic: 'Literasi Bahasa Indonesia', question_text: '"Penerapan metode active recall terbukti meningkatkan retensi memori jangka panjang siswa hingga 40% dibandingkan sekadar membaca ulang catatan secara pasif." Makna kata retensi pada kalimat tersebut adalah...', option_a: 'Pengulangan', option_b: 'Penyimpanan dan pemertahanan', option_c: 'Penghapusan', option_d: 'Percepatan', option_e: 'Pengukuran', correct_option: 'B', explanation: 'Menurut KBBI, retensi berarti penyimpanan atau pemertahanan informasi dalam ingatan.' },
      { id: 115, package_id: 1, question_number: 15, topic: 'Literasi Bahasa Indonesia', question_text: 'Penulisan kata baku yang tepat terdapat pada deretan kata berikut...', option_a: 'Apotik, praktek, analisa', option_b: 'Apotek, praktik, analisis', option_c: 'Apotek, praktek, analisis', option_d: 'Apotik, praktik, analisa', option_e: 'Apotek, praktik, analisys', correct_option: 'B', explanation: 'Bentuk baku KBBI: apotek (bukan apotik), praktik (bukan praktek), dan analisis (bukan analisa).' },
      { id: 116, package_id: 1, question_number: 16, topic: 'Literasi Bahasa Indonesia', question_text: 'Bacalah kutipan: "Peralihan ke pembelajaran adaptif berbasis data memungkinkan guru memetakan kelemahan tiap siswa secara presisi. Namun, tanpa pendampingan pedagogis yang humanis, teknologi hanya menjadi instrumen pemeringkatan semata." Gagasan utama kutipan tersebut adalah...', option_a: 'Teknologi selalu menggantikan peran guru di kelas.', option_b: 'Pembelajaran berbasis data harus diimbangi pendampingan pedagogis yang humanis.', option_c: 'Instrumen pemeringkatan adalah tujuan utama pembelajaran adaptif.', option_d: 'Guru tidak mampu membaca data pembelajaran siswa.', option_e: 'Siswa lebih menyukai belajar tanpa teknologi.', correct_option: 'B', explanation: 'Kalimat kedua menegaskan inti pesan penulis: teknologi data efektif jika disertai pendampingan guru yang humanis.' },
      { id: 117, package_id: 1, question_number: 17, topic: 'Literasi Bahasa Indonesia', question_text: 'Penulisan judul karya tulis ilmiah yang tepat sesuai kaidah EYD V adalah...', option_a: 'Pengaruh Pembelajaran Daring Terhadap Motivasi Belajar Siswa', option_b: 'Pengaruh Pembelajaran Daring terhadap Motivasi Belajar Siswa', option_c: 'Pengaruh pembelajaran daring terhadap motivasi belajar siswa', option_d: 'Pengaruh Pembelajaran Daring terhadap motivasi belajar Siswa', option_e: 'Pengaruh Pembelajaran Daring Terhadap motivasi Belajar Siswa', correct_option: 'B', explanation: 'Pada judul, setiap kata diawali huruf kapital kecuali kata tugas (preposisi/konjungsi seperti "terhadap", "di", "dan") yang bukan di posisi awal.' },
      { id: 118, package_id: 1, question_number: 18, topic: 'Literasi Bahasa Inggris', question_text: 'Read the excerpt: "While artificial intelligence accelerates personalized tutoring, educators caution that over-reliance on automated answers may erode students\' problem-solving stamina." What is the author\'s primary concern?', option_a: 'AI tutoring is too expensive for schools.', option_b: 'Excessive dependence on AI answers could weaken independent problem-solving persistence.', option_c: 'Educators refuse to use modern technology.', option_d: 'AI cannot generate accurate quiz questions.', option_e: 'Students spend too little time using computers.', correct_option: 'B', explanation: '"over-reliance on automated answers may erode students\' problem-solving stamina" directly aligns with option B.' },
      { id: 119, package_id: 1, question_number: 19, topic: 'Literasi Bahasa Inggris', question_text: 'The research team _____ the curriculum prototype since January before finally testing it in twelve pilot schools.', option_a: 'develops', option_b: 'is developing', option_c: 'had been developing', option_d: 'will develop', option_e: 'has develop', correct_option: 'C', explanation: 'Because the action started in the past ("since January") and continued up to another past event ("before finally testing it"), Past Perfect Continuous ("had been developing") is required.' },
      { id: 120, package_id: 1, question_number: 20, topic: 'Literasi Bahasa Inggris', question_text: 'In an academic article, the word "mitigate" in "Schools implement study clubs to mitigate learning loss" is closest in meaning to...', option_a: 'aggravate', option_b: 'alleviate', option_c: 'ignore', option_d: 'accelerate', option_e: 'replicate', correct_option: 'B', explanation: '"Mitigate" means to make less severe or reduce harm, which is closest in meaning to "alleviate".' },
      { id: 121, package_id: 1, question_number: 21, topic: 'Literasi Bahasa Inggris', question_text: '"Not only _____ clear explanations, but the platform also tracks each student\'s weekly progress." Which option completes the sentence grammatically?', option_a: 'does it provide', option_b: 'it provides', option_c: 'providing', option_d: 'it does provide', option_e: 'did provided', correct_option: 'A', explanation: 'Negative/restrictive adverbials at the beginning of a sentence ("Not only") trigger subject-auxiliary inversion: "does it provide".' },
      { id: 122, package_id: 1, question_number: 22, topic: 'Sains & Aplikasi', question_text: 'Sebuah benda bermassa 2 kg mula-mula diam, lalu diberi gaya tetap 10 N selama 4 detik pada bidang datar licin. Energi kinetik benda pada detik ke-4 adalah...', option_a: '100 Joule', option_b: '200 Joule', option_c: '300 Joule', option_d: '400 Joule', option_e: '800 Joule', correct_option: 'D', explanation: 'a = F/m = 10/2 = 5 m/s². Kecepatan v = a·t = 5 × 4 = 20 m/s. Ek = ½mv² = ½ × 2 × 20² = 400 Joule.' },
      { id: 123, package_id: 1, question_number: 23, topic: 'Sains & Aplikasi', question_text: 'Nilai pH dari larutan H₂SO₄ dengan konsentrasi 0,005 M (asam kuat valensi 2) pada suhu 25°C adalah...', option_a: '1', option_b: '2', option_c: '3', option_d: '4', option_e: '5', correct_option: 'B', explanation: '[H⁺] = a · Ma = 2 × 0,005 = 0,01 M = 10⁻² M. Maka pH = -log(10⁻²) = 2.' },
      { id: 124, package_id: 1, question_number: 24, topic: 'Sains & Aplikasi', question_text: 'Organel sel eukariotik yang berperan utama sebagai tempat berlangsungnya respirasi seluler untuk menghasilkan ATP adalah...', option_a: 'Ribosom', option_b: 'Lisosom', option_c: 'Mitokondria', option_d: 'Badan Golgi', option_e: 'Retikulum Endoplasma', correct_option: 'C', explanation: 'Mitokondria dikenal sebagai powerhouse of the cell karena menjalankan siklus Krebs dan fosforilasi oksidatif penghasil ATP.' },
      { id: 125, package_id: 1, question_number: 25, topic: 'Sains & Aplikasi', question_text: 'Diketahui fungsi f(x) = x³ - 6x² + 9x + 5. Nilai minimum lokal fungsi f(x) untuk x > 0 terjadi pada x = ...', option_a: '1', option_b: '2', option_c: '3', option_d: '4', option_e: '5', correct_option: 'C', explanation: 'f\'(x) = 3x² - 12x + 9 = 3(x-1)(x-3) = 0 → x = 1 atau x = 3. Uji f\'\'(x) = 6x - 12: f\'\'(3) = 6 > 0 (minimum lokal), sedangkan f\'\'(1) = -6 < 0 (maksimum lokal).' }
    ],
    2: [
      { id: 201, package_id: 2, question_number: 1, topic: 'Turunan', question_text: 'Turunan pertama dari f(x) = (2x + 1)⁴ adalah...', option_a: '4(2x + 1)³', option_b: '8(2x + 1)³', option_c: '2(2x + 1)³', option_d: '8(2x + 1)⁴', option_e: '4(2x + 1)²', correct_option: 'B', explanation: 'Aturan rantai: f\'(x) = 4(2x + 1)³ · 2 = 8(2x + 1)³.' },
      { id: 202, package_id: 2, question_number: 2, topic: 'Integral', question_text: 'Nilai dari ∫₁³ (3x² + 2x) dx adalah...', option_a: '28', option_b: '30', option_c: '34', option_d: '36', option_e: '42', correct_option: 'C', explanation: 'Antiturunan = x³ + x². Evaluasi [3³ + 3²] - [1³ + 1²] = (27 + 9) - (1 + 1) = 34.' },
      { id: 203, package_id: 2, question_number: 3, topic: 'Peluang', question_text: 'Dua buah dadu dilempar bersamaan satu kali. Peluang muncul jumlah mata dadu sama dengan 8 adalah...', option_a: '1/9', option_b: '5/36', option_c: '1/6', option_d: '7/36', option_e: '2/9', correct_option: 'B', explanation: 'Pasangan berjumlah 8: (2,6), (3,5), (4,4), (5,3), (6,2) = 5 kejadian dari 36 ruang sampel.' },
      { id: 204, package_id: 2, question_number: 4, topic: 'Turunan', question_text: 'Gradien garis singgung kurva y = x² - 4x + 7 di titik x = 3 adalah...', option_a: '1', option_b: '2', option_c: '3', option_d: '4', option_e: '5', correct_option: 'B', explanation: 'm = y\' = 2x - 4. Untuk x = 3, m = 2(3) - 4 = 2.' },
      { id: 205, package_id: 2, question_number: 5, topic: 'Integral', question_text: 'Luas daerah yang dibatasi kurva y = x² dan garis y = x pada kuadran I adalah...', option_a: '1/12', option_b: '1/6', option_c: '1/4', option_d: '1/3', option_e: '1/2', correct_option: 'B', explanation: 'Titik potong x² = x → x = 0 dan x = 1. ∫₀¹ (x - x²) dx = [½x² - ⅓x³]₀¹ = ½ - ⅓ = 1/6.' }
    ],
    3: [
      { id: 301, package_id: 3, question_number: 1, topic: 'Kinematika', question_text: 'Sebuah mobil bergerak dari keadaan diam dengan percepatan tetap 3 m/s². Jarak yang ditempuh mobil setelah 6 detik adalah...', option_a: '18 m', option_b: '36 m', option_c: '54 m', option_d: '72 m', option_e: '108 m', correct_option: 'C', explanation: 's = v₀t + ½at² = 0 + ½(3)(6)² = 54 meter.' },
      { id: 302, package_id: 3, question_number: 2, topic: 'Hukum Newton', question_text: 'Balok bermassa 4 kg ditarik gaya mendatar 20 N di atas lantai kasar dengan gaya gesek 4 N. Percepatan balok adalah...', option_a: '2 m/s²', option_b: '3 m/s²', option_c: '4 m/s²', option_d: '5 m/s²', option_e: '6 m/s²', correct_option: 'C', explanation: 'ΣF = m · a → (20 - 4) = 4 · a → a = 16 / 4 = 4 m/s².' },
      { id: 303, package_id: 3, question_number: 3, topic: 'Usaha & Energi', question_text: 'Benda bermassa 2 kg jatuh bebas dari ketinggian 10 m (g = 10 m/s²). Energi kinetik benda saat berada di ketinggian 4 m dari tanah adalah...', option_a: '80 J', option_b: '100 J', option_c: '120 J', option_d: '160 J', option_e: '200 J', correct_option: 'C', explanation: 'Kekekalan energi mekanik: Ek = m·g·(h₁ - h₂) = 2 × 10 × (10 - 4) = 120 Joule.' },
      { id: 304, package_id: 3, question_number: 4, topic: 'Momentum', question_text: 'Sebuah bola bermassa 0,5 kg bergerak dengan kecepatan 8 m/s. Besar momentum bola tersebut adalah...', option_a: '2 kg·m/s', option_b: '4 kg·m/s', option_c: '8 kg·m/s', option_d: '16 kg·m/s', option_e: '32 kg·m/s', correct_option: 'B', explanation: 'p = m · v = 0,5 × 8 = 4 kg·m/s.' },
      { id: 305, package_id: 3, question_number: 5, topic: 'Impuls', question_text: 'Gaya sebesar 50 N bekerja pada benda selama 0,2 detik. Impuls yang diterima benda adalah...', option_a: '5 N·s', option_b: '10 N·s', option_c: '25 N·s', option_d: '50 N·s', option_e: '250 N·s', correct_option: 'B', explanation: 'I = F · Δt = 50 × 0,2 = 10 N·s.' }
    ],
    4: [
      { id: 401, package_id: 4, question_number: 1, topic: 'Silogisme', question_text: 'Jika hari ini hujan, maka lapangan basah. Jika lapangan basah, maka latihan basket dibatalkan. Hari ini hujan. Simpulan yang sah adalah...', option_a: 'Latihan basket tetap dilaksanakan.', option_b: 'Lapangan kering dan latihan batal.', option_c: 'Latihan basket dibatalkan.', option_d: 'Jika latihan batal, hari ini hujan.', option_e: 'Lapangan basah meski tidak hujan.', correct_option: 'C', explanation: 'Silogisme: P → Q dan Q → R menghasilkan P → R. Karena P benar, maka R (latihan basket dibatalkan) benar.' },
      { id: 402, package_id: 4, question_number: 2, topic: 'Deret', question_text: 'Lanjutkan pola deret: 2, 5, 11, 23, 47, ...', option_a: '71', option_b: '85', option_c: '94', option_d: '95', option_e: '97', correct_option: 'D', explanation: 'Pola ×2 + 1: 47 × 2 + 1 = 95.' },
      { id: 403, package_id: 4, question_number: 3, topic: 'Analitik', question_text: 'Ani lebih tinggi dari Budi. Cici lebih pendek dari Ani tetapi lebih tinggi dari Dodi. Budi lebih tinggi dari Cici. Siswa yang paling tinggi adalah...', option_a: 'Ani', option_b: 'Budi', option_c: 'Cici', option_d: 'Dodi', option_e: 'Budi dan Cici', correct_option: 'A', explanation: 'Urutan dari tertinggi: Ani > Budi > Cici > Dodi.' },
      { id: 404, package_id: 4, question_number: 4, topic: 'Ekuivalensi', question_text: 'Pernyataan "Jika Anda rajin berlatih, maka Anda siap menghadapi ujian" ekuivalen dengan...', option_a: 'Jika Anda tidak rajin berlatih, maka Anda tidak siap menghadapi ujian.', option_b: 'Jika Anda tidak siap menghadapi ujian, maka Anda tidak rajin berlatih.', option_c: 'Anda rajin berlatih dan Anda siap menghadapi ujian.', option_d: 'Jika Anda siap menghadapi ujian, maka Anda rajin berlatih.', option_e: 'Anda tidak siap menghadapi ujian atau Anda tidak rajin berlatih.', correct_option: 'B', explanation: 'Implikasi P → Q ekuivalen dengan kontraposisinya ~Q → ~P.' },
      { id: 405, package_id: 4, question_number: 5, topic: 'Deret Huruf', question_text: 'Lanjutkan pola huruf berikut: A, C, F, J, O, ...', option_a: 'S', option_b: 'T', option_c: 'U', option_d: 'V', option_e: 'W', correct_option: 'C', explanation: 'Selisih posisi alfabet: +2, +3, +4, +5, +6. O adalah huruf ke-15, maka 15 + 6 = 21 (U).' }
    ],
    5: [
      { id: 501, package_id: 5, question_number: 1, topic: 'Asam-Basa', question_text: 'Larutan NaOH 0,01 M pada suhu 25°C memiliki nilai pH sebesar...', option_a: '2', option_b: '4', option_c: '10', option_d: '12', option_e: '13', correct_option: 'D', explanation: 'NaOH basa kuat: [OH⁻] = 10⁻² M → pOH = 2 → pH = 14 - 2 = 12.' },
      { id: 502, package_id: 5, question_number: 2, topic: 'Buffer', question_text: 'Campuran larutan berikut yang dapat membentuk larutan penyangga asam adalah...', option_a: 'HCl + NaCl', option_b: 'CH₃COOH + CH₃COONa', option_c: 'NH₃ + NaOH', option_d: 'H₂SO₄ + K₂SO₄', option_e: 'NaOH + KCl', correct_option: 'B', explanation: 'Larutan penyangga asam terdiri dari asam lemah (CH₃COOH) dan basa konjugasinya (CH₃COONa).' },
      { id: 503, package_id: 5, question_number: 3, topic: 'Kesetimbangan', question_text: 'Pada reaksi eksoterm: N₂(g) + 3H₂(g) ⇌ 2NH₃(g) ΔH = -92 kJ, jika tekanan diperbesar maka kesetimbangan akan bergeser ke...', option_a: 'Kiri (reaktan)', option_b: 'Kanan (produk NH₃)', option_c: 'Tidak bergeser', option_d: 'Berhenti bereaksi', option_e: 'Menurunkan suhu saja', correct_option: 'B', explanation: 'Tekanan diperbesar menggeser kesetimbangan ke arah jumlah koefisien gas lebih kecil (kanan: 2 mol < kiri: 4 mol).' },
      { id: 504, package_id: 5, question_number: 4, topic: 'pH Asam Lemah', question_text: 'Jika Ka asam asetat = 10⁻⁵ dan konsentrasinya 0,1 M, maka pH larutan adalah...', option_a: '1', option_b: '2', option_c: '3', option_d: '4', option_e: '5', correct_option: 'C', explanation: '[H⁺] = √(Ka · M) = √(10⁻⁵ · 10⁻¹) = 10⁻³ M → pH = 3.' },
      { id: 505, package_id: 5, question_number: 5, topic: 'Tetapan Kc', question_text: 'Rumus tetapan kesetimbangan Kc untuk reaksi CaCO₃(s) ⇌ CaO(s) + CO₂(g) adalah...', option_a: '[CaO][CO₂]/[CaCO₃]', option_b: '[CO₂]', option_c: '[CaO]/[CaCO₃]', option_d: '1/[CO₂]', option_e: '[CaCO₃]/[CO₂]', correct_option: 'B', explanation: 'Fasa padat (s) tidak dimasukkan ke dalam persamaan Kc, sehingga hanya tersisa [CO₂].' }
    ],
    6: [
      { id: 601, package_id: 6, question_number: 1, topic: 'Literasi Data', question_text: 'Ketika membaca infografis survei pendidikan, hal pertama yang harus diperiksa untuk menilai kredibilitas data adalah...', option_a: 'Warna desain grafisnya', option_b: 'Ukuran sampel, metode pengumpulan, dan sumber resmi data', option_c: 'Jumlah komentar di media sosial', option_d: 'Panjang judul infografis', option_e: 'Banyaknya ikon yang digunakan', correct_option: 'B', explanation: 'Validitas data ditentukan oleh metodologi, ukuran sampel representatif, dan kredibilitas lembaga penerbit.' },
      { id: 602, package_id: 6, question_number: 2, topic: 'Berpikir Kritis', question_text: 'Korelasi antara dua variabel (misalnya jumlah kedai kopi dan nilai ujian di sebuah kota) tidak serta-merta membuktikan hubungan sebab-akibat. Prinsip ini dikenal sebagai...', option_a: 'Generalisasi tergesa-gesa', option_b: 'Correlation does not imply causation', option_c: 'Ad hominem', option_d: 'Slippery slope', option_e: 'Circular reasoning', correct_option: 'B', explanation: 'Dua hal yang bergerak bersamaan bisa disebabkan faktor ketiga atau kebetulan statistik.' },
      { id: 603, package_id: 6, question_number: 3, topic: 'Literasi Digital', question_text: 'Manakah praktik paling aman saat menerima tautan beasiswa melalui pesan berantai?', option_a: 'Langsung mengisi formulir dengan data NIK', option_b: 'Meneruskan ke grup kelas agar ramai', option_c: 'Memverifikasi domain resmi penyelenggara melalui situs resmi atau kanal terverifikasi', option_d: 'Mengunduh file APK yang dilampirkan', option_e: 'Mengirimkan OTP ke pengirim pesan', correct_option: 'C', explanation: 'Selalu verifikasi ke sumber/domain resmi untuk menghindari phishing.' },
      { id: 604, package_id: 6, question_number: 4, topic: 'Manajemen Belajar', question_text: 'Teknik belajar yang menguji ingatan secara aktif tanpa melihat buku terlebih dahulu disebut...', option_a: 'Passive rereading', option_b: 'Active recall', option_c: 'Highlighting', option_d: 'Multitasking', option_e: 'Cramming', correct_option: 'B', explanation: 'Active recall memaksa otak mengambil informasi dari memori, memperkuat jalur neural.' },
      { id: 605, package_id: 6, question_number: 5, topic: 'Berpikir Kritis', question_text: 'Kecenderungan seseorang hanya mencari informasi yang mendukung keyakinannya sendiri disebut...', option_a: 'Confirmation bias', option_b: 'Growth mindset', option_c: 'Metacognition', option_d: 'Peer review', option_e: 'Triangulation', correct_option: 'A', explanation: 'Confirmation bias terjadi saat seseorang mengabaikan bukti tandingan dan hanya memilih bukti yang sesuai asumsinya.' }
    ]
  },

  quizAttempts: [
    { id: 1, package_id: 4, package_title: 'Pengayaan Penalaran Logis dan Silogisme', jenjang: 'SMA Kelas 12', subject_group: 'Literasi & Penalaran', difficulty: 'Sulit', score: 82, accuracy: 80, correct_count: 4, wrong_count: 1, blank_count: 0, duration_seconds: 980, xp_earned: 180, completed_at: '2026-12-04T15:10:00Z', answers: { 401: 'C', 402: 'D', 403: 'A', 404: 'B', 405: 'A' } },
    { id: 2, package_id: 2, package_title: 'Latihan Intensif Matematika: Turunan, Integral & Peluang', jenjang: 'SMA Kelas 12', subject_group: 'Matematika & Sains', difficulty: 'Sedang', score: 76, accuracy: 80, correct_count: 4, wrong_count: 1, blank_count: 0, duration_seconds: 1140, xp_earned: 150, completed_at: '2026-12-01T18:20:00Z', answers: { 201: 'B', 202: 'C', 203: 'B', 204: 'B', 205: 'C' } },
    { id: 3, package_id: 3, package_title: 'Latihan Fisika: Mekanika, Usaha & Momentum', jenjang: 'SMA Kelas 12', subject_group: 'Matematika & Sains', difficulty: 'Mudah', score: 90, accuracy: 100, correct_count: 5, wrong_count: 0, blank_count: 0, duration_seconds: 840, xp_earned: 120, completed_at: '2026-11-28T14:00:00Z', answers: { 301: 'C', 302: 'C', 303: 'C', 304: 'B', 305: 'B' } }
  ],

  discussions: [
    {
      id: 1,
      user_id: 1,
      author_name: 'Rafi Pratama',
      author_avatar: 'https://api.dicebear.com/9.x/avataaars/svg?seed=RafiPratama&backgroundColor=b6e3f4',
      author_level: 'SMA Kelas 12',
      author_xp: 2480,
      title: 'Bagaimana membedakan penggunaan integral parsial vs substitusi pada soal matematika?',
      body: 'Saya sering bingung ketika melihat integral berbentuk x · sin(x²) dx dibandingkan x · sin(x) dx. Ada trik cepat untuk langsung tahu mana yang pakai substitusi dan mana yang harus pakai parsial?',
      subject: 'Matematika',
      level: 'Persiapan TKA',
      tags: ['Kalkulus', 'Integral', 'Matematika'],
      likes_count: 18,
      is_liked: false,
      views_count: 142,
      is_solved: true,
      created_at: '2026-12-06T11:30:00Z',
      replies: [
        {
          id: 1,
          user_id: 2,
          author_name: 'Nadia Kusuma',
          author_avatar: 'https://api.dicebear.com/9.x/avataaars/svg?seed=NadiaKusuma&backgroundColor=ffd5dc',
          author_level: 'SMA Kelas 12',
          body: 'Trik paling gampang: cek apakah ada bagian fungsi yang turunannya muncul sebagai faktor lain! Pada x · sin(x²), turunan x² adalah 2x (ada faktor x di luar), jadi pakai SUBSTITUSI. Sedangkan pada x · sin(x), turunan x adalah 1 (tidak menyederhanakan sin x), jadi pakai PARSIAL (u = x, dv = sin x dx).',
          likes_count: 15,
          is_liked: false,
          is_best_answer: true,
          created_at: '2026-12-06T12:15:00Z'
        },
        {
          id: 2,
          user_id: 3,
          author_name: 'Bagas Wijaya',
          author_avatar: 'https://api.dicebear.com/9.x/avataaars/svg?seed=BagasWijaya&backgroundColor=c0aede',
          author_level: 'SMA Kelas 12',
          body: 'Setuju banget sama penjelasan Nadia! Cara cek turunan ini juga berlaku untuk fungsi eksponen e^(x²) vs x · e^x.',
          likes_count: 6,
          is_liked: false,
          is_best_answer: false,
          created_at: '2026-12-06T13:05:00Z'
        }
      ]
    },
    {
      id: 2,
      user_id: 2,
      author_name: 'Nadia Kusuma',
      author_avatar: 'https://api.dicebear.com/9.x/avataaars/svg?seed=NadiaKusuma&backgroundColor=ffd5dc',
      author_level: 'SMA Kelas 12',
      author_xp: 3890,
      title: 'Cara cepat menentukan pereaksi pembatas jika ada dua reaksi berurutan',
      body: 'Halo teman-teman, untuk soal stoikiometri yang reaksinya bertahap (misalnya hasil reaksi 1 dipakai lagi di reaksi 2), apakah koefisien antar persamaan perlu disamakan terlebih dahulu?',
      subject: 'Kimia',
      level: 'SMA Kelas 12',
      tags: ['Stoikiometri', 'Mol', 'KimiaDasar'],
      likes_count: 24,
      is_liked: true,
      views_count: 215,
      is_solved: true,
      created_at: '2026-12-05T14:20:00Z',
      replies: [
        {
          id: 3,
          user_id: 3,
          author_name: 'Bagas Wijaya',
          author_avatar: 'https://api.dicebear.com/9.x/avataaars/svg?seed=BagasWijaya&backgroundColor=c0aede',
          author_level: 'SMA Kelas 12',
          body: 'Tidak harus disamakan di awal asalkan kamu menghitung mol produk dari reaksi pertama secara eksak, lalu nilai mol itu langsung dibawa sebagai mol mula-mula di reaksi kedua.',
          likes_count: 11,
          is_liked: false,
          is_best_answer: true,
          created_at: '2026-12-05T16:10:00Z'
        }
      ]
    },
    {
      id: 3,
      user_id: 3,
      author_name: 'Bagas Wijaya',
      author_avatar: 'https://api.dicebear.com/9.x/avataaars/svg?seed=BagasWijaya&backgroundColor=c0aede',
      author_level: 'SMA Kelas 12',
      author_xp: 3120,
      title: 'Mengapa pada bidang miring gaya normal N tidak selalu sama dengan mg cos θ?',
      body: 'Tadi di latihan soal ada benda di bidang miring yang ditarik gaya F membentuk sudut α terhadap bidang. Bagaimana pengaruhnya ke gaya normal N dan gaya geseknya?',
      subject: 'Fisika',
      level: 'SMA Kelas 12',
      tags: ['Dinamika', 'HukumNewton', 'Mekanika'],
      likes_count: 31,
      is_liked: false,
      views_count: 289,
      is_solved: false,
      created_at: '2026-12-04T09:45:00Z',
      replies: []
    },
    {
      id: 4,
      user_id: 4,
      author_name: 'Aulia Rahma',
      author_avatar: 'https://api.dicebear.com/9.x/avataaars/svg?seed=AuliaRahma&backgroundColor=d1d4f9',
      author_level: 'SMA Kelas 12',
      author_xp: 2940,
      title: 'Tips membedakan kalimat utama dan gagasan penjelas pada teks literasi panjang',
      body: 'Saat menghadapi paragraf deduktif-induktif (campuran) di literasi Bahasa Indonesia, sering kali kalimat awal dan akhir sama-sama tampak penting. Bagaimana cara memilih opsi yang paling akurat?',
      subject: 'Bahasa Indonesia',
      level: 'Persiapan TKA',
      tags: ['Literasi', 'Paragraf', 'Bahasa Indonesia'],
      likes_count: 14,
      is_liked: false,
      views_count: 98,
      is_solved: false,
      created_at: '2026-12-03T17:10:00Z',
      replies: []
    }
  ],

  contributors: [
    { id: 2, name: 'Nadia Kusuma', level: 'SMA Kelas 12', xp: 3890, answers: 42, avatar_url: 'https://api.dicebear.com/9.x/avataaars/svg?seed=NadiaKusuma&backgroundColor=ffd5dc' },
    { id: 3, name: 'Bagas Wijaya', level: 'SMA Kelas 12', xp: 3120, answers: 31, avatar_url: 'https://api.dicebear.com/9.x/avataaars/svg?seed=BagasWijaya&backgroundColor=c0aede' },
    { id: 4, name: 'Aulia Rahma', level: 'SMA Kelas 12', xp: 2940, answers: 27, avatar_url: 'https://api.dicebear.com/9.x/avataaars/svg?seed=AuliaRahma&backgroundColor=d1d4f9' },
    { id: 1, name: 'Rafi Pratama', level: 'SMA Kelas 12', xp: 2480, answers: 19, avatar_url: 'https://api.dicebear.com/9.x/avataaars/svg?seed=RafiPratama&backgroundColor=b6e3f4' }
  ],

  notes: [
    {
      id: 1,
      title: 'Rangkuman Rumus Cepat Turunan & Nilai Stasioner',
      subject: 'Matematika',
      content: '1. Titik stasioner: f\'(x) = 0.\n2. Maksimum lokal jika f\'\'(x) < 0, minimum lokal jika f\'\'(x) > 0.\n3. Gradien garis singgung m = f\'(x₁). Persamaan garis: y - y₁ = m(x - x₁).',
      created_at: '2026-12-03T10:00:00Z',
      updated_at: '2026-12-05T20:15:00Z'
    },
    {
      id: 2,
      title: 'Checklist Hukum Newton & Bidang Miring Licin/Kasar',
      subject: 'Fisika',
      content: '• Uraikan berat W menjadi W sin(θ) sejajar bidang dan W cos(θ) tegak lurus bidang.\n• Gaya gesek statis maks: fs = μs · N.\n• Selalu cek arah gerak relatif sebelum menentukan arah gaya gesek!',
      created_at: '2026-12-01T14:20:00Z',
      updated_at: '2026-12-04T09:10:00Z'
    },
    {
      id: 3,
      title: 'Pola Soal Silogisme & Ekuivalensi Logika',
      subject: 'Penalaran Umum',
      content: 'Ingat! P → Q ekuivalen dengan ~Q → ~P (kontraposisi), dan juga ~P ∨ Q.\nJangan pernah menyimpulkan Q → P atau ~P → ~Q dari premis P → Q!',
      created_at: '2026-12-04T19:00:00Z',
      updated_at: '2026-12-06T10:30:00Z'
    }
  ],

  notifications: [
    {
      id: 1,
      title: 'Jawaban Baru di Forum',
      message: 'Nadia Kusuma menjawab pertanyaanmu tentang integral parsial vs substitusi.',
      type: 'forum',
      target_route: '/forum',
      is_read: false,
      created_at: '2026-12-06T12:15:00Z'
    },
    {
      id: 2,
      title: 'Simulasi Persiapan TKA Tersedia!',
      message: 'Paket latihan terpadu 25 soal sudah tersedia. Raih +350 XP dan evaluasi kesiapan akademikmu.',
      type: 'practice',
      target_route: '/latihan',
      is_read: false,
      created_at: '2026-12-06T08:00:00Z'
    },
    {
      id: 3,
      title: 'Target Belajar Harian',
      message: 'Kurang 25 menit lagi untuk mencapai target belajar 90 menit hari ini!',
      type: 'study',
      target_route: '/dashboard',
      is_read: true,
      created_at: '2026-12-05T17:00:00Z'
    }
  ]
};
