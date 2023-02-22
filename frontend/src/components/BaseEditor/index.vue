<script setup>
import { onBeforeUnmount, ref, shallowRef, onMounted } from 'vue'
import { Editor, Toolbar } from '@wangeditor/editor-for-vue'

const props = defineProps({
    editorId: { type: String, default: 'wangEditor' },
    // 绑定文本值
    modelValue: { type: String, default: '' },
    // placeholder
    placeholder: { type: String, default: '请输入内容' },
    // 图片上传服务器地址
    imgUploadUrl: { type: String, default: '' },
})

const emit = defineEmits(['update:modelValue'])

// 编辑器实例，必须用 shallowRef，重要！
const editorRef = shallowRef()
// 内容 HTML
const mode = 'simple'
const valueHtml = ref('')
const toolbarConfig = {}
const editorConfig = {

    placeholder: props.placeholder
}

// 编辑器回调函数
const handleCreated = (editor) => {
    editorRef.value = editor // 记录 editor 实例，重要！
}

const handleChange = (editor) => {
    emit('update:modelValue', editor.getHtml())
}

// 模拟 ajax 异步获取内容
onMounted(() => {
    setTimeout(() => {
        watch(() => props.modelValue, (val) => {
            if (val && val !== valueHtml.value) {
                valueHtml.value = val
            }
        })
    }, 1500)
})

// 组件销毁时，也及时销毁编辑器，重要！
onBeforeUnmount(() => {
    const editor = editorRef.value
    if (editor == null) return
    editor.destroy()
})


const customPaste = (editor, event, callback) => {
    // 自定义插入内容
    const html = event.clipboardData.getData('text/html') // 获取粘贴的 html
    editor.insertText(html)
    event.preventDefault()
    // 返回值（注意，vue 事件的返回值，不能用 return）
    // 返回 true ，继续默认的粘贴行为 
    // 返回false ，阻止默认粘贴行为
    callback(true)
}

</script>

<template>
    <div>
        <div style="border: 1px solid #ccc">
            <Toolbar :editor="editorRef" :defaultConfig="toolbarConfig" :mode="mode"
                style="border-bottom: 1px solid #ccc" />
            <Editor :defaultConfig="editorConfig" :mode="mode" v-model="valueHtml"
                style="height: 400px; overflow-y: hidden;" @onCreated="handleCreated" @onChange="handleChange"
                @customPaste="customPaste" />
        </div>
    </div>
</template>

<style src="@wangeditor/editor/dist/css/style.css"></style>