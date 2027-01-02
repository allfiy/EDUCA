<?php
final class LatihanController
{
    public function __construct(private LatihanService $service, private Response $response) {}
    public function packages(Request $request): never { $this->response->success($this->service->packages()); }
    public function detail(Request $request, int $id): never { $this->response->success($this->service->detail($id)); }
    public function attempts(Request $request): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->attempts((int)$student['id_pelajar']));
    }
    public function attempt(Request $request, int $id): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->attempt((int)$student['id_pelajar'], $id));
    }
    public function submit(Request $request): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->submit((int)$student['id_pelajar'], $request->jsonBody()), 201);
    }
}
