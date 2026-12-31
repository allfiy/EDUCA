
<?php

if (php_sapi_name() !== 'cli') {
    exit("Jalankan lewat terminal.\n");
}

require __DIR__ . '/src/db.php';

try {
    $database = db();

    // Tabel yang wajib tersedia pada struktur EDUCA terbaru.
    $tabelWajib = [
        'pelajar',
        'mata_pelajaran',
        'materi',
        'submateri',
        'bagian_materi',
        'materi_bookmark',
        'riwayat_materi',
    ];

    foreach ($tabelWajib as $tabel) {
        $cek = $database->query(
            "SHOW TABLES LIKE " . $database->quote($tabel)
        );

        if (!$cek->fetch()) {
            throw new RuntimeException(
                "Tabel wajib tidak ditemukan: {$tabel}"
            );
        }
    }

    // Pastikan kolom penting tersedia.
    $kolomWajib = [
        'id_mapel',
        'judul',
        'deskripsi',
        'file_pdf',
        'urutan',
        'status_publikasi',
    ];

    $kolomMateri = $database
        ->query("SHOW COLUMNS FROM materi")
        ->fetchAll(PDO::FETCH_COLUMN);

    foreach ($kolomWajib as $kolom) {
        if (!in_array($kolom, $kolomMateri, true)) {
            throw new RuntimeException(
                "Kolom materi tidak ditemukan: {$kolom}"
            );
        }
    }

    // Statistik database.
    $jumlahMateri = (int) $database
        ->query("SELECT COUNT(*) FROM materi")
        ->fetchColumn();

    $jumlahPelajar = (int) $database
        ->query("SELECT COUNT(*) FROM pelajar")
        ->fetchColumn();

    $jumlahMapel = (int) $database
        ->query("SELECT COUNT(*) FROM mata_pelajaran")
        ->fetchColumn();

    echo "Pemeriksaan database EDUCA berhasil.\n";
    echo "Jumlah materi: {$jumlahMateri}\n";
    echo "Jumlah mata pelajaran: {$jumlahMapel}\n";
    echo "Jumlah pelajar: {$jumlahPelajar}\n";

    echo "Tidak ada perubahan data yang dilakukan.\n";

} catch (Throwable $e) {
    fwrite(
        STDERR,
        "Pemeriksaan database gagal: " . $e->getMessage() . "\n"
    );

    exit(1);
}
