<?php
final class CatatanRepository
{
    public function __construct(private PDO $db) {}
    public function create(int $studentId, string $title, string $subject, string $content): int
    {
        $stmt = $this->db->prepare('INSERT INTO catatan_pelajar (id_pelajar, judul, mata_pelajaran, isi) VALUES (?, ?, ?, ?)');
        $stmt->execute([$studentId, $title, $subject, $content]);
        return (int)$this->db->lastInsertId();
    }
    public function update(int $id, int $studentId, string $title, string $subject, string $content): int
    {
        $stmt = $this->db->prepare('UPDATE catatan_pelajar SET judul = ?, mata_pelajaran = ?, isi = ? WHERE id_catatan = ? AND id_pelajar = ?');
        $stmt->execute([$title, $subject, $content, $id, $studentId]);
        return $stmt->rowCount();
    }
    public function delete(int $id, int $studentId): int
    {
        $stmt = $this->db->prepare('DELETE FROM catatan_pelajar WHERE id_catatan = ? AND id_pelajar = ?');
        $stmt->execute([$id, $studentId]);
        return $stmt->rowCount();
    }
}
