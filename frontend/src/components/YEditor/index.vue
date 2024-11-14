<script setup name="YEditor">
import "@wangeditor/editor/dist/css/style.css";
import { getToken, tokenKey } from "@/utils/auth";
import { Editor, Toolbar } from "@wangeditor/editor-for-vue";

const props = defineProps({
  editorId: { type: String, default: "wangEditor" },
  // 绑定文本值
  modelValue: { type: String, default: "" },
  // placeholder
  placeholder: { type: String, default: "请输入内容" },
});

const emit = defineEmits(["update:modelValue"]);

const loading = ref(false);

// 设置上传的请求头部
const headers = { Authorization: "Bearer " + getToken(tokenKey.access) };

// 编辑器实例，必须用 shallowRef，重要！
const editorRef = shallowRef();
// 内容 HTML
const mode = "simple";
const valueHtml = ref("");
const toolbarConfig = {};
const editorConfig = {
  placeholder: props.placeholder,
  MENU_CONF: {
    uploadImage: {
      // 服务端地址
      server: "/api/sys/file/",
      // 自定义增加 http  header
      headers: headers,
      // form-data fieldName ，默认值 'wangeditor-uploaded-image'
      fieldName: "file",
      // 单个文件的最大体积限制，默认为 2M
      maxFileSize: 2 * 1024 * 1024, // 2M
      // 最多可上传几个文件，默认为 100
      maxNumberOfFiles: 10,
      // 选择文件时的类型限制，默认为 ['image/*'] 。如不想限制，则设置为 []
      allowedFileTypes: ["image/*"],
      // 跨域是否传递 cookie ，默认为 false
      withCredentials: true,
      // 超时时间，默认为 10 秒
      timeout: 10 * 1000, // 10 秒
      // 自定义插入
      customInsert(res, insertFn) {
        // 文件服务器地址
        const alt = res.data.name;
        const href = window.location.href;
        const src =
          window.location.origin +
          import.meta.env.VITE_APP_BASE_API +
          "/" +
          res.data.file;
        insertFn(src, alt, href);
      },
      // 单个文件上传成功之后
      onSuccess(file, res) {
        console.log(`${file.name} 上传成功`, res);
      },
      // 单个文件上传失败
      onFailed(file, res) {
        console.log(`${file.name} 上传失败`, res);
      },
      // 上传错误，或者触发 timeout 超时
      onError(file, err, res) {
        console.log(`${file.name} 上传出错`, err, res);
      },
    },
    insertImage: {
      onInsertedImage(imageNode) {
        if (imageNode == null) return;
        const { src, alt, href } = imageNode;
        console.log("inserted image", src, alt, href);
      },
    },
    uploadVideo: {
      // 服务端地址
      server: "/api/sys/file/",
      // 自定义增加 http  header
      headers: headers,
      // form-data fieldName ，默认值 'wangeditor-uploaded-video'
      fieldName: "file",
      // 单个文件的最大体积限制，默认为 10M
      maxFileSize: 60 * 1024 * 1024, // 5M
      // 最多可上传几个文件，默认为 5
      maxNumberOfFiles: 3,
      // 选择文件时的类型限制，默认为 ['video/*'] 。如不想限制，则设置为 []
      allowedFileTypes: ["video/*"],
      // 跨域是否传递 cookie ，默认为 false
      withCredentials: true,
      // 超时时间，默认为 30 秒
      timeout: 15 * 1000, // 15 秒
      // 自定义插入
      customInsert(res, insertFn) {
        // 文件服务器地址
        const url = import.meta.env.VITE_APP_BASE_API + "/" + res.data.file;
        insertFn(url);
      },
      // 单个文件上传成功之后
      onSuccess(file, res) {
        console.log(`${file.name} 上传成功`, res);
      },
      // 单个文件上传失败
      onFailed(file, res) {
        console.log(`${file.name} 上传失败`, res);
      },
      // 上传错误，或者触发 timeout 超时
      onError(file, err, res) {
        console.log(`${file.name} 上传出错`, err, res);
      },
    },
  },
};

// 编辑器回调函数
const handleCreated = (editor) => {
  editorRef.value = editor; // 记录 editor 实例，重要！
};

const handleChange = (editor) => {
  emit("update:modelValue", editor.getHtml());
};

// 模拟 ajax 异步获取内容
onMounted(() => {
  loading.value = true;
  setTimeout(() => {
    valueHtml.value = props.modelValue;
    loading.value = false;
  }, 1500);
});

// 组件销毁时，也及时销毁编辑器，重要！
onBeforeUnmount(() => {
  const editor = editorRef.value;
  if (editor == null) return;
  editor.destroy();
});

const customPaste = (editor, event, callback) => {
  callback(true);
};
</script>

<template>
  <div style="width: 100%; border: 1px solid #ccc">
    <Toolbar
      :editor="editorRef"
      :defaultConfig="toolbarConfig"
      :mode="mode"
      style="border-bottom: 1px solid #ccc"
    />
    <div v-loading="loading">
      <Editor
        :defaultConfig="editorConfig"
        :mode="mode"
        v-model="valueHtml"
        style="height: 400px; overflow-y: hidden"
        @onCreated="handleCreated"
        @onChange="handleChange"
        @customPaste="customPaste"
      />
    </div>
  </div>
</template>

<style>
.w-e-full-screen-container {
  z-index: 9999999 !important;
}
</style>
