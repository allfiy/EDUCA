<?php

function queryMateri()
{
    return "SELECT materi.id_materi, materi.judul, materi.isi, materi.file_pdf,
                topik.nama_topik, mata_pelajaran.nama_mapel
            FROM materi
            JOIN topik ON materi.id_topik = topik.id_topik
            JOIN mata_pelajaran ON topik.id_mapel = mata_pelajaran.id_mapel";
}

function formatMateri($materi)
{
    $kata = preg_split('/\s+/', trim($materi['isi']));
    $jumlahKata = count($kata);

    $ringkasan = implode(' ', array_slice($kata, 0, 20));
    if ($jumlahKata > 20) {
        $ringkasan .= '...';
    }

    $level = 'SMA Kelas 12';
    $pdfUrl = null;
    if ($materi['file_pdf']) {
        $pdfUrl = '/api/materials/' . $materi['id_materi'] . '/pdf';
        if (strpos($materi['file_pdf'], 'TKA/') === 0) {
            $level = 'Persiapan TKA';
        }
    }

    return [
        'id' => (int) $materi['id_materi'],
        'title' => $materi['judul'],
        'description' => $ringkasan,
        'content_body' => $materi['isi'],
        'subject' => $materi['nama_mapel'],
        'topic' => $materi['nama_topik'],
        'level' => $level,
        'duration_label' => ceil($jumlahKata / 150) . ' Menit Baca',
        'author_name' => 'Tim EDUCA',
        'pdf_url' => $pdfUrl,
    ];
}

function cariMateri($id)
{
    $stmt = db()->prepare(queryMateri() . " WHERE materi.id_materi = ?");
    $stmt->execute([$id]);
    $materi = $stmt->fetch();

    if (!$materi) {
        gagal('Materi tidak ditemukan.', 404);
    }
    return $materi;
}

function daftarMateri()
{
    $mapel = trim(ambilTeks($_GET, 'mapel'));
    $cari = trim(ambilTeks($_GET, 'cari'));

    $sql = queryMateri() . " WHERE 1=1";
    $params = [];

    if ($mapel != '') {
        $sql .= " AND mata_pelajaran.nama_mapel = ?";
        $params[] = $mapel;
    }
    if ($cari != '') {
        $sql .= " AND (materi.judul LIKE ? OR materi.isi LIKE ? OR topik.nama_topik LIKE ?)";
        $params[] = "%$cari%";
        $params[] = "%$cari%";
        $params[] = "%$cari%";
    }
    $sql .= " ORDER BY mata_pelajaran.nama_mapel, materi.id_materi";

    $stmt = db()->prepare($sql);
    $stmt->execute($params);

    $hasil = [];
    foreach ($stmt->fetchAll() as $materi) {
        $hasil[] = formatMateri($materi);
    }
    berhasil($hasil);
}

function detailMateri($id)
{
    $materi = cariMateri($id);
    berhasil(formatMateri($materi));
}

function bukaPdf($id)
{
    $materi = cariMateri($id);
    if (!$materi['file_pdf']) {
        gagal('Materi ini belum punya PDF.', 404);
    }

    $folder = getenv('MATERI_DIR') ?: __DIR__ . '/../../Materi-12';
    $file = $folder . '/' . $materi['file_pdf'];

    if (strpos($materi['file_pdf'], '..') !== false || !is_file($file)) {
        gagal('File PDF tidak ditemukan.', 404);
    }

    header('Content-Type: application/pdf');
    header('Content-Length: ' . filesize($file));
    header('Content-Disposition: inline; filename="' . basename($file) . '"');
    readfile($file);
    exit;
}

function daftarMapel()
{
    $sql = "SELECT mata_pelajaran.id_mapel AS id, mata_pelajaran.nama_mapel AS nama,
                COUNT(materi.id_materi) AS jumlah_materi
            FROM mata_pelajaran
            LEFT JOIN topik ON topik.id_mapel = mata_pelajaran.id_mapel
            LEFT JOIN materi ON materi.id_topik = topik.id_topik
            GROUP BY mata_pelajaran.id_mapel, mata_pelajaran.nama_mapel
            ORDER BY mata_pelajaran.nama_mapel";

    $stmt = db()->query($sql);
    berhasil($stmt->fetchAll());
}
