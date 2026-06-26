<template>
  <y-dialog @open="open" @close="emit('close')" width="1000px" append-to-body>
    <div style="margin-bottom: 12px; display: flex; gap: 8px; align-items: center">
      <el-button type="primary" @click="handleAiGenerate" :loading="generating">
        AI生成
      </el-button>
      <el-input
        v-if="showAiConfig"
        v-model="aiExtraInstructions"
        placeholder="额外指令（可选）"
        style="flex: 1"
        size="small"
      />
      <el-button
        v-if="showAiConfig"
        size="small"
        type="success"
        @click="handleAiGenerate"
        :loading="generating"
      >
        生成
      </el-button>
      <el-button size="small" @click="showAiConfig = !showAiConfig">
        {{ showAiConfig ? "收起" : "配置" }}
      </el-button>
    </div>
    <y-code-editor ref="editorRef" v-model="form.script" language="python" />
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确定</el-button>
        <el-button @click="emit('close')">取消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script setup name="AuScript">
import { generateScript } from "@/api/tools/ai";

const { proxy } = getCurrentInstance();

const emit = defineEmits(["submited", "close"]);

const editorRef = ref(null);
const generating = ref(false);
const showAiConfig = ref(false);
const aiExtraInstructions = ref("");

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

const props = defineProps({
  id: { type: String, default: "" },
  getMethod: { type: Function, default: undefined },
  addMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
});

/** 打开对话框事件 */
function open() {
  props.getMethod(props.id).then((res) => {
    nextTick(() => {
      form.value = res.data;
    });
  });
}

/** AI生成脚本 */
async function handleAiGenerate() {
  if (generating.value) return;

  // 获取AI配置
  const aiConfig = JSON.parse(
    localStorage.getItem("ai_config") || "{}"
  );

  if (!aiConfig.api_key) {
    proxy.$modal.msgWarning("请先在AI助手中配置API Key");
    return;
  }

  generating.value = true;
  form.value.script = "";

  // 获取用例类型标签
  const typeLabels = {
    "0": "手动测试",
    "1": "自动化测试",
    "2": "协议测试",
    "3": "接口测试",
    "4": "UI测试",
    "5": "性能测试",
  };

  const testcaseData = {
    name: form.value.name || "",
    type_label: typeLabels[form.value.type] || "测试",
    description: form.value.description || "",
    precondition: form.value.precondition || "",
    steps: form.value.steps || [],
    extra_instructions: aiExtraInstructions.value,
  };

  try {
    const response = await fetch("/api/tools/ai/generate_script/", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        Authorization: `Bearer ${localStorage.getItem("token") || ""}`,
      },
      body: JSON.stringify({
        testcase: testcaseData,
        config: aiConfig,
      }),
    });

    const reader = response.body.getReader();
    const decoder = new TextDecoder();
    let buffer = "";

    while (true) {
      const { done, value } = await reader.read();
      if (done) break;

      buffer += decoder.decode(value, { stream: true });
      const lines = buffer.split("\n");
      buffer = lines.pop() || "";

      for (const line of lines) {
        if (!line.startsWith("data: ")) continue;
        const dataStr = line.slice(6).trim();
        if (!dataStr) continue;

        try {
          const data = JSON.parse(dataStr);
          if (data.type === "content") {
            form.value.script += data.content;
          } else if (data.type === "error") {
            proxy.$modal.msgError(data.content);
          } else if (data.type === "done") {
            form.value.script_source = "ai";
            form.value.script_config = {
              model: aiConfig.model || "deepseek-v4-flash",
              generated_at: new Date().toISOString(),
              extra_instructions: aiExtraInstructions.value,
            };
          }
        } catch (e) {
          // ignore parse errors
        }
      }
    }
  } catch (e) {
    proxy.$modal.msgError("AI生成失败：" + e.message);
  } finally {
    generating.value = false;
  }
}

/** 提交按钮事件 */
function submit() {
  props.updateMethod(form.value).then((res) => {
    proxy.$modal.msgSuccess("修改成功");
    submited();
  });
}

/** submited事件 */
function submited() {
  emit("submited");
  emit("close");
}
</script>
