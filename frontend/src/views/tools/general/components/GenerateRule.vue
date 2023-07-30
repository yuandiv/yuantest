<script setup>

const activeName = ref("0");

const data = reactive({
    form: {
        number:10000,
        offset:0,
        isSip: true,
        isDip: true,
        isSport: true,
        isDport: true,
        isSmark: false,
        isDmark: false,
        isProto: true,
        isDirec: true,
        isAction: true,
        sipRange: '[1,0xffffffff]',
        dipRange: '[1,0xffffffff]',
        sportRange: '[0,65535]',
        dportRange: '[0,65535]',
        smarkRange: '[16,31]',
        dmarkRange: '[0,65535]',
        protoRange: '["ip","tcp","udp"]',
        direcRange: '["->","<>"]',
        actionRange: '["tcpdump(0,0)","forword()"]',
    }
});

const { form } = toRefs(data);

defineExpose({
    form,
})

</script>
<template>
    <el-form ref="addRef" :model="form" size="default" label-position="top" label-width="100px">
        <el-collapse v-model="activeName" accordion>
            <el-collapse-item title="基础" name="0">
                <el-row :gutter="10"> 
                    <el-col :span="12">
                        <el-form-item label="输出数量" prop="number">
                            <el-input-number v-model="form.number" placeholder="请输入输出数量" clearable style="width: 100%"/>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="偏移字节" prop="offset">
                            <el-input-number v-model="form.offset" placeholder="请输入偏移字节" clearable style="width: 100%"/>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row :gutter="10">
                    <el-col :span="4">
                        <el-form-item label="动作" prop="isAction">
                            <el-switch v-model="form.isAction" inline-prompt active-text="Y" inactive-text="N" />
                        </el-form-item>
                    </el-col>
                    <el-col :span="8" v-if="form.isAction">
                        <el-form-item label="精确取值" prop="action">
                            <el-input v-model="form.action" placeholder="请输入动作" clearable />
                        </el-form-item>
                    </el-col>
                    <el-col :span="12" v-if="form.isAction">
                        <el-form-item label="随机取值" prop="actionRange">
                            <el-input v-model="form.actionRange" placeholder="请输入随机范围" clearable />
                        </el-form-item>
                    </el-col>
                </el-row>
            </el-collapse-item>
            <el-collapse-item title="五元组" name="1">
                <el-row :gutter="10">
                    <el-col :span="4">
                        <el-form-item label="协议号" prop="isProto">
                            <el-switch v-model="form.isProto" inline-prompt active-text="Y" inactive-text="N" />
                        </el-form-item>
                    </el-col>
                    <el-col :span="8" v-if="form.isProto">
                        <el-form-item label="精确取值" prop="proto">
                            <el-input v-model="form.proto" placeholder="请输入协议号" clearable />
                        </el-form-item>
                    </el-col>
                    <el-col :span="12" v-if="form.isProto">
                        <el-form-item label="随机取值" prop="protoRange">
                            <el-input v-model="form.protoRange" placeholder="请输入随机范围" clearable />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row :gutter="10">
                    <el-col :span="4">
                        <el-form-item label="源IP" prop="isSip">
                            <el-switch v-model="form.isSip" inline-prompt active-text="Y" inactive-text="N" />
                        </el-form-item>
                    </el-col>
                    <el-col :span="8" v-if="form.isSip">
                        <el-form-item label="精确取值" prop="sip">
                            <el-input v-model="form.sip" placeholder="请输入源IP" clearable />
                        </el-form-item>
                    </el-col>
                    <el-col :span="12" v-if="form.isSip">
                        <el-form-item label="随机取值" prop="sipRange">
                            <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row :gutter="10">
                    <el-col :span="4">
                        <el-form-item label="源端口" prop="isSport">
                            <el-switch v-model="form.isSport" inline-prompt active-text="Y" inactive-text="N" />
                        </el-form-item>
                    </el-col>
                    <el-col :span="8" v-if="form.isSport">
                        <el-form-item label="精确取值" prop="sport">
                            <el-input v-model="form.sport" placeholder="请输入源端口" clearable />
                        </el-form-item>
                    </el-col>
                    <el-col :span="12" v-if="form.isSport">
                        <el-form-item label="随机取值" prop="sportRange">
                            <el-input v-model="form.sportRange" placeholder="请输入随机范围" clearable />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row :gutter="10">
                    <el-col :span="4">
                        <el-form-item label="源掩码" prop="isSmark">
                            <el-switch v-model="form.isSmark" inline-prompt active-text="Y" inactive-text="N" />
                        </el-form-item>
                    </el-col>
                    <el-col :span="8" v-if="form.isSmark">
                        <el-form-item label="精确取值" prop="smark">
                            <el-input v-model="form.smark" placeholder="请输入源掩码" clearable />
                        </el-form-item>
                    </el-col>
                    <el-col :span="12" v-if="form.isSmark">
                        <el-form-item label="随机取值" prop="smarkRange">
                            <el-input v-model="form.smarkRange" placeholder="请输入随机范围" clearable />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row :gutter="10">
                    <el-col :span="4">
                        <el-form-item label="方向" prop="isDirec">
                            <el-switch v-model="form.isDirec" inline-prompt active-text="Y" inactive-text="N" />
                        </el-form-item>
                    </el-col>
                    <el-col :span="8" v-if="form.isDirec">
                        <el-form-item label="精确取值" prop="direc">
                            <el-input v-model="form.direc" placeholder="请输入方向" clearable />
                        </el-form-item>
                    </el-col>
                    <el-col :span="12" v-if="form.isDirec">
                        <el-form-item label="随机取值" prop="direcRange">
                            <el-input v-model="form.direcRange" placeholder="请输入随机范围" clearable />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row :gutter="10">
                    <el-col :span="4">
                        <el-form-item label="目的IP" prop="isDip">
                            <el-switch v-model="form.isDip" inline-prompt active-text="Y" inactive-text="N" />
                        </el-form-item>
                    </el-col>
                    <el-col :span="8" v-if="form.isDip">
                        <el-form-item label="精确取值" prop="dip">
                            <el-input v-model="form.dip" placeholder="请输入目的IP" clearable />
                        </el-form-item>
                    </el-col>
                    <el-col :span="12" v-if="form.isDip">
                        <el-form-item label="随机取值" prop="dipRange">
                            <el-input v-model="form.dipRange" placeholder="请输入随机范围" clearable />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row :gutter="10">
                    <el-col :span="4">
                        <el-form-item label="目的端口" prop="isDport">
                            <el-switch v-model="form.isDport" inline-prompt active-text="Y" inactive-text="N" />
                        </el-form-item>
                    </el-col>
                    <el-col :span="8" v-if="form.isDport">
                        <el-form-item label="精确取值" prop="dport">
                            <el-input v-model="form.dport" placeholder="请输入目的端口" clearable />
                        </el-form-item>
                    </el-col>
                    <el-col :span="12" v-if="form.isDport">
                        <el-form-item label="随机取值" prop="dportRange">
                            <el-input v-model="form.dportRange" placeholder="请输入随机范围" clearable />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row :gutter="10">
                    <el-col :span="4">
                        <el-form-item label="目的掩码" prop="isDmark">
                            <el-switch v-model="form.isDmark" inline-prompt active-text="Y" inactive-text="N" />
                        </el-form-item>
                    </el-col>
                    <el-col :span="8" v-if="form.isDmark">
                        <el-form-item label="精确取值" prop="dmark">
                            <el-input v-model="form.dmark" placeholder="请输入目的掩码" clearable />
                        </el-form-item>
                    </el-col>
                    <el-col :span="12" v-if="form.isDmark">
                        <el-form-item label="随机取值" prop="dmarkRange">
                            <el-input v-model="form.dmarkRange" placeholder="请输入随机范围" clearable />
                        </el-form-item>
                    </el-col>
                </el-row>

            </el-collapse-item>
            <el-collapse-item title="关键字" name="2">

            </el-collapse-item>
            <el-collapse-item title="正则表达式" name="3">
                <el-row>
                    <el-col>
                        <el-form-item prop="regexRange">
                            <el-input v-model="form.regexRange" type="textarea" placeholder="请输入随机范围" clearable />
                        </el-form-item>
                    </el-col>
                </el-row>
            </el-collapse-item>
            <el-collapse-item title="线路名" name="4">

            </el-collapse-item>
            <el-collapse-item title="链路层" name="5">

            </el-collapse-item>
            <el-collapse-item title="包特征" name="6">

            </el-collapse-item>
            <el-collapse-item title="流特征" name="7">

            </el-collapse-item>
            <el-collapse-item title="协议元数据" name="8">

            </el-collapse-item>
        </el-collapse>
    </el-form>
</template>