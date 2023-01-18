<template>
  <div class="app-container">
    <splitpanes class="default-theme">
      <pane size="20" min-size="20">
        <module-select @handleQuery="handleQuery" />
      </pane>
      <pane min-size="40">
        <el-card shaow="always">
          <interface-list ref="rightPaneRef" />
        </el-card>
      </pane>
    </splitpanes>
  </div>
</template>

<script setup name="TestCase">
import { Splitpanes, Pane } from "splitpanes";
import "splitpanes/dist/splitpanes.css";
import InterfaceList from "./components/InterfaceList";
import ModuleSelect from "@/views/components/ModuleSelect"

const { proxy } = getCurrentInstance();

/** 添加/修改对象后触发事件 */
function handleQuery(params) {
  proxy.$refs.rightPaneRef.handleQuery(params);
}
</script>
