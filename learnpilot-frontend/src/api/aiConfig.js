import request from './request'
export function getAiConfigListApi() { return request({ url: '/api/ai/config', method: 'get' }) }
export function saveAiConfigApi(data) { return request({ url: '/api/ai/config', method: 'post', data }) }
export function deleteAiConfigApi(provider) { return request({ url: `/api/ai/config/${provider}`, method: 'delete' }) }
export function setDefaultAiConfigApi(provider) { return request({ url: `/api/ai/config/${provider}/default`, method: 'patch' }) }