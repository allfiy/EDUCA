<?php
$controller = $container['jadwalController'];
$router->add('PATCH', '/api/schedule/{id}/toggle', [$controller, 'toggle'], [[$container['authMiddleware'], 'handle']]);
