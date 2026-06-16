import request from './request'
// 新增学习计划
export function createPlanApi(data) {
  return request({
    url: '/api/plans',
    method: 'post',
    data
  })
}
// 查询学习计划列表
export function getPlanListApi(params) {
  return request({
    url: '/api/plans',
    method: 'get',
    params
  })
}
// 查询单个学习计划
export function getPlanByIdApi(id) {
  return request({
    url: `/api/plans/${id}`,
    method: 'get'
  })
}
// 修改学习计划
export function updatePlanApi(id, data) {
  return request({
    url: `/api/plans/${id}`,
    method: 'put',
    data
  })
}
// 删除学习计划
export function deletePlanApi(id) {
  return request({
    url: `/api/plans/${id}`,
    method: 'delete'
  })
}