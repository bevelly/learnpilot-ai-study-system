<template>
  <div class="page-container">
    <div class="page-header">
      <div>
        <div class="page-title">刷题记录</div>
        <div class="page-subtitle">记录题目不是目的，识别错因才是核心。</div>
      </div>
      <el-button type="primary" @click="openCreateDialog">
        新增题目
      </el-button>
    </div>

    <el-card class="card-panel filter-card">
      <div class="toolbar filter-row">
        <el-input
          v-model="queryForm.keyword"
          placeholder="搜索题目关键词"
          clearable
          style="width: 220px"
          @clear="handleSearch"
          @keyup.enter="handleSearch"
        />
        <el-select
          v-model="queryForm.difficulty"
          placeholder="难度"
          clearable
          style="width: 140px"
          @change="handleSearch"
          @clear="handleSearch"
        >
          <el-option label="简单" value="easy" />
          <el-option label="中等" value="medium" />
          <el-option label="困难" value="hard" />
        </el-select>
        <el-select
          v-model="queryForm.status"
          placeholder="状态"
          clearable
          style="width: 140px"
          @change="handleSearch"
          @clear="handleSearch"
        >
          <el-option label="未通过" :value="0" />
          <el-option label="已通过" :value="1" />
          <el-option label="需要复盘" :value="2" />
        </el-select>
        <el-input
          v-model="queryForm.algorithmTag"
          placeholder="标签：动态规划"
          clearable
          style="width: 180px"
          @clear="handleSearch"
          @keyup.enter="handleSearch"
        />
        <el-button type="primary" @click="handleSearch">查询</el-button>
        <el-button @click="resetQuery">重置</el-button>
      </div>
    </el-card>

    <el-card class="card-panel">
      <el-table v-loading="loading" :data="problemList" border style="width: 100%">
        <el-table-column label="收藏" width="80" align="center">
          <template #default="{ row }">
            <el-button
              link
              :type="row.isFavorite ? 'warning' : 'info'"
              @click="handleFavorite(row)"
            >
              {{ row.isFavorite ? '★' : '☆' }}
            </el-button>
          </template>
        </el-table-column>
        <el-table-column prop="title" label="题目名称" min-width="170" />
        <el-table-column prop="platform" label="平台" width="110">
          <template #default="{ row }">
            {{ row.platform || '未填写' }}
          </template>
        </el-table-column>
        <el-table-column prop="difficulty" label="难度" width="100">
          <template #default="{ row }">
            <el-tag :type="getDifficultyType(row.difficulty)">
              {{ getDifficultyText(row.difficulty) }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="algorithmTag" label="标签" min-width="140">
          <template #default="{ row }">
            <el-tag v-if="row.algorithmTag" type="info">{{ row.algorithmTag }}</el-tag>
            <span v-else>暂无标签</span>
          </template>
        </el-table-column>
        <el-table-column prop="status" label="状态" width="110">
          <template #default="{ row }">
            <el-tag :type="getStatusType(row.status)">
              {{ getStatusText(row.status) }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="createdAt" label="记录时间" width="170">
          <template #default="{ row }">
            {{ row.createdAt || '-' }}
          </template>
        </el-table-column>
        <el-table-column label="操作" width="330" fixed="right">
          <template #default="{ row }">
            <el-button size="small" @click="openDetailDialog(row)">查看</el-button>
            <el-button size="small" type="primary" @click="goCreateReview(row)">创建复盘</el-button>
            <el-button size="small" @click="openEditDialog(row)">编辑</el-button>
            <el-button size="small" type="success" plain @click="handleAiSummary(row)">AI总结</el-button>
            <el-button size="small" type="danger" @click="handleDelete(row)">删除</el-button>
          </template>
        </el-table-column>
    <el-table-column label="错因类型" prop="errorType" width="130">
      <template #default="{ row }">
        <el-tag v-if="row.errorType" type="warning">{{ row.errorType }}</el-tag>
        <span v-else>-</span>
      </template>
    </el-table-column>
      </el-table>

      <div class="pagination-wrapper">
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

      <el-empty v-if="!loading && problemList.length === 0" description="暂无刷题记录" />
    </el-card>

    <el-dialog
      v-model="dialogVisible"
      :title="isEdit ? '编辑刷题记录' : '新增刷题记录'"
      width="680px"
      destroy-on-close
    >
      <el-form ref="problemFormRef" :model="problemForm" :rules="rules" label-width="90px">
        <el-form-item label="题目名称" prop="title">
          <el-input v-model="problemForm.title" placeholder="例如：Bone Collector / 01背包" />
        </el-form-item>
        <el-form-item label="平台" prop="platform">
          <el-input v-model="problemForm.platform" placeholder="例如：LeetCode / HDU / 洛谷" />
        </el-form-item>
        <el-form-item label="难度" prop="difficulty">
          <el-select v-model="problemForm.difficulty" placeholder="请选择难度" style="width: 100%">
            <el-option label="简单" value="easy" />
            <el-option label="中等" value="medium" />
            <el-option label="困难" value="hard" />
          </el-select>
        </el-form-item>
        <el-form-item label="标签" prop="algorithmTag">
          <el-input v-model="problemForm.algorithmTag" placeholder="例如：动态规划 / 背包 / 状态压缩" />
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-select v-model="problemForm.status" placeholder="请选择状态" style="width: 100%">
            <el-option label="未通过" :value="0" />
            <el-option label="已通过" :value="1" />
            <el-option label="需要复盘" :value="2" />
          </el-select>
        </el-form-item>
        <el-form-item label="错因分析" prop="errorReason">
          <el-input
            v-model="problemForm.errorReason"
            type="textarea"
            :rows="4"
            placeholder="这题错在哪里？是题意、状态定义、转移方程，还是代码细节？"
          />
        </el-form-item>
        <el-form-item label="错因类型" prop="errorType">
        <el-select
          v-model="problemForm.errorType"
          placeholder="请选择错因类型"
          clearable
          style="width: 100%"
        >
          <el-option
            v-for="item in errorTypeOptions"
            :key="item"
            :label="item"
            :value="item"
          />
        </el-select>
      </el-form-item>
        <el-form-item label="解题笔记" prop="solutionNote">
          <el-input
            v-model="problemForm.solutionNote"
            type="textarea"
            :rows="5"
            placeholder="记录核心思路，不要只贴代码"
          />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="submitLoading" @click="handleSubmit">保存</el-button>
      </template>
    </el-dialog>

    <el-dialog v-model="detailVisible" title="题目详情" width="680px">
      <div v-if="currentProblem" class="detail-box">
        <h3>{{ currentProblem.title }}</h3>
        <p><strong>平台：</strong>{{ currentProblem.platform || '未填写' }}</p>
        <p><strong>难度：</strong>{{ getDifficultyText(currentProblem.difficulty) }}</p>
        <p><strong>标签：</strong>{{ currentProblem.algorithmTag || '暂无标签' }}</p>
        <p><strong>状态：</strong>{{ getStatusText(currentProblem.status) }}</p>
        <el-divider />
        <h4>错因分析</h4>
        <p class="content-text">{{ currentProblem.errorReason || '暂无错因分析' }}</p>
        <h4>解题笔记</h4>
        <p class="content-text">{{ currentProblem.solutionNote || '暂无解题笔记' }}</p>
      </div>
    </el-dialog>
        <el-dialog
      v-model="aiDialogVisible"
      title="AI 错因总结"
      width="600px"
    >
      <div v-loading="aiLoading" class="ai-summary-box">
        <el-tag v-if="aiMode === 'deepseek'" type="success" style="margin-bottom:12px">会员 AI 总结</el-tag>
<el-tag v-else-if="aiMode === 'fallback'" type="warning" style="margin-bottom:12px">AI 暂不可用，已使用基础总结</el-tag>
<el-tag v-else type="info" style="margin-bottom:12px">基础总结</el-tag>
        <pre class="ai-summary-text">{{ aiSummary }}</pre>
        <div v-if="aiMode === 'mock'" class="vip-tip">
  开通会员后可使用 DeepSeek 生成更深入的错因分析。
</div>
      </div>
      <template #footer>
        <el-button @click="aiDialogVisible = false">关闭</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { useRouter } from 'vue-router'
import {
  createProblemApi,
  getProblemListApi,
  updateProblemApi,
  deleteProblemApi,
  toggleFavoriteApi
} from '../api/problem'
import { summarizeProblemApi } from '../api/ai'

const router = useRouter()
const page = ref(1)
const pageSize = ref(10)
const total = ref(0)
const loading = ref(false)
const submitLoading = ref(false)
const dialogVisible = ref(false)
const detailVisible = ref(false)
const isEdit = ref(false)
const currentProblemId = ref(null)
const problemFormRef = ref(null)
const problemList = ref([])
const currentProblem = ref(null)

const queryForm = reactive({
  keyword: '',
  difficulty: '',
  algorithmTag: '',
  status: ''
})

const problemForm = reactive({
  title: '',
  platform: '',
  difficulty: 'medium',
  algorithmTag: '',
  status: 0,
  errorReason: '',
  errorType: '',
  solutionNote: ''
})

const errorTypeOptions = [
  '审题错误',
  '思路错误',
  '状态定义错误',
  '边界条件错误',
  '代码实现错误',
  '时间复杂度错误',
  '记忆不熟'
]

const aiDialogVisible = ref(false)
const aiLoading = ref(false)
const aiSummary = ref('')
const aiMode = ref('')

const rules = {
  title: [{ required: true, message: '请输入题目名称', trigger: 'blur' }],
  difficulty: [{ required: true, message: '请选择题目难度', trigger: 'change' }],
  status: [{ required: true, message: '请选择题目状态', trigger: 'change' }]
}

onMounted(() => {
  loadProblemList()
})

async function loadProblemList() {
  loading.value = true
  try {
    const res = await getProblemListApi({
      page: page.value,
      pageSize: pageSize.value,
      difficulty: queryForm.difficulty,
      algorithmTag: queryForm.algorithmTag,
      status: queryForm.status,
      keyword: queryForm.keyword
    })
    problemList.value = res.records || []
    total.value = res.total || 0
  } catch (error) {
    console.error(error)
    ElMessage.error('刷题记录加载失败')
  } finally {
    loading.value = false
  }
}

function handleSearch() {
  page.value = 1
  loadProblemList()
}


const handlePageChange = () => {
  loadProblemList()
}
const handleSizeChange = () => {
  page.value = 1
  loadProblemList()
}



function resetQuery() {
  queryForm.keyword = ''
  queryForm.difficulty = ''
  queryForm.algorithmTag = ''
  queryForm.status = ''
  page.value = 1
  loadProblemList()
}

function openCreateDialog() {
  isEdit.value = false
  currentProblemId.value = null
  resetForm()
  dialogVisible.value = true
}

function openEditDialog(row) {
  isEdit.value = true
  currentProblemId.value = row.id
  problemForm.title = row.title
  problemForm.platform = row.platform
  problemForm.difficulty = row.difficulty
  problemForm.algorithmTag = row.algorithmTag
  problemForm.status = row.status
  problemForm.errorReason = row.errorReason
  problemForm.errorType=row.errorType
  problemForm.solutionNote = row.solutionNote
  dialogVisible.value = true
}

function openDetailDialog(row) {
  currentProblem.value = row
  detailVisible.value = true
}

function resetForm() {
  problemForm.title = ''
  problemForm.platform = ''
  problemForm.difficulty = 'medium'
  problemForm.algorithmTag = ''
  problemForm.status = 0
  problemForm.errorReason = ''
  problemForm.solutionNote = ''
  problemFormRef.value?.clearValidate()
}

async function handleSubmit() {
  if (!problemFormRef.value) return
  await problemFormRef.value.validate(async (valid) => {
    if (!valid) return
    submitLoading.value = true
    try {
      const data = {
        title: problemForm.title,
        platform: problemForm.platform,
        difficulty: problemForm.difficulty,
        algorithmTag: problemForm.algorithmTag,
        status: problemForm.status,
        errorReason: problemForm.errorReason,
        errorType: problemForm.errorType,
        solutionNote: problemForm.solutionNote
      }
      if (isEdit.value) {
        await updateProblemApi(currentProblemId.value, data)
        ElMessage.success('修改成功')
      } else {
        await createProblemApi(data)
        ElMessage.success('新增成功')
      }
      dialogVisible.value = false
      await loadProblemList()
    } catch (error) {
      console.error(error)
      ElMessage.error(isEdit.value ? '修改失败' : '新增失败')
    } finally {
      submitLoading.value = false
    }
  })
}

async function handleFavorite(row) {
  try {
    await toggleFavoriteApi(row.id)
    ElMessage.success(row.isFavorite ? '已取消收藏' : '已收藏')
    await loadProblemList()
  } catch (error) {
    console.error(error)
    ElMessage.error('收藏操作失败')
  }
}

function goCreateReview(row) {
  router.push({
    path: '/reviews',
    query: { problemId: row.id, problemTitle: row.title }
  })
}

async function handleDelete(row) {
  try {
    await ElMessageBox.confirm(`确定删除「${row.title}」吗？`, '删除确认', {
      confirmButtonText: '删除',
      cancelButtonText: '取消',
      type: 'warning'
    })
    await deleteProblemApi(row.id)
    ElMessage.success('删除成功')
    await loadProblemList()
  } catch (error) {
    if (error !== 'cancel') {
      console.error(error)
      ElMessage.error('删除失败')
    }
  }
}

function getStatusText(status) {
  const map = { 0: '未通过', 1: '已通过', 2: '需要复盘' }
  return map[status] || '未知'
}

function getStatusType(status) {
  const map = { 0: 'danger', 1: 'success', 2: 'warning' }
  return map[status] || 'info'
}

const handleAiSummary = async (row) => { 
  aiDialogVisible.value = true
  aiLoading.value = true
  aiSummary.value = '正在生成错因总结...'
  try {
    const res = await summarizeProblemApi(row.id)
    aiSummary.value = res.summary || '暂无错因总结'
    aiMode.value = res.mode || 'mock'
  } catch (error) {
    console.error(error)
    aiSummary.value = 'AI总结生成失败，请稍后重试'
    ElMessage.error('AI总结失败')
  } finally {
    aiLoading.value = false
  }
}

function getDifficultyText(difficulty) {
  const map = { easy: '简单', medium: '中等', hard: '困难' }
  return map[difficulty] || '未知'
}

function getDifficultyType(difficulty) {
  const map = { easy: 'success', medium: 'warning', hard: 'danger' }
  return map[difficulty] || 'info'
}
</script>

<style scoped>
.filter-card {
  margin-bottom: 16px;
}

.filter-row {
  display: flex;
  align-items: center;
  gap: 12px;
  flex-wrap: wrap;
}

.pagination-wrapper {
  display: flex;
  justify-content: flex-end;
  margin-top: 20px;
}

.detail-box h3 {
  margin-top: 0;
  color: #303133;
}

.content-text {
  white-space: pre-wrap;
  line-height: 1.8;
  color: #606266;
}
.ai-summary-box {
  min-height: 160px;
}

.ai-summary-text {
  white-space: pre-wrap;
  line-height: 1.8;
  font-size: 14px;
  color: #374151;
  background: #f9fafb;
  padding: 16px;
  border-radius: 12px;
}
.vip-tip {
  margin-top: 12px;
  font-size: 13px;
  color: #6b7280;
}
</style>
