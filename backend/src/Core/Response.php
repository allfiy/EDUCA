<?php
final class Response
{
    public function success(mixed $data = null, int $status = 200): never
    {
        $this->json(self::successPayload($data), $status);
    }

    public function ok(int $status = 200): never
    {
        $this->json(['status' => 'ok'], $status);
    }

    public function error(string $message, int $status): never
    {
        $this->json(self::errorPayload($message), $status);
    }

    public static function successPayload(mixed $data): array { return ['status' => 'ok', 'data' => $data]; }
    public static function errorPayload(string $message): array { return ['status' => 'error', 'message' => $message]; }

    public function json(array $payload, int $status = 200, array $headers = []): never
    {
        http_response_code($status);
        header('Content-Type: application/json; charset=utf-8');
        foreach ($headers as $name => $value) header($name . ': ' . $value);
        echo json_encode($payload, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        exit;
    }

    public function pdf(string $path): never
    {
        header('Content-Type: application/pdf');
        header('Content-Length: ' . filesize($path));
        header('Content-Disposition: inline; filename="' . basename($path) . '"');
        readfile($path);
        exit;
    }
}
