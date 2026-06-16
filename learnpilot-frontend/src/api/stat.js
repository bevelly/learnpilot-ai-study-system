import request from './request'

export function getOverviewApi() {
  return request({
    url: '/api/stat/overview',
    method: 'get'
  })
}

export function getTagStatsApi() {
  return request({
    url: '/api/stat/tags',
    method: 'get'
  })
}

export function getTaskStatusStatsApi() {
  return request({
    url: '/api/stat/tasks/status',
    method: 'get'
  })
}

export function getProblemStatusStatsApi() {
  return request({
    url: '/api/stat/problems/status',
    method: 'get'
  })
}

export function getProblemDifficultyStatsApi() {
  return request({
    url: '/api/stat/problems/difficulty',
    method: 'get'
  })
}