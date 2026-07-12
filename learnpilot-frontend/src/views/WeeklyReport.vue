<template>
  <div class="page-container">
    <div class="page-header">
      <div>
        <div class="page-title">学习周报</div>
        <div class="page-subtitle">
          用一周的数据，看见你的学习节奏和薄弱点。
        </div>
      </div>

      <el-button type="primary" @click="loadReport">
        刷新周报
      </el-button>
    </div>

    <el-row :gutter="20">
      <el-col :span="8">
        <el-card class="card-panel stat-card">
          <div class="stat-label">本周完成任务</div>
          <div class="stat-value">{{ report.taskCompletedCount || 0 }}</div>
        </el-card>
      </el-col>

      <el-col :span="8">
        <el-card class="card-panel stat-card">
          <div class="stat-label">本周刷题数量</div>
          <div class="stat-value">{{ report.problemCount || 0 }}</div>
        </el-card>
      </el-col>

      <el-col :span="8">
        <el-card class="card-panel stat-card">
          <div class="stat-label">本周复盘次数</div>
          <div class="stat-value">{{ report.reviewCount || 0 }}</div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="20" class="section-row">
      <el-col :span="12">
        <el-card class="card-panel" v-loading="loading">
          <template #header>
            <div class="card-title">高频标签</div>
          </template>

          <div v-if="report.topTags && report.topTags.length">
            <div
              v-for="item in report.topTags"
              :key="item.tag"
              class="tag-item"
            >
              <span>{{ item.tag }}</span>
              <el-tag type="primary">{{ item.count }} 题</el-tag>
            </div>
          </div>

          <el-empty v-else description="本周暂无标签数据" />
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card class="card-panel" v-loading="loading">
          <template #header>
              <div class="card-title">错因类型分布</div>
          </template>
            <div v-if="report.topErrorTypes && report.topErrorTypes.length">
              <div
                v-for="item in report.topErrorTypes"
                :key="item.errorType"
                class="tag-item"
              >
                <span>{{ item.errorType }}</span>
                <el-tag type="danger">{{ item.count }} 次</el-tag>
              </div>
            </div>
            <el-empty v-else description="本周暂无错因类型数据" />
        </el-card>
      </el-col>

      <el-col :span="12">
        <el-card class="card-panel" v-loading="loading">
          <template #header>
            <div class="card-title">薄弱题目</div>
          </template>

          <div v-if="report.weakProblems && report.weakProblems.length">
            <div
              v-for="item in report.weakProblems"
              :key="item.id"
              class="weak-item"
            >
              <div class="weak-title">{{ item.title }}</div>

              <div class="weak-meta">
                <el-tag :type="getDifficultyType(item.difficulty)">
                  {{ getDifficultyText(item.difficulty) }}
                </el-tag>

                <el-tag type="warning">
                  {{ item.tag || '未分类' }}
                </el-tag>
              </div>

              <div class="weak-reason">
                错因：{{ item.errorReason || '暂未记录错因' }}
              </div>
            </div>
          </div>

          <el-empty v-else description="本周暂无薄弱题目" />
        </el-card>
      </el-col>
    </el-row>

    <el-card class="card-panel section-row suggestion-card" v-loading="loading">
      <template #header>
        <div class="card-title">下周学习建议</div>
      </template>

      <div class="suggestion-text">
        {{ report.suggestion || '暂无建议，请先积累一些学习数据。' }}
      </div>
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { getWeeklyReportApi } from '../api/report'

const loading = ref(false)

const report = ref({
  taskCompletedCount: 0,
  problemCount: 0,
  reviewCount: 0,
  topTags: [],
  topErrorTypes:[],
  weakProblems: [],
  suggestion: ''
})

const loadReport = async () => {
  loading.value = true

  try {
    const res = await getWeeklyReportApi()
    if (res) {
      report.value = res  // 只有成功才更新
    } else {
      ElMessage.warning('暂无周报数据')  // 明确提示
    }
  } catch (error) {
    ElMessage.error('加载学习周报失败')
    // report.value 保持初始值，但用户知道是加载失败
  } finally {
    loading.value = false
  }
}

const getDifficultyType = (difficulty) => {
  const map = {
    easy: 'success',
    medium: 'warning',
    hard: 'danger'
  }

  return map[difficulty] || 'info'
}

const getDifficultyText = (difficulty) => {
  const map = {
    easy: '简单',
    medium: '中等',
    hard: '困难'
  }

  return map[difficulty] || difficulty || '未知'
}

onMounted(() => {
  loadReport()
})
</script>

<style scoped>
.section-row {
  margin-top: 20px;
  row-gap: 20px;
}

.stat-card {
  text-align: center;
  padding: 12px 0;
}

.stat-label {
  font-size: 14px;
  color: #6b7280;
}

.stat-value {
  margin-top: 10px;
  font-size: 36px;
  font-weight: 800;
  color: #111827;
}

.card-title {
  font-size: 16px;
  font-weight: 700;
  color: #111827;
}

.tag-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 10px 0;
  border-bottom: 1px solid #f3f4f6;
}

.weak-item {
  padding: 12px 0;
  border-bottom: 1px solid #f3f4f6;
}

.weak-title {
  font-weight: 700;
  color: #111827;
  margin-bottom: 8px;
}

.weak-meta {
  display: flex;
  gap: 8px;
  margin-bottom: 8px;
}

.weak-reason {
  font-size: 14px;
  color: #6b7280;
}

.suggestion-card {
  margin-bottom: 24px;
}

.suggestion-text {
  font-size: 16px;
  line-height: 1.8;
  color: #374151;
}
</style>
