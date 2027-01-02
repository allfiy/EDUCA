<?php
$router->add('GET', '/api/health', [$container['healthController'], 'check']);
foreach (['auth','forum','latihan','materi','materi-pelajar','profil','jadwal','catatan','notifikasi'] as $module) {
    require_once __DIR__ . '/modules/' . $module . '.routes.php';
}
