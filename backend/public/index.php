<?php
// Pintu masuk semua permintaan /api/...
ini_set('display_errors', '0');
require __DIR__ . '/../src/helpers.php';
require __DIR__ . '/../src/db.php';
require __DIR__ . '/../src/auth.php';
require __DIR__ . '/../src/materi.php';

$jalur = preg_replace('#^/api#', '', rtrim(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH), '/'));
$rute = $_SERVER['REQUEST_METHOD'] . ' ' . $jalur;

try {
    session_start(['cookie_httponly' => true, 'cookie_samesite' => 'Lax', 'use_strict_mode' => true]);

    // {status: ok} hanya jika database juga bisa dihubungi.
    if ($rute === 'GET /health') {
        db()->query('SELECT 1');
        kirim(['status' => 'ok']);
    }

    match ($rute) {
        'POST /register' => register(),
        'POST /login'    => login(),
        'POST /logout'   => logout(),
        'GET /me'        => me(),
        'GET /mapel'     => daftarMapel(),
        'GET /materials' => daftarMateri(),
        default          => null,
    };
    if (preg_match('#^GET /materials/(\d+)$#', $rute, $m)) {
        detailMateri((int) $m[1]);
    }
    if (preg_match('#^GET /materials/(\d+)/pdf$#', $rute, $m)) {
        pdfMateri((int) $m[1]);
    }
    gagal('Alamat API tidak ditemukan.', 404);
} catch (Throwable $e) {
    error_log((string) $e); // detail hanya masuk log server
    gagal('Terjadi kesalahan di server.', 500);
}
