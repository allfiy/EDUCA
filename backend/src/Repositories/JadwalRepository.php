<?php
final class JadwalRepository
{
    public function __construct(private PDO $db) {}
    public function toggle(int $studentId, int $id): bool
    {
        $stmt = $this->db->prepare('UPDATE jadwal_belajar SET selesai = NOT selesai WHERE id_jadwal = ? AND id_pelajar = ?');
        $stmt->execute([$id, $studentId]);
        return (bool)$stmt->rowCount();
    }
    public function findState(int $id): ?array
    {
        $stmt = $this->db->prepare('SELECT id_jadwal AS id, selesai AS is_completed FROM jadwal_belajar WHERE id_jadwal = ?');
        $stmt->execute([$id]);
        return $stmt->fetch() ?: null;
    }
}
