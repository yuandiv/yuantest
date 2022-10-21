<template>
  <el-radio-group>
    <el-radio
      v-for="item in options"
      :key="item.value"
      :label="item.value"
    >
      {{ item.label }}
    </el-radio>
  </el-radio-group>
</template>
<script>
export default {
  name: "YRadio",
  props: {
    options: {
      type: Array,
      default: [],
    },
  },
};
</script>
