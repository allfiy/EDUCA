<?php

function topikUntukDiskusi($subjek) {
    $mapel = db()->prepare('SELECT id_mapel FROM mata_pelajaran WHERE nama_mapel = ? LIMIT 1'); $mapel->execute([$subjek]); $idMapel = $mapel->fetchColumn();
    if (!$idMapel) gagal('Mata pelajaran tidak ditemukan.', 422);
    $topik = db()->prepare('SELECT id_topik FROM topik WHERE id_mapel = ? LIMIT 1'); $topik->execute([$idMapel]); $idTopik = $topik->fetchColumn();
    if ($idTopik) return $idTopik; db()->prepare('INSERT INTO topik (id_mapel, nama_topik) VALUES (?, ?)')->execute([$idMapel, $subjek]); return db()->lastInsertId();
}
function buatDiskusi() {
    $pelajar = wajibLogin(); $input = ambilInput(); $subjek = teksWajib($input, 'subject', 100); $idTopik = topikUntukDiskusi($subjek);
    db()->prepare('INSERT INTO diskusi (id_pelajar, id_topik, judul, isi) VALUES (?, ?, ?, ?)')->execute([$pelajar['id_pelajar'], $idTopik, teksWajib($input, 'title', 200), teksWajib($input, 'body', 20000)]);
    berhasil(['id' => (int)db()->lastInsertId()], 201);
}
function balasDiskusi($idDiskusi) {
    $pelajar = wajibLogin(); $input = ambilInput(); db()->prepare('INSERT INTO tanggapan_diskusi (id_diskusi, id_pelajar, isi) VALUES (?, ?, ?)')->execute([$idDiskusi, $pelajar['id_pelajar'], teksWajib($input, 'body', 20000)]); berhasil(['id' => (int)db()->lastInsertId()], 201);
}
function sukaDiskusi($idDiskusi) {
    $pelajar = wajibLogin(); $cek = db()->prepare('SELECT 1 FROM suka_diskusi WHERE id_pelajar = ? AND id_diskusi = ?'); $cek->execute([$pelajar['id_pelajar'], $idDiskusi]);
    if ($cek->fetch()) { db()->prepare('DELETE FROM suka_diskusi WHERE id_pelajar = ? AND id_diskusi = ?')->execute([$pelajar['id_pelajar'], $idDiskusi]); $aktif = false; }
    else { db()->prepare('INSERT INTO suka_diskusi (id_pelajar, id_diskusi) VALUES (?, ?)')->execute([$pelajar['id_pelajar'], $idDiskusi]); $aktif = true; }
    berhasil(['liked' => $aktif]);
}
