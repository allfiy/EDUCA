<?php
ini_set('display_errors', '0');

require __DIR__ . '/../src/helpers.php';
require __DIR__ . '/../src/db.php';
require __DIR__ . '/../src/auth.php';
require __DIR__ . '/../src/materi.php';
require __DIR__ . '/../src/profil.php';
require __DIR__ . '/../src/materi_pelajar.php';
require __DIR__ . '/../src/jadwal.php';
require __DIR__ . '/../src/latihan.php';
require __DIR__ . '/../src/catatan.php';
require __DIR__ . '/../src/forum.php';
require __DIR__ . '/../src/notifikasi.php';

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
    } elseif ($method == 'PUT' && $url == '/api/user') {
        ubahProfil();
    } elseif ($method == 'GET' && $url == '/api/mapel') {
        daftarMapel();
    } elseif ($method == 'GET' && $url == '/api/materials') {
        daftarMateri();
    } elseif ($method == 'GET' && preg_match('#^/api/materials/(\d+)$#', $url, $cocok)) {
        detailMateri($cocok[1]);
    } elseif ($method == 'GET' && preg_match('#^/api/materials/(\d+)/pdf$#', $url, $cocok)) {
        bukaPdf($cocok[1]);
    } elseif ($method == 'POST' && preg_match('#^/api/materials/(\d+)/open$#', $url, $cocok)) {
        bukaMateriUntukPelajar($cocok[1]);
    } elseif ($method == 'POST' && preg_match('#^/api/materials/(\d+)/bookmark$#', $url, $cocok)) {
        toggleBookmarkMateri($cocok[1]);
    } elseif ($method == 'PATCH' && preg_match('#^/api/schedule/(\d+)/toggle$#', $url, $cocok)) {
        toggleJadwal($cocok[1]);
    } elseif ($method == 'POST' && $url == '/api/practice/attempts') {
        kirimPercobaanLatihan();
    } elseif ($method == 'POST' && $url == '/api/notes') {
        simpanCatatan();
    } elseif ($method == 'PUT' && preg_match('#^/api/notes/(\d+)$#', $url, $cocok)) {
        ubahCatatan($cocok[1]);
    } elseif ($method == 'DELETE' && preg_match('#^/api/notes/(\d+)$#', $url, $cocok)) {
        hapusCatatan($cocok[1]);
    } elseif ($method == 'POST' && $url == '/api/forum/discussions') {
        buatDiskusi();
    } elseif ($method == 'POST' && preg_match('#^/api/forum/discussions/(\d+)/replies$#', $url, $cocok)) {
        balasDiskusi($cocok[1]);
    } elseif ($method == 'POST' && preg_match('#^/api/forum/discussions/(\d+)/like$#', $url, $cocok)) {
        sukaDiskusi($cocok[1]);
    } elseif ($method == 'POST' && $url == '/api/notifications/read') {
        tandaiNotifikasiDibaca();
    } else {
        gagal('Alamat API tidak ditemukan.', 404);
    }
} catch (Throwable $e) {
    error_log($e->getMessage());
    gagal('Terjadi kesalahan di server.', 500);
}
