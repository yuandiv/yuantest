<template>
  <md-editor v-model="text" :preview="false" :toolbars="toolbars" style="height:300px" />
</template>

<script setup>
import { ref } from 'vue';
import MdEditor from 'md-editor-v3';
import 'md-editor-v3/lib/style.css';

const text = ref('# Hello Editor');
const toolbars = ref(
  [
    'bold',
    'underline',
    'italic',
    '-',
    'strikeThrough',
    'title',
    'quote',
    'unorderedList',
    'orderedList',
    'task', // ^2.4.0
    '-',
    'codeRow',
    'code',
    'link',
    'image',
    'table',
    'mermaid',
    '-',
    'preview',
    'fullscreen',
    '=',
    'revoke',
    'next',
    'save',
    'catalog',
    'pageFullscreen',
    'htmlPreview',
  ]
)
</script>