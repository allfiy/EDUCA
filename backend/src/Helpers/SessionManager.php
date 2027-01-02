<?php
final class SessionManager
{
    public function get(string $key): mixed { return $_SESSION[$key] ?? null; }
    public function put(string $key, mixed $value): void { $_SESSION[$key] = $value; }
    public function regenerate(): void { session_regenerate_id(true); }
    public function destroy(): void { $_SESSION = []; session_destroy(); }
}
