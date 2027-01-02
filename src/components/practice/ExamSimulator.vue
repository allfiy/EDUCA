<template>
  <div class="simulator-shell">
    <!-- Simulator Header Bar -->
    <div class="card sim-topbar">
      <div>
        <span class="badge badge-blue">{{ pkg.jenjang }} • {{ pkg.subject }}</span>
        <h2 style="font-size: 1.2rem; margin-top: 6px;">{{ pkg.title }}</h2>
      </div>

      <div class="sim-controls-top">
        <div v-if="mode === 'exam'" class="timer-pill" :class="{ urgent: remainingSeconds <= 120 }">
          <Clock :size="17" />
          <span>{{ formattedTimer }}</span>
        </div>

        <button
          v-if="mode === 'exam'"
          type="button"
          class="btn btn-secondary btn-sm"
          @click="showScratchpad = !showScratchpad"
        >
          <PenTool :size="15" />
          {{ showScratchpad ? 'Tutup Coretan' : 'Papan Coretan' }}
        </button>

        <button type="button" class="btn btn-ghost btn-sm" @click="$emit('exit')">
          <ArrowLeft :size="15" />
          Kembali ke Katalog
        </button>
      </div>
    </div>

    <!-- Result Summary Banner (when submitted or reviewing history) -->
    <section v-if="mode === 'result'" class="card result-summary-card">
      <div class="result-head">
        <div>
          <span class="badge badge-green">Hasil Nilai Otomatis</span>
          <h3 style="font-size: 1.35rem; margin-top: 6px;">Skor Akhir: {{ attemptResult.score }} / 100</h3>
          <p style="font-size: 0.88rem; color: var(--text-secondary); margin-top: 4px;">
            Akurasi {{ attemptResult.accuracy }}% • Durasi {{ formatDuration(attemptResult.duration_seconds) }}
          </p>
        </div>
        <button type="button" class="btn btn-primary" @click="$emit('retry', pkg)">
          <RotateCcw :size="16" />
          Kerjakan Ulang
        </button>
      </div>

      <div class="result-metrics">
        <div class="metric-pill metric-correct">
          <strong>{{ attemptResult.correct_count }}</strong>
          <span>Benar</span>
        </div>
        <div class="metric-pill metric-wrong">
          <strong>{{ attemptResult.wrong_count }}</strong>
          <span>Salah</span>
        </div>
        <div class="metric-pill metric-blank">
          <strong>{{ attemptResult.blank_count }}</strong>
          <span>Kosong</span>
        </div>
      </div>
    </section>

    <!-- Main Simulator Grid: Question Area + Number Palette -->
    <div v-if="mode === 'exam'" class="sim-grid">
      <div class="sim-main-col">
        <!-- Progress Bar -->
        <div class="card" style="padding: 14px 18px;">
          <div style="display: flex; justify-content: space-between; font-size: 0.84rem; margin-bottom: 6px;">
            <span>Progress Pengerjaan</span>
            <strong>{{ answeredCount }} / {{ questions.length }} Soal Terjawab</strong>
          </div>
          <div class="progress-track">
            <div class="progress-fill" :style="{ width: progressPercent + '%' }"></div>
          </div>
        </div>

        <!-- Active Question Card -->
        <div v-if="currentQuestion" class="card question-card">
          <div class="q-meta-row">
            <span class="badge badge-blue">Soal No. {{ currentIndex + 1 }}</span>
            <span class="badge badge-slate">{{ currentQuestion.topic }}</span>
            <button
              type="button"
              class="btn btn-sm"
              :class="flagged[currentQuestion.id] ? 'btn-primary' : 'btn-secondary'"
              style="margin-left: auto;"
              @click="toggleFlag(currentQuestion.id)"
            >
              <Flag :size="14" />
              {{ flagged[currentQuestion.id] ? 'Ditandai Ragu-ragu' : 'Tandai Ragu-ragu' }}
            </button>
          </div>

          <!-- HTML soal berasal dari database EDUCA (bukan masukan pengguna). -->
          <div class="soal-html q-text" v-html="currentQuestion.question_html"></div>
          <p v-if="currentQuestion.type === 'kompleks'" class="q-hint">Jawaban benar lebih dari satu. Pilih semua yang tepat.</p>

          <div v-if="currentQuestion.type === 'bs'" class="bs-wrap">
            <table class="bs-table">
              <thead>
                <tr>
                  <th>Pernyataan</th>
                  <th>{{ currentQuestion.labels[0] }}</th>
                  <th>{{ currentQuestion.labels[1] }}</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="opt in currentQuestion.options" :key="opt.id">
                  <td class="soal-html" v-html="opt.text"></td>
                  <td v-for="(nilai, i) in [true, false]" :key="i">
                    <input
                      type="radio"
                      :name="'bs-' + opt.id"
                      :checked="answers[currentQuestion.id]?.[opt.id] === nilai"
                      :aria-label="currentQuestion.labels[i]"
                      @change="setStatement(currentQuestion.id, opt.id, nilai)"
                    />
                  </td>
                </tr>
              </tbody>
            </table>
          </div>

          <div v-else class="options-list">
            <button
              v-for="(opt, i) in currentQuestion.options"
              :key="opt.id"
              type="button"
              class="option-btn"
              :class="{ selected: isSelected(answers[currentQuestion.id], opt.id) }"
              :aria-pressed="isSelected(answers[currentQuestion.id], opt.id)"
              @click="selectAnswer(currentQuestion, opt.id)"
            >
              <span class="option-letter">{{ optionKeys[i] }}</span>
              <span class="option-label soal-html" v-html="opt.text"></span>
            </button>
          </div>

          <div class="q-nav-footer">
            <button
              type="button"
              class="btn btn-secondary"
              :disabled="currentIndex === 0"
              @click="currentIndex--"
            >
              <ChevronLeft :size="16" />
              Sebelumnya
            </button>

            <div style="display: flex; gap: 10px;">
              <button
                v-if="currentIndex < questions.length - 1"
                type="button"
                class="btn btn-primary"
                @click="currentIndex++"
              >
                Selanjutnya
                <ChevronRight :size="16" />
              </button>
              <button
                type="button"
                class="btn btn-primary"
                style="background: var(--accent-success);"
                @click="confirmSubmit"
              >
                <Send :size="15" />
                Kumpulkan Jawaban
              </button>
            </div>
          </div>
        </div>

        <!-- Optional Virtual Scratchpad -->
        <ScratchpadCanvas v-if="showScratchpad" />
      </div>

      <!-- Palette 1-25 Sidebar -->
      <aside class="card palette-card">
        <h3 style="font-size: 0.98rem; margin-bottom: 4px;">Palet Nomor Soal</h3>
        <p style="font-size: 0.78rem; color: var(--text-muted); margin-bottom: 14px;">
          Klik nomor untuk berpindah cepat
        </p>

        <div class="palette-grid">
          <button
            v-for="(q, idx) in questions"
            :key="q.id"
            type="button"
            class="palette-num"
            :class="{
              active: idx === currentIndex,
              answered: isAnswered(q) && !flagged[q.id],
              flagged: !!flagged[q.id]
            }"
            @click="currentIndex = idx"
          >
            {{ idx + 1 }}
          </button>
        </div>

        <div class="palette-legend">
          <div><span class="dot dot-answered"></span> Sudah Dijawab ({{ answeredCount }})</div>
          <div><span class="dot dot-flagged"></span> Ragu-ragu ({{ flaggedCount }})</div>
          <div><span class="dot dot-empty"></span> Belum Dijawab ({{ questions.length - answeredCount }})</div>
        </div>

        <button
          type="button"
          class="btn btn-primary"
          style="width: 100%; margin-top: 16px;"
          @click="confirmSubmit"
        >
          Kumpulkan Jawaban
        </button>
      </aside>
    </div>

    <!-- Pembahasan Jawaban (Review Mode) -->
    <section v-if="mode === 'result'" class="review-list">
      <h3 style="font-size: 1.15rem;">Pembahasan Lengkap Soal ({{ questions.length }} Soal)</h3>

      <div v-for="(q, idx) in questions" :key="'rev-' + q.id" class="card review-card">
        <div style="display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 8px; margin-bottom: 10px;">
          <div style="display: flex; align-items: center; gap: 8px;">
            <span class="badge badge-slate">No. {{ idx + 1 }}</span>
            <span class="badge badge-blue">{{ q.topic }}</span>
          </div>
          <span class="badge" :class="resultOf(q.id) === 'correct' ? 'badge-green' : 'badge-red'">
            {{ { correct: 'Jawaban Benar', wrong: 'Jawaban Salah', blank: 'Tidak Dijawab' }[resultOf(q.id)] }}
          </span>
        </div>

        <div class="soal-html" style="margin-bottom: 12px;" v-html="q.question_html"></div>

        <div class="review-options">
          <template v-if="q.type === 'bs'">
            <div
              v-for="opt in q.options"
              :key="opt.id"
              class="rev-opt"
              :class="getUserAnswer(q.id)?.[opt.id] === opt.is_correct ? 'is-correct' : 'is-wrong'"
            >
              <span class="soal-html" v-html="opt.text"></span>
              <div class="rev-note">
                Kunci: <strong>{{ q.labels[opt.is_correct ? 0 : 1] }}</strong> • Jawabanmu:
                <strong>{{ statementLabel(q, opt.id) }}</strong>
              </div>
            </div>
          </template>
          <template v-else>
            <div
              v-for="(opt, i) in q.options"
              :key="opt.id"
              class="rev-opt"
              :class="{
                'is-correct': opt.is_correct,
                'is-wrong': !opt.is_correct && isSelected(getUserAnswer(q.id), opt.id)
              }"
            >
              <strong>{{ optionKeys[i] }}.</strong> <span class="soal-html" v-html="opt.text"></span>
              <span v-if="isSelected(getUserAnswer(q.id), opt.id)" class="rev-note"> (jawabanmu)</span>
            </div>
          </template>
        </div>

        <div v-if="q.explanation" class="explanation-box">
          <strong>Pembahasan:</strong>
          <p>{{ q.explanation }}</p>
        </div>
      </div>
    </section>

    <!-- Confirmation Modal -->
    <div v-if="showConfirmModal" class="modal-backdrop" @click.self="showConfirmModal = false">
      <div class="modal-panel" style="max-width: 440px;">
        <h3 style="font-size: 1.15rem; margin-bottom: 8px;">Kumpulkan Jawaban Sekarang?</h3>
        <p style="font-size: 0.9rem; color: var(--text-secondary); margin-bottom: 18px;">
          Kamu telah menjawab <strong>{{ answeredCount }}</strong> dari <strong>{{ questions.length }}</strong> soal
          <span v-if="flaggedCount > 0"> (termasuk {{ flaggedCount }} soal ditandai ragu-ragu)</span>.
          Nilai dan pembahasan akan langsung ditampilkan.
        </p>
        <div style="display: flex; justify-content: flex-end; gap: 10px;">
          <button type="button" class="btn btn-secondary" @click="showConfirmModal = false">Periksa Lagi</button>
          <button type="button" class="btn btn-primary" :disabled="submitting" @click="finishExam">Ya, Kumpulkan</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted, onBeforeUnmount } from 'vue';
import {
  Clock,
  PenTool,
  ArrowLeft,
  Flag,
  ChevronLeft,
  ChevronRight,
  Send,
  RotateCcw
} from 'lucide-vue-next';
import ScratchpadCanvas from './ScratchpadCanvas.vue';

const props = defineProps({
  pkg: { type: Object, required: true },
  questions: { type: Array, required: true },
  initialAttempt: { type: Object, default: null },
  submitting: { type: Boolean, default: false }
});

const emit = defineEmits(['submit', 'exit', 'retry']);

const mode = ref(props.initialAttempt ? 'result' : 'exam');
const attemptResult = ref(props.initialAttempt);
const currentIndex = ref(0);
const showScratchpad = ref(false);
const showConfirmModal = ref(false);
const answers = reactive({});
const flagged = reactive({});
const optionKeys = ['A', 'B', 'C', 'D', 'E'];

const totalSeconds = (props.pkg.duration_minutes || 30) * 60;
const remainingSeconds = ref(totalSeconds);
let timerHandle = null;

const currentQuestion = computed(() => props.questions[currentIndex.value]);
const answeredCount = computed(() => props.questions.filter(isAnswered).length);
const flaggedCount = computed(() => Object.keys(flagged).filter((k) => flagged[k]).length);
const progressPercent = computed(() =>
  props.questions.length ? Math.round((answeredCount.value / props.questions.length) * 100) : 0
);

const formattedTimer = computed(() => {
  const mins = Math.floor(remainingSeconds.value / 60);
  const secs = remainingSeconds.value % 60;
  return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
});

function selectAnswer(question, optId) {
  if (question.type !== 'kompleks') {
    answers[question.id] = optId;
    return;
  }
  const chosen = answers[question.id] || [];
  answers[question.id] = chosen.includes(optId) ? chosen.filter((id) => id !== optId) : [...chosen, optId];
}

function setStatement(qId, optId, value) {
  answers[qId] = { ...answers[qId], [optId]: value };
}

function isSelected(answer, optId) {
  return Array.isArray(answer) ? answer.includes(optId) : answer === optId;
}

// Soal benar/salah dianggap terjawab jika semua pernyataannya sudah diisi.
function isAnswered(question) {
  const answer = answers[question.id];
  if (question.type === 'bs') return !!answer && Object.keys(answer).length === question.options.length;
  return Array.isArray(answer) ? answer.length > 0 : !!answer;
}

function toggleFlag(qId) {
  flagged[qId] = !flagged[qId];
}

function confirmSubmit() {
  showConfirmModal.value = true;
}

function finishExam() {
  showConfirmModal.value = false;
  emit('submit', {
    packageId: props.pkg.id,
    answers: { ...answers },
    durationSeconds: totalSeconds - remainingSeconds.value
  });
}

function setAttemptResult(res) {
  if (timerHandle) clearInterval(timerHandle);
  attemptResult.value = res;
  mode.value = 'result';
}

defineExpose({ setAttemptResult });

function getUserAnswer(qId) {
  return attemptResult.value?.answers?.[qId] ?? null;
}

function resultOf(qId) {
  return attemptResult.value?.results?.[qId] || 'blank';
}

function statementLabel(question, optId) {
  const value = getUserAnswer(question.id)?.[optId];
  return value === undefined ? 'belum diisi' : question.labels[value ? 0 : 1];
}

function formatDuration(sec) {
  const m = Math.floor((sec || 0) / 60);
  const s = (sec || 0) % 60;
  return `${m}m ${s}d`;
}

onMounted(() => {
  if (mode.value === 'exam') {
    timerHandle = setInterval(() => {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value -= 1;
      } else {
        clearInterval(timerHandle);
        finishExam();
      }
    }, 1000);
  }
});

onBeforeUnmount(() => {
  if (timerHandle) clearInterval(timerHandle);
});
</script>

<style scoped>
.simulator-shell {
  display: flex;
  flex-direction: column;
  gap: 18px;
}

.sim-topbar {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 14px;
}

.sim-controls-top {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 10px;
}

.timer-pill {
  display: inline-flex;
  align-items: center;
  gap: 7px;
  padding: 8px 14px;
  border-radius: 10px;
  background: var(--accent-primary-soft);
  color: var(--accent-primary);
  font-family: var(--font-display);
  font-weight: 800;
  font-size: 0.98rem;
}

.timer-pill.urgent {
  background: var(--accent-danger-soft);
  color: var(--accent-danger);
}

.sim-grid {
  display: grid;
  grid-template-columns: 1.75fr 0.85fr;
  gap: 18px;
  align-items: start;
}

.sim-main-col {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.q-meta-row {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 8px;
  margin-bottom: 16px;
}

.q-text {
  font-size: 1rem;
  line-height: 1.65;
  margin-bottom: 20px;
}

.q-text {
  font-weight: 400;
}

.q-hint {
  font-size: 0.84rem;
  color: var(--text-secondary);
  margin: -8px 0 14px;
}

.bs-wrap {
  overflow-x: auto;
}

.bs-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 0.92rem;
}

.bs-table th,
.bs-table td {
  border: 1px solid var(--border-color);
  padding: 10px 12px;
  text-align: center;
}

.bs-table th {
  background: var(--accent-primary-soft);
  font-size: 0.82rem;
}

.bs-table th:first-child,
.bs-table td:first-child {
  text-align: left;
}

.bs-table input {
  width: 18px;
  height: 18px;
  accent-color: var(--accent-primary);
}

.rev-note {
  font-size: 0.8rem;
  color: var(--text-secondary);
}

.options-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.option-btn {
  display: flex;
  align-items: center;
  gap: 12px;
  width: 100%;
  text-align: left;
  padding: 12px 14px;
  border-radius: var(--radius-md);
  border: 1px solid var(--border-color);
  background: var(--bg-input);
  transition: all 0.16s ease;
}

.option-btn:hover {
  border-color: var(--accent-primary);
}

.option-btn.selected {
  border-color: var(--accent-primary);
  background: var(--accent-primary-soft);
}

.option-letter {
  width: 30px;
  height: 30px;
  border-radius: 8px;
  background: var(--bg-surface);
  border: 1px solid var(--border-color);
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 700;
  font-size: 0.85rem;
  flex-shrink: 0;
}

.option-btn.selected .option-letter {
  background: var(--accent-primary);
  color: #ffffff;
  border-color: var(--accent-primary);
}

.option-label {
  font-size: 0.92rem;
}

.q-nav-footer {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  gap: 10px;
  margin-top: 22px;
  padding-top: 16px;
  border-top: 1px solid var(--border-color);
}

.palette-card {
  position: sticky;
  top: 90px;
}

.palette-grid {
  display: grid;
  grid-template-columns: repeat(5, 1fr);
  gap: 8px;
}

.palette-num {
  height: 38px;
  border-radius: 9px;
  border: 1px solid var(--border-color);
  background: var(--bg-input);
  font-weight: 700;
  font-size: 0.85rem;
  transition: all 0.15s ease;
}

.palette-num.answered {
  background: var(--accent-primary);
  color: #ffffff;
  border-color: var(--accent-primary);
}

.palette-num.flagged {
  background: var(--accent-warning);
  color: #ffffff;
  border-color: var(--accent-warning);
}

.palette-num.active {
  box-shadow: 0 0 0 3px var(--accent-primary-soft);
  border-color: var(--accent-primary);
}

.palette-legend {
  display: flex;
  flex-direction: column;
  gap: 6px;
  margin-top: 14px;
  font-size: 0.78rem;
  color: var(--text-secondary);
}

.palette-legend > div {
  display: flex;
  align-items: center;
  gap: 8px;
}

.dot {
  width: 11px;
  height: 11px;
  border-radius: 3px;
}

.dot-answered { background: var(--accent-primary); }
.dot-flagged { background: var(--accent-warning); }
.dot-empty { background: var(--border-strong); }

.result-summary-card {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.result-head {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 14px;
}

.result-metrics {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 12px;
}

.metric-pill {
  padding: 14px;
  border-radius: var(--radius-md);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 2px;
}

.metric-pill strong {
  font-family: var(--font-display);
  font-size: 1.45rem;
}

.metric-pill span {
  font-size: 0.8rem;
  font-weight: 600;
}

.metric-correct { background: var(--accent-success-soft); color: var(--accent-success); }
.metric-wrong { background: var(--accent-danger-soft); color: var(--accent-danger); }
.metric-blank { background: var(--bg-subtle); color: var(--text-secondary); }

.review-list {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.review-options {
  display: flex;
  flex-direction: column;
  gap: 6px;
  margin-bottom: 12px;
}

.rev-opt {
  padding: 9px 12px;
  border-radius: 9px;
  font-size: 0.88rem;
  border: 1px solid var(--border-color);
  background: var(--bg-input);
}

.rev-opt.is-correct {
  background: var(--accent-success-soft);
  border-color: var(--accent-success);
}

.rev-opt.is-wrong {
  background: var(--accent-danger-soft);
  border-color: var(--accent-danger);
}

.explanation-box {
  background: var(--bg-subtle);
  border-left: 3px solid var(--accent-primary);
  border-radius: 0 var(--radius-sm) var(--radius-sm) 0;
  padding: 12px 14px;
  font-size: 0.86rem;
}

.explanation-box p {
  margin-top: 4px;
  color: var(--text-secondary);
}

@media (max-width: 960px) {
  .sim-grid {
    grid-template-columns: 1fr;
  }
  .palette-card {
    position: static;
  }
}
</style>

<style>
/* Isi soal dari database: tabel data, pecahan, matriks, lambang inti, dan gambar. */
.soal-html p { margin: 0 0 10px; }
.soal-html .tanya { font-weight: 700; }
.soal-html .stimulus { margin-bottom: 14px; }
.soal-html .box { background: var(--accent-primary-soft); border-radius: 8px; padding: 10px 12px; margin: 10px 0; font-weight: 600; }
.soal-html table.d { border-collapse: collapse; margin: 10px 0; font-size: 0.9em; display: block; overflow-x: auto; }
.soal-html table.d th, .soal-html table.d td { border: 1px solid var(--border-color); padding: 6px 10px; text-align: left; }
.soal-html table.d th { background: var(--accent-primary-soft); }
.soal-html .fig { background: #ffffff; border: 1px solid var(--border-color); border-radius: 8px; padding: 10px; margin: 10px 0; width: fit-content; max-width: 100%; }
.soal-html .fig svg { display: block; max-width: 100%; height: auto; }
.soal-html .f { display: inline-flex; flex-direction: column; text-align: center; vertical-align: middle; font-size: 0.88em; line-height: 1.3; margin: 0 3px; }
.soal-html .f span:first-child { border-bottom: 1px solid currentColor; padding: 0 3px; }
.soal-html .f span + span { padding: 0 3px; }
.soal-html .nu { display: inline-flex; flex-direction: column; vertical-align: middle; text-align: right; font-size: 0.7em; line-height: 1.15; margin-right: 1px; }
</style>
