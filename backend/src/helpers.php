<?php

function kirim($data, $status = 200)
{
    http_response_code($status);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    exit;
}

function berhasil($data, $status = 200)
{
    kirim(['status' => 'ok', 'data' => $data], $status);
}

function gagal($pesan, $status)
{
    kirim(['status' => 'error', 'message' => $pesan], $status);
}

function ambilInput()
{
    $data = json_decode(file_get_contents('php://input'), true);
    if (!is_array($data)) {
        gagal('Data yang dikirim harus berformat JSON.', 400);
    }
    return $data;
}

function ambilTeks($data, $nama)
{
    if (isset($data[$nama]) && is_string($data[$nama])) {
        return $data[$nama];
    }
    return '';
}

function teksWajib($input, $nama, $maks = 255)
{
    $nilai = trim(ambilTeks($input, $nama));
    if ($nilai === '' || strlen($nilai) > $maks) gagal("{$nama} wajib diisi dan terlalu panjang.", 422);
    return $nilai;
}
