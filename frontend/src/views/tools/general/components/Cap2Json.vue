<script setup>
import { listHost } from "@/api/oms/host";

const data = reactive({
  form: {
    srate: 5000,
    seth: "eno0",
    max_waiting_time: 150,
    interval: 5,
    backup: true,
    deep_resource: "",
  },
});

const { form } = toRefs(data);

defineExpose({
  form,
});
</script>
<template>
  <el-form
    ref="addRef"
    :model="form"
    size="default"
    label-position="top"
    label-width="100px"
  >
    <el-row :gutter="10">
      <el-col :span="12">
        <el-form-item label="发包设备" prop="shost">
          <y-select
            v-model="form.shost"
            placeholder="请选择发包设备"
            :optionsFunc="listHost"
          />
        </el-form-item>
      </el-col>
      <el-col :span="12">
        <el-form-item label="发包路径" prop="spath">
          <el-input
            v-model="form.spath"
            placeholder="请输入发包路径"
            clearable
          />
        </el-form-item>
      </el-col>
    </el-row>
    <el-row :gutter="10">
      <el-col :span="12">
        <el-form-item label="发包速率" prop="srate">
          <el-input
            v-model="form.srate"
            placeholder="请输入发包速率"
            clearable
          />
        </el-form-item>
      </el-col>
      <el-col :span="12">
        <el-form-item label="发包网口" prop="seth">
          <el-input
            v-model="form.seth"
            placeholder="请输入发包网口"
            clearable
          />
        </el-form-item>
      </el-col>
    </el-row>
    <el-row :gutter="10">
      <el-col :span="12">
        <el-form-item label="被测设备" prop="thost">
          <y-select
            v-model="form.thost"
            placeholder="请选择被测设备"
            :optionsFunc="listHost"
          />
        </el-form-item>
      </el-col>
      <el-col :span="12">
        <el-form-item label="输出路径" prop="tpath">
          <el-input
            v-model="form.tpath"
            placeholder="请输入输出路径"
            clearable
          />
        </el-form-item>
      </el-col>
    </el-row>
    <el-row :gutter="10">
      <el-col :span="12">
        <el-form-item label="等待最大时长（秒）" prop="max_waiting_time">
          <el-input
            v-model="form.max_waiting_time"
            placeholder="请输入等待最大时长"
            clearable
          />
        </el-form-item>
      </el-col>
      <el-col :span="12">
        <el-form-item label="等待时间间隔（秒）" prop="interval">
          <el-input
            v-model="form.interval"
            placeholder="请输入等待时间间隔"
            clearable
          />
        </el-form-item>
      </el-col>
    </el-row>
    <el-row :gutter="10">
      <el-col :span="12">
        <el-form-item label="是否备份" prop="backup">
          <el-switch
            v-model="form.backup"
            inline-prompt
            active-text="是"
            inactive-text="否"
          ></el-switch>
        </el-form-item>
      </el-col>
      <el-col :span="12">
        <el-form-item label="备份路径" prop="bpath">
          <el-input
            v-model="form.bpath"
            placeholder="请输入备份路径"
            clearable
          />
        </el-form-item>
      </el-col>
    </el-row>
    <el-row>
      <el-col>
        <el-form-item label="自定义路径" prop="deep_resource">
          <el-input
            v-model="form.deep_resource"
            placeholder="请输入自定义路径"
            clearable
          />
        </el-form-item>
      </el-col>
    </el-row>
  </el-form>
</template>
