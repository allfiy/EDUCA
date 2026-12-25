<?php

function koneksiServer()
{
    $config = require __DIR__ . '/../config/database.php';
    $dsn = "mysql:host=" . $config['host'] . ";port=" . $config['port'] . ";charset=utf8mb4";

    $pdo = new PDO($dsn, $config['user'], $config['password']);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
    return $pdo;
}

function db()
{
    static $pdo = null;

    if ($pdo === null) {
        $config = require __DIR__ . '/../config/database.php';
        $pdo = koneksiServer();
        $pdo->exec("USE `" . $config['name'] . "`");
    }
    return $pdo;
}
