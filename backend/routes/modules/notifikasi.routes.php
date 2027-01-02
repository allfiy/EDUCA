<?php
$controller = $container['notifikasiController'];
$router->add('POST', '/api/notifications/read', [$controller, 'markRead'], [[$container['authMiddleware'], 'handle']]);
