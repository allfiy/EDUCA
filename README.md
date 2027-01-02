# EDUCA — Portal Belajar Digital

EDUCA adalah portal belajar digital yang membantu pelajar mengakses materi, latihan soal, dan forum diskusi dalam satu aplikasi. Materi tersedia dalam bentuk halaman belajar dan dokumen PDF.

## Fitur

- Pustaka materi berdasarkan mata pelajaran
- Dokumen PDF untuk materi tertentu
- Forum diskusi untuk bertanya dan berbagi jawaban
- Profil dan pengaturan belajar pelajar
- API backend untuk layanan aplikasi

## Teknologi

- **Frontend:** Vue 3 dan Vite
- **Backend:** PHP Native dan PDO
- **Database:** MariaDB
- **Lingkungan lokal:** Docker Compose dan phpMyAdmin

## Menjalankan EDUCA

Pastikan Docker Desktop dan Docker Compose sudah terpasang dan berjalan. Dari folder proyek, buat file konfigurasi lokal `.env` jika belum tersedia:

```powershell
Copy-Item .env.example .env
```

Isi nilai password lokal di `.env`, lalu jalankan aplikasi:

```powershell
docker compose up -d --build
```

Aplikasi dapat diakses melalui:

| Layanan | Alamat |
| --- | --- |
| EDUCA | http://localhost:8080 |
| phpMyAdmin | http://localhost:8082 |
| MariaDB dari komputer host | `127.0.0.1:3307` |

Jangan membagikan atau mengunggah `.env` karena file tersebut berisi konfigurasi lokal.

## Database

EDUCA menggunakan satu database MariaDB bernama `educa`. Ketika volume database dibuat pertama kali, Docker mengimpor `docs/erd/educa.sql` dan menjalankan migration `backend/database/migrations/002_fitur_pelajar.sql`.

Docker hanya menjalankan berkas inisialisasi tersebut pada database yang masih kosong. Jika volume database sudah berisi data, perubahan pada berkas SQL tidak diterapkan otomatis. Untuk memperbarui database yang sudah berjalan, lakukan pencadangan terlebih dahulu lalu impor atau terapkan perubahan melalui prosedur database yang sesuai.

Data database disimpan di volume Docker dan tetap tersedia setelah container dihentikan dengan `docker compose down`. Menghapus volume akan menghapus data database.

## Pengembangan frontend

Untuk menjalankan frontend menggunakan Vite:

```powershell
npm ci
npm run dev
```

Server pengembangan berjalan pada port `5173` dan meneruskan request API ke webserver lokal pada port `8080`.

Untuk memperbarui frontend yang disajikan Docker, buat build ke folder webserver:

```powershell
npm run build -- --outDir webserver/webfolder
```

## Backend

Backend memakai alur **Routes → Controllers → Services → Repositories → PDO**. Endpoint pemeriksaan layanan tersedia pada `GET /api/health`, sedangkan daftar diskusi forum tersedia pada `GET /api/forum/discussions`.

Dokumentasi struktur dan tanggung jawab file backend tersedia di [`backend/README.md`](backend/README.md).

## Berkas PDF materi

Berkas PDF disimpan di folder `Materi-12/`. Backend menyajikannya sebagai berkas, sementara informasi materi dan lokasi file dikelola melalui database.

## Menghentikan aplikasi

```powershell
docker compose down
```

Perintah tersebut menghentikan container tanpa menghapus volume database.
