<template>
    <el-tree-select v-model="label" ref="treeSelect" :v-loading="loading" :accordion="accordion"
        @visible-change="visibleChange" :node-key="objMap.value" :data="options" :props="objMap"
        :placeholder="placeholder" style="width: 100%" filterable clearable>

    </el-tree-select>
</template>
<script setup name="YTreeSelect">

const options = ref(undefined);
const loading = ref(false);
const label = ref()

const props = defineProps({
    params: { type: Object, default: { nopaginate: true } },
    getOptions: { type: Function, default: undefined },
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
    /* 自动收起 */
    accordion: {
        type: Boolean,
        default: () => {
            return false
        }
    },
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
  