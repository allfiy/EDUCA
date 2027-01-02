<?php
final class ForumRepository
{
    public function __construct(private PDO $db) {}
    public function listDiscussions(?int $studentId): array
    {
        $sql = "SELECT d.id_diskusi, d.id_pelajar, p.nama AS author_name, COALESCE(NULLIF(pp.pendidikan, ''), 'SMA Kelas 12') AS author_level, d.judul, d.isi, m.nama_mapel AS subject, CASE WHEN k.nama_kategori = 'Persiapan TKA' THEN 'Persiapan TKA' ELSE 'SMA Kelas 12' END AS level, d.waktu_dibuat, (SELECT COUNT(*) FROM tanggapan_diskusi r WHERE r.id_diskusi = d.id_diskusi) AS replies_count, (SELECT COUNT(*) FROM suka_diskusi s WHERE s.id_diskusi = d.id_diskusi) AS likes_count, EXISTS(SELECT 1 FROM suka_diskusi mine WHERE mine.id_diskusi = d.id_diskusi AND mine.id_pelajar = ?) AS is_liked FROM diskusi d JOIN pelajar p ON p.id_pelajar = d.id_pelajar JOIN topik t ON t.id_topik = d.id_topik JOIN mata_pelajaran m ON m.id_mapel = t.id_mapel JOIN kategori k ON k.id_kategori = m.id_kategori LEFT JOIN profil_pelajar pp ON pp.id_pelajar = p.id_pelajar ORDER BY d.waktu_dibuat DESC, d.id_diskusi DESC";
        $stmt = $this->db->prepare($sql);
        $stmt->execute([$studentId]);
        return $stmt->fetchAll();
    }
    public function repliesForDiscussions(array $discussionIds): array
    {
        if (!$discussionIds) return [];
        $placeholders = implode(',', array_fill(0, count($discussionIds), '?'));
        $sql = "SELECT r.id_tanggapan, r.id_diskusi, r.id_pelajar, p.nama AS author_name, COALESCE(NULLIF(pp.pendidikan, ''), 'SMA Kelas 12') AS author_level, r.isi, r.waktu_dibuat FROM tanggapan_diskusi r JOIN pelajar p ON p.id_pelajar = r.id_pelajar LEFT JOIN profil_pelajar pp ON pp.id_pelajar = p.id_pelajar WHERE r.id_diskusi IN ({$placeholders}) ORDER BY r.waktu_dibuat, r.id_tanggapan";
        $stmt = $this->db->prepare($sql);
        $stmt->execute($discussionIds);
        return $stmt->fetchAll();
    }
    public function transaction(callable $operation): mixed
    {
        $this->db->beginTransaction();
        try { $result = $operation(); $this->db->commit(); return $result; }
        catch (Throwable $error) { if ($this->db->inTransaction()) $this->db->rollBack(); throw $error; }
    }
    public function subjectId(string $subject): int|false
    {
        $stmt = $this->db->prepare('SELECT id_mapel FROM mata_pelajaran WHERE nama_mapel = ? LIMIT 1');
        $stmt->execute([$subject]);
        return $stmt->fetchColumn();
    }
    public function topicId(int $subjectId): int|false
    {
        $stmt = $this->db->prepare('SELECT id_topik FROM topik WHERE id_mapel = ? LIMIT 1');
        $stmt->execute([$subjectId]);
        return $stmt->fetchColumn();
    }
    public function createTopic(int $subjectId, string $subject): int
    {
        $this->db->prepare('INSERT INTO topik (id_mapel, nama_topik) VALUES (?, ?)')->execute([$subjectId, $subject]);
        return (int)$this->db->lastInsertId();
    }
    public function createDiscussion(int $studentId, int $topicId, string $title, string $body): int
    {
        $this->db->prepare('INSERT INTO diskusi (id_pelajar, id_topik, judul, isi) VALUES (?, ?, ?, ?)')->execute([$studentId, $topicId, $title, $body]);
        return (int)$this->db->lastInsertId();
    }
    public function createReply(int $studentId, int $discussionId, string $body): int
    {
        $this->db->prepare('INSERT INTO tanggapan_diskusi (id_diskusi, id_pelajar, isi) VALUES (?, ?, ?)')->execute([$discussionId, $studentId, $body]);
        return (int)$this->db->lastInsertId();
    }
    public function isLiked(int $studentId, int $discussionId): bool
    {
        $stmt = $this->db->prepare('SELECT 1 FROM suka_diskusi WHERE id_pelajar = ? AND id_diskusi = ?');
        $stmt->execute([$studentId, $discussionId]);
        return (bool)$stmt->fetch();
    }
    public function addLike(int $studentId, int $discussionId): void
    {
        $this->db->prepare('INSERT INTO suka_diskusi (id_pelajar, id_diskusi) VALUES (?, ?)')->execute([$studentId, $discussionId]);
    }
    public function removeLike(int $studentId, int $discussionId): void
    {
        $this->db->prepare('DELETE FROM suka_diskusi WHERE id_pelajar = ? AND id_diskusi = ?')->execute([$studentId, $discussionId]);
    }
}
