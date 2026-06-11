<template>
  <div class="ai-input-area">
    <!-- Skill 选择器 -->
    <div v-if="selectedSkills.length > 0" class="ai-skill-tags">
      <el-tag
        v-for="skill in selectedSkills"
        :key="skill.id"
        size="small"
        closable
        @close="removeSkill(skill)"
        class="ai-skill-tag"
      >
        {{ skill.name }}
      </el-tag>
    </div>
    <div class="ai-input-row">
      <el-popover
        placement="top-start"
        :width="280"
        trigger="click"
        v-model:visible="skillPopoverVisible"
      >
        <template #reference>
          <el-button
            class="ai-skill-btn"
            :class="{ 'is-active': selectedSkills.length > 0 }"
            circle
            size="small"
            title="选择技能"
          >
            <el-icon :size="14"><MagicStick /></el-icon>
          </el-button>
        </template>
        <div class="ai-skill-popover">
          <div class="ai-skill-popover-title">选择技能</div>
          <el-input
            v-model="skillSearch"
            placeholder="搜索技能..."
            size="small"
            clearable
            class="ai-skill-search"
          />
          <div class="ai-skill-popover-list">
            <div
              v-for="skill in filteredSkills"
              :key="skill.id"
              class="ai-skill-popover-item"
              :class="{ 'is-selected': isSelected(skill) }"
              @click="toggleSkill(skill)"
            >
              <span class="ai-skill-popover-name">{{ skill.name }}</span>
              <span class="ai-skill-popover-desc">{{ skill.description }}</span>
              <el-icon v-if="isSelected(skill)" :size="14" class="ai-skill-popover-check"><CircleCheck /></el-icon>
            </div>
            <div v-if="filteredSkills.length === 0" class="ai-skill-popover-empty">
              暂无可用技能
            </div>
          </div>
        </div>
      </el-popover>
      <el-input
        ref="inputRef"
        v-model="text"
        type="textarea"
        :autosize="{ minRows: 1, maxRows: 4 }"
        placeholder="输入消息，Enter 发送，Shift+Enter 换行"
        @keydown.enter.exact.prevent="handleSend"
      />
      <el-button
        v-if="loading"
        type="danger"
        :icon="CircleClose"
        circle
        @click="$emit('stop')"
        class="ai-stop-btn"
      />
      <el-button
        v-else
        type="primary"
        :icon="Promotion"
        circle
        @click="handleSend"
        :disabled="!text.trim()"
        class="ai-send-btn"
      />
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted } from "vue";
import { Promotion, CircleClose, MagicStick, CircleCheck } from "@element-plus/icons-vue";
import { listSkillConfigs } from "@/api/tools/ai";

const props = defineProps({
  loading: { type: Boolean, default: false },
  agentType: { type: String, default: "chat" },
});

const emit = defineEmits(["send", "stop", "skills-changed"]);

const text = ref("");
const inputRef = ref(null);
const skillPopoverVisible = ref(false);
const skillSearch = ref("");
const availableSkills = ref([]);
const selectedSkills = ref([]);

const filteredSkills = computed(() => {
  if (!skillSearch.value) return availableSkills.value;
  const q = skillSearch.value.toLowerCase();
  return availableSkills.value.filter(
    s => s.name.toLowerCase().includes(q) || (s.description || "").toLowerCase().includes(q)
  );
});

function isSelected(skill) {
  return selectedSkills.value.some(s => s.id === skill.id);
}

function toggleSkill(skill) {
  const idx = selectedSkills.value.findIndex(s => s.id === skill.id);
  if (idx >= 0) {
    selectedSkills.value.splice(idx, 1);
  } else {
    selectedSkills.value.push(skill);
  }
  emit("skills-changed", selectedSkills.value.map(s => s.id));
}

function removeSkill(skill) {
  const idx = selectedSkills.value.findIndex(s => s.id === skill.id);
  if (idx >= 0) {
    selectedSkills.value.splice(idx, 1);
  }
  emit("skills-changed", selectedSkills.value.map(s => s.id));
}

async function loadSkills() {
  try {
    const res = await listSkillConfigs({ enabled: "true" });
    availableSkills.value = (res.data || []).filter(s => s.enabled);
  } catch (e) { /* ignore */ }
}

function handleSend() {
  const val = text.value.trim();
  if (!val || props.loading) return;
  emit("send", val);
  text.value = "";
}

function focus() {
  inputRef.value?.focus();
}

function getSelectedSkillIds() {
  return selectedSkills.value.map(s => s.id);
}

function clearSelectedSkills() {
  selectedSkills.value = [];
  emit("skills-changed", []);
}

onMounted(() => {
  loadSkills();
});

defineExpose({ focus, getSelectedSkillIds, clearSelectedSkills });
</script>

<style lang="scss" scoped>
.ai-input-area {
  padding: 8px 16px 12px;
  border-top: 1px solid var(--el-border-color-lighter, #ebeef5);
  background: var(--el-bg-color, #fff);
}

.ai-skill-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 4px;
  padding: 4px 0 8px;
}

.ai-skill-tag {
  max-width: 160px;
  overflow: hidden;
  text-overflow: ellipsis;
}

.ai-input-row {
  display: flex;
  align-items: flex-end;
  gap: 6px;

  :deep(.el-textarea__inner) {
    border-radius: 8px;
    padding: 8px 12px;
  }
}

.ai-skill-btn {
  flex-shrink: 0;
  margin-bottom: 2px;

  &.is-active {
    background: var(--el-color-primary-light-9, #ecf5ff);
    color: var(--el-color-primary, #409eff);
    border-color: var(--el-color-primary-light-5, #79bbff);
  }
}

.ai-send-btn {
  flex-shrink: 0;
}

.ai-stop-btn {
  flex-shrink: 0;
}

// Skill Popover
.ai-skill-popover {
  max-height: 320px;
  display: flex;
  flex-direction: column;
}

.ai-skill-popover-title {
  font-size: 14px;
  font-weight: 600;
  margin-bottom: 8px;
  color: var(--el-text-color-primary);
}

.ai-skill-search {
  margin-bottom: 8px;
}

.ai-skill-popover-list {
  overflow-y: auto;
  max-height: 240px;
}

.ai-skill-popover-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 6px 8px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.15s;

  &:hover { background: var(--el-fill-color-light, #f0f2f5); }
  &.is-selected { background: var(--el-color-primary-light-9, #ecf5ff); }
}

.ai-skill-popover-name {
  font-size: 13px;
  font-weight: 500;
  color: var(--el-text-color-primary);
  white-space: nowrap;
}

.ai-skill-popover-desc {
  font-size: 11px;
  color: var(--el-text-color-secondary);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  flex: 1;
}

.ai-skill-popover-check {
  color: var(--el-color-primary, #409eff);
  flex-shrink: 0;
}

.ai-skill-popover-empty {
  padding: 16px;
  text-align: center;
  font-size: 13px;
  color: var(--el-text-color-placeholder);
}
</style>
