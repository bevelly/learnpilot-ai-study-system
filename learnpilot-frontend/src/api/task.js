import request from './request'

// 新增任务
export function createTaskApi(data) {
  return request({
    url: '/api/tasks',
    method: 'post',
    data
  })
}

// 查询全部任务
export function getTaskListApi(params) {
  return request({
    url: '/api/tasks',
    method: 'get',
    params
  })
}

// 查询今日任务
export function getTodayTaskApi() {
  return request({
    url: '/api/tasks/today',
    method: 'get'
  })
}

// 按日期查询任务
export function getTaskByDateApi(date) {
  return request({
    url: '/api/tasks/date',
    method: 'get',
    params: { date }
  })
}

// 查询单个任务
export function getTaskByIdApi(id) {
  return request({
    url: `/api/tasks/${id}`,
    method: 'get'
  })
}

// 修改任务
export function updateTaskApi(id, data) {
  return request({
    url: `/api/tasks/${id}`,
    method: 'put',
    data
  })
}

// 标记任务完成
export function completeTaskApi(id) {
  return request({
    url: `/api/tasks/${id}/complete`,
    method: 'patch'
  })
}

// 删除任务
export function deleteTaskApi(id) {
  return request({
    url: `/api/tasks/${id}`,
    method: 'delete'
  })
}
