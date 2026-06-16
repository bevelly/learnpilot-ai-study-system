<template>
  <div class="page-container">
    <div class="page-header">
      <div>
       <div class="page-title">每日任务</div>
<div class="page-subtitle">今天的执行质量，决定明天的学习惯性。</div>
      </div>

      <el-button type="primary" @click="openCreateDialog">
        新增任务
      </el-button>
    </div>

    <el-card class="card-panel filter-card">
      <el-radio-group v-model="queryMode" @change="handleQueryModeChange">
        <el-radio-button label="all">全部任务</el-radio-button>
        <el-radio-button label="today">今日任务</el-radio-button>
        <el-radio-button label="date">按日期查询</el-radio-button>
      </el-radio-group>

      <el-date-picker
        v-if="queryMode === 'date'"
        v-model="selectedDate"
        type="date"
        value-format="YYYY-MM-DD"
        placeholder="选择日期"
        class="date-picker"
        @change="loadTaskList"
      />
    </el-card>

    <el-card class="card-panel">
      <el-table
        v-loading="loading"
        :data="taskList"
        border
        style="width: 100%"
      >
        <el-table-column prop="title" label="任务名称" min-width="160" />

        <el-table-column prop="description" label="任务描述" min-width="220">
          <template #default="{ row }">
            {{ row.description || '暂无描述' }}
          </template>
        </el-table-column>

        <el-table-column prop="taskDate" label="任务日期" width="130" />

        <el-table-column prop="status" label="状态" width="110">
          <template #default="{ row }">
            <el-tag :type="getStatusType(row.status)">
              {{ getStatusText(row.status) }}
            </el-tag>
          </template>
        </el-table-column>

        <el-table-column label="操作" width="260" fixed="right">
          <template #default="{ row }">
            <el-button
              size="small"
              type="success"
              :disabled="row.status === 1"
              @click="handleComplete(row)"
            >
              完成
            </el-button>
            <el-button size="small" @click="openEditDialog(row)">
              编辑
            </el-button>
            <el-button size="small" type="danger" @click="handleDelete(row)">
              删除
            </el-button>
          </template>
        </el-table-column>
      </el-table>
      <div v-if="queryMode === 'all'" class="pagination-wrapper">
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

      <el-empty
        v-if="!loading && taskList.length === 0"
        description="暂无任务"
      />
    </el-card>

    <el-dialog
      v-model="dialogVisible"
      :title="isEdit ? '编辑任务' : '新增任务'"
      width="520px"
      destroy-on-close
    >
      <el-form
        ref="taskFormRef"
        :model="taskForm"
        :rules="rules"
        label-width="90px"
      >
        <el-form-item label="任务名称" prop="title">
          <el-input
            v-model="taskForm.title"
            placeholder="例如：完成 3 道 01 背包题"
          />
        </el-form-item>

        <el-form-item label="任务描述" prop="description">
          <el-input
            v-model="taskForm.description"
            type="textarea"
            :rows="4"
            placeholder="写清楚任务要求，例如题目来源、完成标准"
          />
        </el-form-item>

        <el-form-item label="任务日期" prop="taskDate">
          <el-date-picker
            v-model="taskForm.taskDate"
            type="date"
            value-format="YYYY-MM-DD"
            placeholder="选择任务日期"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="状态" prop="status">
          <el-select
            v-model="taskForm.status"
            placeholder="请选择状态"
            style="width: 100%"
          >
            <el-option label="未完成" :value="0" />
            <el-option label="已完成" :value="1" />
            <el-option label="已延期" :value="2" />
          </el-select>
        </el-form-item>
      </el-form>

      <template #footer>
        <el-button @click="dialogVisible = false">
          取消
        </el-button>

        <el-button type="primary" :loading="submitLoading" @click="handleSubmit">
          保存
        </el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  createTaskApi,
  getTaskListApi,
  getTodayTaskApi,
  getTaskByDateApi,
  updateTaskApi,
  completeTaskApi,
  deleteTaskApi
} from '../api/task'

const page = ref(1)
const pageSize = ref(10)
const total = ref(0)

const loading = ref(false)
const submitLoading = ref(false)
const dialogVisible = ref(false)
const isEdit = ref(false)
const currentTaskId = ref(null)
const taskFormRef = ref(null)

const queryMode = ref('today')
const selectedDate = ref('')

const taskList = ref([])

const taskForm = reactive({
  title: '',
  description: '',
  taskDate: '',
  status: 0
})

const rules = {
  title: [
    { required: true, message: '请输入任务名称', trigger: 'blur' }
  ],
  taskDate: [
    { required: true, message: '请选择任务日期', trigger: 'change' }
  ],
  status: [
    { required: true, message: '请选择状态', trigger: 'change' }
  ]
}

onMounted(() => {
  loadTaskList()
})

async function loadTaskList() {
  loading.value = true

  try {
    if (queryMode.value === 'all') {
      const res = await getTaskListApi({
        page: page.value,
        pageSize: pageSize.value
      })
      taskList.value = res.records || []
      total.value = res.total || 0
    } else if (queryMode.value === 'today') {
      const res = await getTodayTaskApi()
      taskList.value = Array.isArray(res) ? res : []
      total.value = taskList.value.length
    } else {
      if (!selectedDate.value) {
        taskList.value = []
        total.value = 0
        return
      }
      const res = await getTaskByDateApi(selectedDate.value)
      taskList.value = Array.isArray(res) ? res : []
      total.value = taskList.value.length
    }
  } catch (error) {
    console.error(error)
    ElMessage.error('任务加载失败')
  } finally {
    loading.value = false
  }
}

const handleSizeChange = () => {
  page.value = 1
  loadTaskList()
}

const handlePageChange = () => {
  loadTaskList()
}
function handleQueryModeChange() {
  page.value = 1
  if (queryMode.value !== 'date') {
    selectedDate.value = ''
  }

  loadTaskList()
}

function openCreateDialog() {
  isEdit.value = false
  currentTaskId.value = null
  resetForm()
  dialogVisible.value = true
}

function openEditDialog(row) {
  isEdit.value = true
  currentTaskId.value = row.id

  taskForm.title = row.title
  taskForm.description = row.description
  taskForm.taskDate = row.taskDate
  taskForm.status = row.status

  dialogVisible.value = true
}

function resetForm() {
  taskForm.title = ''
  taskForm.description = ''
  taskForm.taskDate = getTodayDate()
  taskForm.status = 0

  if (taskFormRef.value) {
    taskFormRef.value.clearValidate()
  }
}

async function handleSubmit() {
  if (!taskFormRef.value) return

  await taskFormRef.value.validate(async valid => {
    if (!valid) return

    submitLoading.value = true

    try {
      const data = {
        title: taskForm.title,
        description: taskForm.description,
        taskDate: taskForm.taskDate,
        status: taskForm.status
      }

      if (isEdit.value) {
        await updateTaskApi(currentTaskId.value, data)
        ElMessage.success('修改成功')
      } else {
        await createTaskApi(data)
        ElMessage.success('新增成功')
      }

      dialogVisible.value = false
      await loadTaskList()
    } catch (error) {
      console.error(error)
      ElMessage.error(isEdit.value ? '修改失败' : '新增失败')
    } finally {
      submitLoading.value = false
    }
  })
}

async function handleComplete(row) {
  try {
    await completeTaskApi(row.id)
    ElMessage.success('任务已完成')
    await loadTaskList()
  } catch (error) {
    console.error(error)
    ElMessage.error('操作失败')
  }
}

async function handleDelete(row) {
  try {
    await ElMessageBox.confirm(
      `确定删除「${row.title}」吗？`,
      '删除确认',
      {
        confirmButtonText: '删除',
        cancelButtonText: '取消',
        type: 'warning'
      }
    )

    await deleteTaskApi(row.id)
    ElMessage.success('删除成功')
    await loadTaskList()
  } catch (error) {
    if (error !== 'cancel') {
      console.error(error)
      ElMessage.error('删除失败')
    }
  }
}

function getStatusText(status) {
  const map = {
    0: '未完成',
    1: '已完成',
    2: '已延期'
  }

  return map[status] || '未知'
}

function getStatusType(status) {
  const map = {
    0: 'info',
    1: 'success',
    2: 'warning'
  }

  return map[status] || 'info'
}

function getTodayDate() {
  const date = new Date()
  const year = date.getFullYear()
  const month = String(date.getMonth() + 1).padStart(2, '0')
  const day = String(date.getDate()).padStart(2, '0')

  return `${year}-${month}-${day}`
}
</script>

<style scoped>
.filter-card {
  margin-bottom: 16px;
}

.date-picker {
  margin-left: 16px;
  width: 180px;
}
</style>
