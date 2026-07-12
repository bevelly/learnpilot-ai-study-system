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

    <el-card class="card-panel scroll-table-card">
      <el-table
        v-loading="loading"
        :data="problemList"
        border
        height="520"
        class="problem-table"
        style="width: 100%"
      >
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
        <el-table-column label="操作" width="300" fixed="right" align="center">
          <template #default="{ row }">
            <div class="action-cluster">
              <el-button size="small" class="action-pill ghost" @click="openDetailDialog(row)">查看</el-button>
              <el-button size="small" class="action-pill primary" @click="goCreateReview(row)">复盘</el-button>
              <el-button
                size="small"
                class="action-pill ai"
                :title="getAiButtonTip()"
                @click="handleSummaryClick(row)"
              >
                {{ getAiButtonText() }}
              </el-button>
              <el-dropdown trigger="click" @command="command => handleActionCommand(command, row)">
                <el-button size="small" class="action-pill more">更多</el-button>
                <template #dropdown>
                  <el-dropdown-menu>
                    <el-dropdown-item command="edit">编辑</el-dropdown-item>
                    <el-dropdown-item command="delete" divided>删除</el-dropdown-item>
                  </el-dropdown-menu>
                </template>
              </el-dropdown>
            </div>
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
    <el-tag :type="getAiModeType(aiMode)" class="ai-mode-tag">{{ getAiModeLabel(aiMode) }}</el-tag>
    <pre class="ai-summary-text">{{ aiSummary }}</pre>
    <div v-if="aiMode === 'mock'" class="vip-tip">
      当前为基础总结。开通 VIP 可使用平台 AI；也可以在 AI 设置中配置自己的 Key，不受 VIP 限制。
    </div>
    <div v-else-if="aiMode === 'fallback'" class="vip-tip">
      AI 服务暂时不可用，系统已自动回退到基础总结，稍后可重新生成。
    </div>
      </div>
      <template #footer>
        <el-button @click="aiDialogVisible = false">关闭</el-button>
      </template>
    </el-dialog>

    <el-dialog
      v-model="vipDialogVisible"
      width="520px"
      :show-close="false"
      class="vip-upgrade-dialog"
      custom-class="vip-upgrade-dialog"
    >
      <section class="vip-dialog-content">
        <div class="vip-kicker">LEARNPILOT VIP / AI SUMMARY</div>
        <h2>让 AI 帮你看见真正的错因</h2>
        <p>
          会员可直接使用平台 AI 做深度错因总结，不需要自己配置 API Key。普通用户仍可继续使用基础总结。
        </p>
        <div class="vip-benefits">
          <span>Deep mistake analysis</span>
          <span>Review suggestions</span>
          <span>Weakness insights</span>
        </div>
      </section>
      <template #footer>
        <div class="vip-dialog-actions">
          <el-button class="dialog-ghost" @click="continueBasicSummary">继续基础总结</el-button>
          <el-button class="dialog-primary" @click="goVipPayment">Become VIP</el-button>
        </div>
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
import { useUserStore } from '../stores/user'

const router = useRouter()
const userStore = useUserStore()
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
const vipDialogVisible = ref(false)
const pendingSummaryRow = ref(null)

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

function handleActionCommand(command, row) {
  if (command === 'edit') {
    openEditDialog(row)
    return
  }
  if (command === 'delete') {
    handleDelete(row)
  }
}

function handleSummaryClick(row) {
  if (userStore.userInfo?.isVip) {
    handleAiSummary(row)
    return
  }

  pendingSummaryRow.value = row
  vipDialogVisible.value = true
}

function continueBasicSummary() {
  if (!pendingSummaryRow.value) return
  vipDialogVisible.value = false
  handleAiSummary(pendingSummaryRow.value, true)
}

function goVipPayment() {
  vipDialogVisible.value = false
  router.push('/vip-payment')
}

const handleAiSummary = async (row, basicOnly = false) => { 
  aiDialogVisible.value = true
  aiLoading.value = true
  aiMode.value = ''
  aiSummary.value = '正在生成错因总结...'
  try {
    const res = await summarizeProblemApi(row.id, { basicOnly })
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

function getAiButtonText() {
  return userStore.userInfo?.isVip ? 'AI总结' : '总结'
}

function getAiButtonTip() {
  if (userStore.userInfo?.isVip) {
    return '优先使用个人 Key；未配置时使用 VIP 平台 AI。'
  }
  return '点击后可选择基础总结，或开通 VIP 使用平台 AI。'
}

function getAiModeLabel(mode) {
  if (mode?.startsWith('user_')) return '使用个人 API Key 生成'
  if (mode === 'platform_deepseek') return 'VIP 平台 AI 总结'
  if (mode === 'fallback') return 'AI 回退为基础总结'
  if (mode === 'mock') return '基础规则总结'
  return '正在准备 AI 总结'
}

function getAiModeType(mode) {
  if (mode?.startsWith('user_') || mode === 'platform_deepseek') return 'success'
  if (mode === 'fallback') return 'warning'
  return 'info'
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
  align-items: center;
  margin-top: 0;
  padding: 14px 16px;
  border-top: 1px solid rgba(148, 163, 184, 0.3);
  border-radius: 0 0 16px 16px;
  background:
    linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
  box-shadow:
    inset 0 1px 0 rgba(255, 255, 255, 0.92),
    0 -12px 28px rgba(15, 23, 42, 0.08);
  position: sticky;
  bottom: 0;
  z-index: 2;
}

:deep(.pagination-wrapper .el-pagination) {
  --el-pagination-bg-color: transparent;
  --el-pagination-text-color: #475569;
  --el-pagination-button-color: #334155;
  --el-pagination-button-bg-color: #ffffff;
  --el-pagination-button-disabled-bg-color: #f1f5f9;
  --el-pagination-button-disabled-color: #94a3b8;
  --el-pagination-hover-color: #2563eb;
}

:deep(.pagination-wrapper .el-select__wrapper),
:deep(.pagination-wrapper .el-input__wrapper) {
  background: #ffffff;
  box-shadow: 0 0 0 1px rgba(148, 163, 184, 0.28) inset;
}

.scroll-table-card {
  display: flex;
  flex-direction: column;
  min-height: 0;
}

:deep(.scroll-table-card .el-card__body) {
  display: flex;
  flex-direction: column;
  gap: 16px;
  min-height: 0;
}

.problem-table {
  overflow: hidden;
  border-radius: 16px;
}

:deep(.problem-table .el-table__header-wrapper th) {
  background: rgba(10, 21, 40, 0.96) !important;
  color: #f8fbff;
  font-weight: 900;
}

:deep(.problem-table .el-table__body-wrapper) {
  scrollbar-width: thin;
  scrollbar-color: rgba(147, 197, 253, 0.45) rgba(8, 16, 32, 0.72);
}

:deep(.problem-table .el-scrollbar__bar.is-vertical) {
  right: 4px;
}

:deep(.problem-table .el-scrollbar__thumb) {
  background: rgba(147, 197, 253, 0.48);
}

:deep(.problem-table .el-scrollbar__wrap) {
  scrollbar-width: thin;
}

.action-cluster {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  max-width: 100%;
  padding: 3px;
  border: 1px solid rgba(17, 24, 39, 0.08);
  border-radius: 8px;
  background: #ffffff;
  box-shadow:
    0 6px 16px rgba(15, 23, 42, 0.06),
    inset 0 1px 0 rgba(255, 255, 255, 0.9);
}

.action-pill {
  margin-left: 0 !important;
  min-width: 46px;
  height: 28px;
  border: 1px solid transparent;
  border-radius: 6px;
  font-weight: 800;
  color: #111827;
}

.action-pill.ghost,
.action-pill.more {
  border-color: #d1d5db;
  background: #f9fafb;
  color: #374151;
}

.action-pill.primary {
  border-color: #60a5fa;
  background: #dbeafe;
  color: #1d4ed8;
}

.action-pill.ai {
  border-color: #86efac;
  background: #dcfce7;
  color: #166534;
  box-shadow: none;
}

.action-pill:hover {
  transform: translateY(-1px);
  filter: brightness(0.98);
}

:deep(.el-table__fixed-right .cell) {
  overflow: visible;
}

:deep(.problem-table .el-table__fixed-right),
:deep(.problem-table .el-table__fixed-right-patch),
:deep(.problem-table .el-table-fixed-column--right),
:deep(.problem-table .el-table__body td.el-table-fixed-column--right) {
  background: #ffffff !important;
}

:deep(.el-dropdown-menu__item) {
  font-weight: 700;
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
.ai-mode-tag {
  margin-bottom: 12px;
  border-radius: 999px;
}

.ai-summary-text {
  white-space: pre-wrap;
  line-height: 1.8;
  font-size: 14px;
  color: rgba(238, 246, 255, 0.86);
  background:
    radial-gradient(circle at 18% 0%, rgba(147, 197, 253, 0.14), transparent 42%),
    rgba(8, 16, 32, 0.86);
  border: 1px solid rgba(198, 218, 244, 0.12);
  padding: 16px;
  border-radius: 12px;
  font-family: inherit;
}
.vip-tip {
  margin-top: 12px;
  font-size: 13px;
  color: rgba(255, 217, 168, 0.78);
  line-height: 1.7;
}

.vip-dialog-content {
  position: relative;
  z-index: 1;
  color: #fff2d6;
}

.vip-kicker {
  color: #f5d7a3 !important;
  font-size: 11px;
  font-weight: 900;
  letter-spacing: 0.18em;
}

.vip-dialog-content h2 {
  margin: 14px 0 12px;
  color: #fff7e8 !important;
  font-size: 26px;
  line-height: 1.28;
  text-shadow: 0 0 28px rgba(245, 215, 163, 0.18);
}

.vip-dialog-content p {
  margin: 0;
  color: #f7e7c8 !important;
  font-size: 15px;
  line-height: 1.8;
}

.vip-benefits {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  margin-top: 20px;
}

.vip-benefits span {
  padding: 8px 12px;
  border: 1px solid rgba(245, 215, 163, 0.28);
  border-radius: 999px;
  background: rgba(245, 215, 163, 0.1);
  color: #fff2d6 !important;
  font-size: 12px;
  font-weight: 800;
}

.vip-dialog-actions {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
}

.dialog-ghost,
.dialog-primary {
  --el-button-text-color: #fff2d6;
  --el-button-hover-text-color: #fff7e8;
  --el-button-active-text-color: #fff7e8;
  min-height: 38px;
  border-radius: 999px;
  font-weight: 900;
}

.dialog-ghost {
  border-color: rgba(245, 215, 163, 0.26);
  background: rgba(255, 255, 255, 0.06);
  color: #fff2d6 !important;
}

.dialog-primary {
  border: none;
  background: #f7e7c8;
  color: #0f172a !important;
  box-shadow: 0 14px 34px rgba(245, 215, 163, 0.18);
}

:global(.vip-upgrade-dialog) {
  overflow: hidden;
  border: 1px solid rgba(245, 215, 163, 0.2);
  border-radius: 28px;
  background:
    radial-gradient(circle at 18% 0%, rgba(245, 215, 163, 0.16), transparent 34%),
    linear-gradient(180deg, rgba(8, 16, 32, 0.96), rgba(8, 16, 32, 0.9));
  box-shadow:
    0 34px 100px rgba(0, 0, 0, 0.46),
    inset 0 1px 0 rgba(255, 247, 232, 0.08);
  backdrop-filter: blur(22px);
}

:global(.vip-upgrade-dialog::before) {
  content: "";
  position: absolute;
  inset: 0;
  pointer-events: none;
  background-image:
    radial-gradient(circle, rgba(255, 247, 232, 0.22) 0 0.7px, transparent 1.1px),
    radial-gradient(circle, rgba(245, 215, 163, 0.16) 0 0.8px, transparent 1.2px);
  background-size: 96px 96px, 72px 72px;
  opacity: 0.18;
}

:global(.vip-upgrade-dialog .el-dialog__header) {
  display: none;
}

:global(.vip-upgrade-dialog .el-dialog__body) {
  padding: 30px 30px 10px;
}

:global(.vip-upgrade-dialog .el-dialog__footer) {
  position: relative;
  z-index: 1;
  padding: 14px 30px 30px;
}

@media (max-width: 760px) {
  .action-cluster {
    gap: 6px;
    padding: 3px;
  }

  .action-pill {
    min-width: 42px;
    padding: 0 8px;
  }

  .vip-dialog-actions {
    flex-direction: column-reverse;
  }
}
</style>
