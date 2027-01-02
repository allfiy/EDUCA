<?php
final class LatihanService
{
    public function __construct(private LatihanRepository $repository) {}

    public function packages(): array
    {
        return array_map(fn(array $row) => $this->formatPackage($row), $this->repository->listPublished());
    }

    /** Soal untuk dikerjakan. Kunci dan pembahasan sengaja tidak disertakan. */
    public function detail(int $id): array
    {
        $package = $this->findPackage($id);
        return $this->formatPackage($package) + ['questions' => array_map(fn(array $q) => $this->publicQuestion($q), $this->questions($id))];
    }

    public function attempts(int $studentId): array
    {
        $answers = [];
        foreach ($this->repository->answersForStudent($studentId) as $row) $answers[$row['id_percobaan']][] = $row;
        $packages = []; $questions = []; $result = [];
        foreach ($this->repository->attempts($studentId) as $row) {
            $id = (int)$row['id_latihan'];
            $packages[$id] ??= $this->repository->findPublished($id) ?? false;
            if (!$packages[$id]) continue;
            $questions[$id] ??= $this->questions($id);
            $result[] = $this->formatAttempt($row, $packages[$id], $questions[$id], $answers[$row['id_percobaan']] ?? []);
        }
        return $result;
    }

    /** Hasil satu percobaan milik pelajar, lengkap dengan kunci dan pembahasan. */
    public function attempt(int $studentId, int $attemptId): array
    {
        foreach ($this->repository->attempts($studentId) as $row) {
            if ((int)$row['id_percobaan'] !== $attemptId) continue;
            $package = $this->findPackage((int)$row['id_latihan']);
            $questions = $this->questions((int)$row['id_latihan']);
            $answers = array_filter($this->repository->answersForStudent($studentId), static fn(array $a) => (int)$a['id_percobaan'] === $attemptId);
            return $this->formatAttempt($row, $package, $questions, $answers) + ['questions' => $questions];
        }
        throw new ApiException('Hasil latihan tidak ditemukan.', 404);
    }

    public function submit(int $studentId, array $input): array
    {
        $id = (int)($input['package_id'] ?? 0);
        if ($id < 1) throw new ApiException('Paket latihan tidak valid.', 422);
        $package = $this->findPackage($id);
        $questions = $this->questions($id);
        if (!$questions) throw new ApiException('Paket latihan belum memiliki soal.', 422);
        $sent = is_array($input['answers'] ?? null) ? $input['answers'] : [];
        $limit = max(1, (int)$package['durasi_menit']) * 60;
        $duration = max(0, min($limit, (int)($input['duration_seconds'] ?? 0)));
        $rows = []; $correct = 0;
        foreach ($questions as $question) {
            $answer = $this->normalizeAnswer($question, $sent[$question['id']] ?? null);
            foreach ($answer as $optionId => $value) $rows[] = [$question['id'], $optionId, $value];
            if ($this->isCorrect($question, $answer)) $correct++;
        }
        $score = round($correct / count($questions) * 100, 2);
        $attemptId = $this->repository->transaction(function () use ($studentId, $id, $score, $duration, $rows): int {
            $newId = $this->repository->createAttempt($studentId, $id, $score, $duration);
            $this->repository->saveAnswers($newId, $rows);
            return $newId;
        });
        return $this->attempt($studentId, $attemptId);
    }

    private function findPackage(int $id): array
    {
        return $this->repository->findPublished($id) ?? throw new ApiException('Paket latihan tidak ditemukan.', 404);
    }

    private function questions(int $id): array
    {
        $options = [];
        foreach ($this->repository->options($id) as $row) {
            $options[$row['id_pertanyaan']][] = ['id' => (int)$row['id_pilihan'], 'text' => $row['teks_pilihan'], 'is_correct' => (bool)$row['is_benar']];
        }
        return array_map(static fn(array $row) => [
            'id' => (int)$row['id_pertanyaan'],
            'type' => $row['tipe'],
            'topic' => $row['subtopik'] ?? '',
            'question_html' => $row['teks_pertanyaan'],
            'labels' => $row['tipe'] === 'bs' ? [$row['label_benar'] ?? 'Benar', $row['label_salah'] ?? 'Salah'] : null,
            'options' => $options[$row['id_pertanyaan']] ?? [],
            'explanation' => $row['pembahasan'] ?? '',
        ], $this->repository->questions($id));
    }

    private function publicQuestion(array $question): array
    {
        unset($question['explanation']);
        $question['options'] = array_map(static fn(array $o) => ['id' => $o['id'], 'text' => $o['text']], $question['options']);
        return $question;
    }

    /** Mengubah jawaban kiriman menjadi [id_pilihan => 1|0] dan membuang pilihan yang bukan milik soal. */
    private function normalizeAnswer(array $question, mixed $answer): array
    {
        $valid = array_column($question['options'], 'id');
        $result = [];
        if ($question['type'] === 'bs') {
            if (!is_array($answer)) return [];
            foreach ($valid as $id) if (isset($answer[$id]) && is_bool($answer[$id])) $result[$id] = (int)$answer[$id];
            return $result;
        }
        $chosen = is_array($answer) ? $answer : [$answer];
        if ($question['type'] === 'pg') $chosen = array_slice($chosen, 0, 1);
        foreach ($chosen as $id) if (is_numeric($id) && in_array((int)$id, $valid, true)) $result[(int)$id] = 1;
        return $result;
    }

    /** Soal dinilai benar hanya jika seluruh jawabannya tepat. */
    private function isCorrect(array $question, array $answer): bool
    {
        if (!$answer) return false;
        foreach ($question['options'] as $option) {
            $value = $answer[$option['id']] ?? null;
            if ($question['type'] === 'bs' && $value === null) return false;
            if ((bool)$value !== $option['is_correct']) return false;
        }
        return true;
    }

    private function formatPackage(array $row): array
    {
        return ['id' => (int)$row['id_latihan'], 'title' => $row['judul'], 'description' => $row['deskripsi'] ?? '', 'subject' => $row['nama_mapel'], 'jenjang' => $row['nama_kategori'] === 'Persiapan TKA' ? 'Persiapan TKA' : 'SMA Kelas 12', 'question_count' => (int)$row['jumlah_soal'], 'duration_minutes' => (int)($row['durasi_menit'] ?? 30)];
    }

    private function formatAttempt(array $row, array $package, array $questions, array $answerRows): array
    {
        $saved = [];
        foreach ($answerRows as $a) $saved[(int)$a['id_pertanyaan']][(int)$a['id_pilihan']] = (int)$a['nilai_jawaban'];
        $answers = []; $results = []; $correct = 0; $blank = 0;
        foreach ($questions as $question) {
            $answer = $saved[$question['id']] ?? [];
            if (!$answer) { $blank++; $results[$question['id']] = 'blank'; continue; }
            $ok = $this->isCorrect($question, $answer);
            if ($ok) $correct++;
            $results[$question['id']] = $ok ? 'correct' : 'wrong';
            $answers[$question['id']] = match ($question['type']) {
                'bs' => array_map(static fn(int $v) => $v === 1, $answer),
                'kompleks' => array_keys($answer),
                default => array_key_first($answer),
            };
        }
        $package = $this->formatPackage($package);
        $score = (int)round((float)$row['nilai']);
        return ['id' => (int)$row['id_percobaan'], 'package_id' => $package['id'], 'package_title' => $package['title'], 'subject' => $package['subject'], 'jenjang' => $package['jenjang'], 'score' => $score, 'accuracy' => $score, 'correct_count' => $correct, 'wrong_count' => count($questions) - $correct - $blank, 'blank_count' => $blank, 'duration_seconds' => (int)$row['durasi_detik'], 'completed_at' => $row['waktu_kirim'], 'answers' => (object)$answers, 'results' => (object)$results];
    }
}
