<?php
if (php_sapi_name() != 'cli') {
    exit('Jalankan lewat terminal.');
}

require __DIR__ . '/src/db.php';

$config = require __DIR__ . '/config/database.php';
$folderErd = getenv('ERD_DIR') ?: __DIR__ . '/../docs/erd';

function jalankanSql($file)
{
    $sql = file_get_contents($file);
    $sql = str_replace('utf8mb4_0900_ai_ci', 'utf8mb4_unicode_ci', $sql);

    $stmt = db()->query($sql);
    while ($stmt->nextRowset()) {
    }
    echo "Selesai: " . basename($file) . "\n";
}

function hitung($tabel)
{
    return (int) db()->query("SELECT COUNT(*) FROM $tabel")->fetchColumn();
}

$server = null;
$percobaan = 0;
while ($server === null) {
    try {
        $server = koneksiServer();
    } catch (PDOException $e) {
        $percobaan++;
        if ($percobaan == 20) {
            exit("Database tidak bisa dihubungi: " . $e->getMessage() . "\n");
        }
        sleep(2);
    }
}

$server->exec("CREATE DATABASE IF NOT EXISTS `" . $config['name'] . "` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");

$adaTabel = db()->query("SHOW TABLES LIKE 'pelajar'")->fetch();
if (!$adaTabel) {
    jalankanSql($folderErd . '/01_skema.sql');
}

if (hitung('pelajar') == 0 && hitung('mata_pelajaran') == 0) {
    jalankanSql($folderErd . '/02_data.sql');
}

$adaKolom = db()->query("SHOW COLUMNS FROM materi LIKE 'file_pdf'")->fetch();
if (!$adaKolom) {
    jalankanSql(__DIR__ . '/database/01_tambah_file_pdf.sql');
}

if (hitung('materi WHERE file_pdf IS NOT NULL') == 0) {
    jalankanSql(__DIR__ . '/database/02_materi_kelas12.sql');
}

jalankanSql(__DIR__ . '/database/03_hapus_materi_contoh.sql');

if (hitung("materi WHERE file_pdf LIKE 'TKA/%'") == 0) {
    jalankanSql(__DIR__ . '/database/04_materi_ppkn_tka.sql');
}

$semuaPelajar = db()->query("SELECT id_pelajar, kata_sandi FROM pelajar")->fetchAll();
$update = db()->prepare("UPDATE pelajar SET kata_sandi = ? WHERE id_pelajar = ?");
foreach ($semuaPelajar as $pelajar) {
    $info = password_get_info($pelajar['kata_sandi']);
    if ($info['algoName'] == 'unknown') {
        $hash = password_hash($pelajar['kata_sandi'], PASSWORD_DEFAULT);
        $update->execute([$hash, $pelajar['id_pelajar']]);
    }
}

echo "Database siap: " . hitung('materi') . " materi, " . hitung('pelajar') . " pelajar.\n";
