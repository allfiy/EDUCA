<?php
ini_set('display_errors', '0');
session_start([
    'cookie_httponly' => true,
    'cookie_samesite' => 'Lax',
    'use_strict_mode' => true,
]);
try {
    $container = require dirname(__DIR__) . '/bootstrap.php';
    $router = new Router();
    $response = $container['response'];
    require dirname(__DIR__) . '/routes/api.php';
    $router->dispatch(new Request(), $response);
} catch (ApiException $e) {
    $response ??= new Response();
    $response->error($e->getMessage(), $e->statusCode);
} catch (Throwable $e) {
    error_log($e->getMessage());
    $response ??= new Response();
    $response->error('Terjadi kesalahan di server.', 500);
}
