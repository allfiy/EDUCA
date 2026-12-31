<?php

function profilData($idPelajar) {
    $stmt = db()->prepare('SELECT * FROM profil_pelajar WHERE id_pelajar = ?');
    $stmt->execute([$idPelajar]); return $stmt->fetch() ?: [];
}

function ubahProfil() {
    $pelajar = wajibLogin(); $input = ambilInput();
    $nama = array_key_exists('name', $input) ? teksWajib($input, 'name', 100) : $pelajar['nama'];
    $email = array_key_exists('email', $input) ? strtolower(teksWajib($input, 'email', 150)) : $pelajar['email'];
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) gagal('Format email belum benar.', 422);
    $cek = db()->prepare('SELECT id_pelajar FROM pelajar WHERE email = ? AND id_pelajar != ?'); $cek->execute([$email, $pelajar['id_pelajar']]);
    if ($cek->fetch()) gagal('Email sudah digunakan.', 409);
    db()->prepare('UPDATE pelajar SET nama = ?, email = ? WHERE id_pelajar = ?')->execute([$nama, $email, $pelajar['id_pelajar']]);
    $profil = profilData($pelajar['id_pelajar']);
    $nilai = [
        ambilTeks($input, 'education_level') ?: ($profil['pendidikan'] ?? 'SMA Kelas 12'),
        ambilTeks($input, 'study_track') ?: ($profil['fokus_belajar'] ?? 'Persiapan TKA'),
        ambilTeks($input, 'target_goal') ?: ($profil['target_belajar'] ?? ''),
        isset($input['daily_target_minutes']) ? max(15, min(360, (int)$input['daily_target_minutes'])) : ($profil['target_harian'] ?? 90),
        isset($input['weekly_quiz_target']) ? max(1, min(30, (int)$input['weekly_quiz_target'])) : ($profil['target_latihan'] ?? 5),
        ambilTeks($input, 'theme_preference') === 'dark' ? 'dark' : ($profil['tema'] ?? 'light'),
        isset($input['notify_daily']) ? (int)(bool)$input['notify_daily'] : ($profil['notifikasi_harian'] ?? 1),
        isset($input['notify_forum']) ? (int)(bool)$input['notify_forum'] : ($profil['notifikasi_forum'] ?? 1),
    ];
    db()->prepare('INSERT INTO profil_pelajar (id_pelajar, pendidikan, fokus_belajar, target_belajar, target_harian, target_latihan, tema, notifikasi_harian, notifikasi_forum) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?) ON DUPLICATE KEY UPDATE pendidikan=VALUES(pendidikan), fokus_belajar=VALUES(fokus_belajar), target_belajar=VALUES(target_belajar), target_harian=VALUES(target_harian), target_latihan=VALUES(target_latihan), tema=VALUES(tema), notifikasi_harian=VALUES(notifikasi_harian), notifikasi_forum=VALUES(notifikasi_forum)')->execute(array_merge([$pelajar['id_pelajar']], $nilai));
    berhasil(['id' => (int)$pelajar['id_pelajar'], 'name' => $nama, 'email' => $email]);
}
