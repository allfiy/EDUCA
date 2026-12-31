<?php

function toggleJadwal($idJadwal) {
    $pelajar = wajibLogin(); $stmt = db()->prepare('UPDATE jadwal_belajar SET selesai = NOT selesai WHERE id_jadwal = ? AND id_pelajar = ?');
    $stmt->execute([$idJadwal, $pelajar['id_pelajar']]); if (!$stmt->rowCount()) gagal('Jadwal tidak ditemukan.', 404);
    $cek = db()->prepare('SELECT id_jadwal AS id, selesai AS is_completed FROM jadwal_belajar WHERE id_jadwal = ?'); $cek->execute([$idJadwal]); berhasil($cek->fetch());
}
