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
      <div class="preset-section">
        <div class="preset-label">主题预设</div>
        <div class="preset-grid">
          <div
            class="preset-card"
            :class="{ active: settingsStore.themePreset === 'default' }"
            @click="handlePresetSelect('default')"
          >
            <div class="preset-preview preset-preview--default">
              <div class="preset-preview__sidebar" style="background: #304156"></div>
              <div class="preset-preview__main">
                <div class="preset-preview__header" style="background: #fff"></div>
                <div class="preset-preview__accent" style="background: #409EFF"></div>
              </div>
            </div>
            <div class="preset-name">默认</div>
          </div>
          <div
            v-for="preset in themePresets"
            :key="preset.name"
            class="preset-card"
            :class="{ active: settingsStore.themePreset === preset.name }"
            @click="handlePresetSelect(preset.name)"
          >
            <div
              class="preset-preview"
              :class="{ 'preset-preview--dark': preset.isDark }"
            >
              <div
                class="preset-preview__sidebar"
                :style="{ background: preset.cssVars['--sidebar-bg'] }"
              ></div>
              <div class="preset-preview__main">
                <div
                  class="preset-preview__header"
                  :style="{ background: preset.cssVars['--navbar-bg'] }"
                ></div>
                <div
                  class="preset-preview__accent"
                  :style="{ background: preset.primaryColor }"
                ></div>
              </div>
            </div>
            <div class="preset-name">{{ preset.label }}</div>
          </div>
        </div>
      </div>

      <el-divider content-position="left">自定义调整</el-divider>

      <el-space direction="vertical" alignment="flex-start">
        <el-space>
          <el-tooltip
            effect="dark"
            content="暗色侧边栏"
            placement="top"
          >
            <div
              class="settings-box-item item-left-dark"
              :class="sidebarStyle === 'theme-dark' ? 'active' : ''"
              @click="handleSidebarTheme('theme-dark')"
            ></div>
          </el-tooltip>
          <el-tooltip
            effect="dark"
            content="亮色侧边栏"
            placement="top"
          >
            <div
              class="settings-box-item item-left-light"
              :class="sidebarStyle === 'theme-light' ? 'active' : ''"
              @click="handleSidebarTheme('theme-light')"
            ></div>
          </el-tooltip>
        </el-space>
      </el-space>
      <el-space>
        <el-tooltip
          effect="dark"
          content="亮色顶栏"
          placement="top"
        >
          <div
            class="settings-box-item item-top-light"
            :class="headerStyle === 'light' ? 'active' : ''"
            @click="handleHeaderTheme('light')"
          ></div>
        </el-tooltip>

        <el-tooltip
          effect="dark"
          content="主题色顶栏"
          placement="top"
        >
          <div
            class="settings-box-item item-top-theme"
            :class="headerStyle === 'theme' ? 'active' : ''"
            @click="handleHeaderTheme('theme')"
          ></div>
        </el-tooltip>
      </el-space>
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
import { themePresets } from "@/config/themePresets";

const { proxy } = getCurrentInstance();
const appStore = useAppStore();
const settingsStore = useSettingsStore();
const permissionStore = usePermissionStore();
const showSettings = ref(false);
const primaryColor = ref(settingsStore.primaryColor);
const sidebarStyle = ref(settingsStore.sidebarStyle);
const headerStyle = ref(settingsStore.headerStyle);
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

watch(
  () => settingsStore.sidebarStyle,
  (val) => {
    sidebarStyle.value = val;
  }
);

watch(
  () => settingsStore.headerStyle,
  (val) => {
    headerStyle.value = val;
  }
);

function handlePresetSelect(presetName) {
  settingsStore.applyPreset(presetName);
}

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
  settingsStore.themePreset = "custom";
  handleThemeStyle(val);
}

function handleSidebarTheme(val) {
  settingsStore.sidebarStyle = val;
  sidebarStyle.value = val;
  settingsStore.themePreset = "custom";
  settingsStore.syncSidebarVars();
}

function handleHeaderTheme(val) {
  settingsStore.headerStyle = val;
  headerStyle.value = val;
  settingsStore.themePreset = "custom";
}

function saveSetting() {
  proxy.$modal.loading("正在保存到本地，请稍候...");
  let layoutSetting = {
    sidebarStyle: storeSettings.value.sidebarStyle,
    headerStyle: storeSettings.value.headerStyle,
    primaryColor: storeSettings.value.primaryColor,
    themePreset: storeSettings.value.themePreset,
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
  color: var(--el-text-color-regular, rgba(0, 0, 0, 0.65));
  padding: 12px 0;
  font-size: 14px;

  .comp-style {
    float: right;
    margin: -3px 8px 0px 0px;
  }
}

.settings-container {
  color: #444444;
  .settings-box-item {
    position: relative;
    width: 50px;
    height: 35px;
    margin: 0 20px 20px 0;
    background-color: rgb(240 242 245);
    border-radius: 3px;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.15);
    cursor: pointer;
    &.active {
      &:after {
        content: "";
        width: 6px;
        height: 6px;
        border-radius: 50%;
        background-color: var(--el-color-primary);
        position: absolute;
        left: 50%;
        bottom: -15px;
      }
    }
  }

  .item-left-light {
    &:before {
      position: absolute;
      top: 0;
      left: 0;
      width: 33%;
      height: 100%;
      background-color: #fff;
      content: "";
      border-top-left-radius: 3px;
      border-bottom-left-radius: 3px;
    }
  }

  .item-left-dark {
    &:before {
      position: absolute;
      top: 0;
      left: 0;
      width: 33%;
      height: 100%;
      background-color: #000;
      content: "";
      border-top-left-radius: 3px;
      border-bottom-left-radius: 3px;
    }
  }

  .item-top-light {
    &:before {
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 33%;
      background-color: #fff;
      content: "";
      border-top-left-radius: 3px;
      border-top-right-radius: 3px;
    }
  }

  .item-top-theme {
    &:before {
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 33%;
      background-color: var(--el-color-primary);
      content: "";
      border-top-left-radius: 3px;
      border-top-right-radius: 3px;
    }
  }

  .theme-color {
    width: 20px;
    height: 20px;
    margin: 8px 8px 0 0;
    border-radius: 2px;
    display: inline-block;
    vertical-align: top;
    position: relative;
    cursor: pointer;
    &.active {
      &:after {
        content: url('data:image/svg+xml;charset=utf-8,<svg width="14" height="14" color="rgb(255 255 255)" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg" data-v-042ca774=""><path fill="currentColor" d="M406.656 706.944L195.84 496.256a32 32 0 10-45.248 45.248l256 256 512-512a32 32 0 00-45.248-45.248L406.592 706.944z"></path></svg>');
        -webkit-font-smoothing: antialiased;
        -moz-osx-font-smoothing: grayscale;
        position: absolute;
        top: 50%;
        left: 50%;
        margin: -7px 0 0 -7px;
        font-size: 14px;
        color: #ffffff;
      }
    }
  }

  .item-vertical {
    &:before {
      position: absolute;
      top: 0;
      left: 0;
      width: 33%;
      height: 100%;
      background-color: #000;
      content: "";
      border-top-left-radius: 3px;
      border-bottom-left-radius: 3px;
    }
  }

  .item-columns {
    &:before {
      position: absolute;
      top: 0;
      left: 0;
      width: 20%;
      height: 100%;
      background-color: #000;
      content: "";
      border-top-left-radius: 3px;
      border-bottom-left-radius: 3px;
    }
    .columns-tips-box {
      transition: inherit;
      position: relative;
      top: 0;
      left: 20%;
      background-color: #333;
      content: "";
      height: 30%;
      width: 83%;
      border-top-right-radius: 3px;
    }
    .columns-sub-menu {
      transition: inherit;
      position: relative;
      width: 18%;
      top: 0;
      left: 20%;
      background-color: #999;
      content: "";
      height: 70%;
    }
  }

  .item-transverse {
    &:before {
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 33%;
      background-color: #333;
      content: "";
      border-top-left-radius: 3px;
      border-top-right-radius: 3px;
    }
  }
}

.preset-section {
  margin-bottom: 8px;
}

.preset-label {
  font-size: 14px;
  color: var(--el-text-color-regular, rgba(0, 0, 0, 0.65));
  margin-bottom: 12px;
}

.preset-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 10px;
}

.preset-card {
  cursor: pointer;
  border: 2px solid transparent;
  border-radius: 6px;
  padding: 6px;
  transition: all 0.2s ease;
  text-align: center;

  &:hover {
    border-color: var(--el-color-primary-light-5, #b3d8ff);
  }

  &.active {
    border-color: var(--el-color-primary, #409eff);
    background-color: var(--el-color-primary-light-9, #ecf5ff);
  }
}

.preset-preview {
  width: 100%;
  height: 40px;
  border-radius: 4px;
  overflow: hidden;
  display: flex;
  background: #f0f2f5;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);

  &--dark {
    background: #1a1a1a;
  }

  &--default {
    background: #f0f2f5;
  }
}

.preset-preview__sidebar {
  width: 28%;
  height: 100%;
  flex-shrink: 0;
}

.preset-preview__main {
  flex: 1;
  display: flex;
  flex-direction: column;
}

.preset-preview__header {
  height: 30%;
  border-bottom: 1px solid rgba(0, 0, 0, 0.06);
}

.preset-preview__accent {
  height: 12%;
  margin: 4px 6px;
  border-radius: 2px;
}

.preset-name {
  font-size: 12px;
  margin-top: 4px;
  color: var(--el-text-color-regular, rgba(0, 0, 0, 0.65));
  line-height: 1.4;
}
</style>
