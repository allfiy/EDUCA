<?php
$controller = $container['catatanController'];
$auth = [$container['authMiddleware'], 'handle'];
$router->add('POST', '/api/notes', [$controller, 'create'], [$auth]);
$router->add('PUT', '/api/notes/{id}', [$controller, 'update'], [$auth]);
$router->add('DELETE', '/api/notes/{id}', [$controller, 'delete'], [$auth]);
