<?php
final class ProfilService
{
    public function __construct(private ProfilRepository $repository) {}
    public function update(array $student, array $input): array
    {
        $name = array_key_exists('name', $input) ? Validator::requiredText($input, 'name', 100) : $student['nama'];
        $email = array_key_exists('email', $input) ? strtolower(Validator::requiredText($input, 'email', 150)) : $student['email'];
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) throw new ApiException('Format email belum benar.', 422);
        $id = (int)$student['id_pelajar'];
        if ($this->repository->emailUsedByOther($email, $id)) throw new ApiException('Email sudah digunakan.', 409);
        $this->repository->transaction(function () use ($id, $name, $email, $input): void {
            $this->repository->updateAccount($id, $name, $email);
            $profile = $this->repository->findProfile($id);
            $values = [
                Validator::text($input, 'education_level') ?: ($profile['pendidikan'] ?? 'SMA Kelas 12'),
                Validator::text($input, 'study_track') ?: ($profile['fokus_belajar'] ?? 'Persiapan TKA'),
                Validator::text($input, 'target_goal') ?: ($profile['target_belajar'] ?? ''),
                isset($input['daily_target_minutes']) ? max(15, min(360, (int)$input['daily_target_minutes'])) : ($profile['target_harian'] ?? 90),
                isset($input['weekly_quiz_target']) ? max(1, min(30, (int)$input['weekly_quiz_target'])) : ($profile['target_latihan'] ?? 5),
                Validator::text($input, 'theme_preference') === 'dark' ? 'dark' : ($profile['tema'] ?? 'light'),
                isset($input['notify_daily']) ? (int)(bool)$input['notify_daily'] : ($profile['notifikasi_harian'] ?? 1),
                isset($input['notify_forum']) ? (int)(bool)$input['notify_forum'] : ($profile['notifikasi_forum'] ?? 1),
            ];
            $this->repository->saveProfile($id, $values);
        });
        return ['id' => $id, 'name' => $name, 'email' => $email];
    }
}
