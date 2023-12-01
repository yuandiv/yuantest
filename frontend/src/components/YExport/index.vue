<template>
  <el-dropdown @command="handleCommand">
    <el-button type="warning" plain icon="Download">
      导出<el-icon class="el-icon--right"><arrow-down /></el-icon>
    </el-button>
    <template #dropdown>
      <el-dropdown-menu>
        <el-dropdown-item command="json">JSON</el-dropdown-item>
        <el-dropdown-item command="xlsx">XLSX</el-dropdown-item>
        <el-dropdown-item command="xls">XLS</el-dropdown-item>
        <el-dropdown-item command="csv">CSV</el-dropdown-item>
      </el-dropdown-menu>
    </template>
  </el-dropdown>
</template>
<script setup name="YExport">
const { proxy } = getCurrentInstance();

const props = defineProps({
  url: { type: String, default: '' },
  ids: { type: Object, default: {} },
  filename: { type: String, default: 'data' },
  config: { type: Object, default: {} },
})

function handleCommand(format) {
  let url = props.url
  if (props.ids.length > 0) {
    let params = { 'ids': props.ids, 'format': format }
    let filename = `${props.filename}_${new Date().getTime()}.${format}`
    let config = props.config
    proxy.download(
      url, params, filename, config
    );
  } else {
    proxy.$modal.msg("请勾选需要导出的数据项！");
  }
}

</script>