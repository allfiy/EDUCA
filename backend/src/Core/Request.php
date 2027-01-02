<?php
final class Request
{
    private string $method;
    private string $uri;
    private string $path;
    private array $query;
    private array $form;
    private array $files;
    private string $rawBody;
    private ?array $json = null;
    private bool $jsonParsed = false;
    private bool $jsonValid = false;
    private array $routeParameters = [];
    private array $attributes = [];

    public function __construct(?array $server = null, ?array $query = null, ?array $form = null, ?array $files = null, ?string $rawBody = null)
    {
        $server ??= $_SERVER;
        $this->method = strtoupper($server['REQUEST_METHOD'] ?? 'GET');
        $this->uri = $server['REQUEST_URI'] ?? '/';
        $this->path = rtrim(parse_url($this->uri, PHP_URL_PATH) ?: '/', '/') ?: '/';
        $this->query = $query ?? $_GET;
        $this->form = $form ?? $_POST;
        $this->files = $files ?? $_FILES;
        $this->rawBody = $rawBody ?? (string)file_get_contents('php://input');
    }

    public function method(): string { return $this->method; }
    public function uri(): string { return $this->uri; }
    public function path(): string { return $this->path; }
    public function query(): array { return $this->query; }
    public function queryParam(string $name, mixed $default = null): mixed { return $this->query[$name] ?? $default; }
    public function form(): array { return $this->form; }
    public function files(): array { return $this->files; }
    public function file(string $name): ?array { return isset($this->files[$name]) && is_array($this->files[$name]) ? $this->files[$name] : null; }
    public function rawBody(): string { return $this->rawBody; }

    public function jsonBody(): array
    {
        if (!$this->jsonParsed) {
            $decoded = json_decode($this->rawBody, true);
            $this->jsonValid = trim($this->rawBody) !== '' && json_last_error() === JSON_ERROR_NONE && is_array($decoded);
            $this->json = $this->jsonValid ? $decoded : null;
            $this->jsonParsed = true;
        }
        if (!$this->jsonValid) throw new ApiException('Data yang dikirim harus berformat JSON.', 400);
        return $this->json;
    }

    public function setRouteParameters(array $parameters): void { $this->routeParameters = $parameters; }
    public function routeParameters(): array { return $this->routeParameters; }
    public function routeParam(string $name, mixed $default = null): mixed { return $this->routeParameters[$name] ?? $default; }
    public function setAttribute(string $name, mixed $value): void { $this->attributes[$name] = $value; }
    public function attribute(string $name, mixed $default = null): mixed { return $this->attributes[$name] ?? $default; }
}
