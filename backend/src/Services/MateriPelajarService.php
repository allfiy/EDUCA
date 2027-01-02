<?php
final class MateriPelajarService
{
    public function __construct(private MateriPelajarRepository $repository) {}
    public function toggleBookmark(int $studentId, int $materialId): array
    {
        if (!$this->repository->materialExists($materialId)) throw new ApiException('Materi tidak ditemukan.', 404);
        $active = $this->repository->transaction(function () use ($studentId, $materialId): bool {
            $currentlyBookmarked = $this->repository->bookmarkExists($studentId, $materialId);
            if ($currentlyBookmarked) $this->repository->deleteBookmark($studentId, $materialId);
            else $this->repository->addBookmark($studentId, $materialId);
            return !$currentlyBookmarked;
        });
        return ['bookmarked' => $active];
    }
    public function open(int $studentId, int $materialId, array $input): array
    {
        $progress = max(0, min(100, (int)($input['progress_percent'] ?? 0)));
        $complete = !empty($input['complete']) ? 1 : 0;
        $this->repository->recordOpen($studentId, $materialId, $progress, $complete);
        return ['material_id' => $materialId, 'progress_percent' => $progress, 'complete' => (bool)$complete];
    }
}
