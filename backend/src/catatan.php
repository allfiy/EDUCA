<?php

function simpanCatatan() {
    $pelajar = wajibLogin(); $input = ambilInput();
    db()->prepare('INSERT INTO catatan_pelajar (id_pelajar, judul, mata_pelajaran, isi) VALUES (?, ?, ?, ?)')->execute([$pelajar['id_pelajar'], teksWajib($input, 'title', 200), teksWajib($input, 'subject', 100), teksWajib($input, 'content', 20000)]);
    berhasil(['id' => (int)db()->lastInsertId()], 201);
}
function ubahCatatan($id) {
    $pelajar = wajibLogin(); $input = ambilInput(); $stmt = db()->prepare('UPDATE catatan_pelajar SET judul = ?, mata_pelajaran = ?, isi = ? WHERE id_catatan = ? AND id_pelajar = ?');
    $stmt->execute([teksWajib($input, 'title', 200), teksWajib($input, 'subject', 100), teksWajib($input, 'content', 20000), $id, $pelajar['id_pelajar']]);
    if (!$stmt->rowCount()) gagal('Catatan tidak ditemukan.', 404); berhasil(['id' => (int)$id]);
}
function hapusCatatan($id) {
    $pelajar = wajibLogin(); $stmt = db()->prepare('DELETE FROM catatan_pelajar WHERE id_catatan = ? AND id_pelajar = ?'); $stmt->execute([$id, $pelajar['id_pelajar']]);
    if (!$stmt->rowCount()) gagal('Catatan tidak ditemukan.', 404); berhasil(['id' => (int)$id]);
}
