import request from './request'

// 新增刷题记录
export function createProblemApi(data) {
  return request({
    url: '/api/problems',
    method: 'post',
    data
  })
}

// 查询刷题记录列表，支持筛选
export function getProblemListApi(params) {
  return request({
    url: '/api/problems',
    method: 'get',
    params
  })
}

// 查询单个刷题记录
export function getProblemByIdApi(id) {
  return request({
    url: `/api/problems/${id}`,
    method: 'get'
  })
}

// 修改刷题记录
export function updateProblemApi(id, data) {
  return request({
    url: `/api/problems/${id}`,
    method: 'put',
    data
  })
}

// 删除刷题记录
export function deleteProblemApi(id) {
  return request({
    url: `/api/problems/${id}`,
    method: 'delete'
  })
}

// 收藏 / 取消收藏
export function toggleFavoriteApi(id) {
  return request({
    url: `/api/problems/${id}/favorite`,
    method: 'patch'
  })
}