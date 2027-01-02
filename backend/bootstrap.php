<?php
$projectRoot = dirname(__DIR__);
$envFile = $projectRoot . '/.env';
if (is_file($envFile)) {
    foreach (file($envFile, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES) ?: [] as $line) {
        $line = trim($line);
        if ($line === '' || str_starts_with($line, '#') || !str_contains($line, '=')) continue;
        [$key, $value] = explode('=', $line, 2);
        $key = trim($key); $value = trim(trim($value), "\"'");
        if (getenv($key) === false) { putenv($key . '=' . $value); $_ENV[$key] = $value; }
    }
}
require_once __DIR__ . '/autoload.php';
$pdo = Database::connection();
$response = new Response();
$session = new SessionManager();
$auth = new AuthService(new AuthRepository($pdo), $session);
return [
    'pdo' => $pdo, 'response' => $response, 'auth' => $auth,
    'authMiddleware' => new AuthenticationMiddleware($auth),
    'healthController' => new HealthController(new HealthService(new HealthRepository($pdo)), $response),
    'authController' => new AuthController($auth, $response),
    'forumController' => new ForumController($auth, new ForumService(new ForumRepository($pdo)), $response),
    'latihanController' => new LatihanController(new LatihanService(new LatihanRepository($pdo)), $response),
    'materiController' => new MateriController(new MateriService(new MateriRepository($pdo)), $response),
    'materiPelajarController' => new MateriPelajarController(new MateriPelajarService(new MateriPelajarRepository($pdo)), $response),
    'profilController' => new ProfilController(new ProfilService(new ProfilRepository($pdo)), $response),
    'jadwalController' => new JadwalController(new JadwalService(new JadwalRepository($pdo)), $response),
    'catatanController' => new CatatanController(new CatatanService(new CatatanRepository($pdo)), $response),
    'notifikasiController' => new NotifikasiController(new NotifikasiService(new NotifikasiRepository($pdo)), $response),
];
