<template>
  <div class="dashboard-page">
    <div class="page-header dashboard-hero">
      <div>
        <div class="hero-kicker">MISSION DASHBOARD / LEARNING SIGNALS</div>
        <div class="page-title">学习仪表盘</div>
        <div class="page-subtitle">用数据看见学习状态，而不是靠感觉判断努力。</div>
      </div>
      <div class="hero-meta">
        <span>SCENE NO. 03</span>
        <strong>{{ formatRate(overview.todayTaskDoneRate) }}</strong>
        <span>TODAY COMPLETION</span>
      </div>
    </div>
    <el-card class="review-reminder" v-loading="reviewLoading">
      <div class="reminder-content">
        <div>
          <div class="reminder-title">📋 今日复盘提醒</div>
          <div v-if="todayReviews.length > 0" class="reminder-desc">
            当前有
            <strong>{{ todayReviews.length }}</strong>
            道题需要复盘
            <span v-if="getOverdueCount() > 0">
              ，其中
              <strong>{{ getOverdueCount() }}</strong>
              道已经延期
            </span>
          </div>
          <div v-else class="reminder-desc">
            今天暂无待复盘题目，继续保持 👍
          </div>
        </div>
        <el-button
          v-if="todayReviews.length > 0"
          type="primary"
          @click="goReviewPage"
        >
          去复盘
        </el-button>
      </div>
    </el-card>
    <!-- 薄弱点提示卡片 -->
    <el-card class="weak-card" v-loading="weakLoading">
      <div class="weak-content">
        <div>
          <div class="weak-title">📊 薄弱点提示</div>
          <div v-if="getTopErrorType()" class="weak-desc">
            本周主要错因：
            <el-tag type="danger">{{ getTopErrorType().errorType }}</el-tag>
            <span class="weak-count">出现 {{ getTopErrorType().count }} 次</span>
          </div>
          <div v-else class="weak-desc">当前暂无明显薄弱点。</div>
          <div class="weak-suggestion">{{ getWeakSuggestion() }}</div>
          <div class="weak-review">
            当前待复盘：<strong>{{ todayReviews.length }}</strong> 道
          </div>
        </div>
        <el-button type="primary" plain @click="goTodayReview">去处理</el-button>
      </div>
    </el-card>

    <el-row :gutter="16" class="stat-row">
      <el-col :xs="24" :sm="12" :md="8" :lg="4">
        <el-card shadow="never" class="stat-card">
          <div class="stat-title">今日任务</div>
          <div class="stat-value">{{ overview.todayTaskTotal || 0 }}</div>
        </el-card>
      </el-col>

      <el-col :xs="24" :sm="12" :md="8" :lg="4">
        <el-card shadow="never" class="stat-card">
          <div class="stat-title">今日完成</div>
          <div class="stat-value">{{ overview.todayTaskDone || 0 }}</div>
        </el-card>
      </el-col>

      <el-col :xs="24" :sm="12" :md="8" :lg="4">
        <el-card shadow="never" class="stat-card">
          <div class="stat-title">完成率</div>
          <div class="stat-value">
            {{ formatRate(overview.todayTaskDoneRate) }}
          </div>
        </el-card>
      </el-col>

      <el-col :xs="24" :sm="12" :md="8" :lg="4">
        <el-card shadow="never" class="stat-card">
          <div class="stat-title">本周刷题</div>
          <div class="stat-value">{{ overview.weekProblemCount || 0 }}</div>
        </el-card>
      </el-col>

      <el-col :xs="24" :sm="12" :md="8" :lg="4">
        <el-card shadow="never" class="stat-card">
          <div class="stat-title">待复盘</div>
          <div class="stat-value danger">{{ overview.pendingReviewCount || 0 }}</div>
        </el-card>
      </el-col>

      <el-col :xs="24" :sm="12" :md="8" :lg="4">
        <el-card shadow="never" class="stat-card">
          <div class="stat-title">收藏题目</div>
          <div class="stat-value">{{ overview.favoriteProblemCount || 0 }}</div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="16" class="chart-row">
      <el-col :xs="24" :md="12">
        <el-card shadow="never" class="chart-card">
          <template #header>
            <span>任务状态分布</span>
          </template>
          <div ref="taskStatusChartRef" class="chart"></div>
        </el-card>
      </el-col>

      <el-col :xs="24" :md="12">
        <el-card shadow="never" class="chart-card">
          <template #header>
            <span>题目难度分布</span>
          </template>
          <div ref="difficultyChartRef" class="chart"></div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="16" class="chart-row">
      <el-col :xs="24" :md="12">
        <el-card shadow="never" class="chart-card">
          <template #header>
            <span>题目状态分布</span>
          </template>
          <div ref="problemStatusChartRef" class="chart"></div>
        </el-card>
      </el-col>

      <el-col :xs="24" :md="12">
        <el-card shadow="never" class="chart-card">
          <template #header>
            <span>算法标签统计</span>
          </template>
          <div ref="tagChartRef" class="chart"></div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import { nextTick, onBeforeUnmount, onMounted, reactive, ref } from 'vue'
import { ElMessage } from 'element-plus'
import * as echarts from 'echarts'
import {useRouter} from 'vue-router'
import {getTodayReviewsApi} from '../api/review'
import {
  getOverviewApi,
  getTagStatsApi,
  getTaskStatusStatsApi,
  getProblemStatusStatsApi,
  getProblemDifficultyStatsApi
} from '../api/stat'
import { getWeeklyReportApi } from '../api/report'

const overview = reactive({
  todayTaskTotal: 0,
  todayTaskDone: 0,
  todayTaskDoneRate: 0,
  weekProblemCount: 0,
  pendingReviewCount: 0,
  favoriteProblemCount: 0,
  needReviewProblemCount: 0
})
const router=useRouter()
const todayReviews=ref([])
const reviewLoading=ref(false)

const taskStatusChartRef = ref(null)
const difficultyChartRef = ref(null)
const problemStatusChartRef = ref(null)
const tagChartRef = ref(null)

const weakLoading = ref(false)
const weeklyReport = ref({
  topErrorTypes: [],
  suggestion: ''
})

let taskStatusChart = null
let difficultyChart = null
let problemStatusChart = null
let tagChart = null

const chartColors = ['#93c5fd', '#5eead4', '#fbbf24', '#fca5a5', '#c4b5fd', '#f9a8d4']
const chartTextStyle = { color: 'rgba(238, 246, 255, 0.72)' }
const chartTitleStyle = {
  color: 'rgba(248, 251, 255, 0.9)',
  fontSize: 14,
  fontWeight: 600
}
const chartLegendStyle = {
  bottom: 0,
  textStyle: chartTextStyle
}

const loadWeakPoint = async () => {
  weakLoading.value = true
  try {
    const res = await getWeeklyReportApi()
    weeklyReport.value = res || { topErrorTypes: [], suggestion: '' }
  } finally {
    weakLoading.value = false
  }
}
const getTopErrorType = () => {
  const list = weeklyReport.value.topErrorTypes || []
  return list.length ? list[0] : null
}

const getWeakSuggestion = () => {
  const top = getTopErrorType()
  if (!top) return '当前暂无明显薄弱点，继续积累刷题和复盘数据。'
  
  const map = {
    '审题错误': '今天做题前先标出输入范围、输出要求和隐藏条件，不要急着写代码。',
    '思路错误': '今天优先复盘题目的核心思路，先说清为什么这样做，再写代码。',
    '状态定义错误': '今天优先复盘 DP 状态定义，先写清 dp 数组含义、状态来源和转移方向。',
    '边界条件错误': '今天重点检查初始化、数组边界、空输入和极端样例。',
    '代码实现错误': '今天减少盲写，先写伪代码，再翻译成 Java 实现。',
    '时间复杂度错误': '今天做题前先估算复杂度，确认算法能过数据范围。',
    '记忆不熟': '今天优先复盘模板和基础模型，先保证能独立复现。'
  }
  return map[top.errorType] || '建议今天优先处理高频错因相关题目。'
}

const loadTodayReviews = async () => {
  reviewLoading.value = true
  try {
    const res = await getTodayReviewsApi()
    todayReviews.value = res|| []
  } finally {
    reviewLoading.value = false
  }
}
// 计算延期数量
const getOverdueCount = () => {
  const today = new Date().toISOString().slice(0, 10)
  return todayReviews.value.filter(item => {
    const date = item.nextReviewDate || item.reviewDate
    return date && date < today
  }).length
}


const goReviewPage=()=>{
  router.push('/reviews?mode=today')
}

const goTodayReview=()=>{
  router.push('/reviews?mode=today')
}

onMounted(async () => {
  await loadDashboardData()
  await loadTodayReviews()
  await loadWeakPoint()
  window.addEventListener('resize', resizeCharts)
})

onBeforeUnmount(() => {
  window.removeEventListener('resize', resizeCharts)

  taskStatusChart?.dispose()
  difficultyChart?.dispose()
  problemStatusChart?.dispose()
  tagChart?.dispose()
})

async function loadDashboardData() {
  try {
    const [
      overviewRes,
      taskStatusRes,
      problemStatusRes,
      difficultyRes,
      tagRes
    ] = await Promise.all([
      getOverviewApi(),
      getTaskStatusStatsApi(),
      getProblemStatusStatsApi(),
      getProblemDifficultyStatsApi(),
      getTagStatsApi()
    ])

    Object.assign(overview, overviewRes || {})

    await nextTick()

    renderTaskStatusChart(taskStatusRes || [])
    renderProblemStatusChart(problemStatusRes || [])
    renderDifficultyChart(difficultyRes || [])
    renderTagChart(tagRes || [])
  } catch (error) {
    console.error(error)
    ElMessage.error('Dashboard 数据加载失败')
  }
}

function renderTaskStatusChart(data) {
  taskStatusChart = echarts.init(taskStatusChartRef.value)
  taskStatusChart.setOption({
    color: chartColors,
    title: {
      text: '任务状态分布',
      left: 'center',
      textStyle: chartTitleStyle
    },
    tooltip: {
      trigger: 'item'
    },
    legend: chartLegendStyle,
    series: [
      {
        name: '任务状态',
        type: 'pie',
        radius: ['45%', '70%'],
        center: ['50%', '45%'],
        data: normalizeStatusData(data, {
          0: '未完成',
          1: '已完成',
          2: '已延期'
        })
      }
    ]
  })
}

function renderProblemStatusChart(data) {
  problemStatusChart = echarts.init(problemStatusChartRef.value)

  problemStatusChart.setOption({
    color: chartColors,
    title: { text: '题目状态分布', left: 'center', textStyle: chartTitleStyle },
    tooltip: {
      trigger: 'item'
    },
    legend: chartLegendStyle,
    series: [
      {
        name: '题目状态',
        type: 'pie',
        radius: ['45%', '70%'],
        center: ['50%', '45%'],
        data: normalizeStatusData(data, {
          0: '未通过',
          1: '已通过',
          2: '需要复盘'
        })
      }
    ]
  })
}

function renderDifficultyChart(data) {
  difficultyChart = echarts.init(difficultyChartRef.value)
  difficultyChart.setOption({
    color: chartColors,
    title: { text: '题目难度分布', left: 'center', textStyle: chartTitleStyle },
    tooltip: { trigger: 'axis' },
    xAxis: {
      type: 'category',
      data: normalizeDifficultyData(data).map(item => item.name),
      axisLine: { lineStyle: { color: 'rgba(238, 246, 255, 0.2)' } },
      axisLabel: chartTextStyle
    },
    yAxis: {
      type: 'value',
      minInterval: 1,
      splitLine: { lineStyle: { color: 'rgba(238, 246, 255, 0.08)' } },
      axisLabel: chartTextStyle
    },
    series: [{
      type: 'bar',
      data: normalizeDifficultyData(data).map(item => item.value),
      itemStyle: {
        borderRadius: [8, 8, 0, 0],
        color: '#93c5fd'
      }
    }]
  })
}

function renderTagChart(data) {
  tagChart = echarts.init(tagChartRef.value)

  const normalizedData = normalizeTagData(data)

  tagChart.setOption({
    color: chartColors,
    title: { text: '算法标签统计', left: 'center', textStyle: chartTitleStyle },
    tooltip: {
      trigger: 'axis'
    },
    xAxis: {
      type: 'category',
      data: normalizedData.map(item => item.name),
      axisLabel: {
        interval: 0,
        rotate: 30,
        color: chartTextStyle.color
      },
      axisLine: { lineStyle: { color: 'rgba(238, 246, 255, 0.2)' } }
    },
    yAxis: {
      type: 'value',
      minInterval: 1,
      splitLine: { lineStyle: { color: 'rgba(238, 246, 255, 0.08)' } },
      axisLabel: chartTextStyle
    },
    series: [
      {
        name: '题目数量',
        type: 'bar',
        data: normalizedData.map(item => item.value),
        itemStyle: {
          borderRadius: [8, 8, 0, 0],
          color: '#5eead4'
        }
      }
    ]
  })
}

function normalizeStatusData(data, statusMap) {
  return data.map(item => {
    const status = item.status ?? item.name
    const count = item.count ?? item.value ?? 0

    return {
      name: statusMap[status] || String(status),
      value: count
    }
  })
}

function normalizeDifficultyData(data) {
  const difficultyMap = {
    easy: '简单',
    medium: '中等',
    hard: '困难'
  }

  return data.map(item => {
    const difficulty = item.difficulty ?? item.name
    const count = item.count ?? item.value ?? 0

    return {
      name: difficultyMap[difficulty] || String(difficulty),
      value: count
    }
  })
}

function normalizeTagData(data) {
  return data.map(item => {
    const tag = item.algorithmTag ?? item.tag ?? item.name
    const count = item.count ?? item.value ?? 0

    return {
      name: tag || '未分类',
      value: count
    }
  })
}

function resizeCharts() {
  taskStatusChart?.resize()
  difficultyChart?.resize()
  problemStatusChart?.resize()
  tagChart?.resize()
}

function formatRate(rate) {
  if (rate === null || rate === undefined) {
    return '0%'
  }

  return `${Math.round(rate * 100)}%`
}
</script>

<style scoped>
.dashboard-page {
  position: relative;
  padding: 28px;
  max-width: 1480px;
  margin: 0 auto;
  color: #eef6ff;
  font-family:
    Inter,
    "HarmonyOS Sans SC",
    "MiSans",
    "PingFang SC",
    "Microsoft YaHei",
    sans-serif;
}

.dashboard-page::before {
  content: "";
  position: absolute;
  inset: 18px 18px auto;
  height: 260px;
  border-radius: 28px;
  background:
    radial-gradient(circle at 30% 20%, rgba(147, 197, 253, 0.18), transparent 34%),
    linear-gradient(135deg, rgba(5, 12, 25, 0.72), rgba(5, 12, 25, 0.28));
  pointer-events: none;
}

.dashboard-page > * {
  position: relative;
  z-index: 1;
}

.dashboard-hero {
  min-height: 178px;
  align-items: center;
  margin-bottom: 20px;
  padding: 30px;
  border: 1px solid rgba(198, 218, 244, 0.16);
  border-radius: 28px;
  background:
    linear-gradient(90deg, rgba(5, 12, 25, 0.78), rgba(5, 12, 25, 0.34)),
    radial-gradient(circle at 72% 20%, rgba(255, 181, 116, 0.12), transparent 32%);
  box-shadow:
    0 32px 90px rgba(0, 0, 0, 0.24),
    inset 0 1px 0 rgba(255, 255, 255, 0.08);
  backdrop-filter: blur(18px);
}

.hero-kicker {
  margin-bottom: 12px;
  color: rgba(255, 217, 168, 0.72);
  font-family: "Courier New", Consolas, monospace;
  font-size: 10px;
  letter-spacing: 0.2em;
}

.page-title {
  color: rgba(248, 251, 255, 0.96);
  font-family:
    "Bodoni 72",
    Didot,
    "Baskerville",
    Georgia,
    "HarmonyOS Sans SC",
    serif;
  font-size: clamp(28px, 3vw, 42px);
  font-weight: 500;
  letter-spacing: 0.01em;
  text-shadow: 0 0 36px rgba(147, 197, 253, 0.18);
}

.page-subtitle {
  margin-top: 10px;
  color: rgba(238, 246, 255, 0.66);
  font-size: 15px;
  line-height: 1.7;
}

.hero-meta {
  display: grid;
  min-width: 170px;
  justify-items: end;
  gap: 8px;
  color: rgba(238, 246, 255, 0.55);
  font-family: "Courier New", Consolas, monospace;
  font-size: 10px;
  letter-spacing: 0.14em;
  text-align: right;
}

.hero-meta strong {
  color: #f8fbff;
  font-family:
    "Bodoni 72",
    Didot,
    Georgia,
    serif;
  font-size: 42px;
  font-weight: 400;
  letter-spacing: 0;
}

.review-reminder,
.weak-card,
.stat-card,
.chart-card {
  overflow: hidden;
  border: 1px solid rgba(198, 218, 244, 0.14);
  border-radius: 22px;
  background: linear-gradient(180deg, rgba(8, 16, 32, 0.72), rgba(8, 16, 32, 0.5));
  box-shadow:
    0 24px 70px rgba(0, 0, 0, 0.18),
    inset 0 1px 0 rgba(255, 255, 255, 0.06);
  backdrop-filter: blur(18px);
}

:deep(.el-card__body),
:deep(.el-card__header) {
  background: transparent;
}

:deep(.el-card__header) {
  border-bottom: 1px solid rgba(198, 218, 244, 0.1);
  color: rgba(248, 251, 255, 0.9);
  font-weight: 800;
}

.review-reminder {
  margin-bottom: 16px;
  border-left: 1px solid rgba(248, 113, 113, 0.38);
}

.weak-card {
  margin-bottom: 24px;
  border-left: 1px solid rgba(251, 191, 36, 0.42);
}

.reminder-content,
.weak-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 20px;
}

.reminder-title,
.weak-title {
  color: rgba(248, 251, 255, 0.92);
  font-size: 18px;
  font-weight: 800;
}

.reminder-desc,
.weak-desc,
.weak-suggestion,
.weak-review {
  color: rgba(238, 246, 255, 0.66);
}

.reminder-desc {
  margin-top: 8px;
  font-size: 15px;
}

.reminder-desc strong,
.weak-review strong {
  color: #fca5a5;
  font-size: 20px;
  font-weight: 900;
}

.weak-desc {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-top: 10px;
  font-size: 15px;
}

.weak-count {
  color: rgba(238, 246, 255, 0.5);
  font-size: 14px;
  font-weight: 500;
}

.weak-suggestion {
  margin-top: 12px;
  font-size: 15px;
  line-height: 1.7;
  font-weight: 500;
}

.weak-review {
  margin-top: 8px;
  font-size: 15px;
}

:deep(.el-tag) {
  border-color: rgba(248, 113, 113, 0.22);
  border-radius: 999px;
  background: rgba(127, 29, 29, 0.3);
  color: #fecaca;
}

:deep(.el-button) {
  border-radius: 999px;
  font-weight: 800;
}

:deep(.el-button--primary) {
  border: none;
  background: #f5f8ff;
  color: #0f172a;
  box-shadow: 0 14px 34px rgba(210, 229, 255, 0.16);
}

:deep(.el-button--primary.is-plain) {
  border: 1px solid rgba(147, 197, 253, 0.32);
  background: rgba(147, 197, 253, 0.12);
  color: #dbeafe;
  box-shadow: none;
}

.stat-row,
.chart-row {
  margin-bottom: 24px;
}

.stat-card {
  min-height: 120px;
}

.stat-card :deep(.el-card__body) {
  padding: 22px;
}

.stat-title {
  color: rgba(238, 246, 255, 0.54);
  font-family: "Courier New", Consolas, monospace;
  font-size: 11px;
  font-weight: 700;
  letter-spacing: 0.14em;
  text-transform: uppercase;
}

.stat-value {
  margin-top: 12px;
  color: rgba(248, 251, 255, 0.96);
  font-family:
    "Bodoni 72",
    Didot,
    Georgia,
    serif;
  font-size: 38px;
  font-weight: 500;
  text-shadow: 0 0 24px rgba(147, 197, 253, 0.16);
}

.stat-value.danger {
  color: #fca5a5;
}

.chart {
  width: 100%;
  height: 320px;
}

@media (max-width: 900px) {
  .dashboard-hero,
  .reminder-content,
  .weak-content {
    align-items: flex-start;
    flex-direction: column;
  }

  .hero-meta {
    justify-items: start;
    text-align: left;
  }
}

@media (max-width: 768px) {
  .dashboard-page {
    padding: 18px;
  }

  .dashboard-page::before {
    inset: 10px 10px auto;
  }

  .dashboard-hero {
    padding: 24px;
  }

  .chart {
    height: 280px;
  }
}
</style>

