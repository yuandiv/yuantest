<template>
    <el-tree-select :v-loading="loading" style="width: 100%" :data="options" node-key="label"
        :props="{ value: 'id', label: 'label', children: 'children' }" :render-after-expand="false"
        :placeholder="placeholder" @visible-change="visibleChange" filterable clearable>
    </el-tree-select>
</template>
<script setup name="YTreeSelect">

const options = ref(undefined);
const loading = ref(false);

const props = defineProps({
    params: { type: Object, default: { nopaginate: true } },
    getOptions: { type: Function, default: undefined },
    placeholder: { type: String, default: "请选择" }
})

/** 获取选项列表 */
function visibleChange(val) {
    if (val) {
        loading.value = true;
        props.getOptions(props.params).then((response) => {
            options.value = response.data;
            loading.value = false;
        });
    }
}
</script>