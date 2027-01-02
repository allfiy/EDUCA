<?php
$controller = $container['forumController'];
$router->add('GET', '/api/forum/discussions', [$controller, 'list']);
$auth = [$container['authMiddleware'], 'handle'];
$router->add('POST', '/api/forum/discussions', [$controller, 'create'], [$auth]);
$router->add('POST', '/api/forum/discussions/{id}/replies', [$controller, 'reply'], [$auth]);
$router->add('POST', '/api/forum/discussions/{id}/like', [$controller, 'toggleLike'], [$auth]);
