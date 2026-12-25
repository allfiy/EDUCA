<?php
ini_set('display_errors', '0');

require __DIR__ . '/../src/helpers.php';
require __DIR__ . '/../src/db.php';
require __DIR__ . '/../src/auth.php';
require __DIR__ . '/../src/materi.php';

session_start([
    'cookie_httponly' => true,
    'cookie_samesite' => 'Lax',
    'use_strict_mode' => true,
]);

$method = $_SERVER['REQUEST_METHOD'];
$url = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
$url = rtrim($url, '/');

try {
    if ($method == 'GET' && $url == '/api/health') {
        db()->query("SELECT 1");
        kirim(['status' => 'ok']);
    } elseif ($method == 'POST' && $url == '/api/register') {
        register();
    } elseif ($method == 'POST' && $url == '/api/login') {
        login();
    } elseif ($method == 'POST' && $url == '/api/logout') {
        logout();
    } elseif ($method == 'GET' && $url == '/api/me') {
        profilSaya();
    } elseif ($method == 'GET' && $url == '/api/mapel') {
        daftarMapel();
    } elseif ($method == 'GET' && $url == '/api/materials') {
        daftarMateri();
    } elseif ($method == 'GET' && preg_match('#^/api/materials/(\d+)$#', $url, $cocok)) {
        detailMateri($cocok[1]);
    } elseif ($method == 'GET' && preg_match('#^/api/materials/(\d+)/pdf$#', $url, $cocok)) {
        bukaPdf($cocok[1]);
    } else {
        gagal('Alamat API tidak ditemukan.', 404);
    }
} catch (Throwable $e) {
    error_log($e->getMessage());
    gagal('Terjadi kesalahan di server.', 500);
}
