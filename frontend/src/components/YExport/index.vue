<script setup name="YExport">
const { proxy } = getCurrentInstance();

const props = defineProps({
  exportParams: {
    type: Object,
    default: function () {
      return {
        // 导出地址
        url: '',
        // 导出参数
        params: {},
        // 导出文件名称
        filename: 'data',
        // 其他配置
        config: {},
      }
    },
  },
})

function handleCommand(format) {
  let url = props.exportParams.url
  let params = { format: format }
  let filename = `${props.exportParams.filename}_${new Date().getTime()}.${format}`
  let config = props.exportParams.config
  proxy.download(
    url, params, filename, config
  );
}

</script>

<template>
  <el-dropdown @command="handleCommand" style="margin-left:12px;margin-right: 12px;">
    <el-button circle icon="Download" />
    <template #dropdown>
      <el-dropdown-menu>
        <el-dropdown-item command="csv">CSV</el-dropdown-item>
        <el-dropdown-item command="json">JSON</el-dropdown-item>
        <el-dropdown-item command="xls">XLS</el-dropdown-item>
      </el-dropdown-menu>
    </template>
  </el-dropdown>
</template>