<script setup name="YButton">

const props = defineProps({
    content: { type: String, default: '' },
    permission: { type: String, default: '' },
})

</script>
<template>
    <el-button :v-hasPermi="permission" v-bind="$attrs">{{ content }}</el-button>
</template>