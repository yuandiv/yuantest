<template>
  <div ref="editContainer" class="json-editor"></div>
</template>
<script setup name="JsonEditor">
import * as monaco from "monaco-editor/esm/vs/editor/editor.main.js";
import JsonWorker from "monaco-editor/esm/vs/language/json/json.worker?worker";

const editContainer = ref(null);
let monacoEditor = null;

const emit = defineEmits(["update:modelValue"]);

const props = defineProps({
  modelValue: {
    type: String,
    default: {},
  },
  language: {
    type: String,
    default: "json",
  },
});

watch(
  () => props.modelValue,
  (modelValue) => {
    if (modelValue !== monacoEditor?.getValue()) {
      monacoEditor.setValue(modelValue);
    }
  }
);

onMounted(() => {
  if (editContainer.value) {
    monacoEditor = monaco.editor.create(editContainer.value, {
      value: props.modelValue,
      readOnly: false,
      language: props.language,
      theme: "vs",
      selectOnLineNumbers: true,
      renderSideBySide: false,
    });

    monacoEditor.onDidChangeModelContent(() => {
      const currentValue = monacoEditor.getValue();
      emit("update:modelValue", currentValue);
    });
  }
});

if (props.language == "json") {
  // 解决vite Monaco提示错误
  self.MonacoEnvironment = {
    getWorker() {
      return new JsonWorker();
    },
  };
}
</script>
<style scoped>
.json-editor {
  width: 100%;
  height: 300px;
  box-shadow: 0 0 0 1px var(--el-input-border-color, var(--el-border-color));
}
</style>
