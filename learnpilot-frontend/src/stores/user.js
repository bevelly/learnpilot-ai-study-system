import { defineStore } from 'pinia'
import { loginApi, getProfileApi } from '../api/auth'

export const useUserStore = defineStore('user', {
    state: () => ({
        token: localStorage.getItem('token') || '',
        userInfo: JSON.parse(localStorage.getItem('userInfo') || 'null')
    }),

    actions: {
        async login(loginForm) {
            const data = await loginApi(loginForm)
            this.token = data.token
            localStorage.setItem('token', data.token)
            return data
        },

        async getProfile() {
            const data = await getProfileApi()
            this.userInfo = data
            localStorage.setItem('userInfo', JSON.stringify(data))
            return data
        },

        logout() {
            this.token = ''
            this.userInfo = null
            localStorage.removeItem('token')
            localStorage.removeItem('userInfo')
        }
    }
})