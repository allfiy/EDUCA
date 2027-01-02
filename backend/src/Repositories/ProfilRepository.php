<?php
final class ProfilRepository
{
    public function __construct(private PDO $db) {}
    public function transaction(callable $operation): mixed
    {
        $this->db->beginTransaction();
        try { $result = $operation(); $this->db->commit(); return $result; }
        catch (Throwable $error) { if ($this->db->inTransaction()) $this->db->rollBack(); throw $error; }
    }
    public function findProfile(int $id): array
    {
        $stmt = $this->db->prepare('SELECT * FROM profil_pelajar WHERE id_pelajar = ?');
        $stmt->execute([$id]);
        return $stmt->fetch() ?: [];
    }
    public function emailUsedByOther(string $email, int $id): bool
    {
        $stmt = $this->db->prepare('SELECT id_pelajar FROM pelajar WHERE email = ? AND id_pelajar != ?');
        $stmt->execute([$email, $id]);
        return (bool)$stmt->fetch();
    }
    public function updateAccount(int $id, string $name, string $email): void
    {
        $stmt = $this->db->prepare('UPDATE pelajar SET nama = ?, email = ? WHERE id_pelajar = ?');
        $stmt->execute([$name, $email, $id]);
    }
    public function saveProfile(int $id, array $values): void
    {
        $sql = 'INSERT INTO profil_pelajar (id_pelajar, pendidikan, fokus_belajar, target_belajar, target_harian, target_latihan, tema, notifikasi_harian, notifikasi_forum) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?) ON DUPLICATE KEY UPDATE pendidikan=VALUES(pendidikan), fokus_belajar=VALUES(fokus_belajar), target_belajar=VALUES(target_belajar), target_harian=VALUES(target_harian), target_latihan=VALUES(target_latihan), tema=VALUES(tema), notifikasi_harian=VALUES(notifikasi_harian), notifikasi_forum=VALUES(notifikasi_forum)';
        $this->db->prepare($sql)->execute(array_merge([$id], $values));
    }
}
