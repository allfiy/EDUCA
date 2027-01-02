<?php
final class JadwalController
{
    public function __construct(private JadwalService $service, private Response $response) {}
    public function toggle(Request $request, int $id): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->toggle((int)$student['id_pelajar'], $id));
    }
}
