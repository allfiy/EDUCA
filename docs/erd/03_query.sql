
USE educa;

-- QUERY 1
-- Pertanyaan bisnis: Materi apa saja yang tersedia berdasarkan mata pelajaran dan topik?
-- Halaman atau fitur: Halaman Materi
-- Teknik: JOIN 3 tabel
-- Jumlah baris hasil: 8

SELECT
    mp.nama_mapel,
    t.nama_topik,
    m.judul AS judul_materi,
    m.isi
FROM materi m
JOIN topik t ON m.id_topik = t.id_topik
JOIN mata_pelajaran mp ON t.id_mapel = mp.id_mapel
ORDER BY mp.nama_mapel, t.nama_topik;


-- QUERY 2
-- Pertanyaan bisnis: Berapa jumlah soal pada setiap latihan berdasarkan mata pelajaran?
-- Halaman atau fitur: Halaman Daftar Latihan
-- Teknik: JOIN, LEFT JOIN, COUNT, GROUP BY
-- Jumlah baris hasil: 5

SELECT
    mp.nama_mapel,
    t.nama_topik,
    l.judul AS judul_latihan,
    COUNT(p.id_pertanyaan) AS jumlah_soal
FROM latihan_soal l
JOIN topik t ON l.id_topik = t.id_topik
JOIN mata_pelajaran mp ON t.id_mapel = mp.id_mapel
LEFT JOIN pertanyaan p ON l.id_latihan = p.id_latihan
GROUP BY mp.nama_mapel, t.nama_topik, l.id_latihan, l.judul
ORDER BY jumlah_soal DESC;


-- QUERY 3
-- Pertanyaan bisnis: Diskusi apa saja yang dibuat pelajar dan berapa jumlah tanggapannya?
-- Halaman atau fitur: Halaman Forum Diskusi
-- Teknik: JOIN, LEFT JOIN, COUNT, GROUP BY
-- Jumlah baris hasil: 8

SELECT
    d.judul,
    pl.nama AS nama_pembuat,
    t.nama_topik,
    d.waktu_dibuat,
    COUNT(td.id_tanggapan) AS jumlah_tanggapan
FROM diskusi d
JOIN pelajar pl ON d.id_pelajar = pl.id_pelajar
JOIN topik t ON d.id_topik = t.id_topik
LEFT JOIN tanggapan_diskusi td ON d.id_diskusi = td.id_diskusi
GROUP BY d.id_diskusi, d.judul, pl.nama, t.nama_topik, d.waktu_dibuat
ORDER BY d.waktu_dibuat DESC;


-- QUERY 4
-- Pertanyaan bisnis: Siapa saja pelajar yang masih mengerjakan latihan dan berapa soal yang telah dijawab?
-- Halaman atau fitur: Halaman Progres Latihan
-- Teknik: JOIN, LEFT JOIN, COUNT, WHERE
-- Jumlah baris hasil: 2

SELECT
    pl.nama AS nama_pelajar,
    l.judul AS judul_latihan,
    pr.waktu_mulai,
    COUNT(jp.id_pertanyaan) AS jumlah_soal_dijawab
FROM percobaan_latihan pr
JOIN pelajar pl ON pr.id_pelajar = pl.id_pelajar
JOIN latihan_soal l ON pr.id_latihan = l.id_latihan
LEFT JOIN jawaban_pelajar jp ON pr.id_percobaan = jp.id_percobaan
WHERE pr.waktu_kirim IS NULL
GROUP BY pr.id_percobaan, pl.nama, l.judul, pr.waktu_mulai
ORDER BY pr.waktu_mulai DESC;


-- QUERY 5
-- Pertanyaan bisnis: Berapa jumlah jawaban dan jawaban benar untuk setiap soal?
-- Halaman atau fitur: Halaman Analisis Latihan
-- Teknik: JOIN, LEFT JOIN, COUNT, SUM, CASE, GROUP BY
-- Jumlah baris hasil: 10

SELECT
    l.judul AS judul_latihan,
    p.teks_pertanyaan,
    COUNT(jp.id_pertanyaan) AS jumlah_dijawab,
    SUM(CASE WHEN pj.is_benar = 1 THEN 1 ELSE 0 END) AS jumlah_jawaban_benar
FROM pertanyaan p
JOIN latihan_soal l ON p.id_latihan = l.id_latihan
LEFT JOIN jawaban_pelajar jp ON p.id_pertanyaan = jp.id_pertanyaan
LEFT JOIN pilihan_jawaban pj
    ON jp.id_pilihan = pj.id_pilihan
    AND jp.id_pertanyaan = pj.id_pertanyaan
GROUP BY l.id_latihan, l.judul, p.id_pertanyaan, p.teks_pertanyaan
ORDER BY jumlah_dijawab DESC;


-- QUERY 6
-- Pertanyaan bisnis: Bagaimana hasil pengerjaan latihan setiap pelajar berdasarkan jumlah jawaban benar dan persentase nilai?
-- Halaman atau fitur: Halaman Hasil dan Evaluasi
-- Teknik: JOIN, LEFT JOIN, COUNT, CASE, GROUP BY
-- Jumlah baris hasil: 6

SELECT
    pl.nama AS nama_pelajar,
    l.judul AS judul_latihan,
    COUNT(DISTINCT p.id_pertanyaan) AS total_soal,
    COUNT(
        DISTINCT CASE
            WHEN pj.is_benar = 1 THEN jp.id_pertanyaan
        END
    ) AS jumlah_benar,
    ROUND(
        COUNT(
            DISTINCT CASE
                WHEN pj.is_benar = 1 THEN jp.id_pertanyaan
            END
        ) * 100.0 /
        NULLIF(COUNT(DISTINCT p.id_pertanyaan), 0),
        2
    ) AS persentase_nilai
FROM percobaan_latihan pr
JOIN pelajar pl ON pr.id_pelajar = pl.id_pelajar
JOIN latihan_soal l ON pr.id_latihan = l.id_latihan
LEFT JOIN pertanyaan p ON l.id_latihan = p.id_latihan
LEFT JOIN jawaban_pelajar jp
    ON pr.id_percobaan = jp.id_percobaan
    AND p.id_pertanyaan = jp.id_pertanyaan
LEFT JOIN pilihan_jawaban pj
    ON jp.id_pilihan = pj.id_pilihan
    AND jp.id_pertanyaan = pj.id_pertanyaan
WHERE pr.waktu_kirim IS NOT NULL
GROUP BY pr.id_percobaan, pl.nama, l.judul
ORDER BY persentase_nilai DESC;


-- QUERY 7
-- Pertanyaan bisnis: Latihan apa saja yang belum pernah dikerjakan pelajar?
-- Halaman atau fitur: Halaman Daftar Latihan
-- Teknik: JOIN, LEFT JOIN, IS NULL
-- Jumlah baris hasil: 1

SELECT
    l.id_latihan,
    l.judul AS judul_latihan,
    t.nama_topik
FROM latihan_soal l
JOIN topik t ON l.id_topik = t.id_topik
LEFT JOIN percobaan_latihan pr
    ON l.id_latihan = pr.id_latihan
WHERE pr.id_percobaan IS NULL;


-- QUERY 8
-- Pertanyaan bisnis: Topik apa saja yang memiliki minimal dua materi?
-- Halaman atau fitur: Halaman Materi
-- Teknik: JOIN, COUNT, GROUP BY, HAVING
-- Jumlah baris hasil: 2

SELECT
    t.nama_topik,
    COUNT(m.id_materi) AS jumlah_materi
FROM topik t
JOIN materi m ON t.id_topik = m.id_topik
GROUP BY t.id_topik, t.nama_topik
HAVING COUNT(m.id_materi) >= 2;


-- QUERY 9
-- Pertanyaan bisnis: Siapa saja pelajar yang memperoleh nilai di atas rata-rata?
-- Halaman atau fitur: Halaman Hasil dan Evaluasi
-- Teknik: JOIN, LEFT JOIN, GROUP BY, HAVING, SUBQUERY
-- Jumlah baris hasil: Menyesuaikan hasil eksekusi

SELECT
    pl.nama AS nama_pelajar,
    l.judul AS judul_latihan,
    ROUND(
        COUNT(DISTINCT CASE
            WHEN pj.is_benar = 1 THEN jp.id_pertanyaan
        END) * 100.0 /
        NULLIF(COUNT(DISTINCT p.id_pertanyaan), 0),
        2
    ) AS persentase_nilai
FROM percobaan_latihan pr
JOIN pelajar pl ON pr.id_pelajar = pl.id_pelajar
JOIN latihan_soal l ON pr.id_latihan = l.id_latihan
JOIN pertanyaan p ON l.id_latihan = p.id_latihan
LEFT JOIN jawaban_pelajar jp
    ON pr.id_percobaan = jp.id_percobaan
    AND p.id_pertanyaan = jp.id_pertanyaan
LEFT JOIN pilihan_jawaban pj
    ON jp.id_pilihan = pj.id_pilihan
    AND jp.id_pertanyaan = pj.id_pertanyaan
WHERE pr.waktu_kirim IS NOT NULL
GROUP BY pr.id_percobaan, pl.nama, l.judul
HAVING persentase_nilai > (
    SELECT AVG(nilai)
    FROM (
        SELECT
            pr2.id_percobaan,
            COUNT(DISTINCT CASE
                WHEN pj2.is_benar = 1 THEN jp2.id_pertanyaan
            END) * 100.0 /
            NULLIF(COUNT(DISTINCT p2.id_pertanyaan), 0) AS nilai
        FROM percobaan_latihan pr2
        JOIN pertanyaan p2 ON pr2.id_latihan = p2.id_latihan
        LEFT JOIN jawaban_pelajar jp2
            ON pr2.id_percobaan = jp2.id_percobaan
            AND p2.id_pertanyaan = jp2.id_pertanyaan
        LEFT JOIN pilihan_jawaban pj2
            ON jp2.id_pilihan = pj2.id_pilihan
            AND jp2.id_pertanyaan = pj2.id_pertanyaan
        WHERE pr2.waktu_kirim IS NOT NULL
        GROUP BY pr2.id_percobaan
    ) AS rata_rata_nilai
);
