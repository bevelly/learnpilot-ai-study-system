<template>
  <div class="page-container ai-settings-page">
    <div class="page-header ai-page-header">
      <div>
        <div class="page-title">AI 设置</div>
        <div class="page-subtitle">Choose your model gateway. Keep the signal sharp.</div>
      </div>
      <div class="header-actions">
        <el-tag :type="userStore.userInfo?.isVip ? 'success' : 'info'" effect="dark" class="vip-badge">
          {{ userStore.userInfo?.isVip ? 'VIP ACTIVE' : 'BASIC MODE' }}
        </el-tag>
        <el-button v-if="!userStore.userInfo?.isVip" class="vip-entry-button" @click="vipDialogVisible = true">
          成为会员
        </el-button>
      </div>
    </div>

    <div class="ai-info-grid">
      <section class="ai-info-card">
        <div class="info-kicker">PRIORITY 01</div>
        <h3>Personal Gateway</h3>
        <p>你可以配置 DeepSeek、OpenAI、Kimi、Qwen 或自定义接口。个人 Key 优先使用，前端只显示脱敏结果。</p>
      </section>
      <section class="ai-info-card vip-card">
        <div class="info-kicker">VIP PLATFORM ACCESS</div>
        <h3>Multi-model Tokens</h3>
        <p>会员可使用平台代调用能力。当前 DeepSeek 可用，其它大模型通道作为平台能力预留，不向用户暴露 token。</p>
      </section>
    </div>

    <el-card class="card-panel ai-config-card">
      <template #header>
        <div class="card-header">
          <div>
            <div class="card-title">{{ currentProvider.name }} Connection</div>
            <div class="card-subtitle">
              {{ currentConfig ? `已保存：${currentConfig.apiKeyMask}` : '尚未保存个人 KEY' }}
            </div>
          </div>
          <el-tag v-if="currentConfig?.isDefault === 1" type="success" effect="dark">DEFAULT</el-tag>
        </div>
      </template>

      <el-form :model="form" label-width="120px" class="ai-form">
        <el-form-item label="Provider">
          <el-select v-model="form.provider" style="width: 100%" @change="handleProviderChange">
            <el-option
              v-for="item in providerOptions"
              :key="item.value"
              :label="item.name"
              :value="item.value"
            >
              <div class="provider-option">
                <span>{{ item.name }}</span>
                <small>{{ item.status }}</small>
              </div>
            </el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="Base URL">
          <el-input v-model="form.baseUrl" :placeholder="currentProvider.baseUrl" />
        </el-form-item>
        <el-form-item label="模型">
          <el-select
            v-model="form.model"
            filterable
            allow-create
            default-first-option
            style="width: 100%"
          >
            <el-option
              v-for="model in currentProvider.models"
              :key="model"
              :label="model"
              :value="model"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="API Key">
          <div class="api-key-field">
            <input
              v-model="form.apiKey"
              :type="apiKeyVisible ? 'text' : 'password'"
              class="api-key-input"
              placeholder="sk-..."
              autocomplete="off"
            />
            <button
              type="button"
              class="api-key-eye"
              :aria-label="apiKeyVisible ? '隐藏 API Key' : '显示 API Key'"
              @click="apiKeyVisible = !apiKeyVisible"
            >
              <el-icon>
                <Hide v-if="apiKeyVisible" />
                <View v-else />
              </el-icon>
            </button>
          </div>
        </el-form-item>
        <el-form-item label="启用">
          <el-switch v-model="form.enabled" :active-value="1" :inactive-value="0" />
        </el-form-item>
        <el-form-item>
          <el-button class="primary-action" :loading="saving" @click="handleSave">保存配置</el-button>
          <el-button class="secondary-action" :disabled="!currentConfig" @click="handleSetDefault">设为默认</el-button>
          <el-button type="danger" plain :disabled="!currentConfig" @click="handleDelete">删除配置</el-button>
        </el-form-item>
      </el-form>
    </el-card>

    <el-card class="card-panel config-list-card">
      <template #header>
        <div class="card-title">Saved Providers</div>
      </template>
      <el-empty v-if="!configs.length" description="暂无 AI 配置。保存任意 Provider Key 后会显示在这里。" />
      <div v-else class="config-list">
        <article v-for="item in configs" :key="item.provider" class="config-item">
          <div>
            <h4>{{ item.providerName }}</h4>
            <p>{{ item.baseUrl }} / {{ item.model }}</p>
            <span>{{ item.apiKeyMask }}</span>
          </div>
          <div class="config-tags">
            <el-tag :type="item.enabled === 1 ? 'success' : 'info'">
              {{ item.enabled === 1 ? 'Enabled' : 'Disabled' }}
            </el-tag>
            <el-tag v-if="item.isDefault === 1" type="warning">Default</el-tag>
          </div>
        </article>
      </div>
    </el-card>

    <el-dialog
      v-model="vipDialogVisible"
      width="620px"
      :show-close="false"
      custom-class="vip-upgrade-dialog"
    >
      <section class="vip-dialog-content">
        <div class="vip-kicker">VIP PLATFORM ACCESS / MULTI MODEL</div>
        <h2>成为会员，使用平台多模型能力</h2>
        <p>
          平台为会员提供模型 token 代调用能力。当前 DeepSeek 已可用，OpenAI、Kimi、Qwen 等通道已预留，后续补齐 token 后即可接入。
        </p>

        <div class="model-showcase">
          <Transition name="model-slide" mode="out-in">
            <article :key="activePlatformModel.name" class="model-access-card">
              <div class="model-card-topline">
                <span :class="['model-status', activePlatformModel.available ? 'available' : 'pending']">
                  {{ activePlatformModel.available ? 'Available' : 'Token Pending' }}
                </span>
                <span class="model-count">
                  {{ String(activeModelIndex + 1).padStart(2, '0') }} / {{ String(platformModels.length).padStart(2, '0') }}
                </span>
              </div>
              <strong>{{ activePlatformModel.name }}</strong>
              <p>{{ activePlatformModel.desc }}</p>
            </article>
          </Transition>

          <div class="model-dots" aria-label="Platform model carousel">
            <button
              v-for="(item, index) in platformModels"
              :key="item.name"
              type="button"
              :class="{ active: index === activeModelIndex }"
              :aria-label="`Show ${item.name}`"
              @click="selectPlatformModel(index)"
            />
          </div>
        </div>

        <div class="vip-benefits">
          <span>AI 深度错因总结</span>
          <span>无需自备 Key</span>
          <span>复盘建议</span>
          <span>学习报告洞察</span>
          <span>薄弱点分析预留</span>
        </div>
      </section>
      <template #footer>
        <div class="vip-dialog-actions">
          <el-button class="dialog-ghost" @click="vipDialogVisible = false">稍后再说</el-button>
          <el-button class="dialog-primary" @click="goVipPayment">成为会员</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { computed, onBeforeUnmount, onMounted, ref, watch } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Hide, View } from '@element-plus/icons-vue'
import {
  deleteAiConfigApi,
  getAiConfigListApi,
  saveAiConfigApi,
  setDefaultAiConfigApi
} from '../api/aiConfig'
import { useUserStore } from '../stores/user'

const router = useRouter()
const userStore = useUserStore()
const configs = ref([])
const saving = ref(false)
const vipDialogVisible = ref(false)
const apiKeyVisible = ref(false)
const activeModelIndex = ref(0)
let modelCarouselTimer = null

const providerOptions = [
  {
    value: 'deepseek',
    name: 'DeepSeek',
    status: 'Platform available',
    baseUrl: 'https://api.deepseek.com',
    models: ['deepseek-chat', 'deepseek-reasoner', 'deepseek-v4-flash', 'deepseek-v4-pro']
  },
  {
    value: 'openai',
    name: 'OpenAI',
    status: 'Token pending',
    baseUrl: 'https://api.openai.com/v1',
    models: ['gpt-4.1', 'gpt-4.1-mini', 'gpt-4o-mini']
  },
  {
    value: 'kimi',
    name: 'Kimi / Moonshot',
    status: 'Token pending',
    baseUrl: 'https://api.moonshot.cn/v1',
    models: ['moonshot-v1-8k', 'moonshot-v1-32k', 'moonshot-v1-128k']
  },
  {
    value: 'qwen',
    name: '通义千问',
    status: 'Token pending',
    baseUrl: 'https://dashscope.aliyuncs.com/compatible-mode/v1',
    models: ['qwen-plus', 'qwen-turbo', 'qwen-max']
  },
  {
    value: 'custom',
    name: '自定义接口',
    status: 'Bring your own endpoint',
    baseUrl: 'https://your-api.example.com/v1',
    models: ['custom-model']
  }
]

const platformModels = [
  {
    name: 'DeepSeek',
    available: true,
    desc: '当前平台 Key 已支持，可用于会员 AI 总结。'
  },
  {
    name: 'OpenAI',
    available: false,
    desc: '通道已预留，后续补齐平台 token 后开放。'
  },
  {
    name: 'Kimi',
    available: false,
    desc: '适合长上下文复盘，当前作为会员能力预告。'
  },
  {
    name: 'Qwen',
    available: false,
    desc: '国产大模型通道预留，后续可接入平台代调用。'
  }
]

const form = ref({
  provider: 'deepseek',
  baseUrl: 'https://api.deepseek.com',
  model: 'deepseek-chat',
  apiKey: '',
  enabled: 1,
  isDefault: 1
})

const currentProvider = computed(() => providerOptions.find(item => item.value === form.value.provider) || providerOptions[0])
const currentConfig = computed(() => configs.value.find(item => item.provider === form.value.provider))
const activePlatformModel = computed(() => platformModels[activeModelIndex.value] || platformModels[0])

onMounted(async () => {
  if (!userStore.userInfo) {
    await userStore.getProfile()
  }
  await loadConfigs()
})

watch(vipDialogVisible, (visible) => {
  if (visible) {
    activeModelIndex.value = 0
    startModelCarousel()
  } else {
    stopModelCarousel()
  }
})

onBeforeUnmount(() => {
  stopModelCarousel()
})

async function loadConfigs() {
  const list = await getAiConfigListApi()
  configs.value = Array.isArray(list) ? list : []
  applyProviderDefaults(form.value.provider)
}

function handleProviderChange(provider) {
  applyProviderDefaults(provider)
}

function applyProviderDefaults(provider) {
  const meta = providerOptions.find(item => item.value === provider) || providerOptions[0]
  const savedConfig = configs.value.find(item => item.provider === provider)

  form.value.provider = provider
  form.value.baseUrl = savedConfig?.baseUrl || meta.baseUrl
  form.value.model = savedConfig?.model || meta.models[0]
  form.value.enabled = savedConfig?.enabled ?? 1
  form.value.isDefault = savedConfig?.isDefault ?? 1
  form.value.apiKey = ''
}

function startModelCarousel() {
  stopModelCarousel()
  modelCarouselTimer = window.setInterval(() => {
    activeModelIndex.value = (activeModelIndex.value + 1) % platformModels.length
  }, 6000)
}

function stopModelCarousel() {
  if (modelCarouselTimer) {
    window.clearInterval(modelCarouselTimer)
    modelCarouselTimer = null
  }
}

function selectPlatformModel(index) {
  activeModelIndex.value = index
  if (vipDialogVisible.value) {
    startModelCarousel()
  }
}

async function handleSave() {
  if (!form.value.provider || !form.value.baseUrl || !form.value.model || !form.value.apiKey) {
    ElMessage.warning('请补全 Provider、Base URL、模型和 API Key')
    return
  }

  saving.value = true
  try {
    await saveAiConfigApi(form.value)
    form.value.apiKey = ''
    apiKeyVisible.value = false
    ElMessage.success('AI 配置已保存')
    await loadConfigs()
  } catch (error) {
    console.error(error)
    ElMessage.error('AI 配置保存失败')
  } finally {
    saving.value = false
  }
}

async function handleSetDefault() {
  try {
    await setDefaultAiConfigApi(form.value.provider)
    ElMessage.success('已设为默认 AI 配置')
    await loadConfigs()
  } catch (error) {
    console.error(error)
    ElMessage.error('设置默认配置失败')
  }
}

async function handleDelete() {
  try {
    await ElMessageBox.confirm('删除后需要重新填写 API Key，确定继续吗？', '删除 AI 配置', {
      confirmButtonText: '删除',
      cancelButtonText: '取消',
      type: 'warning'
    })
    await deleteAiConfigApi(form.value.provider)
    ElMessage.success('AI 配置已删除')
    await loadConfigs()
  } catch (error) {
    if (error !== 'cancel') {
      console.error(error)
      ElMessage.error('删除配置失败')
    }
  }
}

function goVipPayment() {
  vipDialogVisible.value = false
  router.push('/vip-payment')
}
</script>

<style scoped>
.ai-settings-page {
  display: grid;
  gap: 22px;
}

.ai-page-header {
  align-items: center;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 12px;
  flex-wrap: wrap;
  justify-content: flex-end;
}

.vip-badge {
  border-radius: 999px;
  letter-spacing: 0.08em;
  font-weight: 900;
}

.vip-entry-button,
.primary-action,
.dialog-primary {
  border: none;
  border-radius: 999px;
  background: linear-gradient(135deg, #f8fbff, #cfe3ff);
  color: #0f172a;
  font-weight: 900;
  box-shadow:
    0 14px 34px rgba(210, 229, 255, 0.2),
    inset 0 1px 0 rgba(255, 255, 255, 0.82);
}

.secondary-action,
.dialog-ghost {
  border-color: rgba(198, 218, 244, 0.28);
  border-radius: 999px;
  background: rgba(12, 24, 44, 0.82);
  color: #f2f7ff;
  font-weight: 800;
  box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.06);
}

.ai-info-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 16px;
}

.ai-info-card {
  border: 1px solid rgba(198, 218, 244, 0.22);
  border-radius: 22px;
  padding: 22px;
  background:
    linear-gradient(180deg, rgba(10, 21, 40, 0.96), rgba(8, 16, 32, 0.88)),
    radial-gradient(circle at 18% 0%, rgba(147, 197, 253, 0.28), transparent 38%);
  box-shadow: 0 24px 60px rgba(0, 0, 0, 0.22);
}

.vip-card {
  background:
    linear-gradient(180deg, rgba(10, 21, 40, 0.96), rgba(8, 16, 32, 0.9)),
    radial-gradient(circle at 18% 0%, rgba(255, 217, 168, 0.24), transparent 42%);
}

.info-kicker,
.card-subtitle {
  color: rgba(255, 217, 168, 0.9);
  font-size: 12px;
  font-weight: 900;
  letter-spacing: 0.14em;
  text-transform: uppercase;
}

.ai-info-card h3,
.card-title {
  margin: 8px 0;
  color: #f8fbff;
  font-size: 22px;
  font-weight: 900;
  text-shadow: 0 0 22px rgba(147, 197, 253, 0.18);
}

.ai-info-card p,
.config-item p,
.config-item span {
  margin: 0;
  color: rgba(244, 248, 255, 0.9);
  line-height: 1.75;
}

.card-header,
.config-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
}

.ai-config-card,
.config-list-card {
  border: 1px solid rgba(198, 218, 244, 0.24);
  background:
    linear-gradient(180deg, rgba(7, 16, 32, 0.96), rgba(7, 15, 29, 0.88)),
    radial-gradient(circle at 20% 0%, rgba(147, 197, 253, 0.18), transparent 42%);
}

.ai-form {
  max-width: 820px;
}

.provider-option {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
}

.provider-option small {
  color: #8ea3c0;
  font-size: 12px;
}

:deep(.ai-form .el-form-item__label) {
  color: #f7fbff;
  font-weight: 900;
}

:deep(.ai-form .el-input__wrapper),
:deep(.ai-form .el-select__wrapper) {
  background: rgba(236, 243, 255, 0.98);
  box-shadow:
    0 0 0 1px rgba(198, 218, 244, 0.42) inset,
    0 14px 34px rgba(0, 0, 0, 0.12);
}

:deep(.ai-form .el-input__inner),
:deep(.ai-form .el-select__placeholder),
:deep(.ai-form .el-select__selected-item) {
  color: #172033;
  font-weight: 800;
}

.api-key-field {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 46px;
  align-items: center;
  width: 100%;
  overflow: hidden;
  border: 1px solid rgba(147, 197, 253, 0.32);
  border-radius: 14px;
  background:
    linear-gradient(180deg, rgba(9, 18, 34, 0.98), rgba(7, 15, 29, 0.94)),
    radial-gradient(circle at 0% 0%, rgba(147, 197, 253, 0.18), transparent 42%);
  box-shadow:
    0 16px 36px rgba(0, 0, 0, 0.16),
    inset 0 1px 0 rgba(255, 255, 255, 0.08);
}

.api-key-input {
  width: 100%;
  min-width: 0;
  height: 44px;
  border: none;
  outline: none;
  padding: 0 16px;
  background: transparent;
  color: #f8fbff;
  font-family: "Courier New", Consolas, monospace;
  font-size: 15px;
  font-weight: 800;
  letter-spacing: 0.02em;
}

.api-key-input::placeholder {
  color: rgba(180, 196, 220, 0.76);
}

.api-key-eye {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  height: 44px;
  border: none;
  border-left: 1px solid rgba(198, 218, 244, 0.16);
  background: rgba(255, 255, 255, 0.06);
  color: rgba(238, 246, 255, 0.82);
  cursor: pointer;
  transition:
    background 0.2s ease,
    color 0.2s ease;
}

.api-key-eye:hover {
  background: rgba(147, 197, 253, 0.16);
  color: #ffffff;
}

.config-list {
  display: grid;
  gap: 12px;
}

.config-item {
  padding: 16px;
  border: 1px solid rgba(198, 218, 244, 0.18);
  border-radius: 18px;
  background: rgba(9, 18, 34, 0.78);
}

.config-item h4 {
  margin: 0 0 6px;
  color: #f8fbff;
  font-size: 17px;
}

.config-tags {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
  justify-content: flex-end;
}

.vip-dialog-content {
  position: relative;
  z-index: 1;
  padding: 24px;
  border: 1px solid rgba(15, 23, 42, 0.1);
  border-radius: 24px;
  background:
    linear-gradient(180deg, rgba(248, 251, 255, 0.96), rgba(235, 242, 252, 0.9)),
    radial-gradient(circle at 88% 8%, rgba(147, 197, 253, 0.28), transparent 34%),
    radial-gradient(circle at 10% 0%, rgba(255, 217, 168, 0.42), transparent 36%);
  box-shadow:
    inset 0 1px 0 rgba(255, 255, 255, 0.88),
    0 24px 70px rgba(5, 12, 25, 0.2);
}

.vip-kicker {
  color: #6f7787;
  font-size: 11px;
  font-weight: 900;
  letter-spacing: 0.18em;
}

.vip-dialog-content h2 {
  margin: 14px 0 12px;
  color: #1d2736;
  font-size: 28px;
  line-height: 1.28;
  text-shadow: 0 10px 30px rgba(15, 23, 42, 0.08);
}

.vip-dialog-content p {
  margin: 0;
  color: #4b5565;
  font-size: 15px;
  line-height: 1.8;
}

.model-showcase {
  margin-top: 22px;
}

.model-access-card {
  min-height: 206px;
  padding: 24px;
  border: 1px solid rgba(148, 163, 184, 0.32);
  border-radius: 24px;
  background:
    linear-gradient(145deg, rgba(11, 20, 36, 0.98), rgba(29, 41, 61, 0.94)),
    radial-gradient(circle at 8% 0%, rgba(147, 197, 253, 0.28), transparent 38%),
    radial-gradient(circle at 100% 100%, rgba(255, 217, 168, 0.16), transparent 42%);
  box-shadow:
    0 24px 56px rgba(15, 23, 42, 0.28),
    inset 0 1px 0 rgba(255, 255, 255, 0.08);
}

.model-card-topline {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  margin-bottom: 22px;
}

.model-count {
  color: rgba(226, 232, 240, 0.78);
  font-family: "Courier New", Consolas, monospace;
  font-size: 12px;
  font-weight: 900;
  letter-spacing: 0.16em;
}

.model-status {
  display: inline-flex;
  padding: 6px 10px;
  border-radius: 999px;
  font-size: 10px;
  font-weight: 900;
  letter-spacing: 0.1em;
  text-transform: uppercase;
}

.model-status.available {
  color: #06351c;
  background: #b8ffd3;
}

.model-status.pending {
  color: #3a2b10;
  background: #ffe3ad;
  border: 1px solid rgba(119, 88, 36, 0.2);
}

.model-access-card strong {
  display: block;
  margin-bottom: 14px;
  color: #f8fbff;
  font-size: 34px;
  line-height: 1;
  letter-spacing: -0.02em;
  text-shadow: 0 0 28px rgba(147, 197, 253, 0.22);
}

.model-access-card p {
  max-width: 480px;
  color: rgba(241, 245, 249, 0.9);
  font-size: 17px;
  font-weight: 700;
  line-height: 1.9;
}

.model-dots {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 9px;
  margin-top: 16px;
}

.model-dots button {
  width: 9px;
  height: 9px;
  padding: 0;
  border: 1px solid rgba(75, 85, 101, 0.3);
  border-radius: 999px;
  background: rgba(75, 85, 101, 0.22);
  cursor: pointer;
  transition:
    width 0.24s ease,
    background 0.24s ease,
    border-color 0.24s ease;
}

.model-dots button.active {
  width: 28px;
  border-color: rgba(30, 41, 59, 0.6);
  background: linear-gradient(135deg, #253247, #7e8798);
}

.model-slide-enter-active,
.model-slide-leave-active {
  transition:
    opacity 0.42s ease,
    transform 0.42s ease,
    filter 0.42s ease;
}

.model-slide-enter-from {
  opacity: 0;
  transform: translateY(14px) scale(0.985);
  filter: blur(8px);
}

.model-slide-leave-to {
  opacity: 0;
  transform: translateY(-10px) scale(0.99);
  filter: blur(8px);
}

.vip-benefits {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  margin-top: 20px;
}

.vip-benefits span {
  padding: 8px 12px;
  border: 1px solid rgba(149, 114, 67, 0.2);
  border-radius: 999px;
  background: rgba(255, 217, 168, 0.5);
  color: #5b4630;
  font-size: 12px;
  font-weight: 900;
}

.vip-dialog-actions {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
}

:global(.vip-upgrade-dialog) {
  overflow: hidden;
  border: 1px solid rgba(198, 218, 244, 0.24);
  border-radius: 28px;
  background:
    linear-gradient(180deg, rgba(4, 10, 22, 0.99), rgba(7, 15, 29, 0.96)),
    radial-gradient(circle at 50% 0%, rgba(147, 197, 253, 0.2), transparent 44%);
  box-shadow:
    0 34px 100px rgba(0, 0, 0, 0.46),
    inset 0 1px 0 rgba(255, 255, 255, 0.08);
  backdrop-filter: blur(22px);
}

:global(.vip-upgrade-dialog::before) {
  content: "";
  position: absolute;
  inset: 0;
  pointer-events: none;
  background-image:
    radial-gradient(circle, rgba(255, 255, 255, 0.24) 0 0.7px, transparent 1.1px),
    radial-gradient(circle, rgba(0, 0, 0, 0.28) 0 0.8px, transparent 1.2px);
  background-size: 96px 96px, 72px 72px;
  opacity: 0.16;
}

:global(.vip-upgrade-dialog .el-dialog__header) {
  display: none;
}

:global(.vip-upgrade-dialog .el-dialog__body) {
  padding: 24px 24px 10px;
}

:global(.vip-upgrade-dialog .el-dialog__footer) {
  position: relative;
  z-index: 1;
  padding: 14px 30px 30px;
}

@media (max-width: 760px) {
  .ai-page-header,
  .card-header,
  .config-item {
    align-items: flex-start;
    flex-direction: column;
  }

  .header-actions {
    justify-content: flex-start;
  }

  .ai-info-grid {
    grid-template-columns: 1fr;
  }

  .vip-dialog-content {
    padding: 18px;
  }

  .vip-dialog-content h2 {
    font-size: 22px;
  }

  .model-access-card {
    min-height: 190px;
    padding: 20px;
  }

  .model-access-card strong {
    font-size: 28px;
  }

  .vip-dialog-actions {
    flex-direction: column-reverse;
  }
}

@media (prefers-reduced-motion: reduce) {
  .model-slide-enter-active,
  .model-slide-leave-active,
  .model-dots button {
    transition: none;
  }

  .model-slide-enter-from,
  .model-slide-leave-to {
    filter: none;
    transform: none;
  }
}
</style>
