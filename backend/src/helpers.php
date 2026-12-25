<?php
// Mengirim jawaban JSON lalu berhenti.
function kirim(array $data, int $status = 200): never
{
    http_response_code($status);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    exit;
}

function gagal(string $pesan, int $status): never
{
    kirim(['status' => 'error', 'message' => $pesan], $status);
}

// Membaca JSON yang dikirim frontend.
function inputJson(): array
{
    $data = json_decode(file_get_contents('php://input'), true);
    if (!is_array($data)) {
        gagal('Data yang dikirim harus berformat JSON.', 400);
    }
    return $data;
}

function teks(array $data, string $kunci): string
{
    return is_string($data[$kunci] ?? null) ? trim($data[$kunci]) : '';
}
