# Backend EDUCA

Backend EDUCA memakai PHP Native, PDO, dan MariaDB. Class dimuat melalui `backend/autoload.php`; Composer, ORM, dan framework backend tidak digunakan.

## Struktur

```text
backend/
├── config/                  # Konfigurasi aplikasi dan koneksi database
├── database/                # Dump SQL, migration, maintenance, dan seed
├── public/index.php         # Entry point HTTP
├── routes/api.php           # Penggabung route modul
├── routes/modules/          # Route API per modul
└── src/
    ├── Controllers/         # Penangan request dan response HTTP
    ├── Core/                # Request, Response, Router, Database, Validator
    ├── Helpers/             # Utilitas sesi
    ├── Middleware/          # Pemeriksaan akses endpoint
    ├── Repositories/        # Query database melalui PDO
    └── Services/            # Validasi dan aturan bisnis
```

Alur endpoint: Routes → Controllers → Services → Repositories → PDO. Satu koneksi PDO dibuat saat bootstrap lalu diberikan ke repository melalui constructor. Query dengan masukan pengguna memakai prepared statements.

## Database

Aplikasi menggunakan satu database, `educa`. Konfigurasi koneksi berasal dari environment: `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, dan `DB_PASSWORD`. Backend membaca `.env` di root proyek sebagai fallback lokal.

Pada konfigurasi Docker utama, MariaDB mengimpor `docs/erd/educa.sql` dan menjalankan `database/migrations/002_fitur_pelajar.sql` saat volume database baru dibuat. SQL bootstrap tidak dijalankan ulang untuk volume yang sudah ada.

## Menjalankan

Jalankan perintah dari root proyek EDUCA:

```powershell
docker compose up -d --build
```

API tersedia pada `http://localhost:8080/api`; phpMyAdmin tersedia pada `http://localhost:8082`. Endpoint pemeriksaan koneksi: `GET /api/health`.

## Forum diskusi

`GET /api/forum/discussions` membaca diskusi, penulis, mata pelajaran, balasan, dan jumlah suka dari database. Endpoint tulis memerlukan sesi pelajar:

- `POST /api/forum/discussions`
- `POST /api/forum/discussions/{id}/replies`
- `POST /api/forum/discussions/{id}/like`

## Latihan soal

Paket latihan disimpan di tabel `latihan_soal`, `pertanyaan`, dan `pilihan_jawaban`. Isinya berasal dari `database/migrations/003_latihan_soal.sql`, yang aman dijalankan berulang. Kolom `pertanyaan.tipe` berisi `pg` (pilihan ganda), `kompleks` (jawaban lebih dari satu), atau `bs` (benar/salah per pernyataan).

- `GET /api/practice/packages`: daftar paket
- `GET /api/practice/packages/{id}`: soal tanpa kunci jawaban
- `POST /api/practice/attempts`: kumpulkan jawaban; server menilai lalu mengirim kunci dan pembahasan (perlu login)
- `GET /api/practice/attempts` dan `GET /api/practice/attempts/{id}`: riwayat dan pembahasan milik pelajar (perlu login)

Teks soal dan pilihan ditampilkan sebagai HTML, jadi isinya hanya boleh berasal dari tim EDUCA, bukan masukan pengguna.

Untuk database yang sudah berjalan:

```sh
docker exec -i databaseserver sh -c 'mariadb -uroot -p"$MARIADB_ROOT_PASSWORD" educa' < backend/database/migrations/003_latihan_soal.sql
```

## PDF materi

PDF disimpan sebagai file pada folder `Materi-12/` di root proyek. Backend memakai mount Docker `/var/www/materi` untuk menemukan file dan menyajikannya melalui endpoint PDF materi.

## Catatan konfigurasi

Jangan commit `.env` karena berisi kredensial lokal. Jangan menghapus volume database untuk menerapkan perubahan SQL; perubahan pada database aktif perlu diimpor atau dimigrasikan secara terencana.
