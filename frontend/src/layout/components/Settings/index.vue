<template>
  <el-drawer
    v-model="showSettings"
    :withHeader="false"
    :lock-scroll="false"
    direction="rtl"
  >
    <div>
      <h3>主题风格设置</h3>
    </div>
    <div class="settings-container">
      <div class="setting-item">
        <span>主题颜色</span>
        <span class="comp-style">
          <el-color-picker
            v-model="primaryColor"
            :predefine="predefineColors"
            @change="handleThemeColor"
          />
        </span>
      </div>
    </div>

    <el-divider />

    <h3>系统布局配置</h3>

    <div class="setting-item">
      <span>开启顶部菜单</span>
      <span class="comp-style">
        <el-switch
          v-model="settingsStore.topNav"
          @change="topNavChange"
          class="drawer-switch"
        />
      </span>
    </div>

    <div class="setting-item">
      <span>开启页签视图</span>
      <span class="comp-style">
        <el-switch v-model="settingsStore.tagsView" class="drawer-switch" />
      </span>
    </div>

    <div class="setting-item">
      <span>显示页签图标</span>
      <span class="comp-style">
        <el-switch
          v-model="settingsStore.tagsIcon"
          :disabled="!settingsStore.tagsView"
          class="drawer-switch"
        />
      </span>
    </div>

    <div class="setting-item">
      <span>显示用户昵称</span>
      <span class="comp-style">
        <el-switch v-model="settingsStore.nickName" class="drawer-switch" />
      </span>
    </div>

    <div class="setting-item">
      <span>固定头部区域</span>
      <span class="comp-style">
        <el-switch v-model="settingsStore.fixedHeader" class="drawer-switch" />
      </span>
    </div>

    <div class="setting-item">
      <span>显示系统图标</span>
      <span class="comp-style">
        <el-switch v-model="settingsStore.sidebarLogo" class="drawer-switch" />
      </span>
    </div>

    <div class="setting-item">
      <span>显示动态标题</span>
      <span class="comp-style">
        <el-switch
          v-model="settingsStore.dynamicTitle"
          @change="dynamicTitleChange"
          class="drawer-switch"
        />
      </span>
    </div>

    <div class="setting-item">
      <span>显示版权信息</span>
      <span class="comp-style">
        <el-switch
          v-model="settingsStore.footerVisible"
          class="drawer-switch"
        />
      </span>
    </div>

    <el-divider />

    <el-button type="primary" plain icon="DocumentAdd" @click="saveSetting"
      >保存配置</el-button
    >
    <el-button plain icon="Refresh" @click="resetSetting">重置配置</el-button>
  </el-drawer>
</template>

<script setup>
import useAppStore from "@/store/modules/app";
import useSettingsStore from "@/store/modules/settings";
import usePermissionStore from "@/store/modules/permission";
import { handleThemeStyle } from "@/utils/theme";

const { proxy } = getCurrentInstance();
const appStore = useAppStore();
const settingsStore = useSettingsStore();
const permissionStore = usePermissionStore();
const showSettings = ref(false);
const primaryColor = ref(settingsStore.primaryColor);
const storeSettings = computed(() => settingsStore);
const predefineColors = ref([
  "#409EFF",
  "#ff4500",
  "#ff8c00",
  "#ffd700",
  "#90ee90",
  "#00ced1",
  "#1e90ff",
  "#c71585",
  "#fcb900",
  "#ff4c52",
]);

watch(
  () => settingsStore.primaryColor,
  (val) => {
    primaryColor.value = val;
  }
);

function topNavChange(val) {
  if (!val) {
    appStore.toggleSideBarHide(false);
    permissionStore.setSidebarRouters(permissionStore.defaultRoutes);
  }
}

function dynamicTitleChange() {
  useSettingsStore().setTitle(useSettingsStore().title);
}

function handleThemeColor(val) {
  settingsStore.primaryColor = val;
  handleThemeStyle(val);
}

function saveSetting() {
  proxy.$modal.loading("正在保存到本地，请稍候...");
  let layoutSetting = {
    sidebarStyle: storeSettings.value.sidebarStyle,
    headerStyle: storeSettings.value.headerStyle,
    primaryColor: storeSettings.value.primaryColor,
    topNav: storeSettings.value.topNav,
    tagsView: storeSettings.value.tagsView,
    tagsIcon: storeSettings.value.tagsIcon,
    nickName: storeSettings.value.nickName,
    fixedHeader: storeSettings.value.fixedHeader,
    sidebarLogo: storeSettings.value.sidebarLogo,
    dynamicTitle: storeSettings.value.dynamicTitle,
    footerVisible: storeSettings.value.footerVisible,
  };
  localStorage.setItem("layout-setting", JSON.stringify(layoutSetting));
  setTimeout(proxy.$modal.closeLoading(), 1000);
}

function resetSetting() {
  proxy.$modal.loading("正在清除设置缓存并刷新，请稍候...");
  localStorage.removeItem("layout-setting");
  setTimeout("window.location.reload()", 1000);
}

function openSetting() {
  showSettings.value = true;
}

defineExpose({
  openSetting,
});
</script>

<style lang="scss" scoped>
.setting-item {
  color: var(--el-text-color-regular);
  padding: 12px 0;
  font-size: 14px;
  display: flex;
  align-items: center;
  justify-content: space-between;

  .comp-style {
    margin-left: auto;
  }
}

.settings-container {
  color: var(--el-text-color-regular);
  padding: 4px 0;
}
</style>
