<template>
  <div class="home-page">
    <header class="header">
      <div>
        <h2>LearnPilot</h2>
        <p>你的学习任务管理与刷题复盘系统</p >
      </div>
      <div class="user-area">
        <span>{{ userStore.userInfo?.username }}</span>
        <el-button @click="handleLogout">退出登录</el-button>
      </div>
    </header>
    <main class="content">
      <section class="welcome">
        <h1>欢迎回来，{{ userStore.userInfo?.username }}</h1>
        <p>今天继续推进你的学习闭环。</p >
      </section>
      <section class="stat-grid">
        <el-card class="stat-card">
          <p class="label">今日任务</p >
          <h2>{{ overview.todayTaskDone }} / {{ overview.todayTaskTotal }}</h2>
          <p class="desc">已完成 / 总任务</p >
        </el-card>
        <el-card class="stat-card">
          <p class="label">今日完成率</p >
          <h2>{{ doneRateText }}</h2>
          <p class="desc">任务执行效率</p >
        </el-card>
        <el-card class="stat-card">
          <p class="label">本周刷题</p >
          <h2>{{ overview.weekProblemCount }}</h2>
          <p class="desc">本周新增题目数</p >
        </el-card>
        <el-card class="stat-card">
          <p class="label">待复盘</p >
          <h2>{{ overview.pendingReviewCount }}</h2>
          <p class="desc">已经到时间的复盘</p >
        </el-card>
        <el-card class="stat-card">
          <p class="label">收藏题目</p >
          <h2>{{ overview.favoriteProblemCount }}</h2>
          <p class="desc">重点题目沉淀</p >
        </el-card>
        <el-card class="stat-card">
          <p class="label">需要复盘题目</p >
          <h2>{{ overview.needReviewProblemCount }}</h2>
          <p class="desc">Problem 状态为需要复盘</p >
        </el-card>
      </section>
      <section class="panel-grid">
        <el-card>
          <template #header>
            <div class="card-header">
              <span>算法标签统计</span>
              <el-button type="primary" link @click="loadDashboard">刷新</el-button>
            </div>
          </template>
          <el-table :data="tagStats" empty-text="暂无标签数据">
            <el-table-column prop="algorithmTag" label="算法标签" />
            <el-table-column prop="count" label="数量" width="100" />
          </el-table>
        </el-card>
        <el-card>
          <template #header>
            <div class="card-header">
              <span>系统状态</span>
            </div>
          </template>
          <div class="status-list">
            <div class="status-item">
              <span>后端接口</span>
              <el-tag type="success">已连接</el-tag>
            </div>
            <div class="status-item">
              <span>当前用户</span>
              <strong>{{ userStore.userInfo?.username }}</strong>
            </div>
            <div class="status-item">
              <span>Token 状态</span>
              <el-tag type="success">有效</el-tag>
            </div>
          </div>
        </el-card>
      </section>
    </main>
  </div>
</template>
<script setup>
import { computed, onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { useUserStore } from '../stores/user'
import { getOverviewApi, getTagStatsApi } from '../api/stat'
const router = useRouter()
const userStore = useUserStore()
const overview = reactive({
  todayTaskTotal: 0,
  todayTaskDone: 0,
  todayTaskDoneRate: 0,
  weekProblemCount: 0,
  pendingReviewCount: 0,
  favoriteProblemCount: 0,
  needReviewProblemCount: 0
})
const tagStats = ref([])
const doneRateText = computed(() => {
  const rate = overview.todayTaskDoneRate || 0
  return `${Math.round(rate * 100)}%`
})
onMounted(async () => {
  if (!userStore.userInfo) {
    await userStore.getProfile()
  }
  await loadDashboard()
})
const loadDashboard = async () => {
  try {
    const overviewData = await getOverviewApi()
    Object.assign(overview, overviewData)
    tagStats.value = await getTagStatsApi()
  } catch (error) {
    ElMessage.error('加载 Dashboard 数据失败')
  }
}
const handleLogout = () => {
  userStore.logout()
  router.push('/login')
}
</script>
<style scoped>
.home-page {
  min-height: 100vh;
  background: #f5f7fb;
}
.header {
  height: 72px;
  padding: 0 40px;
  background: #ffffff;
  display: flex;
  align-items: center;
  justify-content: space-between;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.04);
}
.header h2 {
  margin: 0;
  color: #1f2937;
}
.header p {
  margin: 4px 0 0;
  color: #6b7280;
  font-size: 14px;
}
.user-area {
  display: flex;
  align-items: center;
  gap: 16px;
}
.content {
  padding: 32px 40px;
}
.welcome {
  margin-bottom: 24px;
}
.welcome h1 {
  margin: 0;
  color: #111827;
  font-size: 28px;
}
.welcome p {
  margin: 8px 0 0;
  color: #6b7280;
}
.stat-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 18px;
  margin-bottom: 24px;
}
.stat-card {
  border-radius: 14px;
}
.stat-card .label {
  margin: 0;
  color: #6b7280;
  font-size: 14px;
}
.stat-card h2 {
  margin: 12px 0 8px;
  color: #111827;
  font-size: 34px;
}
.stat-card .desc {
  margin: 0;
  color: #9ca3af;
  font-size: 13px;
}
.panel-grid {
  display: grid;
  grid-template-columns: 2fr 1fr;
  gap: 18px;
}
.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}
.status-list {
  display: flex;
  flex-direction: column;
  gap: 18px;
}
.status-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  color: #374151;
}
@media (max-width: 900px) {
  .stat-grid {
    grid-template-columns: repeat(2, 1fr);
  }
  .panel-grid {
    grid-template-columns: 1fr;
  }
}
@media (max-width: 600px) {
  .header {
    padding: 0 20px;
  }
  .content {
    padding: 24px 20px;
  }
  .stat-grid {
    grid-template-columns: 1fr;
  }
}
</style>