<?php
final class CatatanController
{
    public function __construct(private CatatanService $service, private Response $response) {}
    public function create(Request $request): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->create((int)$student['id_pelajar'], $request->jsonBody()), 201);
    }
    public function update(Request $request, int $id): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->update((int)$student['id_pelajar'], $id, $request->jsonBody()));
    }
    public function delete(Request $request, int $id): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->delete((int)$student['id_pelajar'], $id));
    }
}
