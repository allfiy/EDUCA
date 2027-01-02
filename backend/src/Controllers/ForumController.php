<?php
final class ForumController
{
    public function __construct(private AuthService $auth, private ForumService $service, private Response $response) {}
    public function list(Request $request): never
    {
        $this->response->success($this->service->listDiscussions($this->auth->sessionStudentId()));
    }
    public function create(Request $request): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->createDiscussion((int)$student['id_pelajar'], $request->jsonBody()), 201);
    }
    public function reply(Request $request, int $id): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->reply((int)$student['id_pelajar'], $id, $request->jsonBody()), 201);
    }
    public function toggleLike(Request $request, int $id): never
    {
        $student = $request->attribute('authenticated_student');
        $this->response->success($this->service->toggleLike((int)$student['id_pelajar'], $id));
    }
}
