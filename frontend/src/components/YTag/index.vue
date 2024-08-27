<template>
  <div class="flex gap-2">
    <el-tag
      v-bind="$attrs"
      v-for="tag in tagsWithColors"
      :key="tag.text"
      :type="tag.color"
      :disable-transitions="false"
      @close="handleClose(tag.text)"
    >
      {{ tag.text }}
    </el-tag>
    <div v-if="editable">
      <el-input
        v-if="inputVisible"
        ref="InputRef"
        v-model="inputValue"
        class="w-20"
        size="small"
        @keyup.enter="handleInputConfirm"
        @blur="handleInputConfirm"
      />
      <el-button v-else class="button-new-tag" size="small" @click="showInput">
        + 添加标签
      </el-button>
    </div>
  </div>
</template>

<script setup name="YTag">
const props = defineProps({
  tags: { type: Array, default: [] },
  editable: { type: Boolean, default: true },
});

const inputValue = ref("");
const inputVisible = ref(false);
const InputRef = ref();

const tagColors = ref({});

const randomType = () => {
  const types = ["primary", "success", "info", "warning", "danger"];
  return types[Math.floor(Math.random() * types.length)];
};

const tagsWithColors = computed(() => {
  return props.tags.map((tag) => ({
    text: tag,
    color: tagColors.value[tag] || (tagColors.value[tag] = randomType()),
  }));
});

const handleClose = (tag) => {
  const index = props.tags.indexOf(tag);
  if (index !== -1) {
    props.tags.splice(index, 1);
    delete tagColors.value[tag];
  }
};

const showInput = () => {
  inputVisible.value = true;
  nextTick(() => {
    InputRef.value.input.focus();
  });
};

const handleInputConfirm = () => {
  if (inputValue.value && !props.tags.includes(inputValue.value)) {
    props.tags.push(inputValue.value);
  }
  inputVisible.value = false;
  inputValue.value = "";
};
</script>

<style scoped>
.el-tag {
  margin-right: 10px;
}
</style>
