<template>
  <div class="card stat-card">
    <div class="stat-card-top">
      <div class="stat-icon" :class="'tone-' + tone">
        <component :is="icon" :size="20" />
      </div>
      <span v-if="badge" class="badge" :class="'badge-' + badgeTone">{{ badge }}</span>
    </div>
    <div class="stat-value">{{ value }}</div>
    <div class="stat-label">{{ label }}</div>
    <div v-if="subtext" class="stat-subtext">{{ subtext }}</div>
  </div>
</template>

<script setup>
defineProps({
  icon: { type: [Object, Function], required: true },
  label: { type: String, required: true },
  value: { type: [String, Number], required: true },
  subtext: { type: String, default: '' },
  badge: { type: String, default: '' },
  badgeTone: { type: String, default: 'blue' },
  tone: { type: String, default: 'blue' }
});
</script>

<style scoped>
.stat-card {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.stat-card-top {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 6px;
}

.stat-icon {
  width: 42px;
  height: 42px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.tone-blue {
  background: var(--accent-primary-soft);
  color: var(--accent-primary);
}

.tone-green {
  background: var(--accent-success-soft);
  color: var(--accent-success);
}

.tone-amber {
  background: var(--accent-warning-soft);
  color: var(--accent-warning);
}

.tone-sky {
  background: rgba(14, 165, 233, 0.14);
  color: var(--accent-secondary);
}

.stat-value {
  font-family: var(--font-display);
  font-size: 1.65rem;
  font-weight: 800;
  line-height: 1.15;
}

.stat-label {
  font-size: 0.85rem;
  font-weight: 600;
  color: var(--text-secondary);
}

.stat-subtext {
  font-size: 0.77rem;
  color: var(--text-muted);
}
</style>
