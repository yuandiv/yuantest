<template>
  <div :class="['navbar-actions', navbarActionsClass]">
    <y-hamburger
      id="hamburger-container"
      :is-active="appStore.sidebar.opened"
      class="hamburger-container"
      @toggleClick="toggleSideBar"
    />
    <y-breadcrumb
      v-if="!settingsStore.topNav"
      id="breadcrumb-container"
      class="breadcrumb-container"
    />
    <y-top-nav
      v-if="settingsStore.topNav"
      id="topmenu-container"
      :class="['topmenu-container', navbarActionsClass]"
    />

    <div class="navbar-actions__right">
      <template v-if="appStore.device !== 'mobile'">
        <!-- 产品选择 -->
        <div class="navbar-actions__item product-select-wrapper">
          <y-product-select />
        </div>
        <!-- 搜索 -->
        <div class="navbar-actions__item">
          <y-header-search />
        </div>

        <!-- 全屏 -->
        <div class="navbar-actions__item">
          <y-screenfull />
        </div>

        <!-- 主题模式 -->
        <div class="navbar-actions__item">
          <el-tooltip content="主题模式" effect="dark" placement="bottom">
            <div @click="toggleTheme">
              <svg-icon v-if="settingsStore.isDark" icon-class="sunny" />
              <svg-icon v-if="!settingsStore.isDark" icon-class="moon" />
            </div>
          </el-tooltip>
        </div>

        <!-- 布局大小 -->
        <div class="navbar-actions__item">
          <el-tooltip content="布局大小" effect="dark" placement="bottom">
            <y-size-select />
          </el-tooltip>
        </div>

        <!-- 通知 -->
        <div class="navbar-actions__item">
          <y-notification />
        </div>
      </template>

      <!-- 用户菜单 -->
      <div class="navbar-actions__item">
        <el-dropdown @command="handleCommand" trigger="hover">
          <div class="user-profile">
            <img :src="userStore.avatar" class="user-profile__avatar" />
            <span class="user-profile__name">
              {{ settingsStore.nickName ? userStore.name : "" }}
            </span>
          </div>
          <template #dropdown>
            <el-dropdown-menu>
              <router-link to="/user/profile">
                <el-dropdown-item>个人中心</el-dropdown-item>
              </router-link>
              <el-dropdown-item
                command="setLayout"
                v-if="settingsStore.showSettings"
              >
                <span>布局设置</span>
              </el-dropdown-item>
              <el-dropdown-item divided command="logout">
                <span>退出登录</span>
              </el-dropdown-item>
            </el-dropdown-menu>
          </template>
        </el-dropdown>
      </div>

      <!-- 系统设置 -->
      <div @click="setLayout" v-if="settingsStore.showSettings">
        <svg-icon icon-class="more-up" />
      </div>
    </div>
  </div>
</template>

<script setup>
import { ElMessageBox } from "element-plus";
import YBreadcrumb from "@/components/YBreadcrumb";
import YTopNav from "@/components/YTopNav";
import YHamburger from "@/components/YHamburger";
import YScreenfull from "@/components/YScreenfull";
import YSizeSelect from "@/components/YSizeSelect";
import YHeaderSearch from "@/components/YHeaderSearch";
import YProductSelect from "@/components/YProductSelect";
import YNotification from "@/components/YNotification";
import useAppStore from "@/store/modules/app";
import useProductStore from "@/store/modules/product";
import useUserStore from "@/store/modules/user";
import useSettingsStore from "@/store/modules/settings";

const appStore = useAppStore();
const productStore = useProductStore();
const userStore = useUserStore();
const settingsStore = useSettingsStore();

onMounted(() => {
  productStore.initProduct();
});

function toggleSideBar() {
  appStore.toggleSideBar();
}

const handleCommand = (command) => {
  const commandHandlers = {
    setLayout: () => setLayout(),
    logout: () => logout(),
  };

  commandHandlers[command]?.();
};

const navbarActionsClass = computed(() => {
  if (settingsStore.isDark) {
    return "navbar-actions--white-text";
  } else {
    if (settingsStore.headerStyle === "theme") {
      return "navbar-actions--theme";
    }
    return "navbar-actions--dark-text";
  }
});

function logout() {
  ElMessageBox.confirm(" 确定注销并退出系统吗？", "提示", {
    confirmButtonText: "确定",
    cancelButtonText: "取消",
    type: "warning",
  })
    .then(() => {
      userStore.logOut().then(() => {
        location.href = "/index";
      });
    })
    .catch(() => {});
}

const emits = defineEmits(["setLayout"]);
function setLayout() {
  emits("setLayout");
}

function toggleTheme() {
  settingsStore.toggleTheme();
}
</script>

<style lang="scss" scoped>
$transition-duration: 0.3s;
$hover-bg-light: rgba(0, 0, 0, 0.04);
$hover-bg-dark: rgba(255, 255, 255, 0.1);

.navbar-actions {
  display: flex;
  align-items: center;
  height: 100%;
  position: relative;
  background: var(--navbar-bg);
  box-shadow: 0 1px 4px rgba(0, 21, 41, 0.08);
  padding: 0 10px;
  gap: 4px;

  .hamburger-container {
    display: flex;
    align-items: center;
    height: 100%;
    cursor: pointer;
    transition: background $transition-duration;
    -webkit-tap-highlight-color: transparent;
    padding: 0 12px;
    margin-right: 4px;

    &:hover {
      background: $hover-bg-light;
    }
  }

  .breadcrumb-container {
    flex: 1;
    overflow: hidden;
    white-space: nowrap;
    text-overflow: ellipsis;
  }

  .product-select-wrapper {
    min-width: 208px;
    padding: 0 4px;
  }

  .topmenu-container {
    flex: 1;
    overflow: hidden;
  }

  &__right {
    display: flex;
    align-items: center;
    height: 100%;
    margin-left: auto;
  }

  &__item {
    position: relative;
    display: flex;
    align-items: center;
    justify-content: center;
    min-width: 44px;
    height: 50px;
    padding: 0 8px;
    cursor: pointer;
    transition: all $transition-duration;
    border-radius: 4px;

    > * {
      display: flex;
      align-items: center;
      justify-content: center;
      width: 100%;
      height: 100%;
    }

    :deep(.el-dropdown),
    :deep(.el-tooltip) {
      display: flex;
      align-items: center;
      justify-content: center;
      width: 100%;
      height: 100%;
    }
    /* 统一处理所有深层嵌套的SVG图标 */
    :deep(.svg-icon) {
      font-size: 18px;
      transition: all $transition-duration;
    }

    &:hover {
      background: $hover-bg-light;

      :deep(.svg-icon) {
        color: var(--el-color-primary);
      }
    }
  }

  .user-profile {
    display: flex;
    align-items: center;
    height: 100%;
    padding: 0 8px;
    gap: 8px;

    &__avatar {
      width: 30px;
      height: 30px;
      border-radius: 50%;
      object-fit: cover;
      border: 1px solid var(--el-border-color-light);
    }

    &__name {
      max-width: 120px;
      overflow: hidden;
      text-overflow: ellipsis;
      white-space: nowrap;
      font-size: 14px;
      transition: color $transition-duration;
    }
  }
}

.navbar-actions--theme {
  background: var(--el-color-primary) !important;

  /* 影响所有直接子元素 */
  & > * {
    color: white !important;
  }

  /* 面包屑 */
  .breadcrumb-container {
    :deep(*) {
      color: white !important;
    }
  }

  /* 汉堡菜单 */
  .hamburger-container {
    :deep(*) {
      color: white !important;
    }

    &:hover {
      background: $hover-bg-dark !important;
    }
  }

  /* 顶部菜单 - 修改部分 */
  .topmenu-container {
    :deep(*) {
      color: white !important;
      background-color: transparent !important;
      .el-sub-menu__title {
        color: inherit !important; // 继承父级颜色
      }
    }
  }

  /* 右侧区域 */
  .navbar-actions__right {
    color: white !important;

    /* 影响所有图标 */
    :deep(.svg-icon) {
      color: white !important;
    }

    /* 用户信息 */
    .user-profile {
      &__name {
        color: white !important;
      }
    }

    /* 下拉菜单 */
    :deep(.el-dropdown) {
      color: white !important;
    }
  }

  /* 悬停效果 */
  .navbar-actions__item {
    &:hover {
      background: $hover-bg-dark !important;
    }
  }
}

/* 暗色主题样式 */
.navbar-actions--white-text {
  .navbar-actions__item {
    color: rgba(255, 255, 255, 0.85);

    :deep(.svg-icon) {
      color: rgba(255, 255, 255, 0.85);
    }

    &:hover {
      background: $hover-bg-dark;
      :deep(.svg-icon) {
        color: #fff;
      }
    }
  }

  .user-profile {
    &__name {
      color: rgba(255, 255, 255, 0.85);
    }
  }
}

/* 亮色主题样式 */
.navbar-actions--dark-text {
  .navbar-actions__item {
    color: var(--el-text-color-regular);

    .svg-icon {
      color: var(--el-text-color-regular);
    }

    &:hover {
      :deep(.svg-icon) {
        color: var(--el-color-primary);
      }
    }
  }

  .user-profile {
    &__name {
      color: var(--el-text-color-regular);
    }
  }
}

/* 响应式调整 */
@media screen and (max-width: 768px) {
  .navbar-actions {
    padding: 0 4px;

    &__item {
      min-width: 36px;
      padding: 0 4px;
    }

    .user-profile {
      &__name {
        display: none;
      }
    }
  }
}
</style>
