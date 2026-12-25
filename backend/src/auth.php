<?php
// Autentikasi pelajar memakai session PHP.

function dataPelajar(array $p): array
{
    // kata_sandi sengaja tidak pernah dikirim ke frontend.
    return ['id' => (int) $p['id_pelajar'], 'name' => $p['nama'], 'email' => $p['email']];
}

// POST /api/register
function register(): never
{
    $in = inputJson();
    $nama = teks($in, 'nama');
    $email = strtolower(teks($in, 'email'));
    $sandi = is_string($in['kata_sandi'] ?? null) ? $in['kata_sandi'] : '';

    if ($nama === '' || strlen($nama) > 100) {
        gagal('Nama wajib diisi, maksimal 100 karakter.', 422);
    }
    if (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 150) {
        gagal('Format email belum benar.', 422);
    }
    if (strlen($sandi) < 6 || strlen($sandi) > 72) {
        gagal('Kata sandi harus 6 sampai 72 karakter.', 422);
    }

    try {
        $q = db()->prepare('INSERT INTO pelajar (nama, email, kata_sandi) VALUES (?, ?, ?)');
        $q->execute([$nama, $email, password_hash($sandi, PASSWORD_BCRYPT)]);
    } catch (PDOException $e) {
        if (($e->errorInfo[1] ?? 0) === 1062) { // email sudah ada (UNIQUE)
            gagal('Email sudah terdaftar.', 409);
        }
        throw $e;
    }

    $id = (int) db()->lastInsertId();
    session_regenerate_id(true);
    $_SESSION['id_pelajar'] = $id;
    kirim(['status' => 'ok', 'data' => ['id' => $id, 'name' => $nama, 'email' => $email]], 201);
}

// POST /api/login
function login(): never
{
    $in = inputJson();
    $sandi = is_string($in['kata_sandi'] ?? null) ? $in['kata_sandi'] : '';

    $q = db()->prepare('SELECT id_pelajar, nama, email, kata_sandi FROM pelajar WHERE email = ?');
    $q->execute([strtolower(teks($in, 'email'))]);
    $pelajar = $q->fetch();

    if (!$pelajar || !password_verify($sandi, $pelajar['kata_sandi'])) {
        gagal('Email atau kata sandi salah.', 401);
    }

    session_regenerate_id(true);
    $_SESSION['id_pelajar'] = (int) $pelajar['id_pelajar'];
    kirim(['status' => 'ok', 'data' => dataPelajar($pelajar)]);
}

// POST /api/logout
function logout(): never
{
    $_SESSION = [];
    session_destroy();
    kirim(['status' => 'ok']);
}

// Dipakai endpoint yang wajib login (nanti untuk latihan dan forum).
function wajibLogin(): array
{
    $q = db()->prepare('SELECT id_pelajar, nama, email FROM pelajar WHERE id_pelajar = ?');
    $q->execute([$_SESSION['id_pelajar'] ?? 0]);
    return $q->fetch() ?: gagal('Silakan login dulu.', 401);
}

// GET /api/me
function me(): never
{
    kirim(['status' => 'ok', 'data' => dataPelajar(wajibLogin())]);
}
