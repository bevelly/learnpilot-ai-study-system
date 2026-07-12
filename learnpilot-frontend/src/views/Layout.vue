<template>
  <el-container class="layout">
    <div class="layout-bg" aria-hidden="true"></div>
    <el-aside width="220px" class="sidebar">
      <div class="logo">
        <div class="logo-icon">L</div>
        <div>
          <div class="logo-title">LearnPilot</div>
          <div class="logo-subtitle">Mission Control</div>
        </div>
      </div>
      <el-menu
        router
        :default-active="$route.path"
        class="menu"
        background-color="transparent"
        text-color="#9ca3af"
        active-text-color="#ffffff"
      >
        <el-menu-item index="/dashboard" data-tour-target="nav-dashboard">
          <span>首页 Dashboard</span>
        </el-menu-item>
        <el-menu-item index="/plans" data-tour-target="nav-plans">
          <span>学习计划</span>
        </el-menu-item>
        <el-menu-item index="/tasks" data-tour-target="nav-tasks">
          <span>每日任务</span>
        </el-menu-item>
        <el-menu-item index="/problems" data-tour-target="nav-problems">
          <span>刷题记录</span>
        </el-menu-item>
        <el-menu-item index="/reviews" data-tour-target="nav-reviews">
          <span>错题复盘</span>
        </el-menu-item>
        <el-menu-item index="/weekly" data-tour-target="nav-weekly">
          <span>学习报表</span>
        </el-menu-item>
        <el-menu-item index="/ai-settings" class="ai-menu-item" data-tour-target="nav-ai-settings">
          <span>AI 设置</span>
          <span class="ai-status-pill">{{ aiStatusLabel }}</span>
        </el-menu-item>
      </el-menu>
    </el-aside>
    <el-container class="content-shell">
      <el-header class="header">
        <div>
          <div class="header-kicker">SCENE CONTROL / {{ pageTitle }}</div>
          <div class="header-title">Every signal becomes the next move.</div>
          <div class="header-subtitle">Plan → Task → Problem → Review → Stat</div>
        </div>
        <div class="user-area" data-tour-target="user-area">
          <span class="username">{{ userStore.userInfo?.username || '用户' }}</span>
          <span v-if="userStore.userInfo?.isVip" class="vip-pill">VIP</span>
          <el-button class="guide-button" plain @click="openGuideManual">
            Guide
          </el-button>
          <el-button type="danger" plain @click="handleLogout">
            退出登录
          </el-button>
        </div>
      </el-header>
      <el-main class="main">
        <div class="main-tour-anchor" data-tour-target="main-content">
          <router-view />
        </div>
      </el-main>
    </el-container>

    <div v-if="isTourActive" class="tour-layer">
      <div
        v-for="(piece, index) in tourScrimPieces"
        :key="index"
        class="tour-scrim"
        :style="piece"
        aria-hidden="true"
      ></div>
      <div class="tour-highlight" :style="tourHighlightStyle" aria-hidden="true"></div>
      <section
        ref="tourCardRef"
        class="tour-card"
        :class="tourPlacementClass"
        :style="tourCardStyle"
      >
        <span class="tour-arrow" aria-hidden="true"></span>
        <div class="tour-kicker">
          FIRST FLIGHT GUIDE / STEP {{ currentTourIndex + 1 }} OF {{ tourSteps.length }}
        </div>
        <h2>{{ currentTourStep.title }}</h2>
        <p>{{ currentTourStep.description }}</p>
        <div class="tour-route">{{ currentTourStep.routeLabel }}</div>
        <div class="tour-actions">
          <button type="button" class="tour-ghost" @click="finishTour">Skip</button>
          <button
            type="button"
            class="tour-ghost"
            :disabled="currentTourIndex === 0"
            @click="goPrevTourStep"
          >
            Previous
          </button>
          <button type="button" class="tour-primary" @click="goNextTourStep">
            {{ isLastTourStep ? 'Finish Guide' : 'Next Step' }}
          </button>
        </div>
      </section>
    </div>

    <div v-if="guideDialogVisible" class="guide-manual-overlay" @click.self="guideDialogVisible = false">
      <section class="guide-manual">
        <div class="manual-header">
          <div>
            <div class="manual-kicker">OPERATION GUIDE / LEARNPILOT</div>
            <h2>How the system moves with you</h2>
          </div>
          <button type="button" class="manual-close" @click="guideDialogVisible = false">Close</button>
        </div>
        <div class="manual-list">
          <article v-for="(step, index) in tourSteps" :key="step.path" class="manual-item">
            <span>{{ String(index + 1).padStart(2, '0') }}</span>
            <div>
              <h3>{{ step.title }}</h3>
              <p>{{ step.description }}</p>
            </div>
          </article>
        </div>
        <div class="manual-footer">
          <button type="button" class="tour-ghost" @click="guideDialogVisible = false">Stay Here</button>
          <button type="button" class="tour-primary" @click="replayTour">Replay Tour</button>
        </div>
      </section>
    </div>
  </el-container>
</template>

<script setup>
import { computed, nextTick, onBeforeUnmount, onMounted, ref } from 'vue'
import { ElMessageBox, ElNotification } from 'element-plus'
import { useRoute, useRouter } from 'vue-router'
import { useUserStore } from '../stores/user'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const isTourActive = ref(false)
const currentTourIndex = ref(0)
const guideDialogVisible = ref(false)
const tourCardRef = ref(null)
const tourCardStyle = ref({})
const tourHighlightStyle = ref({})
const tourScrimPieces = ref([])
const activeTourPlacement = ref('right')
let tourPositionRaf = null

const tourSteps = [
  {
    path: '/dashboard',
    routeLabel: 'Dashboard',
    target: 'nav-dashboard',
    placement: 'right',
    title: 'Dashboard / Learning Signals',
    description: '这里是学习总览。你可以快速看到今日任务、待复盘题目、薄弱点提醒和数据图表。'
  },
  {
    path: '/plans',
    routeLabel: 'Plans',
    target: 'nav-plans',
    placement: 'right',
    title: 'Plans / Build the Route',
    description: '这里用来制定学习计划，把阶段目标拆成可执行的方向。'
  },
  {
    path: '/tasks',
    routeLabel: 'Tasks',
    target: 'nav-tasks',
    placement: 'right',
    title: 'Tasks / Daily Execution',
    description: '这里管理每日任务。每天完成什么、是否延期，都可以在这里追踪。'
  },
  {
    path: '/problems',
    routeLabel: 'Problems',
    target: 'nav-problems',
    placement: 'right',
    title: 'Problems / Practice Log',
    description: '这里记录刷题情况。重点不是只保存题目，而是沉淀难度、状态、标签和错因线索。'
  },
  {
    path: '/reviews',
    routeLabel: 'Reviews',
    target: 'nav-reviews',
    placement: 'right',
    title: 'Reviews / Remember Actively',
    description: '这里进行错题复盘。通过间隔重复和主动回忆，把做过的题真正变成自己的能力。'
  },
  {
    path: '/weekly',
    routeLabel: 'Weekly Report',
    target: 'nav-weekly',
    placement: 'right',
    title: 'Weekly Report / Close the Loop',
    description: '这里查看学习周报。系统会把任务、刷题和错因数据汇总成下一步调整依据。'
  },
  {
    path: '/ai-settings',
    routeLabel: 'AI Settings',
    target: 'nav-ai-settings',
    placement: 'right',
    title: 'AI Settings / Sharpen the Signal',
    description: '这里管理 AI 总结能力。VIP 可以使用平台 AI，也可以配置自己的 Key 让总结更稳定。'
  },
  {
    path: '/dashboard',
    routeLabel: 'Account',
    target: 'user-area',
    placement: 'left',
    title: 'Account / Quick Controls',
    description: '在这里检查您当前的身份，需要时查看指南，或安全退出。'
  }
]

const currentTourStep = computed(() => tourSteps[currentTourIndex.value])
const isLastTourStep = computed(() => currentTourIndex.value === tourSteps.length - 1)
const aiStatusLabel = computed(() => userStore.userInfo?.isVip ? 'VIP' : 'BYOK')
const tourPlacementClass = computed(() => `tour-placement-${activeTourPlacement.value}`)

onMounted(async () => {
  if (!userStore.userInfo) {
    await userStore.getProfile()
  }

  const username = userStore.userInfo?.username || userStore.userInfo?.userName || 'traveler'
  const shouldStartTour = !localStorage.getItem(getTourStorageKey())

  if (shouldStartTour) {
    await startTour()
    return
  }

  showWelcomeNotice(username)
})

onBeforeUnmount(() => {
  unbindTourPositionListeners()
})

const pageTitle = computed(() => {
  const map = {
    '/dashboard': 'Dashboard',
    '/plans': 'Plans',
    '/tasks': 'Tasks',
    '/problems': 'Problems',
    '/reviews': 'Reviews',
    '/weekly': 'Weekly Report',
    '/ai-settings': 'AI Settings',
    '/vip-payment': 'VIP Payment'
  }

  return map[route.path] || 'LearnPilot'
})

const getTourStorageKey = () => {
  const username = userStore.userInfo?.username || userStore.userInfo?.userName || 'traveler'
  return `learnpilot_onboarding_seen_${username}`
}

const showWelcomeNotice = (username) => {
  ElNotification({
    title: `Welcome back, ${username}.`,
    message: 'You will never be ready, just start.',
    duration: 5000,
    position: 'top-right',
    customClass: 'cinema-welcome-notice'
  })
}

const clamp = (value, min, max) => Math.min(Math.max(value, min), max)

const sleep = (ms) => new Promise((resolve) => {
  window.setTimeout(resolve, ms)
})

const getTourTargetElement = () => {
  const target = currentTourStep.value?.target
  return target ? document.querySelector(`[data-tour-target="${target}"]`) : null
}

const getFallbackTargetRect = () => ({
  left: window.innerWidth * 0.5 - 120,
  top: window.innerHeight * 0.44 - 70,
  right: window.innerWidth * 0.5 + 120,
  bottom: window.innerHeight * 0.44 + 70,
  width: 240,
  height: 140
})

const setTourHighlight = (rect) => {
  const padding = window.innerWidth <= 760 ? 6 : 10
  const left = clamp(rect.left - padding, 8, window.innerWidth - 16)
  const top = clamp(rect.top - padding, 8, window.innerHeight - 16)
  const width = clamp(rect.width + padding * 2, 64, window.innerWidth - left - 8)
  const height = clamp(rect.height + padding * 2, 44, window.innerHeight - top - 8)
  const right = left + width
  const bottom = top + height

  tourHighlightStyle.value = {
    left: `${left}px`,
    top: `${top}px`,
    width: `${width}px`,
    height: `${height}px`
  }

  tourScrimPieces.value = [
    {
      left: '0px',
      top: '0px',
      width: '100vw',
      height: `${top}px`
    },
    {
      left: '0px',
      top: `${top}px`,
      width: `${left}px`,
      height: `${height}px`
    },
    {
      left: `${right}px`,
      top: `${top}px`,
      width: `${Math.max(window.innerWidth - right, 0)}px`,
      height: `${height}px`
    },
    {
      left: '0px',
      top: `${bottom}px`,
      width: '100vw',
      height: `${Math.max(window.innerHeight - bottom, 0)}px`
    }
  ]

  return {
    left,
    top,
    right,
    bottom,
    width,
    height
  }
}

const getTourCardPosition = (rect) => {
  const gap = window.innerWidth <= 760 ? 14 : 18
  const viewportPadding = 16
  const cardWidth = Math.min(430, window.innerWidth - 32)
  const cardHeight = tourCardRef.value?.getBoundingClientRect().height || 270
  const preferredPlacement = currentTourStep.value?.placement || 'right'
  let placement = preferredPlacement
  let left = rect.right + gap
  let top = rect.top + rect.height / 2 - cardHeight / 2

  if (placement === 'left') {
    left = rect.left - cardWidth - gap
    top = rect.top + rect.height / 2 - cardHeight / 2
  } else if (placement === 'bottom') {
    left = rect.left + rect.width / 2 - cardWidth / 2
    top = rect.bottom + gap
  } else if (placement === 'top') {
    left = rect.left + rect.width / 2 - cardWidth / 2
    top = rect.top - cardHeight - gap
  } else {
    placement = 'right'
  }

  if (window.innerWidth <= 760) {
    placement = 'bottom'
    left = (window.innerWidth - cardWidth) / 2
    top = rect.bottom + gap
  }

  left = clamp(left, viewportPadding, window.innerWidth - cardWidth - viewportPadding)
  top = clamp(top, viewportPadding, window.innerHeight - cardHeight - viewportPadding)
  activeTourPlacement.value = placement

  return {
    left: `${left}px`,
    top: `${top}px`,
    width: `${cardWidth}px`
  }
}

const updateTourPosition = () => {
  if (!isTourActive.value) return

  const targetElement = getTourTargetElement()
  const rect = targetElement?.getBoundingClientRect() || getFallbackTargetRect()

  const highlightRect = setTourHighlight(rect)
  tourCardStyle.value = getTourCardPosition(highlightRect)
}

const updateTourPositionAfterLayout = async () => {
  await nextTick()
  updateTourPosition()
  window.requestAnimationFrame(updateTourPosition)
}

const scheduleTourPositionUpdate = () => {
  if (tourPositionRaf) {
    window.cancelAnimationFrame(tourPositionRaf)
  }

  tourPositionRaf = window.requestAnimationFrame(() => {
    tourPositionRaf = null
    updateTourPosition()
  })
}

const bindTourPositionListeners = () => {
  window.addEventListener('resize', scheduleTourPositionUpdate)
  window.addEventListener('scroll', scheduleTourPositionUpdate, true)
}

const unbindTourPositionListeners = () => {
  window.removeEventListener('resize', scheduleTourPositionUpdate)
  window.removeEventListener('scroll', scheduleTourPositionUpdate, true)

  if (tourPositionRaf) {
    window.cancelAnimationFrame(tourPositionRaf)
    tourPositionRaf = null
  }
}

const waitForTourTarget = async () => {
  for (let attempt = 0; attempt < 8; attempt += 1) {
    await nextTick()

    if (getTourTargetElement()) {
      await updateTourPositionAfterLayout()
      return
    }

    await sleep(50)
  }

  await updateTourPositionAfterLayout()
}

const goToTourStep = async (index) => {
  currentTourIndex.value = clamp(index, 0, tourSteps.length - 1)
  await router.push(currentTourStep.value.path)
  await waitForTourTarget()
}

const startTour = async () => {
  guideDialogVisible.value = false
  isTourActive.value = true
  bindTourPositionListeners()
  await goToTourStep(0)
}

const finishTour = () => {
  localStorage.setItem(getTourStorageKey(), 'true')
  isTourActive.value = false
  unbindTourPositionListeners()
}

const goPrevTourStep = async () => {
  if (currentTourIndex.value === 0) return
  await goToTourStep(currentTourIndex.value - 1)
}

const goNextTourStep = async () => {
  if (isLastTourStep.value) {
    finishTour()
    return
  }

  await goToTourStep(currentTourIndex.value + 1)
}

const openGuideManual = () => {
  guideDialogVisible.value = true
}

const replayTour = async () => {
  await startTour()
}

const handleLogout = async () => {
  try {
    await ElMessageBox.confirm(
      '<div class="logout-confirm-content">' +
        '<div class="logout-confirm-question">确定退出吗？</div>' +
        '<div class="logout-confirm-note">Do something today that your future self will thank you for.</div>' +
      '</div>',
      'SIGN OUT',
      {
        dangerouslyUseHTMLString: true,
        customClass: 'cinema-logout-dialog',
        confirmButtonText: 'Sign Out',
        cancelButtonText: 'Stay',
        closeOnClickModal: true,
        distinguishCancelAndClose: true
      }
    )
    userStore.logout()
    router.push('/login')
  } catch (error) {
    // User chose to stay on the current page.
  }
}
</script>


<style scoped>
.layout {
  position: relative;
  width: 100vw;
  min-width: 100vw;
  height: 100vh;
  overflow: hidden;
  background:
    radial-gradient(circle at 58% 0%, rgba(93, 170, 255, 0.18), transparent 34%),
    linear-gradient(135deg, #030712 0%, #08111f 48%, #0d1524 100%);
  color: #eaf2ff;
  font-family:
    Inter,
    "HarmonyOS Sans SC",
    "MiSans",
    "PingFang SC",
    "Microsoft YaHei",
    sans-serif;
}

.layout-bg {
  position: absolute;
  inset: 0;
  pointer-events: none;
  background:
    linear-gradient(90deg, rgba(3, 7, 18, 0.88), rgba(3, 7, 18, 0.64)),
    url("../assets/auth-lone-wanderer.png") center / cover no-repeat;
  opacity: 0.18;
  filter: saturate(0.86) contrast(0.86);
}

.layout::after {
  content: "";
  position: absolute;
  inset: 0;
  pointer-events: none;
  background-image:
    radial-gradient(circle, rgba(255, 255, 255, 0.22) 0 0.7px, transparent 1.1px),
    radial-gradient(circle, rgba(0, 0, 0, 0.28) 0 0.8px, transparent 1.2px);
  background-size: 128px 128px, 96px 96px;
  opacity: 0.14;
  mix-blend-mode: screen;
}
.sidebar {
  position: relative;
  z-index: 1;
  flex-shrink: 0;
  height: 100vh;
  overflow-y: auto;
  border-right: 1px solid rgba(190, 215, 246, 0.12);
  background: linear-gradient(180deg, rgba(4, 10, 22, 0.84), rgba(7, 15, 29, 0.64));
  color: #eef6ff;
  padding: 22px 12px;
  box-shadow: 18px 0 64px rgba(0, 0, 0, 0.26);
  backdrop-filter: blur(22px);
}

.content-shell {
  position: relative;
  z-index: 1;
  flex: 1 1 auto;
  min-width: 0;
  height: 100vh;
  overflow: hidden;
}

.logo {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 28px;
  padding: 0 10px;
}
.logo-icon {
  width: 44px;
  height: 44px;
  border: 1px solid rgba(170, 217, 255, 0.38);
  border-radius: 50%;
  background: rgba(6, 14, 28, 0.5);
  color: #f4f8ff;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
  font-weight: 800;
  box-shadow: 0 0 28px rgba(88, 178, 255, 0.24);
}
.logo-title {
  font-size: 18px;
  font-weight: 800;
  letter-spacing: 0.01em;
}
.logo-subtitle {
  font-size: 10px;
  color: rgba(238, 246, 255, 0.5);
  letter-spacing: 0.14em;
  text-transform: uppercase;
  margin-top: 2px;
}
.menu {
  border-right: none;
}
:deep(.el-menu-item) {
  border-radius: 999px;
  margin-bottom: 8px;
  height: 44px;
  line-height: 44px;
  color: rgba(238, 246, 255, 0.62);
  letter-spacing: 0.01em;
  transition:
    background 0.2s ease,
    color 0.2s ease,
    box-shadow 0.2s ease;
}
:deep(.el-menu-item.is-active) {
  background: rgba(245, 248, 255, 0.92);
  color: #0f172a !important;
  box-shadow: 0 18px 38px rgba(203, 224, 255, 0.16);
}
:deep(.el-menu-item:hover) {
  background: rgba(148, 190, 255, 0.12);
  color: #ffffff !important;
}
.ai-menu-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
}
.ai-status-pill,
.vip-pill {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 999px;
  font-size: 10px;
  font-weight: 900;
  letter-spacing: 0.12em;
  text-transform: uppercase;
}
.ai-status-pill {
  min-width: 38px;
  height: 20px;
  margin-left: 8px;
  background: rgba(255, 217, 168, 0.14);
  color: rgba(255, 217, 168, 0.9);
  border: 1px solid rgba(255, 217, 168, 0.24);
}
.vip-pill {
  height: 24px;
  padding: 0 10px;
  background: rgba(255, 217, 168, 0.16);
  color: #ffe6b8;
  border: 1px solid rgba(255, 217, 168, 0.28);
  box-shadow: 0 0 24px rgba(255, 217, 168, 0.1);
}
.header {
  position: relative;
  z-index: 1;
  width: 100%;
  min-height: 104px;
  background: rgba(5, 12, 25, 0.62);
  border-bottom: 1px solid rgba(190, 215, 246, 0.12);
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 18px 28px;
  backdrop-filter: blur(18px);
}
.header-kicker {
  margin-bottom: 10px;
  color: rgba(255, 217, 168, 0.72);
  font-family:
    Inter,
    "HarmonyOS Sans SC",
    "MiSans",
    "PingFang SC",
    "Microsoft YaHei",
    sans-serif;
  font-size: 12px;
  font-weight: 700;
  letter-spacing: 0.1em;
  line-height: 1.35;
}
.header-title {
  font-family:
    Inter,
    "HarmonyOS Sans SC",
    "MiSans",
    "PingFang SC",
    "Microsoft YaHei",
    sans-serif;
  font-size: 22px;
  font-weight: 800;
  color: #f7fbff;
  line-height: 1.32;
  letter-spacing: 0.01em;
  text-shadow: 0 0 22px rgba(147, 197, 253, 0.14);
}
.header-subtitle {
  margin-top: 10px;
  font-family:
    Inter,
    "HarmonyOS Sans SC",
    "MiSans",
    "PingFang SC",
    "Microsoft YaHei",
    sans-serif;
  font-size: 14px;
  font-weight: 600;
  color: rgba(238, 246, 255, 0.56);
  line-height: 1.45;
}
.user-area {
  display: flex;
  align-items: center;
  gap: 16px;
}
.username {
  font-size: 14px;
  color: rgba(238, 246, 255, 0.82);
}

:deep(.user-area .el-button) {
  border-color: rgba(248, 113, 113, 0.34);
  border-radius: 999px;
  background: rgba(127, 29, 29, 0.18);
  color: #fecaca;
}

:deep(.user-area .guide-button) {
  border-color: rgba(147, 197, 253, 0.28);
  background: rgba(147, 197, 253, 0.1);
  color: #dbeafe;
}

.guide-manual-overlay {
  position: fixed;
  inset: 0;
  z-index: 3000;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 24px;
  background:
    radial-gradient(circle at 50% 36%, rgba(147, 197, 253, 0.16), transparent 28%),
    rgba(2, 6, 15, 0.76);
  backdrop-filter: blur(8px);
}

.tour-layer {
  position: fixed;
  inset: 0;
  z-index: 3000;
  pointer-events: auto;
}

.tour-scrim {
  position: absolute;
  z-index: 0;
  pointer-events: none;
  background:
    radial-gradient(circle at 50% 30%, rgba(147, 197, 253, 0.08), transparent 30%),
    rgba(0, 0, 0, 0.54);
  backdrop-filter: blur(2px);
  transition:
    left 0.28s ease,
    top 0.28s ease,
    width 0.28s ease,
    height 0.28s ease;
}

.tour-highlight {
  position: fixed;
  z-index: 1;
  pointer-events: none;
  border: 2px solid rgba(139, 92, 246, 0.86);
  border-radius: 20px;
  background: rgba(147, 197, 253, 0.06);
  box-shadow:
    0 0 0 9999px rgba(0, 0, 0, 0.08),
    0 0 0 8px rgba(59, 130, 246, 0.1),
    0 0 34px rgba(139, 92, 246, 0.5),
    inset 0 0 20px rgba(147, 197, 253, 0.16);
  transition:
    left 0.28s ease,
    top 0.28s ease,
    width 0.28s ease,
    height 0.28s ease;
}

.tour-card,
.guide-manual {
  position: relative;
  overflow: hidden;
  border: 1px solid rgba(198, 218, 244, 0.18);
  border-radius: 28px;
  background:
    linear-gradient(180deg, rgba(8, 16, 32, 0.96), rgba(8, 16, 32, 0.86)),
    radial-gradient(circle at 50% 0%, rgba(147, 197, 253, 0.18), transparent 44%);
  box-shadow:
    0 34px 100px rgba(0, 0, 0, 0.46),
    inset 0 1px 0 rgba(255, 255, 255, 0.08);
  backdrop-filter: blur(22px);
}

.tour-card::before,
.guide-manual::before {
  content: "";
  position: absolute;
  inset: 0;
  pointer-events: none;
  background-image:
    radial-gradient(circle, rgba(255, 255, 255, 0.24) 0 0.7px, transparent 1.1px),
    radial-gradient(circle, rgba(0, 0, 0, 0.26) 0 0.8px, transparent 1.2px);
  background-size: 96px 96px, 72px 72px;
  opacity: 0.16;
}

.tour-card {
  position: fixed;
  z-index: 2;
  overflow: visible;
  padding: 24px;
  pointer-events: auto;
  animation: tour-float-in 0.28s ease both;
  transition:
    left 0.28s ease,
    top 0.28s ease;
}

.tour-card::after {
  content: "";
  position: absolute;
  inset: 0;
  z-index: 0;
  pointer-events: none;
  border-radius: inherit;
  background:
    radial-gradient(circle at 12% 0%, rgba(139, 92, 246, 0.18), transparent 38%),
    linear-gradient(180deg, rgba(255, 255, 255, 0.04), transparent);
}

.tour-arrow {
  position: absolute;
  z-index: 2;
  width: 18px;
  height: 18px;
  background: rgba(55, 55, 55, 0.96);
  border: 1px solid rgba(198, 218, 244, 0.18);
  transform: rotate(45deg);
}

.tour-placement-right .tour-arrow {
  left: -9px;
  top: calc(50% - 9px);
  border-top: none;
  border-right: none;
}

.tour-placement-left .tour-arrow {
  right: -9px;
  top: calc(50% - 9px);
  border-bottom: none;
  border-left: none;
}

.tour-placement-bottom .tour-arrow {
  left: calc(50% - 9px);
  top: -9px;
  border-right: none;
  border-bottom: none;
}

.tour-placement-top .tour-arrow {
  left: calc(50% - 9px);
  bottom: -9px;
  border-top: none;
  border-left: none;
}

.tour-kicker,
.manual-kicker {
  position: relative;
  z-index: 1;
  color: rgba(255, 217, 168, 0.78);
  font-size: 11px;
  font-weight: 800;
  letter-spacing: 0.18em;
}

.tour-card h2,
.guide-manual h2 {
  position: relative;
  z-index: 1;
  margin: 16px 0 12px;
  color: #f8fbff;
  font-size: 22px;
  line-height: 1.28;
  text-shadow: 0 0 24px rgba(147, 197, 253, 0.18);
}

.tour-card p,
.guide-manual p {
  position: relative;
  z-index: 1;
  margin: 0;
  color: rgba(238, 246, 255, 0.7);
  font-size: 15px;
  line-height: 1.85;
}

.tour-route {
  position: relative;
  z-index: 1;
  display: inline-flex;
  margin-top: 18px;
  padding: 8px 12px;
  border: 1px solid rgba(147, 197, 253, 0.24);
  border-radius: 999px;
  color: rgba(219, 234, 254, 0.88);
  font-size: 12px;
  font-weight: 800;
  letter-spacing: 0.1em;
  text-transform: uppercase;
}

.tour-actions,
.manual-footer {
  position: relative;
  z-index: 1;
  display: flex;
  justify-content: flex-end;
  gap: 12px;
  margin-top: 26px;
}

@keyframes tour-float-in {
  from {
    opacity: 0;
    transform: translate3d(0, 14px, 0);
  }

  to {
    opacity: 1;
    transform: translate3d(0, 0, 0);
  }
}

.tour-primary,
.tour-ghost,
.manual-close {
  position: relative;
  z-index: 1;
  border: 0;
  min-height: 38px;
  padding: 0 18px;
  border-radius: 999px;
  cursor: pointer;
  font-weight: 800;
}

.tour-primary {
  border: none;
  background: linear-gradient(135deg, #8b5cf6, #a855f7);
  color: #ffffff;
  box-shadow: 0 14px 34px rgba(139, 92, 246, 0.34);
}

.tour-ghost,
.manual-close {
  border: 1px solid rgba(198, 218, 244, 0.18);
  background: rgba(255, 255, 255, 0.06);
  color: rgba(238, 246, 255, 0.78);
}

.tour-ghost:disabled {
  cursor: not-allowed;
  opacity: 0.42;
}

.guide-manual {
  width: min(760px, calc(100vw - 32px));
  max-height: min(760px, calc(100vh - 48px));
  padding: 28px;
  overflow-y: auto;
}

.manual-header {
  position: relative;
  z-index: 1;
  display: flex;
  justify-content: space-between;
  gap: 20px;
  align-items: flex-start;
  margin-bottom: 22px;
}

.manual-list {
  position: relative;
  z-index: 1;
  display: grid;
  gap: 12px;
}

.manual-item {
  display: grid;
  grid-template-columns: 44px 1fr;
  gap: 14px;
  padding: 16px;
  border: 1px solid rgba(198, 218, 244, 0.12);
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.04);
}

.manual-item > span {
  color: rgba(255, 217, 168, 0.78);
  font-family: "Courier New", Consolas, monospace;
  font-weight: 800;
}

.manual-item h3 {
  margin: 0 0 6px;
  color: #f8fbff;
  font-size: 16px;
}

@media (max-width: 760px) {
  .tour-scrim {
    backdrop-filter: blur(1px);
  }

  .tour-highlight {
    border-radius: 16px;
  }

  .tour-card {
    padding: 20px;
    border-radius: 22px;
  }

  .tour-card h2,
  .guide-manual h2 {
    font-size: 19px;
  }

  .tour-actions {
    flex-wrap: wrap;
    justify-content: stretch;
  }

  .tour-primary,
  .tour-ghost {
    flex: 1 1 auto;
  }
}

@media (prefers-reduced-motion: reduce) {
  .tour-card,
  .tour-highlight {
    animation: none;
    transition: none;
  }
}

:global(.cinema-logout-dialog) {
  overflow: hidden;
  width: min(420px, calc(100vw - 32px));
  border: 1px solid rgba(198, 218, 244, 0.18);
  border-radius: 24px;
  background:
    linear-gradient(180deg, rgba(8, 16, 32, 0.96), rgba(8, 16, 32, 0.88)),
    radial-gradient(circle at 50% 0%, rgba(147, 197, 253, 0.16), transparent 44%);
  box-shadow:
    0 34px 100px rgba(0, 0, 0, 0.46),
    inset 0 1px 0 rgba(255, 255, 255, 0.08);
  backdrop-filter: blur(22px);
}

:global(.cinema-logout-dialog::before) {
  content: "";
  position: absolute;
  inset: 0;
  pointer-events: none;
  background-image:
    radial-gradient(circle, rgba(255, 255, 255, 0.28) 0 0.7px, transparent 1.1px),
    radial-gradient(circle, rgba(0, 0, 0, 0.28) 0 0.8px, transparent 1.2px);
  background-size: 96px 96px, 72px 72px;
  opacity: 0.18;
}

:global(.cinema-logout-dialog .el-message-box__header) {
  padding: 24px 26px 6px;
}

:global(.cinema-logout-dialog .el-message-box__title) {
  color: rgba(255, 217, 168, 0.78);
  font-family: Inter, "HarmonyOS Sans SC", "MiSans", "PingFang SC", "Microsoft YaHei", sans-serif;
  font-size: 12px;
  font-weight: 800;
  letter-spacing: 0.18em;
}

:global(.cinema-logout-dialog .el-message-box__headerbtn .el-message-box__close) {
  color: rgba(238, 246, 255, 0.58);
}

:global(.cinema-logout-dialog .el-message-box__content) {
  padding: 14px 26px 12px;
}

:global(.logout-confirm-question) {
  color: #f8fbff;
  font-family: Inter, "HarmonyOS Sans SC", "MiSans", "PingFang SC", "Microsoft YaHei", sans-serif;
  font-size: 24px;
  font-weight: 800;
  line-height: 1.35;
  text-shadow: 0 0 24px rgba(147, 197, 253, 0.18);
}

:global(.logout-confirm-note) {
  margin-top: 18px;
  color: rgba(238, 246, 255, 0.68);
  font-family: "Segoe Script", "Bradley Hand ITC", "Comic Sans MS", cursive;
  font-size: 16px;
  line-height: 1.7;
  transform: rotate(-1.5deg);
}

:global(.cinema-logout-dialog .el-message-box__btns) {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
  padding: 10px 26px 26px;
}

:global(.cinema-logout-dialog .el-button) {
  min-width: 92px;
  border-radius: 999px;
  font-weight: 800;
}

:global(.cinema-logout-dialog .el-button:not(.el-button--primary)) {
  border-color: rgba(198, 218, 244, 0.18);
  background: rgba(255, 255, 255, 0.06);
  color: rgba(238, 246, 255, 0.78);
}

:global(.cinema-logout-dialog .el-button--primary) {
  border: none;
  background: #f5f8ff;
  color: #0f172a;
  box-shadow: 0 14px 34px rgba(210, 229, 255, 0.16);
}

:global(.cinema-welcome-notice) {
  overflow: hidden;
  width: min(360px, calc(100vw - 32px));
  border: 1px solid rgba(198, 218, 244, 0.18);
  border-radius: 22px;
  background:
    linear-gradient(180deg, rgba(8, 16, 32, 0.94), rgba(8, 16, 32, 0.82)),
    radial-gradient(circle at 22% 0%, rgba(147, 197, 253, 0.18), transparent 42%);
  box-shadow:
    0 26px 80px rgba(0, 0, 0, 0.38),
    inset 0 1px 0 rgba(255, 255, 255, 0.08);
  backdrop-filter: blur(20px);
}

:global(.cinema-welcome-notice::before) {
  content: "";
  position: absolute;
  inset: 0;
  pointer-events: none;
  background-image:
    radial-gradient(circle, rgba(255, 255, 255, 0.26) 0 0.7px, transparent 1.1px),
    radial-gradient(circle, rgba(0, 0, 0, 0.24) 0 0.8px, transparent 1.2px);
  background-size: 92px 92px, 68px 68px;
  opacity: 0.16;
}

:global(.cinema-welcome-notice .el-notification__group) {
  position: relative;
  z-index: 1;
}

:global(.cinema-welcome-notice .el-notification__title) {
  color: #f8fbff;
  font-family: Inter, "HarmonyOS Sans SC", "MiSans", "PingFang SC", "Microsoft YaHei", sans-serif;
  font-size: 16px;
  font-weight: 800;
  text-shadow: 0 0 20px rgba(147, 197, 253, 0.16);
}

:global(.cinema-welcome-notice .el-notification__content) {
  margin-top: 10px;
  color: rgba(255, 217, 168, 0.82);
  font-family: "Segoe Script", "Bradley Hand ITC", "Comic Sans MS", cursive;
  font-size: 15px;
  line-height: 1.6;
  transform: rotate(-1deg);
}

:global(.cinema-welcome-notice .el-notification__closeBtn) {
  color: rgba(238, 246, 255, 0.58);
}

.main {
  position: relative;
  z-index: 1;
  width: 100%;
  padding: 0;
  min-width: 0;
  height: calc(100vh - 104px);
  overflow-x: hidden;
  overflow-y: auto;
}

.main-tour-anchor {
  min-height: 100%;
}

@media (max-width: 900px) {
  .layout {
    height: auto;
    min-height: 100vh;
    flex-direction: column;
    overflow: visible;
  }

  .sidebar {
    width: 100% !important;
    height: auto;
    overflow: visible;
    padding: 14px;
  }

  .content-shell {
    height: auto;
    overflow: visible;
  }

  .logo {
    margin-bottom: 12px;
  }

  .menu {
    display: flex;
    gap: 8px;
    overflow-x: auto;
  }

  :deep(.el-menu-item) {
    flex: 0 0 auto;
    margin-bottom: 0;
  }

  .header {
    padding: 16px 18px;
    align-items: flex-start;
    gap: 14px;
    height: auto;
    flex-direction: column;
  }

  .main {
    height: auto;
    overflow: visible;
  }

  .user-area {
    width: 100%;
    justify-content: space-between;
  }
}
</style>
