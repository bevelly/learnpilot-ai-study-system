<template>
  <div class="page-container">
    <div class="page-header">
      <div>
        <div class="page-title">学习计划</div>
        <div class="page-subtitle">制定阶段目标，把学习变成可执行任务。</div>
      </div>
      <el-button type="primary" @click="openCreateDialog">新增计划</el-button>
    </div>

    <el-card class="card-panel">
      <el-table v-loading="loading" :data="planList" border style="width: 100%">
        <el-table-column prop="title" label="计划名称" min-width="160" />
        <el-table-column prop="description" label="计划描述" min-width="220">
          <template #default="{ row }">
            <span>{{ row.description || '暂无描述' }}</span>
          </template>
        </el-table-column>
        <el-table-column prop="startDate" label="开始日期" width="130" />
        <el-table-column prop="endDate" label="结束日期" width="130" />
        <el-table-column prop="priority" label="优先级" width="110">
          <template #default="{ row }">
            <el-tag :type="getPriorityType(row.priority)">{{ getPriorityText(row.priority) }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="status" label="状态" width="110">
          <template #default="{ row }">
            <el-tag :type="getStatusType(row.status)">{{ getStatusText(row.status) }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="190" fixed="right">
          <template #default="{ row }">
            <el-button size="small" @click="openEditDialog(row)">编辑</el-button>
            <el-button size="small" type="danger" @click="handleDelete(row)">删除</el-button>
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

      <el-empty v-if="!loading && planList.length === 0" description="暂无学习计划" />
    </el-card>

    <el-dialog
      v-model="dialogVisible"
      :title="isEdit ? '编辑学习计划' : '新增学习计划'"
      width="520px"
      destroy-on-close
    >
      <el-form
        ref="planFormRef"
        :model="planForm"
        :rules="rules"
        label-width="90px"
      >
        <el-form-item label="计划名称" prop="title">
          <el-input
            v-model="planForm.title"
            placeholder="例如：Java 后端强化计划"
          />
        </el-form-item>

        <el-form-item label="计划描述" prop="description">
          <el-input
            v-model="planForm.description"
            type="textarea"
            :rows="4"
            placeholder="写清楚这个计划要解决什么问题"
          />
        </el-form-item>

        <el-form-item label="开始日期" prop="startDate">
          <el-date-picker
            v-model="planForm.startDate"
            type="date"
            value-format="YYYY-MM-DD"
            placeholder="选择开始日期"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="结束日期" prop="endDate">
          <el-date-picker
            v-model="planForm.endDate"
            type="date"
            value-format="YYYY-MM-DD"
            placeholder="选择结束日期"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="优先级" prop="priority">
          <el-select
            v-model="planForm.priority"
            placeholder="请选择优先级"
            style="width: 100%"
          >
            <el-option label="低" :value="0" />
            <el-option label="普通" :value="1" />
            <el-option label="高" :value="2" />
          </el-select>
        </el-form-item>

        <el-form-item label="状态" prop="status">
          <el-select
            v-model="planForm.status"
            placeholder="请选择状态"
            style="width: 100%"
          >
            <el-option label="未开始" :value="0" />
            <el-option label="进行中" :value="1" />
            <el-option label="已完成" :value="2" />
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
  createPlanApi,
  getPlanListApi,
  updatePlanApi,
  deletePlanApi
} from '../api/plan'

const loading = ref(false)
const submitLoading = ref(false)
const dialogVisible = ref(false)
const isEdit = ref(false)
const currentPlanId = ref(null)
const planFormRef = ref(null)
const page = ref(1)
const pageSize = ref(10)
const total = ref(0)

const planList = ref([])

const planForm = reactive({
  title: '',
  description: '',
  startDate: '',
  endDate: '',
  priority: 1,
  status: 0
})

const rules = {
  title: [
    { required: true, message: '请输入计划名称', trigger: 'blur' }
  ],
  startDate: [
    { required: true, message: '请选择开始日期', trigger: 'change' }
  ],
  endDate: [
    { required: true, message: '请选择结束日期', trigger: 'change' }
  ],
  priority: [
    { required: true, message: '请选择优先级', trigger: 'change' }
  ],
  status: [
    { required: true, message: '请选择状态', trigger: 'change' }
  ]
}

onMounted(() => {
  loadPlanList()
})

const loadPlanList = async () => {
  loading.value = true
  try {
    const res = await getPlanListApi({
      page: page.value,
      pageSize: pageSize.value
    })
    planList.value = res.records || []
    total.value = res.total || 0
  } finally {
    loading.value = false
  }
}

const handlePageChange = () => {
  loadPlanList()
}
const handleSizeChange = () => {
  page.value = 1
  loadPlanList()
}


function openCreateDialog() {
  isEdit.value = false
  currentPlanId.value = null
  resetForm()
  dialogVisible.value = true
}

function openEditDialog(row) {
  isEdit.value = true
  currentPlanId.value = row.id

  planForm.title = row.title
  planForm.description = row.description
  planForm.startDate = row.startDate
  planForm.endDate = row.endDate
  planForm.priority = row.priority ?? 1
  planForm.status = row.status

  dialogVisible.value = true
}


function resetForm() {
  planForm.title = ''
  planForm.description = ''
  planForm.startDate = ''
  planForm.endDate = ''
  planForm.priority = 1
  planForm.status = 0

  if (planFormRef.value) {
    planFormRef.value.clearValidate()
  }
}

async function handleSubmit() {
  if (!planFormRef.value) return

  await planFormRef.value.validate(async valid => {
    if (!valid) return
    if (planForm.startDate > planForm.endDate) {
      ElMessage.warning('结束日期不能早于开始日期')
      return
    }

    submitLoading.value = true

    try {
      const data = {
        title: planForm.title,
        description: planForm.description,
        startDate: planForm.startDate,
        endDate: planForm.endDate,
        priority: planForm.priority,
        status: planForm.status
      }

      if (isEdit.value) {
        await updatePlanApi(currentPlanId.value, data)
        ElMessage.success('修改成功')
      } else {
        await createPlanApi(data)
        ElMessage.success('新增成功')
      }

      dialogVisible.value = false
      await loadPlanList()
    } catch (error) {
      console.error(error)
      ElMessage.error(isEdit.value ? '修改失败' : '新增失败')
    } finally {
      submitLoading.value = false
    }
  })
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
    await deletePlanApi(row.id)
    ElMessage.success('删除成功')
    await loadPlanList()
  } catch (error) {
    if (error !== 'cancel') {
      console.error(error)
      ElMessage.error('删除失败')
    }
  }
}

function getStatusText(status) {
  const map = {
    0: '未开始',
    1: '进行中',
    2: '已完成'
  }

  return map[status] || '未知'
}

function getStatusType(status) {
  const map = {
    0: 'info',
    1: 'primary',
    2: 'success'
  }

  return map[status] || 'info'
}

function getPriorityText(priority) {
  const map = {
    0: '低',
    1: '普通',
    2: '高'
  }

  return map[priority] || '普通'
}

function getPriorityType(priority) {
  const map = {
    0: 'info',
    1: 'warning',
    2: 'danger'
  }

  return map[priority] || 'warning'
}
</script>

<style scoped>
.pagination-wrapper {
  display: flex;
  justify-content: flex-end;
  margin-top: 20px;
}
</style>
