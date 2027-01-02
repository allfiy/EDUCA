<?php
final class HealthRepository
{
    public function __construct(private PDO $db) {}
    public function ping(): void { $this->db->query('SELECT 1'); }
}
