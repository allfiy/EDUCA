<?php
if (PHP_SAPI !== 'cli') exit("Jalankan lewat terminal.\n");
try {
    $container = require __DIR__ . '/bootstrap.php';
    $database = $container['pdo'];
    $requiredTables = ['pelajar','mata_pelajaran','materi','submateri','bagian_materi','materi_bookmark','riwayat_materi'];
    foreach ($requiredTables as $table) {
        $query = $database->query('SHOW TABLES LIKE ' . $database->quote($table));
        if (!$query->fetch()) throw new RuntimeException("Tabel wajib tidak ditemukan: {$table}");
    }
    $requiredColumns = ['id_mapel','judul','deskripsi','file_pdf','urutan','status_publikasi'];
    $columns = $database->query('SHOW COLUMNS FROM materi')->fetchAll(PDO::FETCH_COLUMN);
    foreach ($requiredColumns as $column) if (!in_array($column, $columns, true)) throw new RuntimeException("Kolom materi tidak ditemukan: {$column}");
    $materials = (int)$database->query('SELECT COUNT(*) FROM materi')->fetchColumn();
    $students = (int)$database->query('SELECT COUNT(*) FROM pelajar')->fetchColumn();
    $subjects = (int)$database->query('SELECT COUNT(*) FROM mata_pelajaran')->fetchColumn();
    echo "Pemeriksaan database EDUCA berhasil.\nJumlah materi: {$materials}\nJumlah mata pelajaran: {$subjects}\nJumlah pelajar: {$students}\nTidak ada perubahan data yang dilakukan.\n";
} catch (Throwable $error) {
    fwrite(STDERR, 'Pemeriksaan database gagal: ' . $error->getMessage() . "\n");
    exit(1);
}
