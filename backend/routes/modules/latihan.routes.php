<?php
$controller = $container['latihanController'];
$router->add('POST', '/api/practice/attempts', [$controller, 'submit'], [[$container['authMiddleware'], 'handle']]);
