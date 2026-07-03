<template>
  <div class="ai-markdown-body" v-html="renderedHtml"></div>
</template>

<script setup>
import { computed, onMounted, onBeforeUnmount } from "vue";
import { Marked } from "marked";
import hljs from "highlight.js";
import "highlight.js/styles/vs2015.css";

const props = defineProps({
  content: {
    type: String,
    default: "",
  },
});

// 配置 marked 实例
const marked = new Marked({
  gfm: true,
  breaks: true,
});

// 自定义 renderer
const renderer = {
  code({ text, lang }) {
    const language = lang && hljs.getLanguage(lang) ? lang : "plaintext";
    let highlighted;
    try {
      highlighted = hljs.highlight(text, { language }).value;
    } catch {
      highlighted = text;
    }
    const langLabel = lang || "";
    return `<div class="ai-md-code-block">
      <div class="ai-md-code-header">
        <span class="ai-md-code-lang">${langLabel}</span>
        <span class="ai-md-code-copy" data-code="${encodeURIComponent(text)}">复制</span>
      </div>
      <pre class="ai-md-code-pre"><code class="hljs language-${language}">${highlighted}</code></pre>
    </div>`;
  },
};

marked.use({ renderer });

const renderedHtml = computed(() => {
  if (!props.content) return "";
  return marked.parse(props.content);
});

// 复制代码功能
function handleCopyClick(e) {
  const copyBtn = e.target.closest(".ai-md-code-copy");
  if (!copyBtn) return;
  const code = decodeURIComponent(copyBtn.dataset.code || "");
  navigator.clipboard.writeText(code).then(() => {
    copyBtn.textContent = "已复制";
    setTimeout(() => {
      copyBtn.textContent = "复制";
    }, 1500);
  });
}

onMounted(() => {
  document.addEventListener("click", handleCopyClick);
});

onBeforeUnmount(() => {
  document.removeEventListener("click", handleCopyClick);
});
</script>

<style lang="scss" scoped>
.ai-markdown-body {
  font-size: 14px;
  line-height: 1.7;
  word-break: break-word;

  :deep(p) {
    margin: 0 0 8px;
    &:last-child {
      margin-bottom: 0;
    }
  }

  :deep(h1),
  :deep(h2),
  :deep(h3),
  :deep(h4),
  :deep(h5),
  :deep(h6) {
    margin: 16px 0 8px;
    font-weight: 600;
    line-height: 1.4;
  }

  :deep(h1) { font-size: 20px; }
  :deep(h2) { font-size: 18px; }
  :deep(h3) { font-size: 16px; }
  :deep(h4) { font-size: 15px; }
  :deep(h5) { font-size: 14px; }
  :deep(h6) { font-size: 13px; }

  :deep(ul),
  :deep(ol) {
    margin: 4px 0;
    padding-left: 20px;
  }

  :deep(li) {
    margin: 2px 0;
  }

  :deep(blockquote) {
    margin: 8px 0;
    padding: 4px 12px;
    border-left: 3px solid var(--el-color-primary-light-5, #79bbff);
    background: var(--el-fill-color-lighter, #fafafa);
    border-radius: 0 4px 4px 0;
    color: var(--el-text-color-secondary);
  }

  :deep(table) {
    width: 100%;
    border-collapse: collapse;
    margin: 8px 0;
    font-size: 13px;

    th,
    td {
      border: 1px solid var(--el-border-color-lighter, #ebeef5);
      padding: 6px 10px;
      text-align: left;
    }

    th {
      background: var(--el-fill-color-light, #f0f2f5);
      font-weight: 600;
    }

    tr:hover td {
      background: var(--el-fill-color-lighter, #fafafa);
    }
  }

  :deep(a) {
    color: var(--el-color-primary, #409eff);
    text-decoration: none;
    &:hover {
      text-decoration: underline;
    }
  }

  :deep(img) {
    max-width: 100%;
    border-radius: 4px;
  }

  :deep(hr) {
    border: none;
    border-top: 1px solid var(--el-border-color-lighter, #ebeef5);
    margin: 12px 0;
  }

  :deep(strong) {
    font-weight: 600;
  }

  :deep(del) {
    text-decoration: line-through;
    color: var(--el-text-color-placeholder);
  }

  :deep(code) {
    font-family: Consolas, Monaco, "Courier New", monospace;
  }

  // 行内代码
  :deep(:not(pre) > code) {
    background: var(--el-fill-color, #ebeef5);
    padding: 2px 6px;
    border-radius: 3px;
    font-size: 13px;
    color: var(--el-color-danger, #f56c6c);
  }
}
</style>

<style lang="scss">
// 代码块样式（不 scoped，因为 v-html 内容不受 scoped 影响）
.ai-md-code-block {
  margin: 8px 0;
  border-radius: 8px;
  overflow: hidden;
  border: 1px solid var(--el-border-color-lighter, #ebeef5);
}

.ai-md-code-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 4px 12px;
  background: #f6f8fa;
  border-bottom: 1px solid var(--el-border-color-lighter, #ebeef5);
}

.ai-md-code-lang {
  font-size: 12px;
  color: var(--el-text-color-secondary);
  font-weight: 500;
}

.ai-md-code-copy {
  font-size: 12px;
  color: var(--el-text-color-secondary);
  cursor: pointer;
  padding: 2px 8px;
  border-radius: 4px;
  transition: all 0.2s;

  &:hover {
    background: var(--el-fill-color, #ebeef5);
    color: var(--el-color-primary, #409eff);
  }
}

.ai-md-code-pre {
  margin: 0;
  padding: 12px;
  overflow-x: auto;
  font-size: 13px;
  line-height: 1.5;
  background: #1e1e1e;

  code {
    font-family: Consolas, Monaco, "Courier New", monospace;
    background: transparent !important;
    padding: 0 !important;
    color: inherit;
  }
}
</style>
