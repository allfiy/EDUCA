<?php
$controller = $container['materiPelajarController'];
$auth = [$container['authMiddleware'], 'handle'];
$router->add('POST', '/api/materials/{id}/open', [$controller, 'open'], [$auth]);
$router->add('POST', '/api/materials/{id}/bookmark', [$controller, 'toggleBookmark'], [$auth]);
