<template>
  <router-view />
</template>

<script setup>
import useSettingsStore from '@/store/modules/settings'
import { handleThemeStyle, applyThemePreset } from '@/utils/theme'
import { getPresetByName } from '@/config/themePresets'

onMounted(() => {
  nextTick(() => {
    const settingsStore = useSettingsStore()
    // 启动时根据当前 sidebarStyle / isDark 同步 CSS 变量，
    // 避免本地存储的 dark 偏好导致侧边栏在初次渲染时使用错色
    settingsStore.syncSidebarVars()
    if (settingsStore.themePreset && settingsStore.themePreset !== 'default' && settingsStore.themePreset !== 'custom') {
      const preset = getPresetByName(settingsStore.themePreset)
      if (preset) {
        applyThemePreset(preset)
        return
      }
    }
    handleThemeStyle(settingsStore.primaryColor)
  })
})
</script>
