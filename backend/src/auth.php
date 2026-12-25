<?php

function register()
{
    $input = ambilInput();
    $nama = trim(ambilTeks($input, 'nama'));
    $email = strtolower(trim(ambilTeks($input, 'email')));
    $kataSandi = ambilTeks($input, 'kata_sandi');

    if ($nama == '' || strlen($nama) > 100) {
        gagal('Nama wajib diisi, maksimal 100 karakter.', 422);
    }
    if (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 150) {
        gagal('Format email belum benar.', 422);
    }
    if (strlen($kataSandi) < 6 || strlen($kataSandi) > 72) {
        gagal('Kata sandi harus 6 sampai 72 karakter.', 422);
    }

    $cek = db()->prepare("SELECT id_pelajar FROM pelajar WHERE email = ?");
    $cek->execute([$email]);
    if ($cek->fetch()) {
        gagal('Email sudah terdaftar.', 409);
    }

    $hash = password_hash($kataSandi, PASSWORD_DEFAULT);
    $stmt = db()->prepare("INSERT INTO pelajar (nama, email, kata_sandi) VALUES (?, ?, ?)");
    $stmt->execute([$nama, $email, $hash]);
    $id = (int) db()->lastInsertId();

    session_regenerate_id(true);
    $_SESSION['id_pelajar'] = $id;

    berhasil(['id' => $id, 'name' => $nama, 'email' => $email], 201);
}

function login()
{
    $input = ambilInput();
    $email = strtolower(trim(ambilTeks($input, 'email')));
    $kataSandi = ambilTeks($input, 'kata_sandi');

    $stmt = db()->prepare("SELECT * FROM pelajar WHERE email = ?");
    $stmt->execute([$email]);
    $pelajar = $stmt->fetch();

    if (!$pelajar || !password_verify($kataSandi, $pelajar['kata_sandi'])) {
        gagal('Email atau kata sandi salah.', 401);
    }

    session_regenerate_id(true);
    $_SESSION['id_pelajar'] = (int) $pelajar['id_pelajar'];

    berhasil([
        'id' => (int) $pelajar['id_pelajar'],
        'name' => $pelajar['nama'],
        'email' => $pelajar['email'],
    ]);
}

function logout()
{
    $_SESSION = [];
    session_destroy();
    kirim(['status' => 'ok']);
}

function wajibLogin()
{
    if (!isset($_SESSION['id_pelajar'])) {
        gagal('Silakan login dulu.', 401);
    }

    $stmt = db()->prepare("SELECT id_pelajar, nama, email FROM pelajar WHERE id_pelajar = ?");
    $stmt->execute([$_SESSION['id_pelajar']]);
    $pelajar = $stmt->fetch();

    if (!$pelajar) {
        gagal('Silakan login dulu.', 401);
    }
    return $pelajar;
}

function profilSaya()
{
    $pelajar = wajibLogin();

    berhasil([
        'id' => (int) $pelajar['id_pelajar'],
        'name' => $pelajar['nama'],
        'email' => $pelajar['email'],
    ]);
}
