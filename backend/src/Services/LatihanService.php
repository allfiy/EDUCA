<?php
final class LatihanService
{
    public function __construct(private LatihanRepository $repository) {}
    public function submit(int $studentId, array $input): array
    {
        $id = (int)($input['package_id'] ?? 0);
        if ($id < 1) throw new ApiException('Paket latihan tidak valid.', 422);
        if (!$this->repository->isPublished($id)) throw new ApiException('Paket latihan tidak ditemukan.', 404);
        $answers = is_array($input['answers'] ?? null) ? $input['answers'] : [];
        $total = 0; $correct = 0;
        foreach ($this->repository->answerRows($id) as $row) {
            if ((int)$row['is_benar'] === 1) {
                $total++;
                if (isset($answers[$row['id_pertanyaan']]) && (int)$answers[$row['id_pertanyaan']] === (int)$row['id_pilihan']) $correct++;
            }
        }
        $score = $total ? round(($correct / $total) * 100, 2) : 0;
        $attemptId = $this->repository->createAttempt($studentId, $id, $score);
        return ['id' => $attemptId, 'score' => $score, 'correct_count' => $correct, 'total_questions' => $total];
    }
}
