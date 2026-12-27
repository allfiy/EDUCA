<?php

function queryMateri()
{
    return "SELECT
                materi.id_materi,
                materi.judul,
                COALESCE(
                    (
                        SELECT bagian_materi.isi
                        FROM submateri
                        JOIN bagian_materi
                            ON bagian_materi.id_submateri = submateri.id_submateri
                        WHERE submateri.id_materi = materi.id_materi
                        ORDER BY
                            submateri.urutan,
                            bagian_materi.urutan,
                            bagian_materi.id_bagian
                        LIMIT 1
                    ),
                    materi.deskripsi,
                    ''
                ) AS isi,
                materi.deskripsi,
                materi.file_pdf,
                '' AS nama_topik,
                mata_pelajaran.nama_mapel
            FROM materi
            JOIN mata_pelajaran
                ON mata_pelajaran.id_mapel = materi.id_mapel";
}

function formatMateri($materi)
{
    $isiTampil = bersihkanTeksMateri(
        $materi['isi'],
        $materi['judul']
    );

    $kata = preg_split(
        '/\s+/',
        trim($isiTampil),
        -1,
        PREG_SPLIT_NO_EMPTY
    );

    $jumlahKata = count($kata);
    $kataRingkasan = kataUntukRingkasan($isiTampil);
    $ringkasan = implode(' ', array_slice($kataRingkasan, 0, 20));

    if ($jumlahKata > 20) {
        $ringkasan .= '...';
    }

    if ($ringkasan === '') {
        $ringkasan = 'Belum ada deskripsi materi.';
    }

    $level = 'SMA Kelas 12';
    $pdfUrl = null;

    $filePdf = $materi['file_pdf']
        ?: pathPdfDariDeskripsi($materi['deskripsi'] ?? '');

    if (!empty($filePdf)) {
        $pdfUrl = '/api/materials/' . $materi['id_materi'] . '/pdf';

        if (strpos($filePdf, 'TKA/') === 0) {
            $level = 'Persiapan TKA';
        }
    }

    return [
        'id' => (int) $materi['id_materi'],
        'title' => $materi['judul'],
        'description' => $ringkasan,
        'content_body' => $isiTampil,
        'subject' => $materi['nama_mapel'],
        'topic' => $materi['nama_topik'],
        'level' => $level,
        'duration_label' => max(1, ceil($jumlahKata / 150)) . ' Menit Baca',
        'author_name' => 'Tim EDUCA',
        'pdf_url' => $pdfUrl,
        'sections' => array_map(function ($bagian) {
            return [
                'title' => $bagian['judul'],
                'content' => bersihkanTeksMateri(
                    $bagian['isi'],
                    $bagian['judul']
                ),
            ];
        }, $materi['bagian'] ?? []),
    ];
}

function bersihkanTeksMateri($isi, $judulBagian = '')
{
    $baris = preg_split('/\R/', str_replace("\r", "\n", $isi));
    $hasil = [];

    foreach ($baris as $barisSaatIni) {
        $barisSaatIni = trim(
            preg_replace('/[ \t]+/', ' ', $barisSaatIni)
        );

        if ($barisSaatIni === '') {
            continue;
        }

        // Hapus nomor halaman tunggal hasil ekstraksi PDF.
        if (preg_match('/^\d+$/', $barisSaatIni)) {
            continue;
        }

        // Judul section sudah tampil pada heading frontend.
        if (
            $judulBagian !== '' &&
            strcasecmp($barisSaatIni, $judulBagian) === 0
        ) {
            continue;
        }

        // Hapus header PDF yang tidak diperlukan.
        if (
            preg_match('/^ringkasan materi/iu', $barisSaatIni) ||
            preg_match('/^sumber:/iu', $barisSaatIni) ||
            preg_match(
                '/^.+:\s*materi(?: lengkap)?\s+\d+$/iu',
                $barisSaatIni
            )
        ) {
            continue;
        }

        $hasil[] = $barisSaatIni;
    }

    // Pertahankan baris sumber agar rumus, poin, dan teks PDF
    // tidak dijadikan satu paragraf panjang.
    return implode("\n", $hasil);
}

function kataUntukRingkasan($isi)
{
    $hasil = [];
    $barisMateri = preg_split('/\R+/', trim($isi));

    foreach ($barisMateri as $baris) {
        $baris = trim(preg_replace('/\s+/', ' ', $baris));

        if ($baris === '') {
            continue;
        }

        $adalahHeader =
            preg_match(
                '/^(kelas\s+\d+|materi\s+\d+|submateri\s+\d+|pelajaran\s+\d+|ringkasan materi)/iu',
                $baris
            ) ||
            (
                strlen($baris) > 2 &&
                strtoupper($baris) === $baris
            );

        if ($adalahHeader) {
            continue;
        }

        $hasil = array_merge(
            $hasil,
            preg_split(
                '/\s+/',
                $baris,
                -1,
                PREG_SPLIT_NO_EMPTY
            )
        );
    }

    return $hasil ?: preg_split(
        '/\s+/',
        trim($isi),
        -1,
        PREG_SPLIT_NO_EMPTY
    );
}

function pathPdfDariDeskripsi($deskripsi)
{
    if (
        preg_match(
            '/Sumber:\s*([^()\r\n]+\.pdf)/iu',
            $deskripsi,
            $cocok
        )
    ) {
        return trim($cocok[1]);
    }

    return null;
}

function cariMateri($id)
{
    $sql = queryMateri() . "
        WHERE materi.status_publikasi = 'terbit'
          AND materi.id_materi = ?
    ";

    $stmt = db()->prepare($sql);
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

    $sql = queryMateri() . "
        WHERE materi.status_publikasi = 'terbit'
    ";

    $params = [];

    if ($mapel !== '') {
        $sql .= " AND mata_pelajaran.nama_mapel = ?";
        $params[] = $mapel;
    }

    if ($cari !== '') {
        $sql .= " AND (
            materi.judul LIKE ?
            OR materi.deskripsi LIKE ?
        )";

        $params[] = "%$cari%";
        $params[] = "%$cari%";
    }

    $sql .= "
        ORDER BY
            mata_pelajaran.nama_mapel,
            materi.urutan,
            materi.id_materi
    ";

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

    $materi['bagian'] = daftarBagianMateri(
        $materi['id_materi']
    );

    $materi['isi'] = isiLengkapMateri(
        $materi['bagian'],
        $materi['isi']
    );

    berhasil(formatMateri($materi));
}

function daftarBagianMateri($idMateri)
{
    $stmt = db()->prepare("
        SELECT
            bagian_materi.judul,
            bagian_materi.isi
        FROM submateri
        JOIN bagian_materi
            ON bagian_materi.id_submateri = submateri.id_submateri
        WHERE submateri.id_materi = ?
        ORDER BY
            submateri.urutan,
            bagian_materi.urutan,
            bagian_materi.id_bagian
    ");

    $stmt->execute([$idMateri]);

    return $stmt->fetchAll();
}

function isiLengkapMateri($bagian, $fallback)
{
    if (!$bagian) {
        return bersihkanTeksMateri($fallback);
    }

    $isi = [];

    foreach ($bagian as $item) {
        $isi[] = bersihkanTeksMateri(
            $item['isi'],
            $item['judul']
        );
    }

    return implode("\n\n", $isi);
}

function bukaPdf($id)
{
    $materi = cariMateri($id);

    $materi['file_pdf'] = $materi['file_pdf']
        ?: pathPdfDariDeskripsi($materi['deskripsi'] ?? '');

    if (empty($materi['file_pdf'])) {
        gagal('Materi ini belum punya PDF.', 404);
    }

    $folder = getenv('MATERI_DIR') ?: __DIR__ . '/../../Materi-12';
    $file = $folder . '/' . $materi['file_pdf'];

    if (
        strpos($materi['file_pdf'], '..') !== false ||
        !is_file($file)
    ) {
        gagal('File PDF tidak ditemukan.', 404);
    }

    header('Content-Type: application/pdf');
    header('Content-Length: ' . filesize($file));
    header(
        'Content-Disposition: inline; filename="' .
        basename($file) .
        '"'
    );

    readfile($file);
    exit;
}

function daftarMapel()
{
    $sql = "SELECT
                mata_pelajaran.id_mapel AS id,
                mata_pelajaran.nama_mapel AS nama,
                COUNT(
                    CASE
                        WHEN materi.status_publikasi = 'terbit'
                        THEN materi.id_materi
                    END
                ) AS jumlah_materi
            FROM mata_pelajaran
            LEFT JOIN materi
                ON materi.id_mapel = mata_pelajaran.id_mapel
            GROUP BY
                mata_pelajaran.id_mapel,
                mata_pelajaran.nama_mapel
            ORDER BY mata_pelajaran.nama_mapel";

    $stmt = db()->query($sql);

    berhasil($stmt->fetchAll());
}