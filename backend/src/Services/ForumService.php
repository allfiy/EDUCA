<?php
final class ForumService
{
    public function __construct(private ForumRepository $repository) {}
    public function listDiscussions(?int $studentId): array
    {
        $rows = $this->repository->listDiscussions($studentId);
        $replyRows = $this->repository->repliesForDiscussions(array_map(static fn(array $row): int => (int)$row['id_diskusi'], $rows));
        $repliesByDiscussion = [];
        foreach ($replyRows as $reply) {
            $name = $reply['author_name'];
            $repliesByDiscussion[(int)$reply['id_diskusi']][] = [
                'id' => (int)$reply['id_tanggapan'],
                'user_id' => (int)$reply['id_pelajar'],
                'author_name' => $name,
                'author_avatar' => 'https://api.dicebear.com/9.x/avataaars/svg?seed=' . rawurlencode($name),
                'author_level' => $reply['author_level'],
                'body' => $reply['isi'],
                'likes_count' => 0,
                'is_liked' => false,
                'is_best_answer' => false,
                'created_at' => $reply['waktu_dibuat'],
            ];
        }
        $discussions = [];
        foreach ($rows as $row) {
            $id = (int)$row['id_diskusi'];
            $replies = $repliesByDiscussion[$id] ?? [];
            $name = $row['author_name'];
            $discussions[] = [
                'id' => $id,
                'user_id' => (int)$row['id_pelajar'],
                'author_name' => $name,
                'author_avatar' => 'https://api.dicebear.com/9.x/avataaars/svg?seed=' . rawurlencode($name),
                'author_level' => $row['author_level'],
                'title' => $row['judul'],
                'body' => $row['isi'],
                'subject' => $row['subject'],
                'level' => $row['level'],
                'tags' => [$row['subject']],
                'likes_count' => (int)$row['likes_count'],
                'is_liked' => (bool)$row['is_liked'],
                'views_count' => 0,
                'is_solved' => count($replies) > 0,
                'created_at' => $row['waktu_dibuat'],
                'replies' => $replies,
            ];
        }
        return $discussions;
    }
    public function createDiscussion(int $studentId, array $input): array
    {
        $subject = Validator::requiredText($input, 'subject', 100);
        $subjectId = $this->repository->subjectId($subject);
        if (!$subjectId) throw new ApiException('Mata pelajaran tidak ditemukan.', 422);
        $id = $this->repository->transaction(function () use ($studentId, $subject, $subjectId, $input): int {
            $topicId = $this->repository->topicId((int)$subjectId);
            if (!$topicId) $topicId = $this->repository->createTopic((int)$subjectId, $subject);
            $title = Validator::requiredText($input, 'title', 200);
            $body = Validator::requiredText($input, 'body', 20000);
            return $this->repository->createDiscussion($studentId, (int)$topicId, $title, $body);
        });
        return ['id' => $id];
    }
    public function reply(int $studentId, int $discussionId, array $input): array
    {
        return ['id' => $this->repository->createReply($studentId, $discussionId, Validator::requiredText($input, 'body', 20000))];
    }
    public function toggleLike(int $studentId, int $discussionId): array
    {
        $active = $this->repository->transaction(function () use ($studentId, $discussionId): bool {
            $liked = $this->repository->isLiked($studentId, $discussionId);
            if ($liked) $this->repository->removeLike($studentId, $discussionId);
            else $this->repository->addLike($studentId, $discussionId);
            return !$liked;
        });
        return ['liked' => $active];
    }
}
