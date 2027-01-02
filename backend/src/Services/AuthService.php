<?php
final class AuthService
{
    public function __construct(private AuthRepository $repository, private SessionManager $session) {}
    public function register(array $input): array
    {
        $name = trim(Validator::text($input, 'nama'));
        $email = strtolower(trim(Validator::text($input, 'email')));
        $password = Validator::text($input, 'kata_sandi');
        if ($name === '' || strlen($name) > 100) throw new ApiException('Nama wajib diisi, maksimal 100 karakter.', 422);
        if (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 150) throw new ApiException('Format email belum benar.', 422);
        if (strlen($password) < 6 || strlen($password) > 72) throw new ApiException('Kata sandi harus 6 sampai 72 karakter.', 422);
        if ($this->repository->findByEmail($email)) throw new ApiException('Email sudah terdaftar.', 409);
        $id = $this->repository->createStudent($name, $email, password_hash($password, PASSWORD_DEFAULT));
        $this->session->regenerate();
        $this->session->put('id_pelajar', $id);
        return ['id' => $id, 'name' => $name, 'email' => $email];
    }
    public function login(array $input): array
    {
        $email = strtolower(trim(Validator::text($input, 'email')));
        $password = Validator::text($input, 'kata_sandi');
        $student = $this->repository->findByEmail($email);
        if (!$student || !password_verify($password, $student['kata_sandi'])) throw new ApiException('Email atau kata sandi salah.', 401);
        $this->session->regenerate();
        $this->session->put('id_pelajar', (int)$student['id_pelajar']);
        return ['id' => (int)$student['id_pelajar'], 'name' => $student['nama'], 'email' => $student['email']];
    }
    public function logout(): void { $this->session->destroy(); }
    public function sessionStudentId(): ?int
    {
        $id = $this->session->get('id_pelajar');
        return $id ? (int)$id : null;
    }
    public function requireStudent(): array
    {
        $id = $this->session->get('id_pelajar');
        if (!$id) throw new ApiException('Silakan login dulu.', 401);
        $student = $this->repository->findPublicById((int)$id);
        if (!$student) throw new ApiException('Silakan login dulu.', 401);
        return $student;
    }
    public function currentStudent(): array
    {
        $student = $this->requireStudent();
        return ['id' => (int)$student['id_pelajar'], 'name' => $student['nama'], 'email' => $student['email']];
    }
}
