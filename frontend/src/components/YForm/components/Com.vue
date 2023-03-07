
<script setup name="Com">

const props = defineProps({
    component: {
        type: Object,
        default: {},
    },
});
</script>
<template>
    <y-select v-if="component.name === 'Select'" v-model="component.model" :getOptions="component.getOptions"
        :options="component.options" :params="component.params" @change="component.change"
        :placeholder="component.placeholder" :multiple="component.multiple ? component.multiple : false" />
    <y-radio v-else-if="component.name === 'Radio'" v-model="component.model" :options="component.options" />
    <el-input v-else-if="component.name === 'Input'" v-model="component.model" :type="component.type"
        :placeholder="component.placeholder" />
    <base-editor v-else-if="component.name === 'BaseEditor'" v-model="component.model"
        :placeholder="component.placeholder" />
</template>
  