<?php
$controller = $container['latihanController'];
$auth = [$container['authMiddleware'], 'handle'];
$router->add('GET', '/api/practice/packages', [$controller, 'packages']);
$router->add('GET', '/api/practice/packages/{id}', [$controller, 'detail']);
$router->add('GET', '/api/practice/attempts', [$controller, 'attempts'], [$auth]);
$router->add('GET', '/api/practice/attempts/{id}', [$controller, 'attempt'], [$auth]);
$router->add('POST', '/api/practice/attempts', [$controller, 'submit'], [$auth]);
