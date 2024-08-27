import { createWebHistory, createRouter } from 'vue-router'
/* Layout */
import Layout from '@/layout'

/**
 * Note: 路由配置项
 *
 * hidden: true                     // 当设置 true 的时候该路由不会再侧边栏出现 如401，login等页面，或者如一些编辑页面/edit/1
 * nesting: true                    // 当你一个路由下面的 children 声明的路由大于1个时，自动会变成嵌套的模式--如组件页面
 *                                  // 只有一个时，会将那个子路由当做根路由显示在侧边栏--如引导页面
 *                                  // 若你想不管路由下面的 children 声明的个数都显示你的根路由
 *                                  // 你可以设置 nesting: true，这样它就会忽略之前定义的规则，一直显示根路由
 * redirect: noRedirect             // 当设置 noRedirect 的时候该路由在面包屑导航中不可被点击
 * name:'router-name'               // 设定路由的名字，一定要填写不然使用<keep-alive>时会出现各种问题
 * query: '{"id": 1, "name": "ry"}' // 访问路由的默认传递参数
 * roles: ['admin', 'common']       // 访问路由的角色权限
 * permissions: ['a:a:a', 'b:b:b']  // 访问路由的菜单权限
 * meta : {
    cache: true                     // 如果设置为false，则不会被 <keep-alive> 缓存(默认 true)
    title: 'title'                  // 设置该路由在侧边栏和面包屑中展示的名字
    icon: 'svg-name'                // 设置该路由的图标，对应路径src/assets/icons/svg
    breadcrumb: false               // 如果设置为false，则不会在breadcrumb面包屑中显示
    activeMenu: '/sys/user'      // 当路由设置了该属性，则会高亮相对应的侧边栏。
  }
 */

// 公共路由
export const constantRoutes = [
  {
    path: '/redirect',
    component: Layout,
    hidden: true,
    children: [
      {
        path: '/redirect/:path(.*)',
        component: () => import('@/views/redirect/index.vue')
      }
    ]
  },
  {
    path: '/login',
    component: () => import('@/views/login'),
    hidden: true
  },
  {
    path: '/register',
    component: () => import('@/views/register'),
    hidden: true
  },
  {
    path: "/:pathMatch(.*)*",
    component: () => import('@/views/error/404'),
    hidden: true
  },
  {
    path: '/401',
    component: () => import('@/views/error/401'),
    hidden: true
  },
  {
    path: '',
    component: Layout,
    redirect: '/index',
    children: [
      {
        path: '/index',
        component: () => import('@/views/index'),
        name: 'Index',
        meta: { title: '首页', icon: 'dashboard', affix: true }
      }
    ]
  },
  {
    path: '/user',
    component: Layout,
    hidden: true,
    redirect: 'noredirect',
    children: [
      {
        path: 'profile',
        component: () => import('@/views/sys/user/profile/index'),
        name: 'Profile',
        meta: { title: '个人中心', icon: 'user' }
      }
    ]
  },
]

// 动态路由，基于用户权限动态去加载
export const dynamicRoutes = [
  {
    path: '/sys/user-auth',
    component: Layout,
    hidden: true,
    permissions: ['sys:user:edit'],
    children: [
      {
        path: 'user/:userId(\\S+)',
        component: () => import('@/views/sys/user/authRole'),
        name: 'AuthRole',
        meta: { title: '分配角色', activeMenu: '/sys/user' }
      }
    ]
  },
  {
    path: '/sys/role-auth',
    component: Layout,
    hidden: true,
    permissions: ['sys:role:edit'],
    children: [
      {
        path: 'role/:roleId(\\S+)',
        component: () => import('@/views/sys/role/authUser'),
        name: 'AuthUser',
        meta: { title: '分配用户', activeMenu: '/sys/role' }
      }
    ]
  },
  {
    path: '/sys/dict-data',
    component: Layout,
    hidden: true,
    permissions: ['sys:dict:list'],
    children: [
      {
        path: 'index/:id(\\S+)',
        component: () => import('@/views/sys/dict/data'),
        name: 'Data',
        meta: { title: '字典数据', activeMenu: '/sys/dict' }
      }
    ]
  },
  {
    path: '/pms/product-info',
    component: Layout,
    hidden: true,
    permissions: ['pms:product:list'],
    children: [
      {
        path: 'index/:id(\\S+)',
        component: () => import('@/views/pms/product/info'),
        name: 'ProductInfo',
        meta: { title: '产品详情', activeMenu: '/pms/product' }
      }
    ]
  },
  {
    path: '/pms/requirement-info',
    component: Layout,
    hidden: true,
    permissions: ['pms:requirement:list'],
    children: [
      {
        path: 'index/:id(\\S+)',
        component: () => import('@/views/pms/requirement/info'),
        name: 'RequirementInfo',
        meta: { title: '需求详情', activeMenu: '/pms/requirement' }
      }
    ]
  },
  {
    path: '/pms/module-info',
    component: Layout,
    hidden: true,
    permissions: ['pms:module:list'],
    children: [
      {
        path: 'index/:id(\\S+)',
        component: () => import('@/views/pms/module/info'),
        name: 'ModuleInfo',
        meta: { title: '模块详情', activeMenu: '/pms/module' }
      }
    ]
  },
  {
    path: '/pms/version-info',
    component: Layout,
    hidden: true,
    permissions: ['pms:version:list'],
    children: [
      {
        path: 'index/:id(\\S+)',
        component: () => import('@/views/pms/version/info'),
        name: 'VersionInfo',
        meta: { title: '版本详情', activeMenu: '/pms/version' }
      }
    ]
  },
  {
    path: '/tms/testplan-info',
    component: Layout,
    hidden: true,
    permissions: ['tms:testplan:list'],
    children: [
      {
        path: 'index/:id(\\S+)',
        component: () => import('@/views/tms/testplan/info'),
        name: 'TestPlanInfo',
        meta: { title: '计划详情', activeMenu: '/tms/testplan' }
      }
    ]
  },
  {
    path: '/tms/testdesign-info',
    component: Layout,
    hidden: true,
    permissions: ['tms:testdesign:list'],
    children: [
      {
        path: 'index/:id(\\S+)',
        component: () => import('@/views/tms/testdesign/info'),
        name: 'TestDesignInfo',
        meta: { title: '设计详情', activeMenu: '/tms/testdesign' }
      }
    ]
  },
  {
    path: '/tms/testcase-info',
    component: Layout,
    hidden: true,
    permissions: ['tms:testcase:list'],
    children: [
      {
        path: 'index/:id(\\S+)',
        component: () => import('@/views/tms/testcase/info'),
        name: 'TestCaseInfo',
        meta: { title: '用例详情', activeMenu: '/tms/testcase' }
      }
    ]
  },
  {
    path: '/tms/job-execution',
    component: Layout,
    hidden: true,
    permissions: ['tms:job:list'],
    children: [
      {
        path: 'index',
        component: () => import('@/views/tms/job/execution'),
        name: 'JobExecution',
        meta: { cache: false, title: '执行记录', activeMenu: '/tms/job' }
      }
    ]
  },
  {
    path: '/tms/job-info',
    component: Layout,
    hidden: true,
    permissions: ['tms:job:list'],
    children: [
      {
        path: 'index',
        component: () => import('@/views/tms/job/info'),
        name: 'JobInfo',
        meta: { cache: false, title: '执行信息', activeMenu: '/tms/job' }
      }
    ]
  },
  {
    path: '/tms/job-plugin',
    component: Layout,
    hidden: true,
    permissions: ['tms:job:list'],
    children: [
      {
        path: 'index',
        component: () => import('@/views/tms/job/plugins'),
        name: 'JobPlugins',
        meta: { title: '任务插件', activeMenu: '/tms/job' }
      }
    ]
  },
  {
    path: '/tms/bug-info',
    component: Layout,
    hidden: true,
    permissions: ['tms:bug:list'],
    children: [
      {
        path: 'index/:id(\\S+)',
        component: () => import('@/views/tms/bug/info'),
        name: 'BugInfo',
        meta: { title: '缺陷详情', activeMenu: '/tms/bug' }
      }
    ]
  },
  {
    path: '/tms/testreport-info',
    component: Layout,
    hidden: true,
    permissions: ['tms:testreport:list'],
    children: [
      {
        path: 'index/:id(\\S+)',
        component: () => import('@/views/tms/testreport/info'),
        name: 'TestReportInfo',
        meta: { title: '报告详情', activeMenu: '/tms/testreport' }
      }
    ]
  },
  {
    path: '/rms/protocol-info',
    component: Layout,
    hidden: true,
    permissions: ['rms:protocol:list'],
    children: [
      {
        path: 'index',
        component: () => import('@/views/rms/protocol/info'),
        name: 'ProtocolInfo',
        meta: { title: '协议字段', activeMenu: '/rms/protocol' }
      }
    ]
  },
  {
    path: '/rms/packet-info',
    component: Layout,
    hidden: true,
    permissions: ['rms:packet:list'],
    children: [
      {
        path: 'index',
        component: () => import('@/views/rms/packet/info'),
        name: 'PacketInfo',
        meta: { title: '报文字段', activeMenu: '/rms/packet' }
      }
    ]
  },
  {
    path: '/tools/analysis-file',
    component: Layout,
    hidden: true,
    permissions: ['tools:analysis:list'],
    children: [
      {
        path: 'index',
        component: () => import('@/views/tools/analysis/file'),
        name: 'AnalysisFile',
        meta: { title: '分析文件', activeMenu: '/tools/analysis' }
      }
    ]
  },
  {
    path: '/tools/analysis-info',
    component: Layout,
    hidden: true,
    permissions: ['tools:analysis:list'],
    children: [
      {
        path: 'index',
        component: () => import('@/views/tools/analysis/info'),
        name: 'AnalysisInfo',
        meta: { title: '分析详情', activeMenu: '/tools/analysis' }
      }
    ]
  },
  {
    path: '/oms/env-info',
    component: Layout,
    hidden: true,
    permissions: ['oms:env:list'],
    children: [
      {
        path: 'index/:id(\\S+)',
        component: () => import('@/views/oms/env/info'),
        name: 'EnvInfo',
        meta: { title: '环境详情', activeMenu: '/oms/env' }
      }
    ]
  },
];

const router = createRouter({
  history: createWebHistory(),
  routes: constantRoutes,
  scrollBehavior(to, from, savedPosition) {
    if (savedPosition) {
      return savedPosition
    } else {
      return { top: 0 }
    }
  },
});

export default router;
