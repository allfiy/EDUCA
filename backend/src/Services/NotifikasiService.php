<?php
final class NotifikasiService
{
    public function __construct(private NotifikasiRepository $repository) {}
    public function markRead(int $studentId): array
    {
        $this->repository->markRead($studentId);
        return ['read' => true];
    }
}
