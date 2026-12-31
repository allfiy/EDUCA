
<?php

if (php_sapi_name() !== 'cli') {
    exit("Jalankan skrip ini dari terminal.\n");
}

require __DIR__ . '/../../src/db.php';

$folderMateri = getenv('MATERI_DIR') ?: __DIR__ . '/../../../Materi-12';

$adaKolom = db()->query("SHOW COLUMNS FROM materi LIKE 'file_pdf'")->fetch();

if (!$adaKolom) {
    exit("Kolom file_pdf belum tersedia. Jalankan migration terlebih dahulu.\n");
}

$pilih = db()->query("
    SELECT id_materi, deskripsi
    FROM materi
    WHERE file_pdf IS NULL
      AND deskripsi IS NOT NULL
");

$simpan = db()->prepare("
    UPDATE materi
    SET file_pdf = ?
    WHERE id_materi = ?
");

$tersimpan = 0;
$tidakDitemukan = 0;

foreach ($pilih->fetchAll() as $materi) {
    if (!preg_match('/(?:Sumber:|dari)\s*([^()\r\n]+\.pdf)/iu', $materi['deskripsi'], $cocok)) {
        continue;
    }

    $pathPdf = trim($cocok[1]);
    $filePdf = $folderMateri . '/' . $pathPdf;

    if (!is_file($filePdf)) {
        $tidakDitemukan++;
        echo "Tidak ditemukan: {$pathPdf}\n";
        continue;
    }

    $simpan->execute([$pathPdf, $materi['id_materi']]);
    $tersimpan++;
}

echo "Selesai: {$tersimpan} path PDF disimpan";

if ($tidakDitemukan > 0) {
    echo ", {$tidakDitemukan} file tidak ditemukan";
}

echo ".\n";
