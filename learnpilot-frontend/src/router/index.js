import { createRouter, createWebHistory } from 'vue-router'

import Login from '../views/Login.vue'
import Register from '../views/Register.vue'
import Layout from '../views/Layout.vue'
import Dashboard from '../views/Dashboard.vue'
import Plan from '../views/Plan.vue'
import Task from '../views/Task.vue'
import Problem from '../views/Problem.vue'
import Review from '../views/Review.vue'
import WeeklyReport from '../views/WeeklyReport.vue'
import AiSettings from '../views/AiSettings.vue'
import VipPayment from '../views/VipPayment.vue'

const routes = [
  {
    path: '/',
    redirect: () => {
      const token = localStorage.getItem('token')
      return token ? '/dashboard' : '/login'
    }
  },
  {
    path: '/login',
    component: Login
  },
  {
    path: '/register',
    component: Register
  },
  {
    path: '/',
    component: Layout,
    children: [
      {
        path: 'dashboard',
        component: Dashboard
      },
      {
        path: 'plans',
        component: Plan
      },
      {
        path: 'tasks',
        component: Task
      },
      {
        path: 'problems',
        component: Problem
      },
      {
        path: 'reviews',
        component: Review
      },
      {
        path: 'weekly',
        component: WeeklyReport
      },
      {
        path: 'ai-settings',
        component: AiSettings
      },
      {
        path: 'vip-payment',
        component: VipPayment
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to, from, next) => {
  const token = localStorage.getItem('token')

  const whiteList = ['/login', '/register']

  if (whiteList.includes(to.path)) {
    next()
    return
  }

  if (!token) {
    next('/login')
    return
  }

  next()
})

export default router
