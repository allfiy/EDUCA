<?php
$controller = $container['materiController'];
$router->add('GET', '/api/mapel', [$controller, 'subjects']);
$router->add('GET', '/api/materials', [$controller, 'list']);
$router->add('GET', '/api/materials/{id}', [$controller, 'detail']);
$router->add('GET', '/api/materials/{id}/pdf', [$controller, 'pdf']);
