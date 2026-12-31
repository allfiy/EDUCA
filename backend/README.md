# Backend EDUCA

Backend EDUCA menggunakan PHP Native dan MariaDB. Infrastruktur aplikasi dijalankan menggunakan Docker Compose.

Semua perintah dijalankan dari folder utama proyek EDUCA.

## 1. Persyaratan

- Docker Desktop
- Docker Compose
- Node.js dan npm (untuk pengembangan frontend)
- Git

## 2. Menjalankan Aplikasi

Jalankan container Docker:

```bash
cp .env.example .env
docker compose up -d --build
```

Pada PowerShell, gunakan `Copy-Item .env.example .env` untuk membuat file konfigurasi jika file `.env` belum ada.

Periksa status container:

```bash
docker compose ps
```

Jalankan pemeriksaan database:

```bash
MSYS_NO_PATHCONV=1 docker exec -it educa-webserver php /var/www/backend/setup.php
```

Jika pemeriksaan berhasil, backend sudah dapat terhubung dengan database.

### Alamat Aplikasi

| Layanan | Alamat |
|---|---|
| Aplikasi EDUCA | http://educa.test |
| Pemeriksaan backend | http://educa.test/api/health |
| API materi | http://educa.test/api/materials |
| phpMyAdmin | http://localhost:8082 |

Pastikan konfigurasi hosts Windows sudah memiliki:

```text
127.0.0.1 educa.test
```

## 3. Instalasi Database dari Kondisi Kosong

Pada saat volume database masih kosong, Docker Compose otomatis mengimpor satu file SQL utama:

```text
docs/erd/educa.sql
```

File tersebut memuat struktur tabel dan data awal EDUCA, termasuk kolom `file_pdf`. Setelah `docker compose up -d --build`, jalankan pemeriksaan database menggunakan `backend/setup.php`.

**Catatan:** Impor otomatis hanya terjadi ketika volume `educa-db-data` belum ada. Database aktif tidak akan ditimpa.

Untuk database yang sudah ada, impor sekali `backend/database/migrations/002_fitur_pelajar.sql` melalui phpMyAdmin sebelum memakai fitur profil, bookmark, progres materi, catatan, dan forum.

## 4. Pemeriksaan Database

File `backend/setup.php` digunakan untuk memeriksa kesiapan database.

Pemeriksaan meliputi:
- Keberadaan tabel yang dibutuhkan.
- Keberadaan kolom penting pada tabel `materi`.
- Jumlah materi.
- Jumlah mata pelajaran.
- Jumlah pelajar.

Skrip ini tidak menghapus atau mengubah data database.

## 5. Pengembangan Frontend

Jika ingin menjalankan frontend menggunakan server pengembangan Vite:

```bash
npm install
npm run dev
```

Frontend mode pengembangan biasanya dapat diakses melalui:

```text
http://localhost:5173
```

## 6. Daftar API

| Metode | Alamat | Isi yang dikirim |
|---|---|---|
| GET | /api/health | - |
| POST | /api/register | nama, email, kata_sandi |
| POST | /api/login | email, kata_sandi |
| POST | /api/logout | {} |
| GET | /api/me | - (wajib login) |
| GET | /api/mapel | - |
| GET | /api/materials | Filter opsional: ?mapel=Fisika&cari=magnet |
| GET | /api/materials/{id} | - |
| GET | /api/materials/{id}/pdf | - |
| PUT | /api/user | Profil dan preferensi pengguna |
| POST | /api/materials/{id}/open | complete, progress_percent |
| POST | /api/materials/{id}/bookmark | - |
| PATCH | /api/schedule/{id}/toggle | - |
| POST | /api/practice/attempts | package_id, answers, flagged, duration_seconds |
| POST | /api/forum/discussions | title, body, subject, level, tags |
| POST | /api/forum/discussions/{id}/replies | body |
| POST | /api/forum/discussions/{id}/like | - |
| POST | /api/notes | title, subject, content |
| PUT | /api/notes/{id} | title, subject, content |
| DELETE | /api/notes/{id} | - |
| POST | /api/notifications/read | - |

Format respons berhasil:

```json
{"status":"ok","data":...}
```

Format respons gagal:

```json
{"status":"error","message":"..."}
```

## 7. Menambah API Baru

1. Buat fungsi atau file baru di folder `src/`, misalnya `src/latihan.php`.
2. Panggil `wajibLogin()` jika endpoint harus membutuhkan autentikasi.
3. Daftarkan alamat endpoint di `public/index.php`.

## 8. Konfigurasi Database

Konfigurasi koneksi database disimpan melalui file `.env` di folder utama proyek.

Pastikan konfigurasi host database menggunakan nama service Docker:

```text
DB_HOST=databaseserver
DB_PORT=3306
DB_NAME=educa
```

Jangan memasukkan password database asli ke README atau repository publik.
