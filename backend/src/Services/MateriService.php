<?php
final class MateriService
{
    public function __construct(private MateriRepository $repository) {}
    public function list(string $subject, string $search): array
    {
        return array_map(fn(array $row) => $this->format($row), $this->repository->listPublished($subject, $search));
    }
    public function subjects(): array { return $this->repository->subjects(); }
    public function detail(int $id): array
    {
        $material = $this->repository->findPublished($id);
        if (!$material) throw new ApiException('Materi tidak ditemukan.', 404);
        $sections = $this->repository->sections((int)$material['id_materi']);
        $material['bagian'] = $sections;
        $material['isi'] = $this->completeContent($sections, $material['isi']);
        return $this->format($material);
    }
    public function pdfPath(int $id): string
    {
        $material = $this->repository->findPublished($id);
        if (!$material) throw new ApiException('Materi tidak ditemukan.', 404);
        $pdf = $material['file_pdf'] ?: $this->pdfFromDescription($material['deskripsi'] ?? '');
        if (empty($pdf)) throw new ApiException('Materi ini belum punya PDF.', 404);
        $folder = getenv('MATERI_DIR') ?: __DIR__ . '/../../../Materi-12';
        $file = $folder . '/' . $pdf;
        if (strpos($pdf, '..') !== false || !is_file($file)) throw new ApiException('File PDF tidak ditemukan.', 404);
        return $file;
    }
    private function format(array $material): array
    {
        $content = $this->cleanText($material['isi'], $material['judul']);
        $words = preg_split('/\s+/', trim($content), -1, PREG_SPLIT_NO_EMPTY);
        $wordCount = count($words);
        $summaryWords = array_slice($this->summaryWords($content), 0, 20);
        $summary = implode(' ', $summaryWords);
        if ($wordCount > 20) $summary .= '...';
        if ($summary === '') $summary = 'Belum ada deskripsi materi.';
        $level = 'SMA Kelas 12'; $pdfUrl = null;
        $pdf = $material['file_pdf'] ?: $this->pdfFromDescription($material['deskripsi'] ?? '');
        if (!empty($pdf)) {
            $pdfUrl = '/api/materials/' . $material['id_materi'] . '/pdf';
            if (strpos($pdf, 'TKA/') === 0) $level = 'Persiapan TKA';
        }
        return ['id' => (int)$material['id_materi'], 'title' => $material['judul'], 'description' => $summary, 'content_body' => $content, 'subject' => $material['nama_mapel'], 'topic' => $material['nama_topik'], 'level' => $level, 'duration_label' => max(1, ceil($wordCount / 150)) . ' Menit Baca', 'author_name' => 'Tim EDUCA', 'pdf_url' => $pdfUrl, 'sections' => array_map(fn(array $section) => ['title' => $section['judul'], 'content' => $this->cleanText($section['isi'], $section['judul'])], $material['bagian'] ?? [])];
    }
    private function cleanText(string $content, string $sectionTitle = ''): string
    {
        $lines = preg_split('/\R/', str_replace("\r", "\n", $content)); $result = [];
        foreach ($lines as $line) {
            $line = trim(preg_replace('/[ \t]+/', ' ', $line));
            if ($line === '' || preg_match('/^\d+$/', $line)) continue;
            if ($sectionTitle !== '' && strcasecmp($line, $sectionTitle) === 0) continue;
            if (preg_match('/^ringkasan materi/iu', $line) || preg_match('/^sumber:/iu', $line) || preg_match('/^.+:\s*materi(?: lengkap)?\s+\d+$/iu', $line)) continue;
            $result[] = $line;
        }
        return implode("\n", $result);
    }
    private function summaryWords(string $content): array
    {
        $result = [];
        foreach (preg_split('/\R+/', trim($content)) as $line) {
            $line = trim(preg_replace('/\s+/', ' ', $line));
            if ($line === '') continue;
            $header = preg_match('/^(kelas\s+\d+|materi\s+\d+|submateri\s+\d+|pelajaran\s+\d+|ringkasan materi)/iu', $line) || (strlen($line) > 2 && strtoupper($line) === $line);
            if (!$header) $result = array_merge($result, preg_split('/\s+/', $line, -1, PREG_SPLIT_NO_EMPTY));
        }
        return $result ?: preg_split('/\s+/', trim($content), -1, PREG_SPLIT_NO_EMPTY);
    }
    private function pdfFromDescription(string $description): ?string
    {
        if (preg_match('/Sumber:\s*([^()\r\n]+\.pdf)/iu', $description, $match)) return trim($match[1]);
        return null;
    }
    private function completeContent(array $sections, string $fallback): string
    {
        if (!$sections) return $this->cleanText($fallback);
        $content = [];
        foreach ($sections as $section) $content[] = $this->cleanText($section['isi'], $section['judul']);
        return implode("\n\n", $content);
    }
}
