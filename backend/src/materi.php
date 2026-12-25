<?php
// Pengelolaan materi (WBS 4.2.2).

const SQL_MATERI = 'SELECT m.id_materi, m.judul, m.isi, m.file_pdf, t.nama_topik, mp.nama_mapel
    FROM materi m
    JOIN topik t ON m.id_topik = t.id_topik
    JOIN mata_pelajaran mp ON t.id_mapel = mp.id_mapel';

// Mengubah nama kolom database menjadi nama yang dipakai komponen Vue.
function formatMateri(array $m): array
{
    $isi = trim(preg_replace('/\s+/u', ' ', $m['isi']));
    preg_match('/^.{0,150}(?=\s|$)/u', $isi, $potongan);
    $ringkas = $potongan[0] ?? '';
    $menit = max(1, (int) ceil(count(explode(' ', $isi)) / 150));

    return [
        'id'             => (int) $m['id_materi'],
        'title'          => $m['judul'],
        'description'    => $ringkas . (strlen($ringkas) < strlen($isi) ? '…' : ''),
        'content_body'   => $m['isi'],
        'subject'        => $m['nama_mapel'],
        'topic'          => $m['nama_topik'],
        'level'          => 'SMA Kelas 12',
        'duration_label' => "$menit Menit Baca",
        'author_name'    => 'Tim EDUCA',
        'pdf_url'        => $m['file_pdf'] ? "/api/materials/{$m['id_materi']}/pdf" : null,
    ];
}

function ambilMateri(int $id): array
{
    $q = db()->prepare(SQL_MATERI . ' WHERE m.id_materi = ?');
    $q->execute([$id]);
    return $q->fetch() ?: gagal('Materi tidak ditemukan.', 404);
}

// GET /api/materials?mapel=Fisika&cari=magnet  (kedua filter opsional)
function daftarMateri(): never
{
    $syarat = [];
    $nilai = [];
    if (($mapel = teks($_GET, 'mapel')) !== '') {
        $syarat[] = 'mp.nama_mapel = ?';
        $nilai[] = $mapel;
    }
    if (($cari = teks($_GET, 'cari')) !== '') {
        $syarat[] = '(m.judul LIKE ? OR m.isi LIKE ? OR t.nama_topik LIKE ?)';
        $pola = '%' . addcslashes($cari, '%_\\') . '%';
        array_push($nilai, $pola, $pola, $pola);
    }

    $q = db()->prepare(SQL_MATERI
        . ($syarat ? ' WHERE ' . implode(' AND ', $syarat) : '')
        . ' ORDER BY m.id_materi DESC');
    $q->execute($nilai);
    kirim(['status' => 'ok', 'data' => array_map('formatMateri', $q->fetchAll())]);
}

// GET /api/materials/{id}
function detailMateri(int $id): never
{
    kirim(['status' => 'ok', 'data' => formatMateri(ambilMateri($id))]);
}

// GET /api/materials/{id}/pdf
function pdfMateri(int $id): never
{
    $folder = realpath(getenv('MATERI_DIR') ?: __DIR__ . '/../../Materi-12');
    $file = realpath($folder . '/' . ambilMateri($id)['file_pdf']);
    // Pastikan file benar-benar berada di dalam folder materi.
    if (!$folder || !$file || !is_file($file) || !str_starts_with($file, $folder . DIRECTORY_SEPARATOR)) {
        gagal('File PDF tidak ditemukan.', 404);
    }
    header('Content-Type: application/pdf');
    header('Content-Length: ' . filesize($file));
    header('Content-Disposition: inline; filename="' . basename($file) . '"');
    readfile($file);
    exit;
}

// GET /api/mapel
function daftarMapel(): never
{
    $data = db()->query('SELECT mp.id_mapel AS id, mp.nama_mapel AS nama, COUNT(m.id_materi) AS jumlah_materi
        FROM mata_pelajaran mp
        LEFT JOIN topik t ON t.id_mapel = mp.id_mapel
        LEFT JOIN materi m ON m.id_topik = t.id_topik
        GROUP BY mp.id_mapel, mp.nama_mapel
        ORDER BY mp.nama_mapel')->fetchAll();
    kirim(['status' => 'ok', 'data' => $data]);
}
