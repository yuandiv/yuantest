<template>
  <el-select :v-loading="loading" @visible-change="visibleChange" style="width: 100%" filterable clearable>
    <el-option v-for="item in calculateItems" :key="item" :label="
      item.label
        ? item.label
        : item.username
          ? item.name + `(${item.username})`
          : item.name
    " :value="item.id ? item.id : item.value" />
  </el-select>
</template>
<script setup name="YSelect">

const items = ref(undefined);
const loading = ref(false);

const props = defineProps({
  type: { type: String, default: "" },
  options: {},
  params: { type: Object, default: { nopaginate: true } },
  getOptions: { type: Function, default: undefined },
})

const calculateItems = computed(() => {
  return items.value ? items.value : props.options
})

/** 获取选项列表 */
function visibleChange(val) {
  if (props.type == 'api') {
    if (val) {
      loading.value = true;
      props.getOptions(props.params).then((response) => {
        items.value = response.data;
        loading.value = false;
      });
    }
  }
}
</script>
