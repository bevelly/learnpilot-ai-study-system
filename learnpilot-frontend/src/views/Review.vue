<template>
  <div class="page-container">
    <div class="page-header">
      <div>
        <div class="page-title">错题复盘</div>
        <div class="page-subtitle">真正掌握一道题，靠的是间隔重复和主动回忆。</div>
      </div>
      <el-button type="primary" @click="openCreateDialog">新增复盘</el-button>
    </div>

    <!-- 筛选按钮 -->
    <el-card class="card-panel filter-card">
      <div class="filter-row">
        <el-button 
          :type="listMode === 'all' ? 'primary' : 'default'" 
          @click="handleAllReviews"
        >
          全部复盘
        </el-button>
        <el-button 
          :type="listMode === 'today' ? 'primary' : 'default'" 
          @click="handleTodayReviews"
        >
          今日复盘
        </el-button>
        <el-alert
          v-if="route.query.problemId"
          :title="`正在为「${route.query.problemTitle || '当前题目'}」创建复盘记录`"
          type="success" show-icon :closable="false" class="link-alert"
        />
      </div>
    </el-card>

    <!-- 表格卡片 -->
    <el-card class="card-panel">
      <el-table v-loading="loading" :data="reviewList" border style="width: 100%">
        <el-table-column prop="problemTitle" label="题目名称" min-width="170">
          <template #default="{ row }">
            {{ row.problemTitle || row.title || '未关联题目' }}
          </template>
        </el-table-column>
        <el-table-column prop="nextReviewTime" label="复盘日期" width="130">
          <template #default="{ row }">
            {{ formatDate(row.nextReviewTime) }}
          </template>
        </el-table-column>
        <el-table-column prop="reviewCount" label="复盘次数" width="100">
          <template #default="{ row }">{{ row.reviewCount || 0 }}</template>
        </el-table-column>
        <el-table-column prop="masteryLevel" label="掌握程度" width="150">
          <template #default="{ row }">
            <el-tag :type="getMasteryType(row.masteryLevel)">
              {{ getMasteryText(row.masteryLevel) }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="status" label="状态" width="110">
          <template #default="{ row }">
            <el-tag :type="getStatusType(row.status)">{{ getStatusText(row.status) }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="nextReviewTime" label="下次复盘" width="130">
          <template #default="{ row }">{{ formatDate(row.nextReviewTime) }}</template>
        </el-table-column>
        <el-table-column label="操作" width="280" fixed="right">
          <template #default="{ row }">
            <el-button size="small" type="success" :disabled="row.status === 1" @click="openFinishDialog(row)">完成复盘</el-button>
            <el-button size="small" @click="openEditDialog(row)">编辑</el-button>
            <el-button size="small" type="danger" @click="handleDelete(row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <!-- 分页：只在全部模式显示 -->
      <div v-if="listMode === 'all'" class="pagination-wrapper">
        <el-pagination
          v-model:current-page="page"
          v-model:page-size="pageSize"
          :page-sizes="[10, 20, 50]"
          :total="total"
          layout="total, sizes, prev, pager, next, jumper"
          @size-change="handleSizeChange"
          @current-change="handlePageChange"
        />
      </div>

      <el-empty v-if="!loading && reviewList.length === 0" description="暂无复盘记录" />
    </el-card>

    <!-- 新增/编辑弹窗 -->
    <el-dialog
      v-model="dialogVisible"
      :title="isEdit ? '编辑复盘记录' : '新增复盘记录'"
      width="620px"
      destroy-on-close
      @close="handleDialogCancel"
    >
      <el-form
        ref="reviewFormRef"
        :model="reviewForm"
        :rules="rules"
        label-width="100px"
      >
        <el-form-item label="关联题目" prop="problemId">
          <el-select
            v-model="reviewForm.problemId"
            placeholder="请选择要复盘的题目"
            filterable
            style="width: 100%"
          >
            <el-option
              v-for="problem in problemOptions"
              :key="problem.id"
              :label="problem.title"
              :value="problem.id"
            >
              <div class="problem-option">
                <span>{{ problem.title }}</span>
                <span class="problem-meta">
                  {{ getDifficultyText(problem.difficulty) }}
                  <template v-if="problem.algorithmTag">
                    · {{ problem.algorithmTag }}
                  </template>
                </span>
              </div>
            </el-option>
          </el-select>
        </el-form-item>

        <el-form-item label="复盘日期" prop="nextReviewTime">
          <el-date-picker
            v-model="reviewForm.nextReviewTime"
            type="date"
            value-format="YYYY-MM-DD"
            placeholder="选择复盘日期"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="掌握程度" prop="masteryLevel">
          <el-select
            v-model="reviewForm.masteryLevel"
            placeholder="请选择掌握程度"
            style="width: 100%"
          >
            <el-option label="1 - 完全不会" :value="1" />
            <el-option label="2 - 看懂但不会写" :value="2" />
            <el-option label="3 - 能复现" :value="3" />
            <el-option label="4 - 能独立写" :value="4" />
            <el-option label="5 - 能举一反三" :value="5" />
          </el-select>
        </el-form-item>

        <el-form-item label="状态" prop="status">
          <el-select
            v-model="reviewForm.status"
            placeholder="请选择状态"
            style="width: 100%"
          >
            <el-option label="待复盘" :value="0" />
            <el-option label="已完成" :value="1" />
          </el-select>
        </el-form-item>

        <el-form-item label="复盘笔记" prop="reviewContent">
          <el-input
            v-model="reviewForm.reviewContent"
            type="textarea"
            :rows="5"
            placeholder="这次复盘发现了什么？哪里还卡？下次要重点看什么？"
          />
        </el-form-item>
      </el-form>

      <template #footer>
        <el-button @click="handleDialogCancel">取消</el-button>
        <el-button type="primary" :loading="submitLoading" @click="handleSubmit">保存</el-button>
      </template>
    </el-dialog>

    <!-- 完成复盘弹窗 -->
    <el-dialog
      v-model="finishDialogVisible"
      title="完成复盘"
      width="560px"
      destroy-on-close
    >
      <el-form
        ref="finishFormRef"
        :model="finishForm"
        :rules="finishRules"
        label-width="100px"
      >
        <el-form-item label="掌握程度" prop="masteryLevel">
          <el-select
            v-model="finishForm.masteryLevel"
            placeholder="请选择本次掌握程度"
            style="width: 100%"
          >
            <el-option label="1 - 完全不会：明天再来" :value="1" />
            <el-option label="2 - 看懂但不会写：2 天后" :value="2" />
            <el-option label="3 - 能复现：4 天后" :value="3" />
            <el-option label="4 - 能独立写：7 天后" :value="4" />
            <el-option label="5 - 能举一反三：14 天后" :value="5" />
          </el-select>
        </el-form-item>

        <el-form-item label="复盘笔记" prop="reviewContent">
          <el-input
            v-model="finishForm.reviewContent"
            type="textarea"
            :rows="5"
            placeholder="这次是否真的会了？是否能不看答案独立写？"
          />
        </el-form-item>
      </el-form>

      <template #footer>
        <el-button @click="finishDialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="finishLoading" @click="handleFinishSubmit">确认完成</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { useRoute, useRouter } from 'vue-router'
import {
  createReviewApi,
  getReviewListApi,
  getTodayReviewsApi,
  updateReviewApi,
  finishReviewApi,
  deleteReviewApi
} from '../api/review'
import { getProblemListApi } from '../api/problem'

const route = useRoute()
const router = useRouter()

const listMode = ref('all')
const page = ref(1)
const pageSize = ref(10)
const total = ref(0)

const loading = ref(false)
const submitLoading = ref(false)
const finishLoading = ref(false)

const problemOptions = ref([])
const dialogVisible = ref(false)
const finishDialogVisible = ref(false)

const isEdit = ref(false)
const currentReviewId = ref(null)

const reviewFormRef = ref(null)
const finishFormRef = ref(null)

const reviewList = ref([])

// ========== 今日复盘列表 ==========
const loadTodayReviewList = async () => {
  loading.value = true
  try {
    const res = await getTodayReviewsApi()
    reviewList.value = Array.isArray(res) ? res : []
    total.value = reviewList.value.length
  } catch (error) {
    console.error(error)
    ElMessage.error('今日复盘加载失败')
  } finally {
    loading.value = false
  }
}

// ========== 全部复盘列表 ==========
async function loadReviewList() {
  loading.value = true
  try {
    const res = await getReviewListApi({
      page: page.value,
      pageSize: pageSize.value
    })
    reviewList.value = res.records || []
    total.value = res.total || 0
  } catch (error) {
    console.error(error)
    ElMessage.error('复盘列表加载失败')
  } finally {
    loading.value = false
  }
}

// ========== 统一刷新 ==========
const refreshCurrentList = () => {
  if (listMode.value === 'today') {
    loadTodayReviewList()
  } else {
    loadReviewList()
  }
}

// ========== 切换方法 ==========
const handleAllReviews = () => {
  listMode.value = 'all'
  page.value = 1
  loadReviewList()
}

const handleTodayReviews = () => {
  listMode.value = 'today'
  loadTodayReviewList()
}

// ========== 生命周期 ==========
onMounted(async () => {
  await loadProblemOptions()

  if (route.query.mode === 'today') {
    listMode.value = 'today'
    await loadTodayReviewList()
  } else {
    await loadReviewList()
  }

  if (route.query.problemId) {
    openCreateDialogFromProblem()
  }
})

// ========== 表单和数据 ==========
const reviewForm = reactive({
  problemId: null,
  nextReviewTime: '',
  masteryLevel: 1,
  status: 0,
  reviewContent: ''
})

const finishForm = reactive({
  masteryLevel: 3,
  reviewContent: ''
})

const rules = {
  problemId: [{ required: true, message: '请选择关联题目', trigger: 'change' }],
  nextReviewTime: [{ required: true, message: '请选择复盘日期', trigger: 'change' }],
  masteryLevel: [{ required: true, message: '请选择掌握程度', trigger: 'change' }],
  status: [{ required: true, message: '请选择状态', trigger: 'change' }]
}

const finishRules = {
  masteryLevel: [{ required: true, message: '请选择掌握程度', trigger: 'change' }]
}

// ========== 加载题目选项 ==========
async function loadProblemOptions() {
  try {
    const res = await getProblemListApi({ page: 1, pageSize: 1000 })
    problemOptions.value = res.records || []
  } catch (error) {
    console.error(error)
    ElMessage.error('题目列表加载失败')
  }
}

// ========== 分页 ==========
const handleSizeChange = () => {
  page.value = 1
  loadReviewList()
}

const handlePageChange = () => {
  loadReviewList()
}

// ========== 弹窗操作 ==========
async function openCreateDialog() {
  isEdit.value = false
  currentReviewId.value = null
  resetReviewForm()
  await loadProblemOptions()
  dialogVisible.value = true
}

function clearReviewQuery() {
  if (route.query.problemId || route.query.problemTitle) {
    router.replace('/reviews')
  }
}

async function openCreateDialogFromProblem() {
  isEdit.value = false
  currentReviewId.value = null
  resetReviewForm()
  await loadProblemOptions()

  reviewForm.problemId = Number(route.query.problemId)
  reviewForm.nextReviewTime = getTodayDate()
  reviewForm.masteryLevel = 2
  reviewForm.status = 0
  reviewForm.reviewContent = `关联题目：${route.query.problemTitle || ''}`

  dialogVisible.value = true
}

async function openEditDialog(row) {
  isEdit.value = true
  currentReviewId.value = row.id
  await loadProblemOptions()
  reviewForm.problemId = row.problemId
  reviewForm.nextReviewTime = toDateInput(row.nextReviewTime)
  reviewForm.masteryLevel = row.masteryLevel || 1
  reviewForm.status = row.status
  reviewForm.reviewContent = row.reviewContent || ''
  dialogVisible.value = true
}

function handleDialogCancel() {
  dialogVisible.value = false
  clearReviewQuery()
}

function openFinishDialog(row) {
  currentReviewId.value = row.id
  finishForm.masteryLevel = row.masteryLevel || 3
  finishForm.reviewContent = row.reviewContent || ''
  finishDialogVisible.value = true
}

function resetReviewForm() {
  reviewForm.problemId = null
  reviewForm.nextReviewTime = getTodayDate()
  reviewForm.masteryLevel = 1
  reviewForm.status = 0
  reviewForm.reviewContent = ''
  if (reviewFormRef.value) {
    reviewFormRef.value.clearValidate()
  }
}

// ========== 提交操作 ==========
async function handleSubmit() {
  if (!reviewFormRef.value) return

  await reviewFormRef.value.validate(async valid => {
    if (!valid) return

    submitLoading.value = true

    try {
      const data = {
        problemId: reviewForm.problemId,
        nextReviewTime: toDateTime(reviewForm.nextReviewTime),
        masteryLevel: reviewForm.masteryLevel,
        status: reviewForm.status,
        reviewContent: reviewForm.reviewContent
      }

      if (isEdit.value) {
        await updateReviewApi(currentReviewId.value, data)
        ElMessage.success('修改成功')
      } else {
        await createReviewApi(data)
        ElMessage.success('新增成功')
      }

      dialogVisible.value = false
      clearReviewQuery()
      refreshCurrentList()  // ← 改这里

      if (route.query.problemId) {
        router.replace('/reviews')
      }
    } catch (error) {
      console.error(error)
      ElMessage.error(isEdit.value ? '修改失败' : '新增失败')
    } finally {
      submitLoading.value = false
    }
  })
}

async function handleFinishSubmit() {
  if (!finishFormRef.value) return

  await finishFormRef.value.validate(async valid => {
    if (!valid) return

    finishLoading.value = true
    clearReviewQuery()

    try {
      const data = {
        masteryLevel: finishForm.masteryLevel,
        reviewContent: finishForm.reviewContent
      }

      await finishReviewApi(currentReviewId.value, data)
      ElMessage.success('复盘完成，系统已计算下次复盘时间')
      finishDialogVisible.value = false

      refreshCurrentList()  // ← 改这里
    } catch (error) {
      console.error(error)
      ElMessage.error('完成复盘失败')
    } finally {
      finishLoading.value = false
    }
  })
}

async function handleDelete(row) {
  try {
    await ElMessageBox.confirm(
      `确定删除这条复盘记录吗？`,
      '删除确认',
      {
        confirmButtonText: '删除',
        cancelButtonText: '取消',
        type: 'warning'
      }
    )

    await deleteReviewApi(row.id)
    ElMessage.success('删除成功')
    refreshCurrentList()  // ← 改这里
  } catch (error) {
    if (error !== 'cancel') {
      console.error(error)
      ElMessage.error('删除失败')
    }
  }
}

// ========== 工具函数 ==========
function getDifficultyText(difficulty) {
  const map = { easy: '简单', medium: '中等', hard: '困难' }
  return map[difficulty] || '未知'
}

function getStatusText(status) {
  const map = { 0: '待复盘', 1: '已完成' }
  return map[status] || '未知'
}

function getStatusType(status) {
  const map = { 0: 'warning', 1: 'success' }
  return map[status] || 'info'
}

function getMasteryText(level) {
  const map = {
    1: '完全不会', 2: '看懂但不会写', 3: '能复现',
    4: '能独立写', 5: '能举一反三'
  }
  return map[level] || '未评估'
}

function getMasteryType(level) {
  const map = {
    1: 'danger', 2: 'warning', 3: 'info',
    4: 'primary', 5: 'success'
  }
  return map[level] || 'info'
}

function getTodayDate() {
  const date = new Date()
  const year = date.getFullYear()
  const month = String(date.getMonth() + 1).padStart(2, '0')
  const day = String(date.getDate()).padStart(2, '0')
  return `${year}-${month}-${day}`
}

function toDateInput(value) {
  if (!value) return getTodayDate()
  return String(value).slice(0, 10)
}

function toDateTime(date) {
  return date ? `${date}T00:00:00` : null
}

function formatDate(value) {
  return value ? String(value).slice(0, 10) : '-'
}
</script>

<style scoped>
.pagination-wrapper {
  display: flex;
  justify-content: flex-end;
  margin-top: 20px;
}
</style>
