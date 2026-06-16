<template>
  <div class="auth-page">
    <div class="cinema-vignette" aria-hidden="true"></div>
    <div class="horizon-glow" aria-hidden="true"></div>
    <div class="grain-layer" aria-hidden="true"></div>

    <header class="top-nav">
      <div class="nav-brand">
        <span class="brand-orbit">L</span>
        <span>LearnPilot</span>
      </div>
      <nav>
        <span>Discover</span>
        <span>Plans</span>
        <span>Reviews</span>
        <span>Stats</span>
      </nav>
    </header>

    <main class="hero-shell">
      <div class="release-pill">
        <span>New</span>
        Create your learning profile
      </div>

      <div class="title-frame">
        <h1 class="hero-title">
          Where Focus<br />
          Finds Direction
        </h1>
        <div class="script-note">begin your orbit</div>
      </div>

      <p class="hero-copy">
        Start a quiet workspace for deliberate practice. Build a profile,
        connect your learning loop, and keep moving toward the horizon.
      </p>

      <section class="auth-card">
        <div class="card-header">
          <span>PROFILE GATE</span>
          <strong>LP-NEW</strong>
        </div>

        <el-form :model="form" class="form">
          <el-form-item>
            <el-input
              v-model="form.username"
              placeholder="Username"
              size="large"
            />
          </el-form-item>
          <el-form-item>
            <el-input
              v-model="form.password"
              placeholder="Password"
              type="password"
              show-password
              size="large"
            />
          </el-form-item>
          <el-form-item>
            <el-input
              v-model="form.email"
              placeholder="Email"
              size="large"
            />
          </el-form-item>
          <div class="auth-control-row">
            <div class="mode-switch" aria-label="Authentication mode">
              <button type="button" @click="goLogin">Sign In</button>
              <button class="is-active" type="button">Create Account</button>
            </div>
            <el-button
              type="primary"
              size="large"
              class="submit-btn"
              :loading="loading"
              @click="handleRegister"
            >
              Start Building
            </el-button>
          </div>
        </el-form>
      </section>
    </main>

    <footer class="bottom-strip">
      <span>PLAN / TASK / PROBLEM / REVIEW / STAT</span>
      <span>DIRECTED BY LEARNPILOT</span>
      <span>SCENE NO. 02</span>
      <span>© 2026 ALL RIGHTS RESERVED</span>
    </footer>
  </div>
</template>

<script setup>
import { reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { registerApi } from '../api/auth'

const router = useRouter()
const loading = ref(false)

const form = reactive({
  username: '',
  password: '',
  email: ''
})

const goLogin = () => {
  router.push('/login')
}

const showRegisterSuccessDialog = async () => {
  const username = form.username.trim() || 'traveler'
  let timer = null
  let hasNavigated = false

  const closeAndGoLogin = () => {
    if (timer) {
      clearTimeout(timer)
      timer = null
    }
    if (hasNavigated) {
      return
    }
    hasNavigated = true
    ElMessageBox.close()
    router.push('/login')
  }

  timer = window.setTimeout(closeAndGoLogin, 10000)

  try {
    await ElMessageBox.alert(
      '<div class="register-success-content">' +
        '<div class="register-success-question">恭喜你注册成功，新的学习旅程已经开启。</div>' +
        '<div class="register-success-note">No one is coming to save you. Whether you work on you and change yourself, or you stay stuck. The choice is yours.</div>' +
      '</div>',
      `WELCOME, ${username}.`,
      {
        dangerouslyUseHTMLString: true,
        customClass: 'cinema-register-dialog',
        confirmButtonText: 'Go Sign In',
        closeOnClickModal: false,
        closeOnPressEscape: false,
        showClose: false
      }
    )
    closeAndGoLogin()
  } catch (error) {
    closeAndGoLogin()
  }
}

const handleRegister = async () => {
  if (!form.username || !form.password) {
    ElMessage.warning('用户名和密码不能为空')
    return
  }

  if (form.password.length < 6) {
    ElMessage.warning('密码长度不能少于6位')
    return
  }

  try {
    loading.value = true
    await registerApi(form)
    await showRegisterSuccessDialog()
  } catch (error) {
    console.error('注册失败:', error)
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.auth-page {
  position: relative;
  min-height: 100vh;
  overflow: hidden;
  padding: 28px 40px;
  background:
    linear-gradient(90deg, rgba(2, 6, 15, 0.9), rgba(2, 6, 15, 0.26) 48%, rgba(2, 6, 15, 0.86)),
    linear-gradient(180deg, rgba(255, 198, 118, 0.04), rgba(2, 6, 15, 0.82)),
    url("../assets/auth-lone-wanderer.png") center / cover no-repeat;
  color: #eef6ff;
  font-family:
    Inter,
    "HarmonyOS Sans SC",
    "MiSans",
    "PingFang SC",
    "Microsoft YaHei",
    sans-serif;
}

.auth-page::before {
  content: "";
  position: absolute;
  inset: 0;
  background:
    linear-gradient(180deg, rgba(248, 221, 171, 0.05), rgba(10, 18, 32, 0.18)),
    radial-gradient(circle at 50% 34%, rgba(160, 205, 255, 0.1), transparent 38%);
  mix-blend-mode: screen;
}

.cinema-vignette,
.horizon-glow,
.grain-layer {
  position: absolute;
  pointer-events: none;
}

.cinema-vignette {
  inset: 0;
  z-index: 1;
  box-shadow:
    inset 0 0 190px rgba(0, 0, 0, 0.86),
    inset 0 -120px 180px rgba(0, 0, 0, 0.54);
}

.horizon-glow {
  z-index: 1;
  left: 12%;
  right: 12%;
  bottom: 27%;
  height: 1px;
  background: linear-gradient(90deg, transparent, rgba(255, 181, 116, 0.74), transparent);
  box-shadow: 0 0 46px rgba(255, 181, 116, 0.48);
}

.grain-layer {
  inset: 0;
  z-index: 1;
  opacity: 0.22;
  background-image:
    radial-gradient(circle, rgba(255, 255, 255, 0.42) 0 0.7px, transparent 1.1px),
    radial-gradient(circle, rgba(0, 0, 0, 0.34) 0 0.8px, transparent 1.2px);
  background-position:
    0 0,
    48px 62px;
  background-size:
    122px 122px,
    96px 96px;
  mix-blend-mode: screen;
  animation: grain-drift 24s steps(8) infinite;
}

.top-nav {
  position: relative;
  z-index: 3;
  display: flex;
  justify-content: space-between;
  align-items: center;
  width: min(920px, 100%);
  min-height: 58px;
  margin: 0 auto;
  padding: 7px;
  border: 1px solid rgba(180, 202, 232, 0.18);
  border-radius: 999px;
  background: rgba(5, 12, 25, 0.58);
  box-shadow:
    inset 0 1px 0 rgba(255, 255, 255, 0.08),
    0 20px 60px rgba(0, 0, 0, 0.24);
  backdrop-filter: blur(18px);
}

.nav-brand,
.top-nav nav,
.bottom-strip {
  display: flex;
  align-items: center;
}

.nav-brand {
  gap: 10px;
  padding-left: 14px;
  font-size: 14px;
  font-weight: 700;
}

.brand-orbit {
  display: inline-flex;
  width: 28px;
  height: 28px;
  align-items: center;
  justify-content: center;
  border: 1px solid rgba(170, 217, 255, 0.38);
  border-radius: 50%;
  color: #eaf7ff;
  box-shadow: 0 0 18px rgba(88, 178, 255, 0.3);
}

.top-nav nav {
  gap: 24px;
  margin: 0 auto;
  color: rgba(238, 246, 255, 0.76);
  font-size: 13px;
}

.top-nav nav span + span::before {
  content: "·";
  margin-right: 24px;
  color: rgba(238, 246, 255, 0.36);
}

.hero-shell {
  position: relative;
  z-index: 2;
  display: flex;
  min-height: calc(100vh - 162px);
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 50px 0 116px;
  text-align: center;
}

.release-pill {
  display: inline-flex;
  align-items: center;
  gap: 12px;
  padding: 6px 16px 6px 7px;
  border: 1px solid rgba(180, 202, 232, 0.16);
  border-radius: 999px;
  background: rgba(8, 16, 32, 0.58);
  color: rgba(238, 246, 255, 0.72);
  font-size: 12px;
  backdrop-filter: blur(16px);
}

.release-pill span {
  padding: 6px 11px;
  border-radius: 999px;
  background: #eef6ff;
  color: #111827;
}

.title-frame {
  position: relative;
  margin: 18px 0 18px;
  animation: title-float 7s ease-in-out infinite;
}

.hero-title {
  margin: 0;
  color: rgba(242, 248, 255, 0.94);
  font-family:
    "Bodoni 72",
    Didot,
    "Baskerville",
    Georgia,
    serif;
  font-size: clamp(52px, 7.4vw, 96px);
  font-weight: 400;
  letter-spacing: 0.015em;
  line-height: 0.98;
  text-shadow:
    0 0 20px rgba(214, 233, 255, 0.24),
    0 0 58px rgba(118, 190, 255, 0.18);
  animation: title-glow 6s ease-in-out infinite;
}

.script-note {
  position: absolute;
  right: 5%;
  bottom: 4%;
  color: rgba(255, 217, 168, 0.82);
  font-family:
    "Segoe Script",
    "Bradley Hand ITC",
    "Comic Sans MS",
    cursive;
  font-size: clamp(18px, 2.2vw, 28px);
  letter-spacing: 0.02em;
  text-shadow: 0 0 22px rgba(255, 186, 111, 0.28);
  transform: rotate(-12deg);
}

.hero-copy {
  max-width: 650px;
  margin: 0 auto 24px;
  color: rgba(238, 246, 255, 0.74);
  font-size: 15px;
  line-height: 1.8;
}

.auth-card {
  width: min(610px, 100%);
  margin-top: 10px;
  padding: 18px;
  border: 1px solid rgba(198, 218, 244, 0.18);
  border-radius: 28px;
  background: rgba(5, 12, 25, 0.56);
  box-shadow:
    0 28px 70px rgba(0, 0, 0, 0.32),
    inset 0 1px 0 rgba(255, 255, 255, 0.08);
  backdrop-filter: blur(20px);
}

.card-header {
  display: flex;
  justify-content: space-between;
  margin-bottom: 16px;
  color: rgba(238, 246, 255, 0.58);
  font-size: 11px;
  letter-spacing: 0.18em;
}

.card-header strong {
  color: rgba(238, 246, 255, 0.82);
}

.mode-switch {
  display: grid;
  grid-template-columns: 1fr 1fr;
  flex: 1 1 360px;
  gap: 6px;
  padding: 5px;
  border: 1px solid rgba(198, 218, 244, 0.14);
  border-radius: 999px;
  background: rgba(2, 6, 15, 0.36);
}

.mode-switch button {
  min-height: 36px;
  border: none;
  border-radius: 999px;
  background: transparent;
  color: rgba(238, 246, 255, 0.62);
  cursor: pointer;
  font-size: 13px;
  font-weight: 700;
  transition:
    background 0.2s ease,
    color 0.2s ease,
    box-shadow 0.2s ease;
}

.mode-switch button.is-active {
  background: rgba(245, 248, 255, 0.94);
  color: #0f172a;
  box-shadow: 0 12px 28px rgba(210, 229, 255, 0.18);
}

.form {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 14px;
}

.form :deep(.el-form-item) {
  margin-bottom: 0;
}

:deep(.el-input__wrapper) {
  border-radius: 999px;
  background: rgba(2, 6, 15, 0.42);
  box-shadow:
    0 0 0 1px rgba(198, 218, 244, 0.16),
    inset 0 1px 0 rgba(255, 255, 255, 0.04);
}

:deep(.el-input__inner) {
  color: #eef6ff;
}

:deep(.el-input__inner::placeholder) {
  color: rgba(238, 246, 255, 0.42);
}

:deep(.el-input__wrapper.is-focus) {
  box-shadow:
    0 0 0 1px rgba(143, 205, 255, 0.82),
    0 0 28px rgba(92, 179, 255, 0.22);
}

.auth-control-row {
  display: flex;
  grid-column: 1 / -1;
  align-items: center;
  justify-content: center;
  gap: 12px;
  margin-top: 16px;
}

.submit-btn {
  flex: 0 0 auto;
  min-width: 132px;
  height: 34px;
  padding: 0 18px;
  border: none;
  border-radius: 999px;
  background: #f5f8ff;
  color: #0f172a;
  font-size: 12px;
  font-weight: 700;
  box-shadow: 0 18px 42px rgba(210, 229, 255, 0.22);
}

.submit-btn:hover {
  background: #ffffff;
  color: #0f172a;
}

.bottom-strip {
  position: absolute;
  z-index: 3;
  right: 44px;
  bottom: 24px;
  left: 44px;
  justify-content: space-between;
  gap: 18px;
  color: rgba(238, 246, 255, 0.58);
  font-size: 8px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
}

@keyframes grain-drift {
  from {
    background-position:
      0 0,
      48px 62px;
  }

  to {
    background-position:
      122px 122px,
      -48px -34px;
  }
}

@keyframes title-float {
  0%,
  100% {
    transform: translate3d(0, 0, 0);
  }

  50% {
    transform: translate3d(0, -7px, 0);
  }
}

@keyframes title-glow {
  0%,
  100% {
    opacity: 0.92;
    filter: drop-shadow(0 0 10px rgba(164, 210, 255, 0.12));
  }

  50% {
    opacity: 1;
    filter: drop-shadow(0 0 20px rgba(164, 210, 255, 0.2));
  }
}

@media (max-width: 860px) {
  .auth-page {
    padding: 18px;
  }

  .top-nav {
    width: 100%;
  }

  .top-nav nav {
    display: none;
  }

  .hero-shell {
    min-height: calc(100vh - 120px);
    padding-top: 42px;
  }

  .form {
    grid-template-columns: 1fr;
  }

  .auth-control-row {
    flex-direction: column;
    gap: 12px;
  }

  .mode-switch,
  .submit-btn {
    width: 100%;
  }

  .bottom-strip {
    display: none;
  }
}

@media (max-width: 560px) {
  .hero-title {
    font-size: 44px;
  }

  .script-note {
    right: 0;
    bottom: -12px;
    font-size: 17px;
  }

  .auth-card {
    padding: 18px;
    border-radius: 22px;
  }
}

@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    scroll-behavior: auto !important;
  }
}

:global(.cinema-register-dialog) {
  overflow: hidden;
  width: min(500px, calc(100vw - 32px));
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

:global(.cinema-register-dialog::before) {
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

:global(.cinema-register-dialog .el-message-box__header) {
  padding: 24px 26px 6px;
}

:global(.cinema-register-dialog .el-message-box__title) {
  color: rgba(255, 217, 168, 0.78);
  font-family: Inter, "HarmonyOS Sans SC", "MiSans", "PingFang SC", "Microsoft YaHei", sans-serif;
  font-size: 12px;
  font-weight: 800;
  letter-spacing: 0.18em;
}

:global(.cinema-register-dialog .el-message-box__content) {
  padding: 14px 26px 12px;
}

:global(.register-success-question) {
  color: #f8fbff;
  font-family: Inter, "HarmonyOS Sans SC", "MiSans", "PingFang SC", "Microsoft YaHei", sans-serif;
  font-size: 22px;
  font-weight: 800;
  line-height: 1.45;
  text-shadow: 0 0 24px rgba(147, 197, 253, 0.18);
}

:global(.register-success-note) {
  margin-top: 18px;
  color: rgba(238, 246, 255, 0.68);
  font-family: "Segoe Script", "Bradley Hand ITC", "Comic Sans MS", cursive;
  font-size: 16px;
  line-height: 1.8;
  transform: rotate(-1.5deg);
}

:global(.cinema-register-dialog .el-message-box__btns) {
  display: flex;
  justify-content: flex-end;
  padding: 10px 26px 26px;
}

:global(.cinema-register-dialog .el-button) {
  min-width: 112px;
  border-radius: 999px;
  font-weight: 800;
}

:global(.cinema-register-dialog .el-button--primary) {
  border: none;
  background: #f5f8ff;
  color: #0f172a;
  box-shadow: 0 14px 34px rgba(210, 229, 255, 0.16);
}
</style>
