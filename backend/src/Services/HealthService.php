<?php
final class HealthService
{
    public function __construct(private HealthRepository $repository) {}
    public function check(): void { $this->repository->ping(); }
}
