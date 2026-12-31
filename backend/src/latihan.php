<?php

function kirimPercobaanLatihan() {
    $pelajar = wajibLogin(); $input = ambilInput(); $idLatihan = (int)($input['package_id'] ?? 0);
    if ($idLatihan < 1) gagal('Paket latihan tidak valid.', 422);
    $latihan = db()->prepare("SELECT id_latihan FROM latihan_soal WHERE id_latihan = ? AND status_publikasi = 'terbit'"); $latihan->execute([$idLatihan]);
    if (!$latihan->fetch()) gagal('Paket latihan tidak ditemukan.', 404);
    $jawaban = is_array($input['answers'] ?? null) ? $input['answers'] : [];
    $stmt = db()->prepare('SELECT p.id_pertanyaan, pj.id_pilihan, pj.is_benar FROM pertanyaan p JOIN pilihan_jawaban pj ON pj.id_pertanyaan = p.id_pertanyaan WHERE p.id_latihan = ?');
    $stmt->execute([$idLatihan]); $total = 0; $benar = 0;
    foreach ($stmt->fetchAll() as $baris) if ((int)$baris['is_benar'] === 1) { $total++; if (isset($jawaban[$baris['id_pertanyaan']]) && (int)$jawaban[$baris['id_pertanyaan']] === (int)$baris['id_pilihan']) $benar++; }
    $nilai = $total ? round(($benar / $total) * 100, 2) : 0;
    db()->prepare('INSERT INTO percobaan_latihan (id_pelajar, id_latihan, waktu_kirim, nilai) VALUES (?, ?, NOW(), ?)')->execute([$pelajar['id_pelajar'], $idLatihan, $nilai]);
    berhasil(['id' => (int)db()->lastInsertId(), 'score' => $nilai, 'correct_count' => $benar, 'total_questions' => $total], 201);
}
