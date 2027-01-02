<?php
final class LatihanRepository
{
    public function __construct(private PDO $db) {}
    public function transaction(callable $operation): mixed
    {
        $this->db->beginTransaction();
        try { $result = $operation(); $this->db->commit(); return $result; }
        catch (Throwable $error) { if ($this->db->inTransaction()) $this->db->rollBack(); throw $error; }
    }
    private function packageQuery(): string
    {
        return "SELECT l.id_latihan, l.judul, l.deskripsi, l.durasi_menit, m.nama_mapel, k.nama_kategori, (SELECT COUNT(*) FROM pertanyaan p WHERE p.id_latihan = l.id_latihan) AS jumlah_soal FROM latihan_soal l JOIN topik t ON t.id_topik = l.id_topik JOIN mata_pelajaran m ON m.id_mapel = t.id_mapel JOIN kategori k ON k.id_kategori = m.id_kategori WHERE l.status_publikasi = 'terbit'";
    }
    public function listPublished(): array
    {
        return $this->db->query($this->packageQuery() . ' ORDER BY k.urutan, m.urutan, l.id_latihan')->fetchAll();
    }
    public function findPublished(int $id): ?array
    {
        $stmt = $this->db->prepare($this->packageQuery() . ' AND l.id_latihan = ?');
        $stmt->execute([$id]);
        return $stmt->fetch() ?: null;
    }
    public function questions(int $practiceId): array
    {
        $stmt = $this->db->prepare('SELECT id_pertanyaan, tipe, subtopik, teks_pertanyaan, pembahasan, label_benar, label_salah FROM pertanyaan WHERE id_latihan = ? ORDER BY urutan');
        $stmt->execute([$practiceId]);
        return $stmt->fetchAll();
    }
    public function options(int $practiceId): array
    {
        $stmt = $this->db->prepare('SELECT pj.id_pilihan, pj.id_pertanyaan, pj.teks_pilihan, pj.is_benar FROM pilihan_jawaban pj JOIN pertanyaan p ON p.id_pertanyaan = pj.id_pertanyaan WHERE p.id_latihan = ? ORDER BY p.urutan, pj.urutan');
        $stmt->execute([$practiceId]);
        return $stmt->fetchAll();
    }
    public function createAttempt(int $studentId, int $practiceId, float $score, int $duration): int
    {
        $this->db->prepare('INSERT INTO percobaan_latihan (id_pelajar, id_latihan, waktu_mulai, waktu_kirim, nilai, durasi_detik) VALUES (?, ?, DATE_SUB(NOW(), INTERVAL ? SECOND), NOW(), ?, ?)')->execute([$studentId, $practiceId, $duration, $score, $duration]);
        return (int)$this->db->lastInsertId();
    }
    public function saveAnswers(int $attemptId, array $rows): void
    {
        $stmt = $this->db->prepare('INSERT INTO jawaban_pelajar (id_percobaan, id_pertanyaan, id_pilihan, nilai_jawaban) VALUES (?, ?, ?, ?)');
        foreach ($rows as [$questionId, $optionId, $value]) $stmt->execute([$attemptId, $questionId, $optionId, $value]);
    }
    public function attempts(int $studentId): array
    {
        $stmt = $this->db->prepare('SELECT id_percobaan, id_latihan, waktu_kirim, nilai, durasi_detik FROM percobaan_latihan WHERE id_pelajar = ? AND waktu_kirim IS NOT NULL ORDER BY waktu_kirim DESC, id_percobaan DESC');
        $stmt->execute([$studentId]);
        return $stmt->fetchAll();
    }
    public function answersForStudent(int $studentId): array
    {
        $stmt = $this->db->prepare('SELECT j.id_percobaan, j.id_pertanyaan, j.id_pilihan, j.nilai_jawaban FROM jawaban_pelajar j JOIN percobaan_latihan pl ON pl.id_percobaan = j.id_percobaan WHERE pl.id_pelajar = ?');
        $stmt->execute([$studentId]);
        return $stmt->fetchAll();
    }
}
