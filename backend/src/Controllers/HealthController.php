<?php
final class HealthController
{
    public function __construct(private HealthService $service, private Response $response) {}
    public function check(Request $request): never { $this->service->check(); $this->response->ok(); }
}
