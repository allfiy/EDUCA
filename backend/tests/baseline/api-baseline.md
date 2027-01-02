# EDUCA API baseline (pre-refactoring)

Source audit: `backend/public/index.php`, `backend/src/*.php`, and `src/services/api.js` from the provided project. This records statically verifiable behavior. No live HTTP calls were available during this audit; effects depending on current database rows are marked accordingly. The browser does not call every backend route directly: routes are preserved from the backend dispatcher as well as the frontend service.

## Response conventions

JSON success helper emits `{"status":"ok","data":...}` with its supplied HTTP status. `kirim()` sets `Content-Type: application/json; charset=utf-8`, JSON_UNESCAPED_UNICODE and JSON_UNESCAPED_SLASHES, then exits. Logout and health use `{"status":"ok"}` without `data`. Errors emit `{"status":"error","message":"..."}`. Unhandled exceptions are logged server-side and return `Terjadi kesalahan di server.` with HTTP 500. The old dispatcher trims trailing slashes and returns `Alamat API tidak ditemukan.` / 404 for unmatched method or path.

## Endpoints

| Method | Endpoint | Parameters | Request body | Response and status (baseline) |
|---|---|---|---|---|
| GET | `/api/health` | — | — | 200 `{"status":"ok"}` after `SELECT 1`; DB failure 500 generic error |
| POST | `/api/register` | — | `nama`, `email`, `kata_sandi` strings | 201 data `{id:int,name,email}`; 400 invalid JSON; 422 `Nama wajib diisi, maksimal 100 karakter.`, `Format email belum benar.`, or `Kata sandi harus 6 sampai 72 karakter.`; 409 `Email sudah terdaftar.` |
| POST | `/api/login` | — | `email`, `kata_sandi` strings | 200 data `{id:int,name,email}`; 400 invalid JSON; 401 `Email atau kata sandi salah.` |
| POST | `/api/logout` | — | Frontend sends `{}` | 200 `{"status":"ok"}`; clears session array and destroys session |
| GET | `/api/me` | — | — | 200 data `{id:int,name,email}`; 401 `Silakan login dulu.` |
| PUT | `/api/user` | — | Optional `name`, `email`, `education_level`, `study_track`, `target_goal`, `daily_target_minutes`, `weekly_quiz_target`, `theme_preference`, `notify_daily`, `notify_forum` | 200 data `{id:int,name,email}`; 400 invalid JSON; 401 login required; 422 invalid required text/email; 409 `Email sudah digunakan.` |
| GET | `/api/mapel` | — | — | 200 data array `{id,nama,jumlah_materi}`; DB-derived |
| GET | `/api/materials` | Query: `mapel`, `cari` | — | 200 data array of material objects described below |
| GET | `/api/materials/{id}` | Numeric path `id` | — | 200 one material object; 404 `Materi tidak ditemukan.` |
| GET | `/api/materials/{id}/pdf` | Numeric path `id` | — | 200 inline `application/pdf` stream; 404 `Materi tidak ditemukan.`, `Materi ini belum punya PDF.`, or `File PDF tidak ditemukan.` |
| POST | `/api/materials/{id}/open` | Numeric path `id` | Optional `progress_percent`, `complete` | 200 data `{material_id:int,progress_percent:int,complete:bool}`; 400 invalid JSON; 401 login required |
| POST | `/api/materials/{id}/bookmark` | Numeric path `id` | Frontend sends no body | 200 data `{bookmarked:bool}`; 401 login required; 404 `Materi tidak ditemukan.` |
| PATCH | `/api/schedule/{id}/toggle` | Numeric path `id` | Frontend sends no body | 200 data `{id,is_completed}`; 401 login required; 404 `Jadwal tidak ditemukan.` |
| POST | `/api/practice/attempts` | — | `package_id`, `answers` (object/array), optional `flagged`, `duration_seconds` (the latter two are not read by legacy code) | 201 data `{id:int,score:number,correct_count:int,total_questions:int}`; 400 invalid JSON; 401 login required; 422 `Paket latihan tidak valid.`; 404 `Paket latihan tidak ditemukan.` |
| POST | `/api/notes` | — | `title`, `subject`, `content` strings | 201 data `{id:int}`; 400 invalid JSON; 401 login required; 422 `<field> wajib diisi dan terlalu panjang.` |
| PUT | `/api/notes/{id}` | Numeric path `id` | `title`, `subject`, `content` strings | 200 data `{id:int}`; 400 invalid JSON; 401 login required; 404 `Catatan tidak ditemukan.`; 422 field validation |
| DELETE | `/api/notes/{id}` | Numeric path `id` | — | 200 data `{id:int}`; 401 login required; 404 `Catatan tidak ditemukan.` |
| POST | `/api/forum/discussions` | — | `subject`, `title`, `body` strings; legacy accepts but ignores extra `level`, `tags` | 201 data `{id:int}`; 400 invalid JSON; 401 login required; 422 field validation or `Mata pelajaran tidak ditemukan.` |
| POST | `/api/forum/discussions/{id}/replies` | Numeric path `id` | `body` string | 201 data `{id:int}`; 400 invalid JSON; 401 login required; 422 body validation; invalid FK currently becomes generic 500 |
| POST | `/api/forum/discussions/{id}/like` | Numeric path `id` | — | 200 data `{liked:bool}`; 401 login required; invalid FK can become generic 500 |
| POST | `/api/notifications/read` | — | Frontend sends no body | 200 data `{read:true}`; 401 login required |

Material object fields: `id:int`, `title`, `description`, `content_body`, `subject`, `topic`, `level`, `duration_label`, `author_name`, `pdf_url:string|null`, `sections:[{title,content}]`. List and detail are database-derived; `topic` is currently an empty string and `author_name` is `Tim EDUCA`.

## Validation and authentication

Protected endpoints call `wajibLogin()`, which requires `$_SESSION['id_pelajar']` and reloads the student row. There is no separate role/authorization layer in the audited code. Registration trims name/email, lowercases email, validates name/email/password lengths, hashes password, regenerates session ID and stores the student ID. Login lowercases email, verifies the password hash, regenerates the session ID and stores the student ID. No file upload endpoint or multipart handling was found. PDF access is a GET file stream based on the stored PDF path, rejects paths containing `..`, and returns JSON 404 errors for missing material/file.

`public/index.php` starts the session with `cookie_httponly=true`, `cookie_samesite=Lax`, and `use_strict_mode=true`. These settings are recorded only; Stage 1 must not change them.

## Error messages observed in source

- Invalid JSON: `Data yang dikirim harus berformat JSON.` (400)
- Login required: `Silakan login dulu.` (401)
- Generic server error: `Terjadi kesalahan di server.` (500)
- Unmatched route: `Alamat API tidak ditemukan.` (404)
- Material: `Materi tidak ditemukan.`, `Materi ini belum punya PDF.`, `File PDF tidak ditemukan.`
- Schedule/note: `Jadwal tidak ditemukan.`, `Catatan tidak ditemukan.`
- Forum subject: `Mata pelajaran tidak ditemukan.`
- Practice: `Paket latihan tidak valid.`, `Paket latihan tidak ditemukan.`
- Field and account messages are listed in endpoint rows above.

## Limitations of baseline

Exact database-dependent outputs, current records, MariaDB constraint behavior, file presence, cookie headers, and actual HTTP responses were not verified against a running service. No upload implementation was present in the audited files. This baseline is source-derived and should be supplemented by runtime captures when the Docker environment is available.
