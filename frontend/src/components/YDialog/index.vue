<template>
  <el-dialog :fullscreen="fullscreen" :show-close=false>
    <template #header>
      <div>
        <slot name="title">
          {{ title }}
        </slot>
        <el-button style="float:right" icon="FullScreen" @click="handleFullscreen" text></el-button>
      </div>
    </template>
    <el-scrollbar style="hight:{{maxhight}}">
      <slot></slot>
    </el-scrollbar>
    <template #footer>
      <slot name="footer"></slot>
    </template>
  </el-dialog>
</template>

<script>
export default {
  name: "YDialog",
  data() {
    return {
      fullscreen:false,
    };
  },
  props: {
    title:{
      type:String,
      default:"Dialog"
    },
    maxhight:{
      type:String,
      default:"100px"
    }
  },
  methods: {
    handleFullscreen(){
      this.fullscreen = !this.fullscreen
    }
  },
};
</script>