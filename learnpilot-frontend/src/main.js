import { createApp } from 'vue'        // Vue 核心
import { createPinia } from 'pinia'     // 状态管理
import ElementPlus from 'element-plus'  // UI 组件库
import 'element-plus/dist/index.css'    // Element Plus 样式
import './styles/global.css'            // 全局自定义样式
import App from './App.vue'             // 根组件
import router from './router'           // 路由配置

const app = createApp(App)   // 创建 Vue 应用
app.use(createPinia())       // 安装 Pinia（状态管理）
app.use(router)              // 安装路由
app.use(ElementPlus)         // 安装 Element Plus
app.mount('#app')            // 挂载到 #app