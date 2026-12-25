<?php
// Menyiapkan database. Aman dijalankan berulang: data yang sudah ada tidak dihapus.
if (PHP_SAPI !== 'cli') {
    exit('Jalankan lewat terminal.');
}
require __DIR__ . '/src/db.php';
$nama = (require __DIR__ . '/config/database.php')['name'];
$erd = getenv('ERD_DIR') ?: __DIR__ . '/../docs/erd';

// Database kadang butuh beberapa detik untuk siap setelah Docker dinyalakan.
for ($i = 1; ; $i++) {
    try {
        db(false);
        break;
    } catch (PDOException $e) {
        if ($i === 20) {
            exit("Database tidak bisa dihubungi: {$e->getMessage()}\n");
        }
        sleep(2);
    }
}
db(false)->exec("CREATE DATABASE IF NOT EXISTS `$nama` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");

function jalankanSql(string $file): void
{
    // Collation khusus MySQL 8 diganti supaya cocok di semua versi MariaDB.
    $sql = str_replace('utf8mb4_0900_ai_ci', 'utf8mb4_unicode_ci', file_get_contents($file));
    $hasil = db()->query($sql);
    while ($hasil->nextRowset()) {
        // Membaca semua hasil supaya error di tengah file ikut terdeteksi.
    }
    $hasil->closeCursor();
    echo 'Selesai: ' . basename($file) . "\n";
}
function jumlah(string $sql): int
{
    return (int) db()->query($sql)->fetchColumn();
}

if (!db()->query("SHOW TABLES LIKE 'pelajar'")->fetch()) {
    jalankanSql("$erd/01_skema.sql");
}
if (jumlah('SELECT (SELECT COUNT(*) FROM pelajar) + (SELECT COUNT(*) FROM mata_pelajaran)') === 0) {
    jalankanSql("$erd/02_data.sql");
}
if (!db()->query("SHOW COLUMNS FROM materi LIKE 'file_pdf'")->fetch()) {
    jalankanSql(__DIR__ . '/database/01_tambah_file_pdf.sql');
}
if (jumlah('SELECT COUNT(*) FROM materi WHERE file_pdf IS NOT NULL') === 0) {
    jalankanSql(__DIR__ . '/database/02_materi_kelas12.sql');
}

// Data awal masih menyimpan kata sandi sebagai teks biasa, jadi di-hash di sini.
$ubah = db()->prepare('UPDATE pelajar SET kata_sandi = ? WHERE id_pelajar = ?');
foreach (db()->query('SELECT id_pelajar, kata_sandi FROM pelajar')->fetchAll() as $p) {
    if (password_get_info($p['kata_sandi'])['algo'] === null) {
        $ubah->execute([password_hash($p['kata_sandi'], PASSWORD_BCRYPT), $p['id_pelajar']]);
    }
}
echo 'Database siap: ' . jumlah('SELECT COUNT(*) FROM materi') . ' materi, '
    . jumlah('SELECT COUNT(*) FROM pelajar') . " pelajar.\n";
