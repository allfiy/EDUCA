<?php
final class AuthController
{
    public function __construct(private AuthService $service, private Response $response) {}
    public function register(Request $request): never { $this->response->success($this->service->register($request->jsonBody()), 201); }
    public function login(Request $request): never { $this->response->success($this->service->login($request->jsonBody())); }
    public function logout(Request $request): never { $this->service->logout(); $this->response->ok(); }
    public function me(Request $request): never { $this->response->success($this->service->currentStudent()); }
}
