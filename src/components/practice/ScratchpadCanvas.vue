<template>
  <div class="scratchpad-box card">
    <div class="scratchpad-head">
      <div style="display: flex; align-items: center; gap: 8px;">
        <PenTool :size="16" style="color: var(--accent-primary);" />
        <strong style="font-size: 0.9rem;">Papan Coretan Virtual</strong>
      </div>

      <div class="scratchpad-tools">
        <button
          v-for="c in colors"
          :key="c"
          type="button"
          class="color-dot"
          :class="{ active: activeColor === c && !isEraser }"
          :style="{ background: c }"
          :aria-label="'Warna ' + c"
          @click="selectColor(c)"
        ></button>

        <button
          type="button"
          class="btn btn-sm"
          :class="isEraser ? 'btn-primary' : 'btn-secondary'"
          @click="isEraser = !isEraser"
        >
          <Eraser :size="14" />
          Hapus
        </button>

        <button type="button" class="btn btn-ghost btn-sm" @click="clearCanvas">
          <Trash2 :size="14" />
          Bersihkan
        </button>
      </div>
    </div>

    <div class="canvas-wrap">
      <canvas
        ref="canvasRef"
        width="640"
        height="260"
        @mousedown="startDraw"
        @mousemove="draw"
        @mouseup="stopDraw"
        @mouseleave="stopDraw"
        @touchstart.prevent="startTouch"
        @touchmove.prevent="moveTouch"
        @touchend="stopDraw"
      ></canvas>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { PenTool, Eraser, Trash2 } from 'lucide-vue-next';

const canvasRef = ref(null);
const isDrawing = ref(false);
const isEraser = ref(false);
const activeColor = ref('#2563eb');
const colors = ['#2563eb', '#0f172a', '#ef4444', '#10b981'];

let ctx = null;

onMounted(() => {
  if (canvasRef.value) {
    ctx = canvasRef.value.getContext('2d');
    ctx.lineCap = 'round';
    ctx.lineJoin = 'round';
  }
});

function selectColor(c) {
  isEraser.value = false;
  activeColor.value = c;
}

function getPos(e) {
  const rect = canvasRef.value.getBoundingClientRect();
  const scaleX = canvasRef.value.width / rect.width;
  const scaleY = canvasRef.value.height / rect.height;
  return {
    x: (e.clientX - rect.left) * scaleX,
    y: (e.clientY - rect.top) * scaleY
  };
}

function startDraw(e) {
  if (!ctx) return;
  isDrawing.value = true;
  const pos = getPos(e);
  ctx.beginPath();
  ctx.moveTo(pos.x, pos.y);
}

function draw(e) {
  if (!isDrawing.value || !ctx) return;
  const pos = getPos(e);
  ctx.strokeStyle = isEraser.value ? '#ffffff' : activeColor.value;
  ctx.lineWidth = isEraser.value ? 18 : 2.5;
  ctx.lineTo(pos.x, pos.y);
  ctx.stroke();
}

function startTouch(e) {
  const touch = e.touches[0];
  if (touch) startDraw(touch);
}

function moveTouch(e) {
  const touch = e.touches[0];
  if (touch) draw(touch);
}

function stopDraw() {
  if (!isDrawing.value || !ctx) return;
  isDrawing.value = false;
  ctx.closePath();
}

function clearCanvas() {
  if (!ctx || !canvasRef.value) return;
  ctx.clearRect(0, 0, canvasRef.value.width, canvasRef.value.height);
}
</script>

<style scoped>
.scratchpad-box {
  padding: 14px;
}

.scratchpad-head {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 10px;
  margin-bottom: 10px;
}

.scratchpad-tools {
  display: flex;
  align-items: center;
  gap: 8px;
}

.color-dot {
  width: 22px;
  height: 22px;
  border-radius: 999px;
  border: 2px solid transparent;
}

.color-dot.active {
  border-color: var(--text-primary);
  transform: scale(1.12);
}

.canvas-wrap {
  border: 1px dashed var(--border-strong);
  border-radius: var(--radius-md);
  background: #ffffff;
  overflow: hidden;
}

canvas {
  display: block;
  width: 100%;
  height: 210px;
  cursor: crosshair;
  touch-action: none;
}
</style>
