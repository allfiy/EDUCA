<?php
$controller = $container['authController'];
$router->add('POST', '/api/register', [$controller, 'register']);
$router->add('POST', '/api/login', [$controller, 'login']);
$router->add('POST', '/api/logout', [$controller, 'logout']);
$router->add('GET', '/api/me', [$controller, 'me']);
