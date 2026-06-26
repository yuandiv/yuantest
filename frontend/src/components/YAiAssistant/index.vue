<template>
  <!-- 悬浮按钮 -->
  <div
    ref="fabRef"
    class="ai-assistant-fab"
    :class="{
      'is-active': drawerVisible,
      'is-dragging': isDragging,
      'is-snapping': isSnapping,
    }"
    :style="fabStyle"
    @mousedown.prevent="onDragStart"
    @touchstart.prevent="onDragStart"
  >
    <RobotIcon :action="currentAction" />
  </div>

  <!-- 对话框 -->
  <el-drawer
    v-model="drawerVisible"
    title="AI 助手"
    direction="rtl"
    size="720px"
    :with-header="true"
    :lock-scroll="false"
    :before-close="handleClose"
    :show-close="false"
    class="ai-assistant-drawer"
  >
    <template #header>
      <div class="ai-drawer-header">
        <div class="ai-drawer-header-left">
          <el-tooltip
            :content="sidebarCollapsed ? '展开侧边栏' : '收起侧边栏'"
            placement="top"
          >
            <el-icon
              class="ai-header-btn"
              @click="sidebarCollapsed = !sidebarCollapsed"
              :size="18"
            >
              <Fold v-if="!sidebarCollapsed" />
              <Expand v-else />
            </el-icon>
          </el-tooltip>
          <el-dropdown
            trigger="click"
            @command="switchAgent"
            class="ai-agent-selector"
          >
            <span class="ai-drawer-title">
              {{ currentAgentName }} <el-icon :size="12"><ArrowDown /></el-icon>
            </span>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item
                  v-for="agent in agentList"
                  :key="agent.agent_id"
                  :command="agent.agent_id"
                  :class="{ 'is-active': currentAgent === agent.agent_id }"
                >
                  <div class="ai-agent-option">
                    <span class="ai-agent-option-name">{{ agent.name }}</span>
                    <span class="ai-agent-option-desc">{{
                      agent.description
                    }}</span>
                  </div>
                </el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
        <div class="ai-drawer-header-right">
          <el-dropdown trigger="click" @command="selectModel" class="ai-model-selector">
            <span class="ai-header-model">
              {{ settings.model || '选择模型' }} <el-icon :size="12"><ArrowDown /></el-icon>
            </span>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item v-for="m in modelOptions" :key="m.id" :command="m.model_name"
                  :class="{ 'is-active': settings.model === m.model_name }">
                  <span class="ai-model-option-name">{{ m.name }}</span>
                  <span class="ai-model-option-meta">{{ m.model_name }}</span>
                </el-dropdown-item>
                <el-dropdown-item v-if="modelOptions.length === 0" disabled>暂无可用模型</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
          <el-tooltip content="设置" placement="top">
            <el-icon
              class="ai-header-btn"
              @click="settingVisible = true"
              :size="18"
            >
              <Setting />
            </el-icon>
          </el-tooltip>
        </div>
      </div>
    </template>

    <div class="ai-chat-layout">
      <!-- 左侧：历史对话侧边栏 -->
      <Sidebar
        :conversations="conversations"
        :current-id="currentConversationId"
        :collapsed="sidebarCollapsed"
        @new="newConversation"
        @select="switchConversation"
        @delete="handleDeleteConversation"
      />

      <!-- 右侧：聊天区域 -->
      <div class="ai-chat-main">
        <!-- 对话轮次指示器 -->
        <div
          v-if="currentMaxRounds && messages.length > 0"
          class="ai-rounds-indicator"
        >
          <span class="ai-rounds-text"
            >{{ currentUserRounds }}/{{ currentMaxRounds }} 轮</span
          >
          <el-progress
            :percentage="
              Math.min((currentUserRounds / currentMaxRounds) * 100, 100)
            "
            :stroke-width="3"
            :show-text="false"
            :color="
              currentUserRounds >= currentMaxRounds ? '#f56c6c' : undefined
            "
            class="ai-rounds-progress"
          />
        </div>

        <!-- 消息列表 -->
        <MessageList
          ref="messageListRef"
          :rounds="messageRounds"
          :loading="loading"
          :greeting="currentAgentGreeting"
          :quick-actions="currentQuickActions"
          @quick-message="sendQuickMessage"
        />

        <!-- 输入区域 -->
        <ChatInput
          ref="chatInputRef"
          :loading="loading"
          :agent-type="currentAgent"
          @send="handleSend"
          @stop="stopGeneration"
          @skills-changed="handleSkillsChanged"
        />
      </div>
    </div>
  </el-drawer>

  <!-- 设置对话框 -->
  <SettingsDialog
    v-model="settingVisible"
    :settings="settings"
  />
</template>

<script setup>
import { Setting, ArrowDown, Fold, Expand } from "@element-plus/icons-vue";
import {
  chatStream,
  listConversations,
  getConversation,
  delConversation,
  testConnection,
  listAgents,
} from "@/api/tools/ai";
import request from "@/utils/request";
import Sidebar from "./Sidebar.vue";
import MessageList from "./MessageList.vue";
import ChatInput from "./ChatInput.vue";
import SettingsDialog from "./settings";
import RobotIcon from "./RobotIcon.vue";
import { useRobotActions } from "./actions";

const STORAGE_KEY = "ai-assistant-setting";
const FAB_POSITION_KEY = "ai-assistant-fab-position";
const FAB_SIZE = 56;
const DRAG_THRESHOLD = 5;
const EDGE_MARGIN = 16;

// 对话框状态
const drawerVisible = ref(false);
const settingVisible = ref(false);
const sidebarCollapsed = ref(false);
const loading = ref(false);
const messages = ref([]);
const messageListRef = ref(null);
const chatInputRef = ref(null);
let abortController = null;
const selectedSkillIds = ref([]);

// 机器人动作状态
const currentAction = ref("idle");
let actionTimer = null;
const { getRandomAction } = useRobotActions();

// 拖拽状态
const fabRef = ref(null);
const isDragging = ref(false);
const isSnapping = ref(false);
const fabPosition = reactive({ left: 0, top: 0 });
let dragStartPos = { x: 0, y: 0 };
let dragOffset = { x: 0, y: 0 };
let hasMoved = false;
let rafId = null;

const fabStyle = computed(() => ({
  left: `${fabPosition.left}px`,
  top: `${fabPosition.top}px`,
}));

// 监听拖拽和对话框状态，控制动作定时器
watch([isDragging, drawerVisible], ([dragging, visible]) => {
  if (dragging || visible) {
    stopActionTimer();
  } else {
    startActionTimer();
  }
});

// 计算默认位置（右下角）
function getDefaultPosition() {
  return {
    left: window.innerWidth - FAB_SIZE - EDGE_MARGIN,
    top: window.innerHeight - FAB_SIZE - 80,
  };
}

// 加载保存的位置
function loadFabPosition() {
  try {
    const saved = localStorage.getItem(FAB_POSITION_KEY);
    if (saved) {
      const pos = JSON.parse(saved);
      // 确保位置在视口内
      if (
        pos.left >= 0 &&
        pos.left <= window.innerWidth - FAB_SIZE &&
        pos.top >= 0 &&
        pos.top <= window.innerHeight - FAB_SIZE
      ) {
        return pos;
      }
    }
  } catch {
    /* ignore */
  }
  return getDefaultPosition();
}

// 保存位置
function saveFabPosition() {
  localStorage.setItem(
    FAB_POSITION_KEY,
    JSON.stringify({ left: fabPosition.left, top: fabPosition.top })
  );
}

// 吸附到最近的左/右边缘
function snapToEdge() {
  const centerX = fabPosition.left + FAB_SIZE / 2;
  const snapLeft =
    centerX < window.innerWidth / 2
      ? EDGE_MARGIN
      : window.innerWidth - FAB_SIZE - EDGE_MARGIN;
  isSnapping.value = true;
  fabPosition.left = snapLeft;
  saveFabPosition();
  setTimeout(() => {
    isSnapping.value = false;
  }, 300);
}

// 限制位置在视口内
function clampPosition(left, top) {
  return {
    left: Math.max(0, Math.min(left, window.innerWidth - FAB_SIZE)),
    top: Math.max(0, Math.min(top, window.innerHeight - FAB_SIZE)),
  };
}

// 拖拽开始
function onDragStart(e) {
  const clientX = e.touches ? e.touches[0].clientX : e.clientX;
  const clientY = e.touches ? e.touches[0].clientY : e.clientY;
  dragOffset = { x: clientX - fabPosition.left, y: clientY - fabPosition.top };
  dragStartPos = { x: clientX, y: clientY };
  hasMoved = false;
  isDragging.value = true;
  isSnapping.value = false;

  document.addEventListener("mousemove", onDragMove);
  document.addEventListener("mouseup", onDragEnd);
  document.addEventListener("touchmove", onDragMove, { passive: false });
  document.addEventListener("touchend", onDragEnd);
}

// 拖拽移动
function onDragMove(e) {
  if (!isDragging.value) return;
  e.preventDefault();
  const clientX = e.touches ? e.touches[0].clientX : e.clientX;
  const clientY = e.touches ? e.touches[0].clientY : e.clientY;

  const dx = clientX - dragStartPos.x;
  const dy = clientY - dragStartPos.y;
  if (!hasMoved && Math.sqrt(dx * dx + dy * dy) > DRAG_THRESHOLD) {
    hasMoved = true;
  }
  if (!hasMoved) return;

  if (rafId) cancelAnimationFrame(rafId);
  rafId = requestAnimationFrame(() => {
    const newLeft = clientX - dragOffset.x;
    const newTop = clientY - dragOffset.y;
    const clamped = clampPosition(newLeft, newTop);
    fabPosition.left = clamped.left;
    fabPosition.top = clamped.top;
  });
}

// 拖拽结束
function onDragEnd() {
  document.removeEventListener("mousemove", onDragMove);
  document.removeEventListener("mouseup", onDragEnd);
  document.removeEventListener("touchmove", onDragMove);
  document.removeEventListener("touchend", onDragEnd);

  if (rafId) {
    cancelAnimationFrame(rafId);
    rafId = null;
  }
  isDragging.value = false;

  if (!hasMoved) {
    toggleDrawer();
  } else {
    snapToEdge();
  }
}

// 窗口 resize 修正位置
function onResize() {
  const clamped = clampPosition(fabPosition.left, fabPosition.top);
  if (clamped.left !== fabPosition.left || clamped.top !== fabPosition.top) {
    fabPosition.left = clamped.left;
    fabPosition.top = clamped.top;
    saveFabPosition();
  }
}

// 机器人动作定时器
function startActionTimer() {
  if (isDragging.value || drawerVisible.value) return;

  // 3-5秒随机间隔
  const interval = 3000 + Math.random() * 2000;

  actionTimer = setTimeout(() => {
    if (isDragging.value || drawerVisible.value) {
      stopActionTimer();
      return;
    }

    // 随机选择新动作（包括后空翻）
    const randomAction = getRandomAction();
    if (randomAction) {
      currentAction.value = randomAction.name;
    }

    // 动作完成后继续下一个动作
    startActionTimer();
  }, interval);
}

function stopActionTimer() {
  if (actionTimer) {
    clearTimeout(actionTimer);
    actionTimer = null;
  }
  currentAction.value = "idle"; // 恢复默认状态
}

// 对话管理
const currentConversationId = ref(null);
const conversations = ref([]);

// 智能体
const currentAgent = ref("");
const agentList = ref([]);

// 加载智能体列表
async function loadAgentList() {
  try {
    const res = await request({ url: '/tools/ai/agent_configs/', method: 'get' });
    const data = res.data || [];
    agentList.value = data.map(a => ({
      agent_id: a.agent_id,
      name: a.name,
      description: a.description || '',
      max_rounds: a.max_rounds,
      is_builtin: a.is_builtin,
    }));
    // 默认选中第一个
    if (agentList.value.length > 0 && !currentAgent.value) {
      currentAgent.value = agentList.value[0].agent_id;
    }
  } catch (e) { /* ignore */ }
}
loadAgentList();

// 设置
const settings = reactive({
  apiUrl: "https://api.openai.com/v1",
  apiKey: "",
  model: "deepseek-v4-flash",
  maxTokens: 2048,
  temperature: 0.7,
});

// 连接状态
const connectionStatus = ref("yellow");
const testing = ref(false);
const testResult = ref(null);

// 可选模型列表（非纯嵌入模型）
const modelOptions = ref([])
async function loadModelOptions() {
  try {
    const res = await request({ url: '/tools/ai/model_configs/', method: 'get' })
    modelOptions.value = (res.data || []).filter(m => {
      const t = m.model_type
      const types = Array.isArray(t) ? t : [t]
      return types.some(type => type !== 'embedding') || types.length > 1
    })
  } catch (e) { /* ignore */ }
}

function selectModel(name) {
  settings.model = name
  saveSettings()
}

const { proxy } = getCurrentInstance();

// 计算属性
const currentAgentName = computed(() => {
  const agent = agentList.value.find((a) => a.agent_id === currentAgent.value);
  return agent ? agent.name : "AI 助手";
});

const currentAgentType = computed(() => {
  const agent = agentList.value.find((a) => a.agent_id === currentAgent.value);
  // 通过智能体名称映射到类型键，用于匹配问候语和快捷操作
  const nameMap = {
    "通用助手": "chat",
    "缺陷分析师": "bug_analyzer",
    "需求分析师": "requirement_analyzer",
    "测试规划师": "test_planner",
    "脚本生成器": "script_generator",
    "测试设计生成器": "design_generator",
    "用例生成器": "case_generator",
  };
  return agent ? (nameMap[agent.name] || 'chat') : 'chat';
});

const currentAgentGreeting = computed(() => {
  const greetings = {
    chat: "你好！我是 AI 助手，可以帮你查询、操作和分析系统中的数据。",
    test_planner: "你好！我是测试规划师，可以帮你基于需求生成结构化测试计划。",
    design_generator:
      "你好！我是测试设计生成器，可以基于需求使用ISTQB方法论生成结构化测试设计。",
    case_generator: "你好！我是用例生成器，可以根据测试设计批量生成测试用例。",
    script_generator:
      "你好！我是脚本生成器，可以帮你根据用例生成 pytest 自动化测试脚本。",
    bug_analyzer: "你好！我是缺陷分析师，可以帮你分析缺陷分布、根因和趋势。",
    requirement_analyzer:
      "你好！我是需求分析师，可以帮你对需求进行多维度质量分析。",
  };
  return greetings[currentAgentType.value] || greetings.chat;
});

const currentQuickActions = computed(() => {
  const actions = {
    chat: [
      { text: "查看用例数量", message: "查看系统中有多少测试用例" },
      { text: "分析缺陷分布", message: "分析缺陷的优先级分布" },
      { text: "查看测试计划", message: "查看最近创建的测试计划" },
    ],
    test_planner: [
      { text: "登录功能测试", message: "为用户登录功能生成测试计划" },
      { text: "搜索功能测试", message: "为搜索功能生成测试计划" },
      { text: "数据导出测试", message: "为数据导出功能生成测试计划" },
    ],
    design_generator: [
      {
        text: "生成登录测试设计",
        message: "为用户登录功能生成测试设计，使用等价类划分和边界值分析方法",
      },
      {
        text: "生成订单测试设计",
        message: "为订单管理功能生成测试设计，覆盖所有启用的测试方法论",
      },
    ],
    case_generator: [
      { text: "从设计生成用例", message: "请基于当前测试设计生成测试用例" },
    ],
    script_generator: [
      { text: "接口测试脚本", message: "为登录接口生成自动化测试脚本" },
      {
        text: "UI 测试脚本",
        message: "为用户注册页面生成 Playwright 测试脚本",
      },
    ],
    bug_analyzer: [
      { text: "缺陷分布分析", message: "分析缺陷的优先级分布" },
      { text: "缺陷趋势分析", message: "分析缺陷的状态分布和趋势" },
      { text: "模块缺陷分析", message: "分析各模块的缺陷数量分布" },
    ],
  };
  return actions[currentAgentType.value] || actions.chat;
});

// 对话轮次计算
const currentMaxRounds = computed(() => {
  const agent = agentList.value.find((a) => a.agent_id === currentAgent.value);
  return agent?.max_rounds || null;
});

const currentUserRounds = computed(() => {
  return messages.value.filter((m) => m.role === "user").length;
});

// 消息按轮次分组：一条 user + 其后所有非 user 消息 = 一轮
const messageRounds = computed(() => {
  const rounds = [];
  let currentRound = null;
  for (const msg of messages.value) {
    if (msg.role === "user") {
      if (currentRound) rounds.push(currentRound);
      currentRound = { userMsg: msg, replies: [], status: msg.status || null };
    } else if (currentRound) {
      currentRound.replies.push(msg);
    }
  }
  if (currentRound) rounds.push(currentRound);
  return rounds;
});

// 工具名称映射
function getToolDisplayName(name) {
  const map = {
    query_objects: "查询对象",
    create_objects: "创建对象",
    batch_create: "批量创建",
    update_object: "更新对象",
    delete_object: "删除对象",
    analyze_data: "分析数据",
    discover_implicit_requirements: "隐含需求",
    transition_bug_status: "缺陷流转",
    transition_requirement_status: "需求流转",
    get_schema: "获取结构",
    execute_test_job: "执行测试",
    search_knowledge_base: "搜索知识库",
    generate_and_validate_script: "生成脚本",
  };
  if (name && name.startsWith("mcp__")) {
    const parts = name.split("__");
    return `MCP: ${parts[parts.length - 1]}`;
  }
  return map[name] || name;
}

// 加载设置
function loadSettings() {
  try {
    const saved = localStorage.getItem(STORAGE_KEY);
    if (saved) {
      const parsed = JSON.parse(saved);
      Object.assign(settings, parsed);
    }
  } catch (e) {
    /* ignore */
  }
}

// 保存设置
function saveSettings() {
  localStorage.setItem(STORAGE_KEY, JSON.stringify({ ...settings }));
}

// 测试连接
async function handleTestConnection() {
  testing.value = true;
  testResult.value = null;
  try {
    const res = await testConnection({
      api_url: settings.apiUrl,
      api_key: settings.apiKey,
    });
    const data = res.data || res;
    if (data.success) {
      testResult.value = { success: true };
      connectionStatus.value = "green";
    } else {
      testResult.value = { success: false, error: data.error || "连接失败" };
      connectionStatus.value = "red";
    }
  } catch (e) {
    testResult.value = { success: false, error: e.message || "请求失败" };
    connectionStatus.value = "red";
  } finally {
    testing.value = false;
  }
}

// 切换智能体
function switchAgent(agentId) {
  if (loading.value) return;
  currentAgent.value = agentId;
}

// Skill 选择变更
function handleSkillsChanged(ids) {
  selectedSkillIds.value = ids;
}

// 切换对话框
function toggleDrawer() {
  drawerVisible.value = !drawerVisible.value;
  if (drawerVisible.value) {
    loadConversations();
    loadAgentList();
  }
}

function handleClose() {
  if (loading.value && abortController) {
    abortController.controller.abort();
    loading.value = false;
  }
  drawerVisible.value = false;
}

// 加载对话列表
async function loadConversations() {
  try {
    const res = await listConversations({ page_size: 50 });
    conversations.value = res.data || [];
  } catch (e) {
    /* ignore */
  }
}

// 切换对话
async function switchConversation(conv) {
  if (loading.value) return;
  currentConversationId.value = conv.id;
  messages.value = [];

  try {
    const res = await getConversation(conv.id);
    const convData = res.data;
    if (convData.messages && convData.messages.length > 0) {
      messages.value = convData.messages.map((m) => {
        const base = { role: m.role, content: m.content };
        if (m.role === "user") {
          // 历史对话：有 status 用 status，无 status 默认 completed（旧数据兼容）
          base.status = m.status || "completed";
        } else if (m.role === "assistant") {
          base.iteration = m.iteration || null;
          base.isFinal = m.is_final || false;
        } else if (m.role === "thinking") {
          base.iteration = m.iteration || 1;
          base.thinkingExpanded = false;
          base.thinkingStreaming = false;
          if (m.thinking) base.content = m.thinking;
        } else if (m.role === "plan") {
          base.planSteps = [];
          base.planReason = "";
          base.planExpanded = false;
          if (m.content) {
            try {
              const planData = JSON.parse(m.content);
              base.planSteps = planData.steps || [];
              base.planReason = planData.reason || "";
            } catch {
              /* ignore */
            }
          }
        } else if (m.role === "tool") {
          base.toolName = m.tool_name
            ? getToolDisplayName(m.tool_name)
            : undefined;
          base.toolCallId = m.tool_call_id;
          base.toolArgs = m.tool_args;
          base.toolResult = m.tool_result;
          base.toolExpanded = false;
        }
        return base;
      });
      nextTick(() => messageListRef.value?.scrollToBottom());
    }
  } catch (e) {
    /* ignore */
  }
}

// 新建对话
function newConversation() {
  if (loading.value) return;
  currentConversationId.value = null;
  messages.value = [];
}

// 删除对话
async function handleDeleteConversation(conv) {
  try {
    await proxy.$modal.confirm(`确认删除对话"${conv.title}"？`);
    await delConversation(conv.id);
    if (currentConversationId.value === conv.id) {
      currentConversationId.value = null;
      messages.value = [];
    }
    loadConversations();
  } catch (e) {
    /* user cancel */
  }
}

// 发送消息
function handleSend(text) {
  if (!text || loading.value) return;

  messages.value.push({ role: "user", content: text, status: null });
  loading.value = true;

  nextTick(() => messageListRef.value?.scrollToBottom());

  const chatMessages = messages.value
    .filter((m) => m.role === "user" || m.role === "assistant")
    .slice(-20)
    .map((m) => ({ role: m.role, content: m.content }));

  const config = {
    api_url: settings.apiUrl,
    api_key: settings.apiKey,
    model: settings.model,
    max_tokens: settings.maxTokens,
    temperature: settings.temperature,
  };

  let currentAssistantMsg = null;
  let contentFinalized = false;

  abortController = chatStream(
    {
      messages: chatMessages,
      config,
      conversation_id: currentConversationId.value,
      agent_id: currentAgent.value,
      selected_skills: selectedSkillIds.value,
    },
    (data) => {
      if (data.type === "content") {
        if (contentFinalized || currentAssistantMsg === null) {
          currentAssistantMsg = reactive({
            role: "assistant",
            content: data.content,
            iteration: data.iteration || null,
            isFinal: false,
          });
          messages.value.push(currentAssistantMsg);
          contentFinalized = false;
        } else {
          currentAssistantMsg.content += data.content;
        }
        nextTick(() => messageListRef.value?.scrollToBottom());
      } else if (data.type === "content_end") {
        contentFinalized = true;
        nextTick(() => messageListRef.value?.scrollToBottom());
      } else if (data.type === "thinking") {
        const iter = data.iteration || 1;
        let thinkingMsg = messages.value.find(
          (m) => m.role === "thinking" && m.iteration === iter
        );
        if (!thinkingMsg) {
          thinkingMsg = reactive({
            role: "thinking",
            content: data.content,
            iteration: iter,
            thinkingExpanded: true,
            thinkingStreaming: true,
          });
          messages.value.push(thinkingMsg);
        } else {
          thinkingMsg.content += data.content;
        }
        nextTick(() => messageListRef.value?.scrollToBottom());
      } else if (data.type === "thinking_end") {
        const iter = data.iteration;
        const thinkingMsg = messages.value.find(
          (m) => m.role === "thinking" && m.iteration === iter
        );
        if (thinkingMsg) {
          thinkingMsg.thinkingStreaming = false;
          thinkingMsg.thinkingExpanded = false;
        }
        nextTick(() => messageListRef.value?.scrollToBottom());
      } else if (data.type === "plan") {
        const planMsg = reactive({
          role: "plan",
          planSteps: data.steps || [],
          planReason: data.reason || "",
          planExpanded: true,
          content: "",
        });
        messages.value.push(planMsg);
        nextTick(() => messageListRef.value?.scrollToBottom());
      } else if (data.type === "knowledge_retrieval") {
        // 知识库检索结果提示
        const kbMsg = reactive({
          role: "knowledge",
          total: data.total || 0,
          sources: data.sources || [],
          content: "",
        });
        messages.value.push(kbMsg);
        nextTick(() => messageListRef.value?.scrollToBottom());
      } else if (data.type === "tool_call") {
        const toolMsg = reactive({
          role: "tool",
          toolName: getToolDisplayName(data.tool_name),
          toolCallId: data.tool_call_id,
          toolArgs: data.tool_args,
          toolResult: null,
          toolExpanded: false,
          content: "",
        });
        messages.value.push(toolMsg);
        nextTick(() => messageListRef.value?.scrollToBottom());
      } else if (data.type === "tool_result") {
        const toolMsg = messages.value.find(
          (m) =>
            m.role === "tool" &&
            m.toolCallId === data.tool_call_id &&
            !m.toolResult
        );
        if (toolMsg) toolMsg.toolResult = data.result;
        nextTick(() => messageListRef.value?.scrollToBottom());
      } else if (data.type === "error") {
        if (currentAssistantMsg) {
          currentAssistantMsg.content = `❌ ${data.content}`;
        } else {
          const errorMsg = reactive({
            role: "assistant",
            content: `❌ ${data.content}`,
            isFinal: true,
          });
          messages.value.push(errorMsg);
        }
        loading.value = false;
        // 更新当前轮次状态为出错
        const lastUserMsg = [...messages.value]
          .reverse()
          .find((m) => m.role === "user");
        if (lastUserMsg) lastUserMsg.status = "error";
        nextTick(() => messageListRef.value?.scrollToBottom());
      } else if (data.type === "done") {
        loading.value = false;
        // 标记最后一条 assistant 消息为最终回复
        if (currentAssistantMsg) {
          currentAssistantMsg.isFinal = true;
        }
        // 更新当前轮次状态为已完成
        const lastUserMsg = [...messages.value]
          .reverse()
          .find((m) => m.role === "user");
        if (lastUserMsg) lastUserMsg.status = "completed";
        // 清空 Skill 选择
        chatInputRef.value?.clearSelectedSkills();
        nextTick(() => messageListRef.value?.scrollToBottom());
      }
    },
    (conversationId) => {
      loading.value = false;
      if (conversationId && !currentConversationId.value) {
        currentConversationId.value = conversationId;
        loadConversations();
      }
    },
    (err) => {
      if (currentAssistantMsg) {
        currentAssistantMsg.content = `❌ 请求失败: ${err}`;
        currentAssistantMsg.isFinal = true;
      } else {
        const errorMsg = reactive({
          role: "assistant",
          content: `❌ 请求失败: ${err}`,
          isFinal: true,
        });
        messages.value.push(errorMsg);
      }
      loading.value = false;
      nextTick(() => messageListRef.value?.scrollToBottom());
    }
  );
}

// 停止生成
function stopGeneration() {
  if (abortController) {
    abortController.controller.abort();
    abortController = null;
  }
  loading.value = false;
  // 更新当前轮次状态为已终止
  const lastUserMsg = [...messages.value]
    .reverse()
    .find((m) => m.role === "user");
  if (lastUserMsg) lastUserMsg.status = "stopped";
  // 处理当前 assistant 消息
  if (currentAssistantMsg && currentAssistantMsg.content) {
    currentAssistantMsg.content += "\n\n*[已停止生成]*";
    currentAssistantMsg.isFinal = true;
  }
}

// 快捷消息
function sendQuickMessage(text) {
  handleSend(text);
}

// 初始化
onMounted(() => {
  loadSettings();
  loadModelOptions();
  // 如果有已保存的配置，自动检测连接状态
  if (settings.apiKey && settings.apiUrl) {
    handleTestConnection();
  }
  const pos = loadFabPosition();
  fabPosition.left = pos.left;
  fabPosition.top = pos.top;
  window.addEventListener("resize", onResize);
  startActionTimer(); // 启动动作定时器
});

onUnmounted(() => {
  window.removeEventListener("resize", onResize);
  document.removeEventListener("mousemove", onDragMove);
  document.removeEventListener("mouseup", onDragEnd);
  document.removeEventListener("touchmove", onDragMove);
  document.removeEventListener("touchend", onDragEnd);
  if (rafId) cancelAnimationFrame(rafId);
  stopActionTimer(); // 清理动作定时器
});
</script>

<style lang="scss" scoped>
.ai-assistant-fab {
  position: fixed;
  width: 56px;
  height: 56px;
  border-radius: 50%;
  background: linear-gradient(
    135deg,
    var(--el-color-primary, #409eff),
    var(--el-color-primary-dark-2, #337ecc)
  );
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: grab;
  box-shadow: 0 4px 12px rgba(64, 158, 255, 0.35), 0 2px 4px rgba(0, 0, 0, 0.12);
  z-index: 2000;
  transition: box-shadow 0.3s ease, transform 0.3s ease, background 0.3s ease;
  user-select: none;
  -webkit-user-select: none;
  touch-action: none;

  // 呼吸灯动画（drawer 关闭时）
  &:not(.is-active):not(.is-dragging):not(.is-snapping) {
    animation: fab-breathe 3s ease-in-out infinite;
  }

  &:hover {
    transform: scale(1.1);
    box-shadow: 0 6px 20px rgba(64, 158, 255, 0.45),
      0 3px 8px rgba(0, 0, 0, 0.15);
  }

  &:active {
    cursor: grabbing;
  }

  &.is-active {
    background: linear-gradient(
      135deg,
      var(--el-color-primary-dark-2, #337ecc),
      var(--el-color-primary-dark-4, #2a64b6)
    );
    animation: none;
  }

  &.is-dragging {
    cursor: grabbing;
    transform: scale(0.95);
    box-shadow: 0 8px 28px rgba(64, 158, 255, 0.5),
      0 4px 12px rgba(0, 0, 0, 0.2);
    animation: none;
    transition: box-shadow 0.15s ease, transform 0.15s ease;
  }

  &.is-snapping {
    transition: left 0.3s cubic-bezier(0.25, 1, 0.5, 1),
      top 0.3s cubic-bezier(0.25, 1, 0.5, 1), box-shadow 0.3s ease,
      transform 0.3s ease;
    animation: none;
  }
}

@keyframes fab-breathe {
  0%,
  100% {
    box-shadow: 0 4px 12px rgba(64, 158, 255, 0.35),
      0 2px 4px rgba(0, 0, 0, 0.12);
  }
  50% {
    box-shadow: 0 4px 20px rgba(64, 158, 255, 0.55),
      0 2px 8px rgba(0, 0, 0, 0.15);
  }
}

.ai-drawer-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  width: 100%;
}

.ai-drawer-header-left {
  display: flex;
  align-items: center;
  gap: 8px;
  min-width: 0;
  flex: 1;
}

.ai-drawer-header-right {
  display: flex;
  align-items: center;
  gap: 8px;
}

.ai-header-status {
  display: flex;
  align-items: center;
  margin-right: 4px;
}

.ai-agent-selector {
  cursor: pointer;
}

.ai-header-model {
  font-size: 13px;
  color: var(--el-text-color-regular, #606266);
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 4px;
  white-space: nowrap;
  padding: 2px 8px;
  border-radius: 4px;
  transition: all 0.2s;
  &:hover { background: var(--el-fill-color-light, #f5f7fa); }
}
.ai-model-option-name { font-size: 13px; font-weight: 500; }
.ai-model-option-meta { font-size: 11px; color: var(--el-text-color-placeholder, #a8abb2); margin-left: 8px; }

.ai-drawer-title {
  font-size: 16px;
  font-weight: 600;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  display: flex;
  align-items: center;
  gap: 4px;
  cursor: pointer;
}

.ai-agent-option {
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.ai-agent-option-name {
  font-weight: 600;
  font-size: 14px;
}

.ai-agent-option-desc {
  font-size: 12px;
  color: var(--el-text-color-secondary);
}

.ai-header-btn {
  cursor: pointer;
  color: var(--el-text-color-regular);
  transition: color 0.2s;
  flex-shrink: 0;

  &:hover {
    color: var(--el-color-primary);
  }
}

.ai-chat-layout {
  display: flex;
  height: 100%;
  overflow: hidden;
  position: relative;
}

.ai-chat-main {
  flex: 1;
  display: flex;
  flex-direction: column;
  min-width: 0;
  height: 100%;
}

// 对话轮次指示器
.ai-rounds-indicator {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 6px 16px;
  border-bottom: 1px solid var(--el-border-color-lighter, #ebeef5);
  background: var(--el-fill-color-lighter, #fafafa);
}

.ai-rounds-text {
  font-size: 12px;
  color: var(--el-text-color-secondary);
  white-space: nowrap;
  font-weight: 500;
}

.ai-rounds-progress {
  flex: 1;
  max-width: 120px;
}

.ai-status-dot {
  width: 10px;
  height: 10px;
  border-radius: 50%;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  position: relative;

  &.is-green {
    background: #67c23a;
  }
  &.is-red {
    background: #f56c6c;
  }
  &.is-yellow {
    background: #e6a23c;
  }
}

.ai-status-ping {
  position: absolute;
  inset: -3px;
  border-radius: 50%;
  background: #67c23a;
  opacity: 0.4;
  animation: status-ping 1.5s cubic-bezier(0, 0, 0.2, 1) infinite;
}

@keyframes status-ping {
  0% {
    transform: scale(0.8);
    opacity: 0.6;
  }
  75%,
  100% {
    transform: scale(2);
    opacity: 0;
  }
}
</style>

<style>
/* 全局样式 */
.ai-assistant-drawer .el-drawer__body {
  display: flex;
  flex-direction: column;
  padding: 0 !important;
  overflow: hidden;
}
</style>
