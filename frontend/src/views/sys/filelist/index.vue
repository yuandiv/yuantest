<template>
  <div class="app-container">
      <splitpanes class="default-theme">
          <pane size="20" min-size="20">
              <folder-tree @handleQuery="handleQuery" />
          </pane>
          <pane min-size="40">
              <el-card shaow="always">
                  <file-list ref="rightPaneRef" />
              </el-card>
          </pane>
      </splitpanes>
  </div>
</template>

<script setup name="ProtocolTest">
import { Splitpanes, Pane } from "splitpanes";
import "splitpanes/dist/splitpanes.css";
import FileList from "./components/FileList";
import FolderTree from "@/views/components/FolderTree"

const { proxy } = getCurrentInstance();

/** 添加/修改对象后触发事件 */
function handleQuery(params) {
  proxy.$refs.rightPaneRef.handleQuery(params);
}
</script>
