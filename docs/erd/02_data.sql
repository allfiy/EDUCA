
INSERT INTO mata_pelajaran (id_mapel, nama_mapel) VALUES
(1, 'Pemrograman Web'),
(2, 'Basis Data'),
(3, 'Jaringan Komputer'),
(4, 'Matematika'),
(5, 'Bahasa Inggris');

INSERT INTO pelajar (id_pelajar, nama, email, kata_sandi) VALUES
(1, 'Andi Pratama', 'andi@email.com', 'andi123'),
(2, 'Budi Santoso', 'budi@email.com', 'budi123'),
(3, 'Citra Lestari', 'citra@email.com', 'citra123'),
(4, 'Dinda Putri', 'dinda@email.com', 'dinda123'),
(5, 'Eko Saputra', 'eko@email.com', 'eko123');

INSERT INTO topik (id_topik, id_mapel, nama_topik) VALUES
(1, 1, 'HTML dan CSS'),
(2, 1, 'JavaScript Dasar'),
(3, 2, 'SQL Dasar'),
(4, 3, 'Dasar Jaringan'),
(5, 4, 'Aljabar Dasar');

INSERT INTO materi (id_materi, id_topik, judul, isi) VALUES
(1, 1, 'Pengenalan HTML', 'Materi mengenai struktur dasar HTML.'),
(2, 1, 'Pengenalan CSS', 'Materi mengenai penggunaan CSS.'),
(3, 2, 'Variabel JavaScript', 'Materi mengenai variabel dalam JavaScript.'),
(4, 2, 'Fungsi JavaScript', 'Materi mengenai fungsi dalam JavaScript.'),
(5, 3, 'Pengenalan SQL', 'Materi mengenai dasar perintah SQL.'),
(6, 3, 'Perintah SELECT', 'Materi mengenai pengambilan data menggunakan SELECT.'),
(7, 4, 'Pengenalan Jaringan', 'Materi mengenai konsep dasar jaringan komputer.'),
(8, 5, 'Persamaan Linear', 'Materi mengenai persamaan linear satu variabel.');

INSERT INTO latihan_soal (id_latihan, id_topik, judul, deskripsi) VALUES
(1, 1, 'Latihan HTML dan CSS', 'Latihan mengenai HTML dan CSS.'),
(2, 2, 'Latihan JavaScript', 'Latihan mengenai dasar JavaScript.'),
(3, 3, 'Latihan SQL Dasar', 'Latihan mengenai perintah SQL.'),
(4, 4, 'Latihan Jaringan Komputer', 'Latihan mengenai jaringan komputer.'),
(5, 5, 'Latihan Aljabar', 'Latihan mengenai aljabar dasar.');

INSERT INTO pertanyaan (id_pertanyaan, id_latihan, teks_pertanyaan, pembahasan) VALUES
(1, 1, 'Apa fungsi utama HTML?', 'HTML digunakan untuk membangun struktur halaman web.'),
(2, 1, 'Apa fungsi CSS?', 'CSS digunakan untuk mengatur tampilan halaman web.'),
(3, 2, 'Kata kunci untuk mendeklarasikan variabel JavaScript adalah?', 'JavaScript menggunakan let, const, dan var.'),
(4, 2, 'Bagaimana cara menampilkan pesan ke console?', 'Gunakan console.log().'),
(5, 3, 'Perintah SQL untuk mengambil data adalah?', 'SELECT digunakan untuk mengambil data.'),
(6, 3, 'Klausa untuk menyaring data adalah?', 'WHERE digunakan untuk memberikan kondisi.'),
(7, 4, 'Perangkat yang menghubungkan beberapa jaringan disebut?', 'Router menghubungkan jaringan yang berbeda.'),
(8, 4, 'Apa kepanjangan dari LAN?', 'LAN adalah Local Area Network.'),
(9, 5, 'Berapakah nilai x dari persamaan x + 5 = 10?', 'Nilai x adalah 5.'),
(10, 5, 'Berapakah hasil dari 3 × 4?', 'Hasil perkalian adalah 12.');

INSERT INTO pilihan_jawaban (id_pilihan, id_pertanyaan, teks_pilihan, is_benar) VALUES
(1, 1, 'Membuat struktur halaman web', 1),
(2, 1, 'Mengatur koneksi internet', 0),
(3, 1, 'Mengelola database', 0),
(4, 2, 'Mengatur tampilan halaman web', 1),
(5, 2, 'Membuat tabel database', 0),
(6, 2, 'Menghubungkan jaringan', 0),
(7, 3, 'let, const, dan var', 1),
(8, 3, 'SELECT, INSERT, UPDATE', 0),
(9, 3, 'HTML dan CSS', 0),
(10, 4, 'alert()', 0),
(11, 4, 'console.log()', 1),
(12, 4, 'document.write()', 0),
(13, 5, 'SELECT', 1),
(14, 5, 'DELETE', 0),
(15, 5, 'DROP', 0),
(16, 6, 'ORDER BY', 0),
(17, 6, 'WHERE', 1),
(18, 6, 'GROUP BY', 0),
(19, 7, 'Router', 1),
(20, 7, 'Keyboard', 0),
(21, 7, 'Monitor', 0),
(22, 8, 'Large Area Network', 0),
(23, 8, 'Local Area Network', 1),
(24, 8, 'Long Access Network', 0),
(25, 9, '3', 0),
(26, 9, '5', 1),
(27, 9, '10', 0),
(28, 10, '7', 0),
(29, 10, '12', 1),
(30, 10, '15', 0);

INSERT INTO percobaan_latihan (id_percobaan, id_pelajar, id_latihan, waktu_mulai, waktu_kirim) VALUES
(1, 1, 1, '2026-11-25 08:00:00', '2026-11-25 08:20:00'),
(2, 2, 2, '2026-11-25 09:00:00', '2026-11-25 09:25:00'),
(3, 3, 1, '2026-11-26 08:30:00', NULL),
(4, 1, 2, '2026-11-26 10:00:00', '2026-11-26 10:20:00'),
(5, 4, 3, '2026-11-27 08:00:00', '2026-11-27 08:30:00'),
(6, 5, 4, '2026-11-27 09:00:00', NULL),
(7, 2, 3, '2026-11-28 10:00:00', '2026-11-28 10:25:00'),
(8, 3, 4, '2026-11-29 08:00:00', '2026-11-29 08:30:00');

INSERT INTO jawaban_pelajar (id_percobaan, id_pertanyaan, id_pilihan) VALUES
(1, 1, 1),
(1, 2, 4),
(2, 3, 7),
(2, 4, 12),
(3, 1, 2),
(4, 3, 7),
(4, 4, 11),
(5, 5, 13),
(5, 6, 17),
(6, 7, 20),
(7, 5, 14),
(7, 6, 17),
(8, 7, 19);

INSERT INTO diskusi (id_diskusi, id_pelajar, id_topik, judul, isi, waktu_dibuat) VALUES
(1, 1, 1, 'Perbedaan HTML dan CSS', 'Apa perbedaan fungsi HTML dan CSS?', '2026-11-20 08:00:00'),
(2, 2, 3, 'Kesulitan Memahami SQL', 'Saya masih kesulitan memahami perintah SQL.', '2026-11-20 09:00:00'),
(3, 3, 2, 'Belajar JavaScript', 'Bagaimana cara belajar JavaScript untuk pemula?', '2026-11-21 10:00:00'),
(4, 1, 3, 'Primary Key dan Foreign Key', 'Apa perbedaan primary key dan foreign key?', '2026-11-22 08:30:00'),
(5, 4, 4, 'Fungsi Router', 'Apa fungsi router dalam jaringan komputer?', '2026-11-23 09:00:00'),
(6, 5, 5, 'Belajar Persamaan Linear', 'Bagaimana cara menyelesaikan persamaan linear?', '2026-11-24 10:00:00'),
(7, 2, 1, 'Struktur HTML', 'Bagaimana struktur dokumen HTML yang benar?', '2026-11-25 11:00:00'),
(8, 3, 3, 'Latihan Query SQL', 'Adakah tips untuk memahami query SQL?', '2026-11-26 13:00:00');

INSERT INTO tanggapan_diskusi (id_tanggapan, id_diskusi, id_pelajar, isi, waktu_dibuat) VALUES
(1, 1, 2, 'HTML untuk struktur, CSS untuk tampilan.', '2026-11-20 08:30:00'),
(2, 1, 3, 'Benar, keduanya saling melengkapi.', '2026-11-20 09:00:00'),
(3, 2, 1, 'Coba mulai dari SELECT dan WHERE.', '2026-11-20 10:00:00'),
(4, 3, 4, 'Mulailah dengan memahami variabel.', '2026-11-21 11:00:00'),
(5, 4, 5, 'Primary key mengidentifikasi data, foreign key menghubungkan tabel.', '2026-11-22 09:00:00'),
(6, 5, 1, 'Router menghubungkan jaringan yang berbeda.', '2026-11-23 10:00:00'),
(7, 6, 2, 'Pindahkan konstanta ke sisi yang berlawanan.', '2026-11-24 11:00:00'),
(8, 7, 3, 'Gunakan elemen html, head, dan body.', '2026-11-25 12:00:00');
