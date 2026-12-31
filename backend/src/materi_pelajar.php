<?php

function toggleBookmarkMateri($idMateri) {
    $pelajar = wajibLogin(); $materi = db()->prepare('SELECT id_materi FROM materi WHERE id_materi = ?'); $materi->execute([$idMateri]);
    if (!$materi->fetch()) gagal('Materi tidak ditemukan.', 404);
    $cek = db()->prepare('SELECT 1 FROM materi_bookmark WHERE id_pelajar = ? AND id_materi = ?'); $cek->execute([$pelajar['id_pelajar'], $idMateri]);
    if ($cek->fetch()) { db()->prepare('DELETE FROM materi_bookmark WHERE id_pelajar = ? AND id_materi = ?')->execute([$pelajar['id_pelajar'], $idMateri]); $aktif = false; }
    else { db()->prepare('INSERT INTO materi_bookmark (id_pelajar, id_materi) VALUES (?, ?)')->execute([$pelajar['id_pelajar'], $idMateri]); $aktif = true; }
    berhasil(['bookmarked' => $aktif]);
}

function bukaMateriUntukPelajar($idMateri) {
    $pelajar = wajibLogin(); $input = ambilInput(); $progress = max(0, min(100, (int)($input['progress_percent'] ?? 0))); $selesai = !empty($input['complete']) ? 1 : 0;
    db()->prepare('INSERT INTO riwayat_materi (id_pelajar, id_materi, progress_persen, selesai) VALUES (?, ?, ?, ?)')->execute([$pelajar['id_pelajar'], $idMateri, $progress, $selesai]);
    berhasil(['material_id' => (int)$idMateri, 'progress_percent' => $progress, 'complete' => (bool)$selesai]);
}
