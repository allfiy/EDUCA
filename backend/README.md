# Backend EDUCA

PHP native + MariaDB. Semua perintah dijalankan dari folder utama proyek.

## Menjalankan

```
docker compose up -d --build
docker exec educa-webserver php /var/www/backend/setup.php
npm install
npm run dev
```

- Aplikasi (mode pengembangan): http://localhost:5173
- Cek backend: http://localhost:8081/api/health
- phpMyAdmin: http://localhost:8082 (root / educa123)
- Akun contoh: andi@email.com / andi123

`setup.php` aman dijalankan ulang; yang dihapus hanya 8 materi contoh bawaan `02_data.sql`.
Setelah mengubah tampilan, jalankan `npm run build`, lalu salin isi `dist` ke `webserver/webfolder`
supaya versi di http://localhost:8081 ikut berubah.

## Daftar API

| Metode | Alamat | Isi yang dikirim |
|---|---|---|
| GET | /api/health | - |
| POST | /api/register | nama, email, kata_sandi |
| POST | /api/login | email, kata_sandi |
| POST | /api/logout | {} |
| GET | /api/me | - (wajib login) |
| GET | /api/mapel | - |
| GET | /api/materials | filter opsional: ?mapel=Fisika&cari=magnet |
| GET | /api/materials/{id} | - |
| GET | /api/materials/{id}/pdf | - |

Jawaban berhasil: `{"status":"ok","data":...}`. Jawaban gagal: `{"status":"error","message":"..."}`.

## Menambah API baru

1. Buat fungsi di `src/`, misalnya `src/latihan.php`. Panggil `wajibLogin()` kalau harus login.
2. Daftarkan alamatnya di `public/index.php`.
