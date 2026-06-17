<template>
  <div class="vip-payment-page">
    <section class="payment-hero">
      <div>
        <div class="payment-kicker">VIP UPGRADE / LEARNPILOT</div>
        <h1>Unlock the deeper signal.</h1>
        <p>开通 30 天会员，直接使用平台 AI 做深度错因总结，让每一次刷题都更接近真正掌握。</p>
      </div>
      <div class="orbit-card">
        <span>30 DAYS</span>
        <strong>VIP Pass</strong>
      </div>
    </section>

    <section class="payment-grid">
      <article class="plan-card">
        <div class="plan-topline">
          <span>Recommended</span>
          <span>Simulation</span>
        </div>
        <h2>LearnPilot VIP</h2>
        <div class="price-row">
          <span class="price">¥ 19.9</span>
          <span class="period">/ 30 days</span>
        </div>
        <p class="plan-copy">当前为模拟支付，不会产生真实扣款。确认后将为当前账号开通 30 天 VIP。</p>

        <div class="payment-method-section">
          <div class="section-label">Choose payment method</div>
          <div class="method-grid">
            <button
              v-for="method in paymentMethods"
              :key="method.value"
              type="button"
              :class="['method-card', method.value, { active: selectedPayment === method.value }]"
              @click="selectedPayment = method.value"
            >
              <span class="method-mark">{{ method.mark }}</span>
              <span>
                <strong>{{ method.label }}</strong>
                <small>{{ method.subtitle }}</small>
              </span>
            </button>
          </div>

          <div :class="['mock-pay-panel', activePayment.value]">
            <div class="mock-qr" aria-label="Mock payment QR code">
              <span v-for="index in 25" :key="index" />
            </div>
            <div class="mock-pay-copy">
              <div class="payment-kicker">{{ activePayment.label }} / MOCK PAY</div>
              <h3>{{ activePayment.panelTitle }}</h3>
              <p>{{ activePayment.description }}</p>
              <div class="order-meta">
                <span>Amount <strong>¥ 19.9</strong></span>
                <span>Valid for <strong>10 min</strong></span>
              </div>
            </div>
          </div>
        </div>

        <p class="simulation-note">Simulation only. No real charge will be made.</p>
        <el-button class="confirm-button" :loading="paying" @click="confirmPayment">
          Confirm {{ activePayment.label }} Payment
        </el-button>
        <el-button class="back-button" text @click="router.push('/problems')">
          Back to Problems
        </el-button>
      </article>

      <article class="benefit-card">
        <div class="payment-kicker">MEMBER BENEFITS</div>
        <div class="benefit-list">
          <div v-for="item in benefits" :key="item.title" class="benefit-item">
            <span>{{ item.no }}</span>
            <div>
              <h3>{{ item.title }}</h3>
              <p>{{ item.desc }}</p>
            </div>
          </div>
        </div>
      </article>
    </section>
  </div>
</template>

<script setup>
import { computed, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { activateVipApi } from '../api/auth'
import { useUserStore } from '../stores/user'

const router = useRouter()
const userStore = useUserStore()
const paying = ref(false)
const selectedPayment = ref('alipay')

const paymentMethods = [
  {
    value: 'alipay',
    label: 'Alipay',
    subtitle: 'Blue orbital checkout',
    mark: 'A',
    panelTitle: 'Scan with Alipay',
    description: 'Open Alipay and scan this mock QR code. This page only simulates the payment confirmation.'
  },
  {
    value: 'wechat',
    label: 'WeChat Pay',
    subtitle: 'Green signal checkout',
    mark: 'W',
    panelTitle: 'Scan with WeChat',
    description: 'Open WeChat Pay and scan this mock QR code. Confirming here will activate the simulated VIP pass.'
  }
]

const activePayment = computed(() => {
  return paymentMethods.find(item => item.value === selectedPayment.value) || paymentMethods[0]
})

const benefits = [
  {
    no: '01',
    title: 'AI 深度错因总结',
    desc: '使用平台 AI 结合题目、错因、笔记，生成更具体的复盘建议。'
  },
  {
    no: '02',
    title: '无需配置个人 Key',
    desc: '不用自己准备 API Key，也能直接使用平台 AI 能力。'
  },
  {
    no: '03',
    title: '学习洞察预留',
    desc: '后续可扩展周报总结、薄弱点分析和下一步任务推荐。'
  }
]

async function confirmPayment() {
  paying.value = true
  try {
    await activateVipApi()
    await userStore.getProfile()
    ElMessage.success(`VIP activated via ${activePayment.value.label} simulation.`)
    router.push('/problems')
  } catch (error) {
    console.error(error)
    ElMessage.error('模拟支付失败，请稍后重试')
  } finally {
    paying.value = false
  }
}
</script>

<style scoped>
.vip-payment-page {
  display: grid;
  gap: 24px;
  padding: 28px;
  color: #eef6ff;
}

.payment-hero,
.plan-card,
.benefit-card {
  position: relative;
  overflow: hidden;
  border: 1px solid rgba(198, 218, 244, 0.16);
  background:
    linear-gradient(180deg, rgba(8, 16, 32, 0.9), rgba(8, 16, 32, 0.72)),
    radial-gradient(circle at 50% 0%, rgba(147, 197, 253, 0.16), transparent 44%);
  box-shadow:
    0 30px 80px rgba(0, 0, 0, 0.26),
    inset 0 1px 0 rgba(255, 255, 255, 0.08);
  backdrop-filter: blur(20px);
}

.payment-hero {
  display: flex;
  justify-content: space-between;
  gap: 24px;
  align-items: center;
  min-height: 250px;
  padding: 34px;
  border-radius: 30px;
}

.payment-kicker {
  color: rgba(255, 217, 168, 0.78);
  font-size: 12px;
  font-weight: 900;
  letter-spacing: 0.18em;
}

.payment-hero h1 {
  margin: 18px 0 16px;
  color: #f8fbff;
  font-size: clamp(38px, 6vw, 76px);
  line-height: 0.98;
  letter-spacing: 0.01em;
  text-shadow: 0 0 34px rgba(147, 197, 253, 0.22);
}

.payment-hero p,
.plan-copy,
.benefit-item p {
  color: rgba(238, 246, 255, 0.68);
  line-height: 1.8;
}

.payment-hero p {
  max-width: 620px;
  margin: 0;
  font-size: 16px;
}

.orbit-card {
  flex: 0 0 210px;
  aspect-ratio: 1;
  display: grid;
  place-content: center;
  text-align: center;
  border: 1px solid rgba(147, 197, 253, 0.2);
  border-radius: 50%;
  background:
    radial-gradient(circle, rgba(255, 217, 168, 0.18), transparent 58%),
    rgba(255, 255, 255, 0.04);
  box-shadow: 0 0 80px rgba(147, 197, 253, 0.12);
}

.orbit-card span {
  color: rgba(255, 217, 168, 0.78);
  font-size: 12px;
  font-weight: 900;
  letter-spacing: 0.16em;
}

.orbit-card strong {
  margin-top: 8px;
  color: #f8fbff;
  font-size: 28px;
}

.payment-grid {
  display: grid;
  grid-template-columns: minmax(320px, 0.8fr) minmax(0, 1.2fr);
  gap: 20px;
}

.plan-card,
.benefit-card {
  border-radius: 26px;
  padding: 26px;
}

.plan-topline {
  display: flex;
  justify-content: space-between;
  gap: 12px;
}

.plan-topline span {
  padding: 7px 10px;
  border: 1px solid rgba(255, 217, 168, 0.22);
  border-radius: 999px;
  color: rgba(255, 235, 199, 0.9);
  background: rgba(255, 217, 168, 0.1);
  font-size: 11px;
  font-weight: 900;
  letter-spacing: 0.08em;
  text-transform: uppercase;
}

.plan-card h2 {
  margin: 28px 0 12px;
  color: #f8fbff;
  font-size: 28px;
}

.price-row {
  display: flex;
  align-items: baseline;
  gap: 10px;
}

.price {
  color: #f8fbff;
  font-size: 48px;
  font-weight: 900;
}

.period {
  color: rgba(238, 246, 255, 0.52);
}

.payment-method-section {
  margin-top: 24px;
}

.section-label {
  margin-bottom: 12px;
  color: rgba(255, 217, 168, 0.82);
  font-size: 12px;
  font-weight: 900;
  letter-spacing: 0.14em;
  text-transform: uppercase;
}

.method-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 12px;
}

.method-card {
  display: grid;
  grid-template-columns: 42px 1fr;
  align-items: center;
  gap: 12px;
  min-width: 0;
  padding: 14px;
  border: 1px solid rgba(198, 218, 244, 0.14);
  border-radius: 18px;
  background:
    linear-gradient(180deg, rgba(15, 28, 50, 0.82), rgba(8, 16, 32, 0.72)),
    radial-gradient(circle at 0% 0%, rgba(147, 197, 253, 0.12), transparent 46%);
  color: #eef6ff;
  text-align: left;
  cursor: pointer;
  transition:
    border-color 0.22s ease,
    box-shadow 0.22s ease,
    transform 0.22s ease,
    background 0.22s ease;
}

.method-card:hover,
.method-card.active {
  transform: translateY(-2px);
  border-color: rgba(248, 251, 255, 0.46);
}

.method-card.alipay.active {
  box-shadow:
    0 18px 42px rgba(22, 119, 255, 0.24),
    inset 0 1px 0 rgba(255, 255, 255, 0.1);
}

.method-card.wechat.active {
  box-shadow:
    0 18px 42px rgba(7, 193, 96, 0.22),
    inset 0 1px 0 rgba(255, 255, 255, 0.1);
}

.method-mark {
  display: grid;
  place-items: center;
  width: 42px;
  height: 42px;
  border-radius: 14px;
  color: #06101f;
  font-size: 18px;
  font-weight: 1000;
}

.method-card.alipay .method-mark {
  background: linear-gradient(135deg, #d8ecff, #4ca5ff);
}

.method-card.wechat .method-mark {
  background: linear-gradient(135deg, #d9ffe8, #47dc85);
}

.method-card strong {
  display: block;
  color: #f8fbff;
  font-size: 15px;
}

.method-card small {
  display: block;
  margin-top: 3px;
  color: rgba(238, 246, 255, 0.58);
  font-size: 12px;
}

.mock-pay-panel {
  display: grid;
  grid-template-columns: 128px 1fr;
  gap: 16px;
  align-items: center;
  margin-top: 14px;
  padding: 16px;
  border: 1px solid rgba(198, 218, 244, 0.14);
  border-radius: 22px;
  background:
    linear-gradient(135deg, rgba(10, 20, 38, 0.94), rgba(15, 28, 50, 0.78)),
    radial-gradient(circle at 0% 0%, rgba(147, 197, 253, 0.18), transparent 42%);
}

.mock-pay-panel.wechat {
  background:
    linear-gradient(135deg, rgba(10, 20, 38, 0.94), rgba(15, 36, 38, 0.78)),
    radial-gradient(circle at 0% 0%, rgba(7, 193, 96, 0.18), transparent 42%);
}

.mock-qr {
  display: grid;
  grid-template-columns: repeat(5, 1fr);
  gap: 5px;
  width: 128px;
  height: 128px;
  padding: 12px;
  border: 1px solid rgba(248, 251, 255, 0.2);
  border-radius: 20px;
  background: #f8fbff;
  box-shadow: 0 18px 40px rgba(0, 0, 0, 0.22);
}

.mock-qr span {
  border-radius: 3px;
  background: rgba(15, 23, 42, 0.18);
}

.mock-qr span:nth-child(2n),
.mock-qr span:nth-child(7),
.mock-qr span:nth-child(13),
.mock-qr span:nth-child(19),
.mock-qr span:nth-child(23) {
  background: #111827;
}

.mock-pay-copy h3 {
  margin: 8px 0;
  color: #f8fbff;
  font-size: 20px;
}

.mock-pay-copy p {
  margin: 0;
  color: rgba(238, 246, 255, 0.68);
  line-height: 1.7;
}

.order-meta {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-top: 12px;
}

.order-meta span {
  padding: 6px 9px;
  border: 1px solid rgba(255, 217, 168, 0.2);
  border-radius: 999px;
  color: rgba(238, 246, 255, 0.72);
  background: rgba(255, 217, 168, 0.08);
  font-size: 12px;
}

.order-meta strong {
  color: #f8fbff;
}

.simulation-note {
  margin: 16px 0 0;
  color: rgba(255, 217, 168, 0.82);
  font-size: 12px;
  font-weight: 800;
  letter-spacing: 0.04em;
}

.confirm-button {
  width: 100%;
  height: 46px;
  margin-top: 22px;
  border: none;
  border-radius: 999px;
  background: #f5f8ff;
  color: #0f172a;
  font-weight: 900;
  box-shadow: 0 18px 42px rgba(210, 229, 255, 0.18);
}

.back-button {
  width: 100%;
  margin-top: 10px;
  color: rgba(238, 246, 255, 0.64);
}

.benefit-list {
  display: grid;
  gap: 14px;
  margin-top: 20px;
}

.benefit-item {
  display: grid;
  grid-template-columns: 48px 1fr;
  gap: 14px;
  padding: 16px;
  border: 1px solid rgba(198, 218, 244, 0.12);
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.04);
}

.benefit-item > span {
  color: rgba(255, 217, 168, 0.78);
  font-weight: 900;
}

.benefit-item h3 {
  margin: 0 0 6px;
  color: #f8fbff;
}

.benefit-item p {
  margin: 0;
}

@media (max-width: 900px) {
  .vip-payment-page {
    padding: 18px;
  }

  .payment-hero,
  .payment-grid {
    grid-template-columns: 1fr;
  }

  .payment-hero {
    flex-direction: column;
    align-items: flex-start;
  }

  .orbit-card {
    flex-basis: auto;
    width: min(210px, 72vw);
  }

  .method-grid,
  .mock-pay-panel {
    grid-template-columns: 1fr;
  }

  .mock-qr {
    width: min(128px, 100%);
    justify-self: center;
  }
}
</style>
