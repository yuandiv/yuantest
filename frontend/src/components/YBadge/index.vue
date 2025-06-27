<template>
  <div class="header-notification">
    <el-badge :value="unreadCount" :max="99" class="badge-item">
      <svg-icon 
        icon-class="bell"
        @click.stop="toggleNotification" 
      />
    </el-badge>
 
    <el-dialog 
      v-model="show"
      width="600"
      @close="close"
      :show-close="false"
      append-to-body
    >
      <div class="notification-header">
        <h3>通知消息</h3>
        <el-button 
          v-if="unreadCount > 0"
          type="text"
          @click="markAllAsRead"
        >
          全部已读
        </el-button>
      </div>
 
      <div class="result-wrap">
        <el-scrollbar>
          <div
            class="notification-item"
            v-for="(item, index) in notifications"
            :key="item.id" 
            :class="{
              'unread': !item.read, 
              'active': activeIndex === index
            }"
            @mouseenter="activeIndex = index"
            @mouseleave="activeIndex = -1"
            @click="handleNotificationClick(item)"
          >
            <div class="left">
              <el-avatar :size="36" :src="item.avatar"  />
            </div>
            <div class="notification-content">
              <div class="notification-title">
                {{ item.title  }}
                <el-tag v-if="!item.read"  size="mini" type="danger">未读</el-tag>
              </div>
              <div class="notification-message">{{ item.message  }}</div>
              <div class="notification-time">{{ formatTime(item.time)  }}</div>
            </div>
            <svg-icon 
              icon-class="enter" 
              v-show="activeIndex === index" 
              class="enter-icon"
            />
          </div>
          <div v-if="notifications.length  === 0" class="empty-notification">
            <svg-icon icon-class="empty" class="empty-icon" />
            <p>暂无通知消息</p>
          </div>
        </el-scrollbar>
      </div>
    </el-dialog>
  </div>
</template>
 
<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import dayjs from 'dayjs'
 
// 模拟通知数据
const mockNotifications = [
  {
    id: 1,
    title: '系统更新通知',
    message: '系统将于今晚12点进行维护更新，预计耗时2小时',
    time: new Date(Date.now()  - 1000 * 60 * 5), // 5分钟前
    read: false,
    avatar: 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png', 
    link: '/system/notice'
  },
  {
    id: 2,
    title: '新任务提醒',
    message: '您有一个新的待办任务需要处理，请及时查看',
    time: new Date(Date.now()  - 1000 * 60 * 30), // 30分钟前 
    read: false,
    avatar: 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png', 
    link: '/task/list'
  },
  {
    id: 3,
    title: '审批通过',
    message: '您的请假申请已通过审批',
    time: new Date(Date.now()  - 1000 * 60 * 60 * 2), // 2小时前
    read: true,
    avatar: 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png', 
    link: '/approval/detail/123'
  },
  {
    id: 4,
    title: '新消息',
    message: '您收到了一条来自张三的新消息',
    time: new Date(Date.now()  - 1000 * 60 * 60 * 24), // 1天前 
    read: true,
    avatar: 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png', 
    link: '/message/detail/456'
  }
]
 
const show = ref(false)
const activeIndex = ref(-1)
const notifications = ref([])
const router = useRouter()
 
// 计算未读数量 
const unreadCount = computed(() => {
  return notifications.value.filter(item  => !item.read).length  
})
 
// 格式化时间显示
const formatTime = (time) => {
  const now = dayjs()
  const target = dayjs(time)
  
  if (now.diff(target,  'minute') < 60) {
    return `${now.diff(target,  'minute')}分钟前`
  } else if (now.diff(target,  'hour') < 24) {
    return `${now.diff(target,  'hour')}小时前`
  } else if (now.diff(target,  'day') < 30) {
    return `${now.diff(target,  'day')}天前`
  } else {
    return target.format('YYYY-MM-DD') 
  }
}
 
// 切换通知面板 
const toggleNotification = () => {
  show.value  = !show.value  
}
 
// 关闭通知面板
const close = () => {
  show.value  = false
  activeIndex.value  = -1
}
 
// 处理通知点击 
const handleNotificationClick = (item) => {
  // 标记为已读 
  if (!item.read)  {
    item.read  = true
    // 这里可以调用API更新服务器状态 
  }
  
  // 跳转到对应页面 
  if (item.link)  {
    router.push(item.link) 
  }
  
  // 关闭通知面板 
  close()
}
 
// 标记全部为已读
const markAllAsRead = () => {
  notifications.value.forEach(item  => {
    item.read  = true
  })
  // 这里可以调用API更新服务器状态 
}
 
// 初始化数据 
onMounted(() => {
  // 实际项目中应该从API获取
  notifications.value  = [...mockNotifications]
})
</script>
 
<style lang="scss" scoped>
.header-notification {
  .badge-item {
    align-items: center;
    cursor: pointer;
    
    :deep(.el-badge__content) {
      top: 10px;
      right: 5px;
    }
  }
}
 
.notification-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0 10px 10px;
  border-bottom: 1px solid #eee;
  
  h3 {
    margin: 0;
    font-size: 16px;
    font-weight: 500;
  }
}
 
.result-wrap {
  height: 400px;
  margin: 10px 0;
 
  .notification-item {
    display: flex;
    padding: 12px;
    border-radius: 4px;
    transition: all 0.3s;
    position: relative;
    
    &.unread {
      background-color: #f5f7fa;
    }
    
    &.active {
      background-color: var(--el-color-primary-light-9);
    }
    
    &:hover {
      background-color: var(--el-color-primary-light-9);
      cursor: pointer;
    }
    
    .left {
      margin-right: 12px;
    }
    
    .notification-content {
      flex: 1;
      
      .notification-title {
        font-weight: 500;
        margin-bottom: 4px;
        display: flex;
        align-items: center;
        
        .el-tag {
          margin-left: 8px;
        }
      }
      
      .notification-message {
        color: #666;
        font-size: 13px;
        margin-bottom: 4px;
        line-height: 1.4;
      }
      
      .notification-time {
        color: #999;
        font-size: 12px;
      }
    }
    
    .enter-icon {
      position: absolute;
      right: 12px;
      top: 50%;
      transform: translateY(-50%);
      color: var(--el-color-primary);
    }
  }
  
  .empty-notification {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    height: 300px;
    color: #999;
    
    .empty-icon {
      font-size: 60px;
      margin-bottom: 20px;
      opacity: 0.5;
    }
    
    p {
      margin: 0;
    }
  }
}
</style>