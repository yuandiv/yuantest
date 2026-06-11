<template>
  <div class="app-container">
    <!--对象操作-->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Back" @click="handleBack">
          返回
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Refresh"
          @click="handleRefresh"
          v-hasPermi="['tms:testdesign:query']"
          >刷新
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Cherry"
          @click="handleTags"
          v-hasPermi="['tms:testdesign:query']"
          >标签
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Cherry"
          @click="handleNotes"
          v-hasPermi="['tms:testdesign:query']"
          >备注
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Cherry"
          @click="handleIcons"
          v-hasPermi="['tms:testdesign:query']"
          >图标
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Cherry"
          @click="handleLayout"
          v-hasPermi="['tms:testdesign:query']"
          >结构
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Cherry"
          @click="handleTheme"
          v-hasPermi="['tms:testdesign:query']"
          >主题
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Coin"
          @click="handleSave"
          v-hasPermi="['tms:testdesign:save']"
          >保存
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="MagicStick"
          @click="showDesignDialog = true"
          v-hasPermi="['tms:testdesign:save']"
          >AI生成设计
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Document"
          @click="handleGenerateCases"
          v-hasPermi="['tms:testdesign:save']"
          :disabled="!form.params || !form.params.root"
          >生成用例
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Upload"
          @click="handleImport"
          v-hasPermi="['tms:testdesign:import']"
          >导入
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-dropdown
          @command="handleCommand"
          v-hasPermi="['tms:testdesign:export']"
        >
          <el-button type="warning" plain icon="Download">
            导出<el-icon class="el-icon--right"><arrow-down /></el-icon>
          </el-button>
          <template #dropdown>
            <el-dropdown-menu>
              <el-dropdown-item command="smm">SMM</el-dropdown-item>
              <el-dropdown-item command="json">JSON</el-dropdown-item>
              <el-dropdown-item command="png">PNG</el-dropdown-item>
              <el-dropdown-item command="svg">SVG</el-dropdown-item>
              <el-dropdown-item command="pdf">PDF</el-dropdown-item>
              <el-dropdown-item command="xmind">XMind</el-dropdown-item>
              <el-dropdown-item command="md">MarkDown</el-dropdown-item>
            </el-dropdown-menu>
          </template>
        </el-dropdown>
      </el-col>
    </el-row>
    <div v-loading="loading">
      <y-mind ref="designMindRef" :mindData="form.params" :name="form.name" />
    </div>
    <!-- 导入对话框-->
    <el-dialog v-model="showInportDialog" title="导入文件" width="500">
      <input v-if="showInput" type="file" @input="onInput" />
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="resetInput">重置</el-button>
          <el-button @click="showInportDialog = false">取消</el-button>
        </div>
      </template>
    </el-dialog>

    <!-- AI生成设计对话框 -->
    <el-dialog v-model="showDesignDialog" title="AI生成测试设计" width="600" destroy-on-close>
      <el-form :model="designForm" label-width="100px">
        <el-form-item label="设计名称">
          <el-input v-model="designForm.design_name" placeholder="留空则自动命名" />
        </el-form-item>
        <el-form-item label="选择需求" required>
          <el-select
            v-model="designForm.requirement_ids"
            multiple
            filterable
            remote
            reserve-keyword
            placeholder="搜索需求"
            :remote-method="searchRequirements"
            :loading="reqSearchLoading"
            style="width: 100%"
          >
            <el-option
              v-for="item in reqOptions"
              :key="item.id"
              :label="item.name"
              :value="item.id"
            />
          </el-select>
        </el-form-item>
      </el-form>
      <!-- 生成进度 -->
      <div v-if="designGenerating" class="ai-generating">
        <el-progress :percentage="100" :indeterminate="true" :duration="1" />
        <p style="margin-top: 8px; color: #909399; font-size: 13px;">AI 正在生成测试设计，请稍候...</p>
        <div v-if="designContent" class="ai-content-preview">
          <el-scrollbar max-height="200px">
            <pre style="font-size: 12px; white-space: pre-wrap;">{{ designContent }}</pre>
          </el-scrollbar>
        </div>
      </div>
      <template #footer>
        <el-button @click="cancelDesignGenerate">取消</el-button>
        <el-button type="primary" @click="handleGenerateDesign" :loading="designGenerating">
          {{ designGenerating ? '生成中...' : '开始生成' }}
        </el-button>
      </template>
    </el-dialog>

    <!-- 用例生成进度对话框 -->
    <el-dialog v-model="showCaseDialog" title="生成测试用例" width="600" destroy-on-close>
      <div class="ai-generating">
        <el-progress :percentage="100" :indeterminate="true" :duration="1" />
        <p style="margin-top: 8px; color: #909399; font-size: 13px;">AI 正在根据测试设计生成用例，请稍候...</p>
        <div v-if="caseContent" class="ai-content-preview">
          <el-scrollbar max-height="300px">
            <pre style="font-size: 12px; white-space: pre-wrap;">{{ caseContent }}</pre>
          </el-scrollbar>
        </div>
      </div>
      <div v-if="caseResult" style="margin-top: 16px;">
        <el-alert
          :title="`成功创建 ${caseResult.created_count} 个用例（共 ${caseResult.total_count} 个）`"
          type="success"
          :closable="false"
          show-icon
        />
        <div v-if="caseResult.evaluation && caseResult.evaluation.scores" style="margin-top: 12px;">
          <el-descriptions title="质量评估" :column="2" size="small" border>
            <el-descriptions-item label="综合得分">
              {{ (caseResult.evaluation.overall_score * 100).toFixed(1) }}%
            </el-descriptions-item>
            <el-descriptions-item label="用例总数">
              {{ caseResult.evaluation.total_cases }}
            </el-descriptions-item>
          </el-descriptions>
        </div>
      </div>
      <template #footer>
        <el-button @click="cancelCaseGenerate">取消</el-button>
        <el-button type="primary" @click="showCaseDialog = false" v-if="caseResult">完成</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="TestDesignInfo">
import { getTestDesign, updateTestDesign } from "@/api/tms/testdesign";
import { generateDesign, generateCases } from "@/api/tools/ai";
import { listObjects } from "@/api/system";

const { proxy } = getCurrentInstance();

const loading = ref(false);
const showInput = ref(true);
const showInportDialog = ref(false);

// AI 生成相关状态
const showDesignDialog = ref(false);
const designGenerating = ref(false);
const designContent = ref("");
const designController = ref(null);
const reqSearchLoading = ref(false);
const reqOptions = ref([]);
const designForm = reactive({
  design_name: "",
  requirement_ids: [],
});

const showCaseDialog = ref(false);
const caseGenerating = ref(false);
const caseContent = ref("");
const caseController = ref(null);
const caseResult = ref(null);

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

/** 获取 AI 配置 */
function getAIConfig() {
  const setting = localStorage.getItem("ai-assistant-setting");
  if (setting) {
    try {
      const s = JSON.parse(setting);
      return {
        api_url: s.apiUrl || "",
        api_key: s.apiKey || "",
        model: s.model || "",
        max_tokens: s.maxTokens || 4096,
        temperature: s.temperature || 0.7,
      };
    } catch (e) {}
  }
  return {};
}

/** 搜索需求 */
async function searchRequirements(query) {
  if (!query) return;
  reqSearchLoading.value = true;
  try {
    const res = await listObjects({ object_type: "requirement", search: query, page: 1, pageSize: 20 });
    reqOptions.value = res.data?.results || res.data || [];
  } catch (e) {
    console.error("搜索需求失败:", e);
  } finally {
    reqSearchLoading.value = false;
  }
}

/** AI生成设计 */
function handleGenerateDesign() {
  if (!designForm.requirement_ids.length) {
    proxy.$modal.msgWarning("请选择至少一个需求");
    return;
  }

  const config = getAIConfig();
  if (!config.api_key) {
    proxy.$modal.msgError("请先在AI助手中配置 API Key");
    return;
  }

  designGenerating.value = true;
  designContent.value = "";

  designController.value = generateDesign(
    {
      requirement_ids: designForm.requirement_ids,
      product_id: form.value.product,
      design_name: designForm.design_name,
      config,
    },
    (msg) => {
      if (msg.type === "content") {
        designContent.value += msg.content || "";
      } else if (msg.type === "design_created") {
        proxy.$modal.msgSuccess(`测试设计「${msg.design_name}」已创建`);
        // 跳转到新创建的设计
        proxy.$router.push(`/tms/testdesign/info/${msg.design_id}`);
      } else if (msg.type === "warning") {
        proxy.$modal.msgWarning(msg.content);
      } else if (msg.type === "error") {
        proxy.$modal.msgError(msg.content);
      }
    },
    () => {
      designGenerating.value = false;
    },
    (err) => {
      designGenerating.value = false;
      proxy.$modal.msgError(`生成失败: ${err}`);
    }
  );
}

/** 取消设计生成 */
function cancelDesignGenerate() {
  if (designController.value) {
    designController.value.controller.abort();
    designController.value = null;
  }
  designGenerating.value = false;
  showDesignDialog.value = false;
}

/** 生成用例 */
function handleGenerateCases() {
  const config = getAIConfig();
  if (!config.api_key) {
    proxy.$modal.msgError("请先在AI助手中配置 API Key");
    return;
  }

  proxy.$modal.confirm("确认基于当前测试设计生成测试用例？").then(() => {
    showCaseDialog.value = true;
    caseGenerating.value = true;
    caseContent.value = "";
    caseResult.value = null;

    caseController.value = generateCases(
      {
        design_id: form.value.id,
        product_id: form.value.product,
        config,
      },
      (msg) => {
        if (msg.type === "content") {
          caseContent.value += msg.content || "";
        } else if (msg.type === "cases_created") {
          caseResult.value = msg;
          caseGenerating.value = false;
        } else if (msg.type === "error") {
          proxy.$modal.msgError(msg.content);
        }
      },
      () => {
        caseGenerating.value = false;
      },
      (err) => {
        caseGenerating.value = false;
        proxy.$modal.msgError(`生成失败: ${err}`);
      }
    );
  }).catch(() => {});
}

/** 取消用例生成 */
function cancelCaseGenerate() {
  if (caseController.value) {
    caseController.value.controller.abort();
    caseController.value = null;
  }
  caseGenerating.value = false;
  showCaseDialog.value = false;
}

/** 获取计划详情 */
async function getInfo() {
  loading.value = true;
  const id = proxy.$route.params.id;

  try {
    const response = await getTestDesign(id);
    form.value = response.data;
  } catch (error) {
    console.error("Failed to fetch test design:", error);
  } finally {
    loading.value = false;
  }
}

/** 返回按钮操作 */
function handleBack() {
  proxy.$router.back();
}

/** 刷新按钮操作 */
async function handleRefresh() {
  await getInfo();
}

/** 标签按钮操作 */
async function handleTags() {
  proxy.$refs.designMindRef.activedPanel = "tag";
}

/** 备注按钮操作 */
async function handleNotes() {
  proxy.$refs.designMindRef.activedPanel = "note";
}

/** 图标按钮操作 */
async function handleIcons() {
  proxy.$refs.designMindRef.activedPanel = "icon";
}

/** 结构按钮操作 */
async function handleLayout() {
  proxy.$refs.designMindRef.activedPanel = "layout";
}

/** 主题按钮操作 */
async function handleTheme() {
  proxy.$refs.designMindRef.activedPanel = "theme";
}

/** 保存按钮操作 */
async function handleSave() {
  try {
    const mindData = proxy.$refs.designMindRef.getMindData();
    if (!mindData) {
      proxy.$modal.msgError("无有效数据保存");
      return;
    }

    form.value.params = mindData;
    await updateTestDesign(form.value);
    proxy.$modal.msgSuccess("保存成功");
  } catch (error) {
    console.error("保存失败:", error);
    proxy.$modal.msgError("保存失败，请稍后再试");
  }
}

/** 导入按钮操作 */
function handleImport() {
  showInportDialog.value = true;
}

/** 选择文件事件 */
function onInput(e) {
  proxy.$refs.designMindRef.onInput(e);
  showInportDialog.value = false;
}

/** 重置已选择的文件按钮操作 */
function resetInput() {
  showInput.value = false;
  nextTick(() => {
    showInput.value = true;
  });
}

/** 导出按钮操作 */
function handleCommand(type) {
  proxy.$refs.designMindRef.onExport(type);
}

onMounted(async () => {
  await getInfo();
});
</script>

<style scoped>
.ai-generating {
  padding: 12px 0;
}
.ai-content-preview {
  margin-top: 12px;
  padding: 8px;
  background: #f5f7fa;
  border-radius: 4px;
}
</style>
