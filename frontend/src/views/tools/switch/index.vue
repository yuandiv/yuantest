<script setup name="Switch">
import { Splitpanes, Pane } from 'splitpanes'
import 'splitpanes/dist/splitpanes.css'
import { getRes } from "@/api/tools/switch";
 
const value = ref()

const data = [
  {
    value: 'dataFormat',
    label: '数据格式化',
    children: [
      {
        value: 'ipv4ToInt',
        label: 'IPv4转十进制',
      },
      {
        value: 'ipv6ToInt',
        label: 'IPv6转十进制',
      },
    ],
  },
]
</script>

<template>
  <div class="app-container">
    <splitpanes class="default-theme" horizontal style="height: 800px">
      <pane>
        <el-card class="box-card">
          <template #header>
            <div class="card-header">
              <span>输入</span>
            </div>
          </template>
          <el-input type="textarea" :rows="15" />
        </el-card>
      </pane>
      <pane>
        <el-card class="box-card">
          <template #header>
            <div class="card-header">
              <span>输出</span>
              <el-tree-select v-model="value" :data="data" check-strictly :render-after-expand="false"
                placeholder="请选择转换模式" />
            </div>
          </template>
          <el-input type="textarea" :rows="15" />
        </el-card>
      </pane>
    </splitpanes>
  </div>
</template>

<style>
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>