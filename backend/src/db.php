<?php
// Membuat koneksi database satu kali, lalu memakainya ulang.
function db(bool $pilihDatabase = true): PDO
{
    static $koneksi = [];
    if (!isset($koneksi[(int) $pilihDatabase])) {
        $c = require __DIR__ . '/../config/database.php';
        $dsn = "mysql:host={$c['host']};port={$c['port']};charset=utf8mb4"
            . ($pilihDatabase ? ";dbname={$c['name']}" : '');
        $koneksi[(int) $pilihDatabase] = new PDO($dsn, $c['user'], $c['password'], [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        ]);
    }
    return $koneksi[(int) $pilihDatabase];
}
