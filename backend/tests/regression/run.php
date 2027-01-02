<?php
require dirname(__DIR__, 2) . '/autoload.php';

function check(bool $condition, string $message): void
{
    if (!$condition) throw new RuntimeException($message);
}

$routeValue = null;
$router = new Router();
$router->add('PATCH', '/api/schedule/{id}/toggle', static function (Request $request, int $id) use (&$routeValue): void {
    $routeValue = [$request->method(), $request->path(), $id, $request->routeParam('id')];
});
$request = new Request(['REQUEST_METHOD' => 'PATCH', 'REQUEST_URI' => '/api/schedule/42/toggle?ignored=1'], [], [], [], '');
$router->dispatch($request, new Response());
check($routeValue === ['PATCH', '/api/schedule/42/toggle', 42, 42], 'Dynamic route parameter parsing failed.');

$request = new Request(['REQUEST_METHOD' => 'POST', 'REQUEST_URI' => '/api/notes'], ['q' => 'x'], ['field' => 'form'], ['upload' => ['name' => 'sample.pdf']], '{"title":"A"}');
check($request->jsonBody() === ['title' => 'A'], 'JSON request parsing failed.');
check($request->queryParam('q') === 'x' && $request->form()['field'] === 'form', 'Query/form parsing failed.');
check($request->file('upload')['name'] === 'sample.pdf', 'File input access failed.');

try {
    (new Request(['REQUEST_METHOD' => 'POST', 'REQUEST_URI' => '/'], [], [], [], '{bad'))->jsonBody();
    throw new RuntimeException('Invalid JSON was accepted.');
} catch (ApiException $error) {
    check($error->statusCode === 400 && $error->getMessage() === 'Data yang dikirim harus berformat JSON.', 'Invalid JSON response contract changed.');
}

check(Response::successPayload(['id' => 7]) === ['status' => 'ok', 'data' => ['id' => 7]], 'Success response shape changed.');
check(Response::errorPayload('Nope') === ['status' => 'error', 'message' => 'Nope'], 'Error response shape changed.');

foreach (['AuthRepository','ForumRepository','LatihanRepository','MateriRepository','MateriPelajarRepository','ProfilRepository','JadwalRepository','CatatanRepository','NotifikasiRepository','HealthRepository'] as $class) {
    $parameter = (new ReflectionClass($class))->getConstructor()->getParameters()[0];
    check($parameter->getType()?->getName() === PDO::class, $class . ' does not receive PDO through constructor.');
}

echo "Core regression checks passed.\n";
