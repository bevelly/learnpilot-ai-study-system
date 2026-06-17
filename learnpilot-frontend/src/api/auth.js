import request from './request'

export function loginApi(data) {
    return request({
        url: '/api/auth/login',
        method: 'post',
        data
    })
}

export function registerApi(data) {
    return request({
        url: '/api/auth/register',
        method: 'post',
        data
    })
}

export function getProfileApi() {
    return request({
        url: '/api/user/profile',
        method: 'get'
    })
}

export function logoutApi() {
    return request({
        url: '/api/auth/logout',
        method: 'post'
    })
}

export function activateVipApi() {
    return request({
        url: '/api/user/vip/activate',
        method: 'post'
    })
}
