import request from './request'

export function summarizeProblemApi(problemId){ 
    return request({
        url: `/api/ai/problem-summary/${problemId}`,
        method: 'post'
    })
}