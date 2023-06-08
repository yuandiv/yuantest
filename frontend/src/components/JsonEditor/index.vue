<template>
    <div>
        <vue-json-pretty :editable="true" :show-line="true" :deep="4" editable-trigger="click" :data="modelValue" />
    </div>
</template>
  
<script setup>
import VueJsonPretty from 'vue-json-pretty';
import 'vue-json-pretty/lib/styles.css';

const props = defineProps({
    // 绑定JSON对象
    modelValue: { type: String, default: '' }
})
</script>