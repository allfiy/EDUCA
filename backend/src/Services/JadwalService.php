<?php
final class JadwalService
{
    public function __construct(private JadwalRepository $repository) {}
    public function toggle(int $studentId, int $id): array
    {
        if (!$this->repository->toggle($studentId, $id)) throw new ApiException('Jadwal tidak ditemukan.', 404);
        return $this->repository->findState($id);
    }
}
