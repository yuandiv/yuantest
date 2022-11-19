<template>
    <el-tree-select style="width: 100%" :v-loading="loading" :data="options" node-key="label"
        :props="{ value: 'id', label: 'label', children: 'children' }" :render-after-expand="false"
        :placeholder="placeholder" @visible-change="visibleChange" @check="checkChange" multiple show-checkbox accordion
        filterable clearable>
    </el-tree-select>
</template>
<script setup name="YTreeSelect">

const options = ref(undefined);
const loading = ref(false);

const props = defineProps({
    /* 配置项 */
    objMap: {
        type: Object,
        default: () => {
            return {
                value: 'id', // ID字段名
                label: 'label', // 显示名称
                children: 'children' // 子级字段名
            }
        }
    },
    params: { type: Object, default: { nopaginate: true } },
    getOptions: { type: Function, default: undefined },
    placeholder: { type: String, default: "请选择" }
})

function checkChange(d, c) {
    console.log(d)
    console.log(c)
}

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