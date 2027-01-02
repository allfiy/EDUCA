<?php
final class MateriController
{
    public function __construct(private MateriService $service, private Response $response) {}
    public function subjects(Request $request): never { $this->response->success($this->service->subjects()); }
    public function list(Request $request): never
    {
        $subject = Validator::text($request->query(), 'mapel');
        $search = Validator::text($request->query(), 'cari');
        $this->response->success($this->service->list(trim($subject), trim($search)));
    }
    public function detail(Request $request, int $id): never { $this->response->success($this->service->detail($id)); }
    public function pdf(Request $request, int $id): never { $this->response->pdf($this->service->pdfPath($id)); }
}
