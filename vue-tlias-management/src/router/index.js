import { createRouter, createWebHistory } from 'vue-router'

import IndexView from '@/views/index/index.vue'
import ClazzView from '@/views/clazz/index.vue'
import DeptView from '@/views/dept/index.vue'
import EmpView from '@/views/emp/index.vue'
import LogView from '@/views/log/index.vue'
import StuView from '@/views/stu/index.vue'
import EmpReportView from '@/views/report/emp/index.vue'
import StuReportView from '@/views/report/stu/index.vue'
import LayoutView from '@/views/layout/index.vue'
import LoginView from '@/views/login/index.vue'
import {ElMessage} from "element-plus";

const router = createRouter({
    history: createWebHistory(import.meta.env.BASE_URL),
    routes: [
        {
            path: '/',
            name: '',
            component: LayoutView,
            redirect: '/index', //重定向
            children: [
                {path: 'index', name: 'index', component: IndexView},
                {path: 'clazz', name: 'clazz', component: ClazzView},
                {path: 'stu', name: 'stu', component: StuView},
                {path: 'dept', name: 'dept', component: DeptView},
                {path: 'emp', name: 'emp', component: EmpView},
                {path: 'log', name: 'log', component: LogView},
                {path: 'empReport', name: 'empReport', component: EmpReportView},
                {path: 'stuReport', name: 'stuReport', component: StuReportView},
            ]
        },
        {path: '/login', name: 'login', component: LoginView}
    ]
})


/**
 *
 * // 全局前置守卫
 * router.beforeEach((to, from, next) => {
 *     const loginUser = JSON.parse(localStorage.getItem('loginUser')); // 获取登录用户信息
 *
 *     // 如果用户已登录且访问的是登录页，则跳转到首页
 *     if (loginUser && loginUser.token && to.path === '/login') {
 *         ElMessage.warning('您已登录，正在跳转到首页...');
 *         next('/'); // 重定向到首页
 *         return;
 *     }
 *
 *     // 如果用户未登录且访问的不是登录页，则跳转到登录页
 *     if ((!loginUser || !loginUser.token) && to.path !== '/login') {
 *         ElMessage.warning('请先登录...');
 *         next('/login');
 *         return;
 *     }
 *
 *     // 其他情况正常放行
 *     next();
 * });
 *
 *
 *
 *
 *
 *
 *
 *
 *
 *
 *
 *
 *
 *
 *
**/
export default router
