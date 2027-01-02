<?php
$controller = $container['profilController'];
$router->add('PUT', '/api/user', [$controller, 'update'], [[$container['authMiddleware'], 'handle']]);
