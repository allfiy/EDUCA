<?php
final class NotifikasiController
{
    public function __construct(private NotifikasiService $service, private Response $response) {}
    public function markRead(Request $request): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->markRead((int)$student['id_pelajar']));
    }
}
