<?php
final class ProfilController
{
    public function __construct(private ProfilService $service, private Response $response) {}
    public function update(Request $request): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->update($student, $request->jsonBody()));
    }
}
