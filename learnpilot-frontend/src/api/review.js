import request from './request'

// 新增复盘记录
export function createReviewApi(data) {
  return request({
    url: '/api/reviews',
    method: 'post',
    data
  })
}

// 查询全部复盘记录
export function getReviewListApi(params) {
  return request({
    url: '/api/reviews',
    method: 'get',
    params
  })
}

// 查询今日复盘
export function getTodayReviewsApi() {
  return request({
    url: '/api/reviews/today',
    method: 'get'
  })
}

// 查询单个复盘记录
export function getReviewByIdApi(id) {
  return request({
    url: `/api/reviews/${id}`,
    method: 'get'
  })
}


// 修改复盘记录
export function updateReviewApi(id, data) {
  return request({
    url: `/api/reviews/${id}`,
    method: 'put',
    data
  })
}

// 完成复盘
export function finishReviewApi(id, data) {
  return request({
    url: `/api/reviews/${id}/finish`,
    method: 'patch',
    data
  })
}

// 删除复盘记录
export function deleteReviewApi(id) {
  return request({
    url: `/api/reviews/${id}`,
    method: 'delete'
  })
}