<script setup>
const data = reactive({
    form: {
        name: 'aaa'
    },
    rules: {
        name: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
        product: [{ required: true, message: "所属产品不能为空", trigger: "blur" }],
        version: [{ required: true, message: "影响版本不能为空", trigger: "blur" }],
        module: [{ required: true, message: "所属模块不能为空", trigger: "blur" }],
        type: [{ required: true, message: "缺陷类型不能为空", trigger: "blur" }],
        gravity: [{ required: true, message: "严重性不能为空", trigger: "blur" }],
        priority: [{ required: true, message: "优先级不能为空", trigger: "blur" }],
        finished_expect: [
            { required: true, message: "期望解决时间不能为空", trigger: "blur" },
        ],
        towner: [
            { required: true, message: "测试负责人不能为空", trigger: "blur" },
        ],
        downer: [
            { required: true, message: "开发负责人不能为空", trigger: "blur" },
        ],
        tcs: [{ required: true, message: "关联用例不能为空", trigger: "blur" }],
        is_online: [
            { required: true, message: "是否线上缺陷不能为空", trigger: "blur" },
        ],
        desc: [{ required: true, message: "缺陷描述不能为空", trigger: "blur" }],
    },
});

const { form, rules } = toRefs(data);
</script>
<template>
    <el-drawer v-model="drawer" direction="rtl">
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-position="top" label-width="120px">
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="源IP" prop="sip">
                        <el-input v-model="form.sip" placeholder="请输入源IP" clearable />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="源IP随机范围" prop="sipRange">
                        <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="目的IP" prop="sip">
                        <el-input v-model="form.sip" placeholder="请输入目的IP" clearable />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="目的IP随机范围" prop="sipRange">
                        <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="源端口" prop="sip">
                        <el-input v-model="form.sip" placeholder="请输入源端口" clearable />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="源端口随机范围" prop="sipRange">
                        <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="目的端口" prop="sip">
                        <el-input v-model="form.sip" placeholder="请输入目的端口" clearable />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="目的端口随机范围" prop="sipRange">
                        <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="源掩码" prop="sip">
                        <el-input v-model="form.sip" placeholder="请输入源掩码" clearable />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="源掩码随机范围" prop="sipRange">
                        <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="目的掩码" prop="sip">
                        <el-input v-model="form.sip" placeholder="请输入目的掩码" clearable />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="目的掩码随机范围" prop="sipRange">
                        <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="协议号" prop="sip">
                        <el-input v-model="form.sip" placeholder="请输入协议号" clearable />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="协议号随机范围" prop="sipRange">
                        <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="方向" prop="sip">
                        <el-input v-model="form.sip" placeholder="请输入方向" clearable />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="方向随机范围" prop="sipRange">
                        <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                    </el-form-item>
                </el-col>
            </el-row>

        </el-form>
        <template #footer>
            <div style="flex: auto">
                <el-button @click="drawer = false">取消</el-button>
                <el-button type="primary" @click="confirmClick">确定</el-button>
            </div>
        </template>
    </el-drawer>
</template>