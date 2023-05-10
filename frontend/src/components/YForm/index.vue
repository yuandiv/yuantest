<script setup name="YForm">
import Com from "./components/Com";

const { proxy } = getCurrentInstance();

const props = defineProps({
    // 表单数据对象
    model: { type: Object, default: {} },
    // 生成布局结构数组
    schema: { type: Array, default: [] },
    // 是否自动栅格
    isGrid: { type: Boolean, default: true },
    // 是否自定义内容
    isCustom: { type: Boolean, default: false },

});

/** 表单重置 */
function reset() {
    proxy.resetForm('formRef')
}

/** 暴露组件属性 */
defineExpose({
    reset
})

</script>
<template>
    <el-form ref="formRef" label-position="right" size="default" label-width="120px" :model="model" v-bind="$attrs">
        <slot v-if="isCustom"></slot>
        <div v-else>
            <div v-if="isGrid">
                <el-row v-for="row in schema">
                    <el-col :span="(24 / row.length)" v-for="col in row">
                        <el-form-item v-bind="col">
                            <template #label v-if="col.tooltip">
                                <span>
                                    <el-tooltip :content="col.tooltip" placement="top">
                                        <el-icon>
                                            <question-filled />
                                        </el-icon>
                                    </el-tooltip>
                                    {{ col.label }}
                                </span>
                            </template>
                            <Com v-model="model[col.prop]" :component="col.component" />
                        </el-form-item>
                    </el-col>
                </el-row>
            </div>
            <div v-else>
                <el-form-item :label="col.label" :prop="col.prop" :style="col.style" v-for="col in schema">
                    <Com v-model="model[col.prop]" :component="col.component" />
                </el-form-item>
            </div>
        </div>
    </el-form>
</template>
  