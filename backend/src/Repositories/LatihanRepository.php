<?php
final class LatihanRepository
{
    public function __construct(private PDO $db) {}
    public function isPublished(int $id): bool
    {
        $stmt = $this->db->prepare("SELECT id_latihan FROM latihan_soal WHERE id_latihan = ? AND status_publikasi = 'terbit'");
        $stmt->execute([$id]);
        return (bool)$stmt->fetch();
    }
    public function answerRows(int $id): array
    {
        $stmt = $this->db->prepare('SELECT p.id_pertanyaan, pj.id_pilihan, pj.is_benar FROM pertanyaan p JOIN pilihan_jawaban pj ON pj.id_pertanyaan = p.id_pertanyaan WHERE p.id_latihan = ?');
        $stmt->execute([$id]);
        return $stmt->fetchAll();
    }
    public function createAttempt(int $studentId, int $practiceId, float $score): int
    {
        $this->db->prepare('INSERT INTO percobaan_latihan (id_pelajar, id_latihan, waktu_kirim, nilai) VALUES (?, ?, NOW(), ?)')->execute([$studentId, $practiceId, $score]);
        return (int)$this->db->lastInsertId();
    }
}
