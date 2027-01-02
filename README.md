# EDUCA

EDUCA adalah portal belajar berbasis Vue 3, PHP Native, dan MariaDB. Proyek menyediakan pustaka materi, latihan, profil pelajar, dan forum diskusi. Aplikasi web berjalan bersama API PHP dan satu database MariaDB bernama `educa`.

## Teknologi

- Frontend: Vue 3, Vite, dan `lucide-vue-next`
- Backend: PHP Native dengan PDO
- Database: MariaDB 11.4
- Lingkungan lokal: Docker Compose dan phpMyAdmin

## Menjalankan dengan Docker

Pastikan Docker Desktop dan Docker Compose sudah berjalan. Dari direktori utama proyek, siapkan konfigurasi lokal bila file `.env` belum ada:

```powershell
Copy-Item .env.example .env
```

Sesuaikan password di `.env`, lalu jalankan:

```powershell
docker compose up -d --build
docker compose ps
```

Buka layanan berikut:

| Layanan | Alamat |
| --- | --- |
| EDUCA | http://localhost:8080 |
| phpMyAdmin | http://localhost:8082 |
| MariaDB dari komputer host | `127.0.0.1:3307` |

Aplikasi di dalam jaringan Docker menghubungi database melalui host `databaseserver` dan port `3306`. Kredensial database dibaca dari `.env`; jangan masukkan file `.env` ke Git.

## Database

Database utama hanya satu, bernama `educa`. Saat volume database masih kosong, Docker mengimpor `docs/erd/educa.sql`, kemudian menjalankan `backend/database/migrations/002_fitur_pelajar.sql` pada database yang sama.

File SQL pada `/docker-entrypoint-initdb.d` hanya diproses saat MariaDB membuat data directory baru. Mengubah dump SQL tidak mengubah database yang sudah tersimpan di volume Docker. Untuk volume yang sudah ada, lakukan impor secara manual melalui phpMyAdmin setelah memastikan data yang diperlukan sudah dicadangkan.

Volume database bertahan setelah `docker compose down`. Perintah `docker compose down -v` menghapus volume dan seluruh data database; gunakan hanya bila memang ingin menghapus database lokal.

## Frontend

Untuk menjalankan Vite dalam mode pengembangan:

```powershell
npm ci
npm run dev
```

Server Vite berjalan di port `5173` dan meneruskan request `/api` ke webserver Docker pada port `8080`.

Docker menyajikan frontend dari `webserver/webfolder`. Untuk memperbarui berkas frontend yang digunakan Docker, buat build ke folder tersebut:

```powershell
npm run build -- --outDir webserver/webfolder
```

Setelah build, muat ulang browser. Jika browser masih menampilkan tampilan lama, lakukan hard refresh dengan `Ctrl+F5`.

## Backend dan API

Backend PHP berada di `backend/`. Alur request disusun sebagai berikut:

```text
Routes → Controllers → Services → Repositories → PDO
```

- `backend/public/index.php`: entry point HTTP
- `backend/routes/`: pendaftaran endpoint
- `backend/src/Controllers/`: penerjemah request dan response
- `backend/src/Services/`: validasi dan aturan bisnis
- `backend/src/Repositories/`: query database
- `backend/database/`: dump, migration, dan skrip pemeliharaan

Dokumentasi backend lebih lengkap ada di [`backend/README.md`](backend/README.md).

Endpoint health: `GET /api/health`. Daftar diskusi forum dari database: `GET /api/forum/discussions`.

## File PDF materi

Berkas PDF materi disimpan sebagai file di `Materi-12/`, bukan sebagai isi blob di database. Docker memasang folder itu ke webserver agar backend dapat menyajikan PDF berdasarkan data materi.

## Menghentikan layanan

```powershell
docker compose down
```

Perintah tersebut menghentikan container dan mempertahankan volume database.
