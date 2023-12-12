<template>
    <div class="y-json-editor">
        <vue-json-pretty :editable="true" :show-line="true" :show-icon="true" :show-line-number="true" :show-length="true"
            :show-double-quotes="true" :deep="4" editable-trigger="click" :v-model:data="JSON.parse(modelValue)" />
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

<style>
.y-json-editor {
    margin-top: 5px;
    border: 1px solid #e5e6e7;
    background: #FFFFFF none;
    border-radius: 4px;
    width: 100%;
    height: 400px;
    overflow-y: auto;
}
</style>