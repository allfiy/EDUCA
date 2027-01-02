<?php
final class LatihanController
{
    public function __construct(private LatihanService $service, private Response $response) {}
    public function submit(Request $request): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->submit((int)$student['id_pelajar'], $request->jsonBody()), 201);
    }
}
