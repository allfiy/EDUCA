<?php
final class Router
{
    private array $routes = [];

    public function add(string $method, string $pattern, callable $handler, array $middleware = []): void
    {
        $pattern = rtrim($pattern, '/') ?: '/';
        $parts = preg_split('/(\{[A-Za-z_][A-Za-z0-9_]*\})/', $pattern, -1, PREG_SPLIT_DELIM_CAPTURE);
        $regex = '';
        $names = [];
        foreach ($parts as $part) {
            if (preg_match('/^\{([A-Za-z_][A-Za-z0-9_]*)\}$/', $part, $match)) {
                $names[] = $match[1];
                $regex .= $match[1] === 'id' ? '(\\d+)' : '([^/]+)';
            } else {
                $regex .= preg_quote($part, '#');
            }
        }
        $this->routes[] = [strtoupper($method), '#^' . $regex . '$#', $names, $handler, $middleware];
    }

    public function dispatch(Request $request, Response $response): void
    {
        foreach ($this->routes as [$method, $regex, $names, $handler, $middleware]) {
            if ($method !== $request->method() || !preg_match($regex, $request->path(), $matches)) continue;
            array_shift($matches);
            $parameters = [];
            foreach ($names as $index => $name) {
                $value = $matches[$index];
                $parameters[$name] = ctype_digit($value) ? (int)$value : $value;
            }
            $request->setRouteParameters($parameters);
            $next = static fn() => $handler($request, ...array_values($parameters));
            foreach (array_reverse($middleware) as $layer) {
                $downstream = $next;
                $next = static fn() => $layer($request, $downstream);
            }
            $next();
            return;
        }
        $response->error('Alamat API tidak ditemukan.', 404);
    }
}
