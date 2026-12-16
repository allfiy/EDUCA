<template>
  <div class="simulator-shell">
    <!-- Simulator Header Bar -->
    <div class="card sim-topbar">
      <div>
        <span class="badge badge-blue">{{ pkg.jenjang }} • {{ pkg.subject_group }}</span>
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
            Akurasi {{ attemptResult.accuracy }}% • Durasi {{ formatDuration(attemptResult.duration_seconds) }} •
            <strong>+{{ attemptResult.xp_earned }} XP</strong>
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

          <p class="q-text">{{ currentQuestion.question_text }}</p>

          <div class="options-list">
            <button
              v-for="opt in optionKeys"
              :key="opt"
              type="button"
              class="option-btn"
              :class="{ selected: answers[currentQuestion.id] === opt }"
              @click="selectAnswer(currentQuestion.id, opt)"
            >
              <span class="option-letter">{{ opt }}</span>
              <span class="option-label">{{ currentQuestion['option_' + opt.toLowerCase()] }}</span>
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
              answered: !!answers[q.id] && !flagged[q.id],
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
          <span
            class="badge"
            :class="getUserAnswer(q.id) === q.correct_option ? 'badge-green' : 'badge-red'"
          >
            {{
              getUserAnswer(q.id) === q.correct_option
                ? 'Jawaban Benar'
                : getUserAnswer(q.id)
                  ? `Jawaban Kamu: ${getUserAnswer(q.id)} (Kunci: ${q.correct_option})`
                  : `Tidak Dijawab (Kunci: ${q.correct_option})`
            }}
          </span>
        </div>

        <p style="font-weight: 600; margin-bottom: 12px;">{{ q.question_text }}</p>

        <div class="review-options">
          <div
            v-for="opt in optionKeys"
            :key="opt"
            class="rev-opt"
            :class="{
              'is-correct': q.correct_option === opt,
              'is-wrong': getUserAnswer(q.id) === opt && q.correct_option !== opt
            }"
          >
            <strong>{{ opt }}.</strong> {{ q['option_' + opt.toLowerCase()] }}
          </div>
        </div>

        <div class="explanation-box">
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
          <button type="button" class="btn btn-primary" @click="finishExam">Ya, Kumpulkan</button>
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
  initialAttempt: { type: Object, default: null }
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
const answeredCount = computed(() => Object.keys(answers).filter((k) => answers[k]).length);
const flaggedCount = computed(() => Object.keys(flagged).filter((k) => flagged[k]).length);
const progressPercent = computed(() =>
  props.questions.length ? Math.round((answeredCount.value / props.questions.length) * 100) : 0
);

const formattedTimer = computed(() => {
  const mins = Math.floor(remainingSeconds.value / 60);
  const secs = remainingSeconds.value % 60;
  return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
});

function selectAnswer(qId, opt) {
  answers[qId] = opt;
}

function toggleFlag(qId) {
  flagged[qId] = !flagged[qId];
}

function confirmSubmit() {
  showConfirmModal.value = true;
}

async function finishExam() {
  showConfirmModal.value = false;
  if (timerHandle) clearInterval(timerHandle);
  const elapsed = Math.max(15, totalSeconds - remainingSeconds.value);
  const res = await emit('submit', {
    packageId: props.pkg.id,
    answers: { ...answers },
    flagged: { ...flagged },
    durationSeconds: elapsed
  });
  // parent passes back attempt via callback or sets mode
  if (res && typeof res === 'object') {
    attemptResult.value = res;
  }
}

function setAttemptResult(res) {
  attemptResult.value = res;
  mode.value = 'result';
}

defineExpose({ setAttemptResult });

function getUserAnswer(qId) {
  return attemptResult.value?.answers?.[qId] || answers[qId] || null;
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
  font-size: 1.02rem;
  font-weight: 600;
  line-height: 1.65;
  margin-bottom: 20px;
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
