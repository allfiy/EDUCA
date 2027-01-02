<?php
final class MateriPelajarRepository
{
    public function __construct(private PDO $db) {}
    public function transaction(callable $operation): mixed
    {
        $this->db->beginTransaction();
        try { $result = $operation(); $this->db->commit(); return $result; }
        catch (Throwable $error) { if ($this->db->inTransaction()) $this->db->rollBack(); throw $error; }
    }
    public function materialExists(int $id): bool
    {
        $stmt = $this->db->prepare('SELECT id_materi FROM materi WHERE id_materi = ?');
        $stmt->execute([$id]);
        return (bool)$stmt->fetch();
    }
    public function bookmarkExists(int $studentId, int $materialId): bool
    {
        $stmt = $this->db->prepare('SELECT 1 FROM materi_bookmark WHERE id_pelajar = ? AND id_materi = ?');
        $stmt->execute([$studentId, $materialId]);
        return (bool)$stmt->fetch();
    }
    public function deleteBookmark(int $studentId, int $materialId): void
    {
        $this->db->prepare('DELETE FROM materi_bookmark WHERE id_pelajar = ? AND id_materi = ?')->execute([$studentId, $materialId]);
    }
    public function addBookmark(int $studentId, int $materialId): void
    {
        $this->db->prepare('INSERT INTO materi_bookmark (id_pelajar, id_materi) VALUES (?, ?)')->execute([$studentId, $materialId]);
    }
    public function recordOpen(int $studentId, int $materialId, int $progress, int $complete): void
    {
        $this->db->prepare('INSERT INTO riwayat_materi (id_pelajar, id_materi, progress_persen, selesai) VALUES (?, ?, ?, ?)')->execute([$studentId, $materialId, $progress, $complete]);
    }
}
