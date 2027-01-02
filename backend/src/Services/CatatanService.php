<?php
final class CatatanService
{
    public function __construct(private CatatanRepository $repository) {}
    public function create(int $studentId, array $input): array
    {
        return ['id' => $this->repository->create($studentId, Validator::requiredText($input, 'title', 200), Validator::requiredText($input, 'subject', 100), Validator::requiredText($input, 'content', 20000))];
    }
    public function update(int $studentId, int $id, array $input): array
    {
        $title = Validator::requiredText($input, 'title', 200);
        $subject = Validator::requiredText($input, 'subject', 100);
        $content = Validator::requiredText($input, 'content', 20000);
        if (!$this->repository->update($id, $studentId, $title, $subject, $content)) throw new ApiException('Catatan tidak ditemukan.', 404);
        return ['id' => $id];
    }
    public function delete(int $studentId, int $id): array
    {
        if (!$this->repository->delete($id, $studentId)) throw new ApiException('Catatan tidak ditemukan.', 404);
        return ['id' => $id];
    }
}
