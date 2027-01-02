<?php
final class NotifikasiRepository
{
    public function __construct(private PDO $db) {}
    public function markRead(int $studentId): void
    {
        $this->db->prepare('UPDATE notifikasi_pelajar SET sudah_dibaca = 1 WHERE id_pelajar = ?')->execute([$studentId]);
    }
}
