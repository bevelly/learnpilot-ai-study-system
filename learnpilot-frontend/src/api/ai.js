import request from './request'

export function summarizeProblemApi(problemId, options = {}){ 
    return request({
        url: `/api/ai/problem-summary/${problemId}`,
        method: 'post',
        timeout: 30000,
        params: {
            basicOnly: options.basicOnly || false
        }
    })
}
