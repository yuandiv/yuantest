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
    activeMenu: '/system/user'      // 当路由设置了该属性，则会高亮相对应的侧边栏。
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
        component: () => import('@/views/system/user/profile/index'),
        name: 'Profile',
        meta: { title: '个人中心', icon: 'user' }
      }
    ]
  },
]

// 动态路由，基于用户权限动态去加载
export const dynamicRoutes = [
  {
    path: '/system/user-auth',
    component: Layout,
    hidden: true,
    permissions: ['system:user:edit'],
    children: [
      {
        path: 'role/:userId(\\d+)',
        component: () => import('@/views/system/user/authRole'),
        name: 'AuthRole',
        meta: { title: '分配角色', activeMenu: '/system/user' }
      }
    ]
  },
  {
    path: '/system/role-auth',
    component: Layout,
    hidden: true,
    permissions: ['system:role:edit'],
    children: [
      {
        path: 'user/:roleId(\\d+)',
        component: () => import('@/views/system/role/authUser'),
        name: 'AuthUser',
        meta: { title: '分配用户', activeMenu: '/system/role' }
      }
    ]
  },
  {
    path: '/system/dict-data',
    component: Layout,
    hidden: true,
    permissions: ['system:dict:list'],
    children: [
      {
        path: 'index/:id(\\d+)',
        component: () => import('@/views/system/dict/data'),
        name: 'Data',
        meta: { title: '字典数据', activeMenu: '/system/dict' }
      }
    ]
  },
  {
    path: '/ptms/product-info',
    component: Layout,
    hidden: true,
    permissions: ['ptms:product:list'],
    children: [
      {
        path: 'index/:id(\\d+)',
        component: () => import('@/views/ptms/product/info'),
        name: 'ProductInfo',
        meta: { title: '产品详情', activeMenu: '/ptms/product' }
      }
    ]
  },
  {
    path: '/ptms/requirement-info',
    component: Layout,
    hidden: true,
    permissions: ['ptms:requirement:list'],
    children: [
      {
        path: 'index/:id(\\d+)',
        component: () => import('@/views/ptms/requirement/info'),
        name: 'RequirementInfo',
        meta: { title: '需求详情', activeMenu: '/ptms/requirement' }
      }
    ]
  },
  {
    path: '/ptms/module-info',
    component: Layout,
    hidden: true,
    permissions: ['ptms:module:list'],
    children: [
      {
        path: 'index/:id(\\d+)',
        component: () => import('@/views/ptms/module/info'),
        name: 'ModuleInfo',
        meta: { title: '模块详情', activeMenu: '/ptms/module' }
      }
    ]
  },
  {
    path: '/ptms/iterate-info',
    component: Layout,
    hidden: true,
    permissions: ['ptms:iterate:list'],
    children: [
      {
        path: 'index/:id(\\d+)',
        component: () => import('@/views/ptms/iterate/info'),
        name: 'IterateInfo',
        meta: { title: '迭代详情', activeMenu: '/ptms/iterate' }
      }
    ]
  },
  {
    path: '/ptms/version-info',
    component: Layout,
    hidden: true,
    permissions: ['ptms:version:list'],
    children: [
      {
        path: 'index/:id(\\d+)',
        component: () => import('@/views/ptms/version/info'),
        name: 'VersionInfo',
        meta: { title: '版本详情', activeMenu: '/ptms/version' }
      }
    ]
  },
  {
    path: '/ptms/plan-info',
    component: Layout,
    hidden: true,
    permissions: ['ptms:plan:list'],
    children: [
      {
        path: 'index/:id(\\d+)',
        component: () => import('@/views/ptms/plan/info'),
        name: 'PlanInfo',
        meta: { title: '计划详情', activeMenu: '/ptms/plan' }
      }
    ]
  },
  {
    path: '/ptms/library-info',
    component: Layout,
    hidden: true,
    permissions: ['ptms:library:list'],
    children: [
      {
        path: 'index/:id(\\d+)',
        component: () => import('@/views/ptms/library/info'),
        name: 'LibraryInfo',
        meta: { title: '用例库详情', activeMenu: '/ptms/library' }
      }
    ]
  },
  {
    path: '/ptms/log-testlog',
    component: Layout,
    hidden: true,
    permissions: ['pfms:log:list'],
    children: [
      {
        path: 'index',
        component: () => import('@/views/pfms/log/testlog'),
        name: 'TestLog',
        meta: { cache: false, title: '日志详情', activeMenu: '/pfms/log' }
      }
    ]
  },
  {
    path: '/pfms/protocol-field',
    component: Layout,
    hidden: true,
    permissions: ['pfms:protocol:list'],
    children: [
      {
        path: 'index/:id(\\d+)',
        component: () => import('@/views/pfms/protocol/field'),
        name: 'Field',
        meta: { title: '协议字段', activeMenu: '/pfms/protocol' }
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
