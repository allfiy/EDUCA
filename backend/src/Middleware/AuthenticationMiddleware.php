<?php
final class AuthenticationMiddleware
{
    public function __construct(private AuthService $auth) {}
    public function handle(Request $request, callable $next): mixed
    {
        $request->setAttribute('authenticated_student', $this->auth->requireStudent());
        return $next();
    }
}
