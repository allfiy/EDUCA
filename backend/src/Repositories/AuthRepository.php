<?php
final class AuthRepository
{
    public function __construct(private PDO $db) {}
    public function findByEmail(string $email): ?array
    {
        $stmt = $this->db->prepare('SELECT * FROM pelajar WHERE email = ?');
        $stmt->execute([$email]);
        return $stmt->fetch() ?: null;
    }
    public function createStudent(string $name, string $email, string $passwordHash): int
    {
        $stmt = $this->db->prepare('INSERT INTO pelajar (nama, email, kata_sandi) VALUES (?, ?, ?)');
        $stmt->execute([$name, $email, $passwordHash]);
        return (int)$this->db->lastInsertId();
    }
    public function findPublicById(int $id): ?array
    {
        $stmt = $this->db->prepare('SELECT id_pelajar, nama, email FROM pelajar WHERE id_pelajar = ?');
        $stmt->execute([$id]);
        return $stmt->fetch() ?: null;
    }
}
