<?php
final class MateriRepository
{
    public function __construct(private PDO $db) {}
    private function baseQuery(): string
    {
        return "SELECT materi.id_materi, materi.judul, COALESCE((SELECT bagian_materi.isi FROM submateri JOIN bagian_materi ON bagian_materi.id_submateri = submateri.id_submateri WHERE submateri.id_materi = materi.id_materi ORDER BY submateri.urutan, bagian_materi.urutan, bagian_materi.id_bagian LIMIT 1), materi.deskripsi, '') AS isi, materi.deskripsi, materi.file_pdf, '' AS nama_topik, mata_pelajaran.nama_mapel FROM materi JOIN mata_pelajaran ON mata_pelajaran.id_mapel = materi.id_mapel";
    }
    public function listPublished(string $subject, string $search): array
    {
        $sql = $this->baseQuery() . " WHERE materi.status_publikasi = 'terbit'";
        $params = [];
        if ($subject !== '') { $sql .= ' AND mata_pelajaran.nama_mapel = ?'; $params[] = $subject; }
        if ($search !== '') { $sql .= ' AND (materi.judul LIKE ? OR materi.deskripsi LIKE ?)'; $params[] = "%{$search}%"; $params[] = "%{$search}%"; }
        $sql .= ' ORDER BY mata_pelajaran.nama_mapel, materi.urutan, materi.id_materi';
        $stmt = $this->db->prepare($sql); $stmt->execute($params);
        return $stmt->fetchAll();
    }
    public function findPublished(int $id): ?array
    {
        $stmt = $this->db->prepare($this->baseQuery() . " WHERE materi.status_publikasi = 'terbit' AND materi.id_materi = ?");
        $stmt->execute([$id]);
        return $stmt->fetch() ?: null;
    }
    public function sections(int $id): array
    {
        $stmt = $this->db->prepare('SELECT bagian_materi.judul, bagian_materi.isi FROM submateri JOIN bagian_materi ON bagian_materi.id_submateri = submateri.id_submateri WHERE submateri.id_materi = ? ORDER BY submateri.urutan, bagian_materi.urutan, bagian_materi.id_bagian');
        $stmt->execute([$id]);
        return $stmt->fetchAll();
    }
    public function subjects(): array
    {
        $sql = 'SELECT mata_pelajaran.id_mapel AS id, mata_pelajaran.nama_mapel AS nama, COUNT(CASE WHEN materi.status_publikasi = \'terbit\' THEN materi.id_materi END) AS jumlah_materi FROM mata_pelajaran LEFT JOIN materi ON materi.id_mapel = mata_pelajaran.id_mapel GROUP BY mata_pelajaran.id_mapel, mata_pelajaran.nama_mapel ORDER BY mata_pelajaran.nama_mapel';
        return $this->db->query($sql)->fetchAll();
    }
}
