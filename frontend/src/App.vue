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
