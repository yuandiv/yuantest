<template>
    <el-tree-select :v-loading="loading" style="width: 100%" :data="calculateItems" node-key="label"
        :props="{ value: 'id', label: 'label', children: 'children' }" :render-after-expand="false"
        :placeholder="placeholder" @visible-change="visibleChange" filterable clearable>
    </el-tree-select>
</template>
<script setup name="YTreeSelect">

const items = ref(undefined);
const loading = ref(false);

const calculateItems = computed(() => {
    return items.value ? items.value : props.options
})

const props = defineProps({
    options: {},
    params: { type: Object, default: { nopaginate: true } },
    getOptions: { type: Function, default: undefined },
    placeholder: { type: String, default: "请选择" }
})

/** 获取选项列表 */
function visibleChange(val) {
    if (props.getOptions) {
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