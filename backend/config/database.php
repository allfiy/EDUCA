<?php
// Pengaturan koneksi. Di Docker nilainya datang dari docker-compose.yml.
// Untuk pengaturan pribadi, buat backend/config/local.php (tidak ikut ke Git)
// yang isinya: <?php return ['host' => '...', 'password' => '...'];
$config = [
    'host'     => getenv('DB_HOST') ?: '127.0.0.1',
    'port'     => getenv('DB_PORT') ?: '3307',
    'name'     => getenv('DB_NAME') ?: 'educa',
    'user'     => getenv('DB_USER') ?: 'root',
    'password' => getenv('DB_PASSWORD') ?: 'educa123',
];

$local = __DIR__ . '/local.php';
return is_file($local) ? array_merge($config, require $local) : $config;
