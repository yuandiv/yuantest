<template>
    <el-upload ref="importRef" :limit="1" :accept="fileType" :headers="headers"
        :action="props.importParams.url + '?override=' + override" :disabled="disable" :before-upload="handleImportBefore"
        :on-progress="handleImportProgress" :on-success="handleImportSuccess" :auto-upload="false" drag>
        <el-icon class="el-icon--upload">
            <upload-filled />
        </el-icon>
        <div class="el-upload__text">将文件拖到此处，或<em>点击上传</em></div>
        <template #tip>
            <div class="el-upload__tip text-center">
                <div class="el-upload__tip">
                    <el-checkbox v-model="override" />更新已存在的数据
                </div>
                <span>仅允许导入<b style="color: #f56c6c">{{ fileType }}</b>格式文件。
                </span>
                <el-link v-if="props.importParams.tempUrl" type="primary" :underline="false"
                    style="font-size: 12px; vertical-align: baseline" @click="downloadTemplate">下载模板</el-link>
            </div>
        </template>
    </el-upload>
</template>

<script setup name="YImport">
import { getToken, tokenKey } from "@/utils/auth";

const { proxy } = getCurrentInstance();

const emit = defineEmits(['submited'])

// 是否更新已经存在数据
const override = ref(true);
// 是否禁用上传
const disable = ref(false);
// 上传请求头部
const headers = { Authorization: "Bearer " + getToken(tokenKey.access) };
// 文件类型, 例如".doc,.xls,.xlsx,.csv,.ppt,.xml,.txt,.pdf"
const fileType = ref(".csv,.json,.xls");

const props = defineProps({
    importParams: {
        type: Object,
        default: function () {
            return {
                // 上传地址
                url: import.meta.env.VITE_APP_BASE_API + "",
                // 模板地址
                tempUrl: undefined,
                // 下载后保存的模板名称
                tempName: undefined,
            }
        },
    },
})

/** 下载模板操作 */
function downloadTemplate() {
    let url = props.importParams.temp_url
    let name = props.importParams.temp_name
    proxy.download(
        "system/file/download/",
        { url },
        `${name}_${new Date().getTime()}.xlsx`
    );
};

// 上传前校检格式和大小
function handleImportBefore(file) {
    // 校检文件类型
    if (fileType.value.length) {
        const fileName = file.name.split('.');
        const fileExt = fileName[fileName.length - 1];
        const isTypeOk = fileType.value.indexOf(fileExt) >= 0;
        if (!isTypeOk) {
            proxy.$modal.msgError(`文件格式不正确, 请上传${fileType.value}格式文件!`);
            return false;
        }
    }
    return true;
}

/**文件上传中处理 */
const handleImportProgress = (event, file, fileList) => {
    disable.value = true;
};

/** 文件上传成功处理 */
const handleImportSuccess = (res, file, fileList) => {
    disable.value = false;
    proxy.$refs["importRef"].handleRemove(file);
    if (res.code == 200) {
        proxy.$modal.msgSuccess("导入成功");
        emit('submited')
    } else {
        proxy.$modal.msgError(`导入失败，${JSON.stringify(res.msg)}`);
    }
};

/** 手动上传文件 */
function submit() {
    proxy.$refs["importRef"].submit();
};

defineExpose({
    submit,
})

</script>