import request from './request'

export function getWeeklyReportApi() {
  return request({
    url: '/api/report/weekly',
    method: 'get'
  })
}

