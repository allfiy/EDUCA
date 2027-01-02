<?php
final class MateriPelajarController
{
    public function __construct(private MateriPelajarService $service, private Response $response) {}
    public function toggleBookmark(Request $request, int $id): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->toggleBookmark((int)$student['id_pelajar'], $id));
    }
    public function open(Request $request, int $id): never
    {
        $student = $request->attribute('authenticated_student');
        $input = $request->jsonBody();
        $this->response->success($this->service->open((int)$student['id_pelajar'], $id, $input));
    }
}
