<template>
  <el-select :v-loading="loading" @visible-change="visibleChange" style="width: 100%" filterable clearable>
    <el-option v-for="item in calculateItems" :key="item" :label="item.label ? item.label : item[props.descKey] ? item.name + `(${item[props.descKey]})` : item.name
    " :value="item[props.valueKey] ? item[props.valueKey] : item.id ? item.id : item.value" />
  </el-select>
</template>
<script setup name="YSelect">

const items = ref(undefined);
const loading = ref(false);

const props = defineProps({
  options: {},
  descKey: { type: String, default: "username" },
  valueKey: { type: String, default: "id" },
  getOptions: { type: Function, default: undefined },
  params: { type: Object, default: {} },
})

const calculateItems = computed(() => {
  return items.value ? items.value : props.options
})

/** 获取选项列表 */
function visibleChange(val) {
  if (props.getOptions) {
    if (val) {
      loading.value = true;
      props.params.nopaginate = true
      props.getOptions(props.params).then((response) => {
        items.value = response.data;
        loading.value = false;
      });
    }
  }
}
</script>
