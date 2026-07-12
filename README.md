# LearnPilot

[![CI](https://github.com/bevelly/learnpilot-ai-study-system/actions/workflows/ci.yml/badge.svg)](https://github.com/bevelly/learnpilot-ai-study-system/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Contributions welcome](https://img.shields.io/badge/contributions-welcome-brightgreen.svg)](CONTRIBUTING.md)

LearnPilot 是一个面向算法学习与复盘的学习闭环系统。它把学习计划、每日任务、刷题记录、错题复盘、学习统计、AI 总结和 VIP 模拟会员能力放在同一个工作台里，帮助用户按「Plan -> Task -> Problem -> Review -> Stat」的路径持续迭代。

这是一个早期开源 AI 教育工具项目，目标是为算法学习者提供可部署、可二次开发的学习闭环模板。项目正在持续完善文档、测试、安全默认值、部署流程和维护规范，后续计划见 [ROADMAP.md](ROADMAP.md)。

维护入口：[贡献指南](CONTRIBUTING.md) · [路线图](ROADMAP.md) · [安全策略](SECURITY.md) · [建议初始 Issues](.github/ISSUE_SEEDS.md)

项目采用前后端分离架构：

- 前端：Vue 3 + Vite + Element Plus + Pinia + Vue Router + ECharts
- 后端：Spring Boot 3 + Java 21 + MyBatis + MySQL + Redis + JWT
- AI：支持平台 DeepSeek 配置、用户自带 API Key、自定义模型接口
- 会员：支持 VIP 状态展示、模拟支付、平台 AI 能力入口

## 项目截图

### 登录入口

![登录页面](docs/login.png)

### 学习仪表盘

![学习仪表盘](docs/dashboard-overview.png)

### 刷题记录

![刷题记录](docs/problem-list.png)

### AI 设置与会员能力

![AI 设置](docs/ai-settings-basic.png)

![VIP 多模型弹窗](docs/ai-settings-vip-dialog.png)

### VIP 模拟支付

![VIP 模拟支付](docs/vip-payment.png)

### Apifox 前后端联调

![Apifox 新增计划接口](docs/api-plan-create.png)

## 功能特性

- 用户认证
  - 注册、登录、退出登录
  - JWT 鉴权
  - 登录后获取用户资料与 VIP 状态

- 学习计划
  - 新增、编辑、删除、分页查询学习计划
  - 支持计划周期、状态与描述

- 每日任务
  - 新增、编辑、删除任务
  - 查看全部任务、今日任务、按日期筛选任务
  - 支持任务完成状态统计

- 刷题记录
  - 记录题目名称、平台、题目链接、难度、算法标签、状态、耗时、笔记
  - 支持筛选、分页、查看详情、编辑、删除
  - 支持从题目创建复盘
  - 支持收藏题目
  - 表格内部滚动，操作区收敛为更紧凑的按钮布局

- 错题复盘
  - 创建、编辑、删除复盘记录
  - 查看全部复盘和今日复盘
  - 支持掌握程度、下次复盘时间、复盘次数
  - 支持完成复盘

- 学习报表
  - 总览数据
  - 标签统计
  - 任务状态统计
  - 题目状态统计
  - 难度分布统计
  - 周报展示

- AI 总结
  - 对刷题记录生成错因总结和复盘建议
  - 优先级：用户自带默认 Key -> VIP 平台 Key -> 基础规则总结
  - 非 VIP 用户可继续使用基础总结
  - 用户可在 AI 设置页配置 DeepSeek、OpenAI、Kimi、Qwen 或 Custom 接口
  - 已保存 API Key 只展示脱敏值，不回显完整 Key

- VIP 与模拟支付
  - 非 VIP 用户可从刷题页或 AI 设置页进入会员引导
  - `/vip-payment` 页面支持 Alipay / WeChat Pay 两种模拟支付方式
  - 点击确认后调用后端模拟开通 VIP，有效期默认 30 天
  - 当前不接入真实支付平台，不产生真实扣款

- 视觉体验
  - 登录、注册页采用科幻电影感视觉
  - 登录后主页面采用深色控制台风格
  - 侧边栏固定，页面内容独立滚动
  - 首次登录引导、登录欢迎弹窗、退出确认弹窗、注册成功弹窗与主题统一

## 项目结构

```text
learnpilot/
├─ learnpilot-backend/           # Spring Boot 后端
│  ├─ src/main/java/com/learnpilot/
│  │  ├─ controller/             # API 控制器
│  │  ├─ service/                # 业务接口与实现
│  │  ├─ mapper/                 # MyBatis Mapper
│  │  ├─ dto/                    # 请求 DTO
│  │  ├─ vo/                     # 响应 VO
│  │  ├─ entity/                 # 数据库实体
│  │  ├─ config/                 # 配置类
│  │  ├─ filter/                 # JWT 等过滤器
│  │  └─ common/                 # 通用返回、上下文、异常
│  ├─ src/main/resources/
│  │  ├─ mapper/                 # MyBatis XML
│  │  └─ application.yaml        # 后端配置
│  ├─ Dockerfile
│  └─ pom.xml
├─ learnpilot-frontend/          # Vue 前端
│  ├─ src/
│  │  ├─ api/                    # 前端 API 封装
│  │  ├─ router/                 # 路由与登录守卫
│  │  ├─ stores/                 # Pinia 状态
│  │  ├─ views/                  # 页面
│  │  ├─ components/             # 公共组件
│  │  └─ styles/                 # 全局样式
│  ├─ Dockerfile
│  ├─ nginx.conf
│  ├─ vite.config.js
│  └─ package.json
├─ learnpilot.sql                # 数据库初始化脚本
├─ docker-compose.yml            # MySQL / Redis / 后端 / 前端编排
├─ .env.example                  # AI 配置示例
├─ CONTRIBUTING.md               # 贡献指南
├─ LICENSE                       # 开源许可证
├─ ROADMAP.md                    # 维护路线图
└─ README.md
```

## 环境要求

本地开发建议：

- JDK 21+
- Maven 3.9+
- Node.js 22+
- npm 10+
- MySQL 8+
- Redis 7+

Docker 部署建议：

- Docker
- Docker Compose

## 快速开始：本地开发

### 1. 克隆项目

```bash
git clone https://github.com/bevelly/learnpilot-ai-study-system.git
cd learnpilot-ai-study-system
```

### 2. 初始化数据库

创建数据库：

```sql
CREATE DATABASE learnpilot DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

导入脚本：

```bash
mysql -uroot -p learnpilot < learnpilot.sql
```

`learnpilot.sql` 会创建核心表：

- `sys_user`
- `study_plan`
- `study_task`
- `problem_record`
- `review_record`
- `user_ai_config`

其中 `sys_user` 包含 VIP 字段：

- `vip_status`
- `vip_expire_time`

### 3. 启动 Redis

如果本机已有 Redis：

```bash
redis-server
```

也可以只用 Docker 启动 Redis：

```bash
docker run --name learnpilot-redis -p 6379:6379 -d redis:7-alpine
```

### 4. 配置后端

后端默认读取 [application.yaml](learnpilot-backend/src/main/resources/application.yaml)：

```yaml
server:
  port: 8080

spring:
  datasource:
    url: ${SPRING_DATASOURCE_URL:jdbc:mysql://localhost:3306/learnpilot?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true}
    username: ${SPRING_DATASOURCE_USERNAME:root}
    password: ${SPRING_DATASOURCE_PASSWORD:learnpilot_dev_password}
  data:
    redis:
      host: localhost
      port: 6379

security:
  jwt:
    secret: ${JWT_SECRET:learnpilot-dev-jwt-secret-change-me-32-bytes}
    expiration-millis: ${JWT_EXPIRATION_MILLIS:86400000}

ai:
  provider: deepseek
  base-url: ${AI_BASE_URL:https://api.deepseek.com}
  api-key: ${AI_API_KEY:}
  model: ${AI_MODEL:deepseek-v4-flash}
```

建议用环境变量覆盖敏感配置：

```bash
set SPRING_DATASOURCE_PASSWORD=your_local_database_password
set JWT_SECRET=replace_with_at_least_32_random_bytes
set AI_API_KEY=your_deepseek_api_key
```

PowerShell：

```powershell
$env:SPRING_DATASOURCE_PASSWORD="your_local_database_password"
$env:JWT_SECRET="replace_with_at_least_32_random_bytes"
$env:AI_API_KEY="your_deepseek_api_key"
```

新注册用户密码使用 BCrypt 存储。旧数据库中遗留的 MD5 或明文演示密码仅作为兼容登录路径，登录成功后会自动升级为 BCrypt 哈希。

如果你使用 Docker 启动的 MySQL 并映射到本机 `3307`，本地后端需要把数据库 URL 改成 `localhost:3307`，或通过环境变量覆盖：

```powershell
$env:SPRING_DATASOURCE_URL="jdbc:mysql://localhost:3307/learnpilot?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true"
```

### 5. 启动后端

```bash
cd learnpilot-backend
mvn spring-boot:run
```

后端默认地址：

```text
http://localhost:8080
```

健康检查可访问：

```text
GET http://localhost:8080/api/test
```

### 6. 启动前端

```bash
cd learnpilot-frontend
npm install
npm run dev
```

前端默认地址：

```text
http://localhost:5173
```

常用页面：

- `/login`
- `/register`
- `/dashboard`
- `/plans`
- `/tasks`
- `/problems`
- `/reviews`
- `/weekly`
- `/ai-settings`
- `/vip-payment`

## Docker 部署

### 1. 配置环境变量

复制 `.env.example` 为 `.env`：

```bash
cp .env.example .env
```

把其中的密钥替换为你自己的 Key：

```env
AI_API_KEY=your_deepseek_api_key
AI_PROVIDER=deepseek
AI_BASE_URL=https://api.deepseek.com
AI_MODEL=deepseek-v4-flash
JWT_SECRET=replace_with_at_least_32_random_bytes
JWT_EXPIRATION_MILLIS=86400000
MYSQL_ROOT_PASSWORD=learnpilot_dev_password
SPRING_DATASOURCE_USERNAME=root
SPRING_DATASOURCE_PASSWORD=learnpilot_dev_password
```

不要把真实 API Key、数据库密码或其它私密配置提交到 Git。

### 2. 构建后端 Jar

后端 Dockerfile 依赖 `target/*.jar`，需要先打包：

```bash
cd learnpilot-backend
mvn clean package -DskipTests
cd ..
```

### 3. 构建前端镜像

当前 `docker-compose.yml` 中前端服务使用 `image: learnpilot-frontend`，需要先构建镜像：

```bash
docker build -t learnpilot-frontend ./learnpilot-frontend
```

### 4. 启动服务

```bash
docker compose up -d --build
```

服务端口：

- 前端：`http://localhost:5173`
- 后端：`http://localhost:8080`
- MySQL：本机 `3307` -> 容器 `3306`
- Redis：`6379`

首次启动后，需要将 `learnpilot.sql` 导入 Docker MySQL：

```bash
docker exec -i learnpilot-mysql mysql -uroot -p learnpilot < learnpilot.sql
```

## 常用命令

前端：

```bash
cd learnpilot-frontend
npm run dev
npm run build
npm run preview
```

后端：

```bash
cd learnpilot-backend
mvn spring-boot:run
mvn test
mvn clean package -DskipTests
```

Docker：

```bash
docker compose up -d --build
docker compose logs -f backend
docker compose logs -f frontend
docker compose down
```

## API 概览

所有需要登录的接口都通过请求头传递 Token：

```http
Authorization: Bearer <token>
```

前端封装位于 [learnpilot-frontend/src/api](learnpilot-frontend/src/api)。

### 认证与用户

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| POST | `/api/auth/register` | 注册 |
| POST | `/api/auth/login` | 登录 |
| POST | `/api/auth/logout` | 退出登录 |
| GET | `/api/user/profile` | 获取当前用户资料 |
| POST | `/api/user/vip/activate` | 模拟开通 VIP |

### 学习计划

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| POST | `/api/plans` | 新增计划 |
| GET | `/api/plans` | 分页查询计划 |
| GET | `/api/plans/{id}` | 查询计划详情 |
| PUT | `/api/plans/{id}` | 更新计划 |
| DELETE | `/api/plans/{id}` | 删除计划 |

### 每日任务

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| POST | `/api/tasks` | 新增任务 |
| GET | `/api/tasks` | 分页查询任务 |
| GET | `/api/tasks/today` | 查询今日任务 |
| GET | `/api/tasks/date` | 按日期查询任务 |
| GET | `/api/tasks/{id}` | 查询任务详情 |
| PUT | `/api/tasks/{id}` | 更新任务 |
| PATCH | `/api/tasks/{id}/complete` | 标记完成 |
| DELETE | `/api/tasks/{id}` | 删除任务 |

### 刷题记录

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| POST | `/api/problems` | 新增刷题记录 |
| GET | `/api/problems` | 分页查询刷题记录 |
| GET | `/api/problems/{id}` | 查询题目详情 |
| PUT | `/api/problems/{id}` | 更新题目记录 |
| PATCH | `/api/problems/{id}/favorite` | 收藏/取消收藏 |
| DELETE | `/api/problems/{id}` | 删除题目记录 |

### 错题复盘

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| POST | `/api/reviews` | 新增复盘 |
| GET | `/api/reviews` | 分页查询复盘 |
| GET | `/api/reviews/today` | 查询今日复盘 |
| GET | `/api/reviews/{id}` | 查询复盘详情 |
| PUT | `/api/reviews/{id}` | 更新复盘 |
| PATCH | `/api/reviews/{id}/finish` | 完成复盘 |
| DELETE | `/api/reviews/{id}` | 删除复盘 |

### 统计与报表

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| GET | `/api/stat/overview` | 学习总览 |
| GET | `/api/stat/tags` | 标签统计 |
| GET | `/api/stat/tasks/status` | 任务状态统计 |
| GET | `/api/stat/problems/status` | 题目状态统计 |
| GET | `/api/stat/problems/difficulty` | 题目难度统计 |
| GET | `/api/report/weekly` | 周报 |

### AI 与配置

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| POST | `/api/ai/problem-summary/{problemId}` | 生成题目 AI 总结 |
| GET | `/api/ai/config` | 查询个人 AI 配置 |
| POST | `/api/ai/config` | 保存个人 AI 配置 |
| DELETE | `/api/ai/config/{provider}` | 删除某个 Provider 配置 |
| PATCH | `/api/ai/config/{provider}/default` | 设置默认 Provider |

## AI 与 VIP 规则

AI 总结的调用优先级：

1. 用户自带默认 API Key
2. VIP 用户使用平台 AI Key
3. 基础规则总结

说明：

- 普通用户未配置 Key 时，不调用平台 AI，只返回基础总结。
- VIP 用户可使用平台 DeepSeek 能力。
- 用户配置自己的 Key 后，优先使用个人配置。
- 后端不向前端返回完整 API Key，只返回脱敏值。
- 当前平台真实可用 Key 以 `AI_API_KEY` 环境变量为准。
- OpenAI、Kimi、Qwen、Custom 已在 UI 和配置结构上预留，具体能否调用取决于后端配置与 Key。

VIP 规则：

```text
vip_status = 1
并且 vip_expire_time 为空或晚于当前时间
```

当前 `/vip-payment` 是模拟支付页：

- 支付方式：Alipay / WeChat Pay
- 不接入真实支付 SDK
- 不产生真实扣款
- 确认后调用 `/api/user/vip/activate`
- 默认开通 30 天 VIP

## 数据库说明

核心表：

- `sys_user`：用户与 VIP 状态
- `study_plan`：学习计划
- `study_task`：每日任务
- `problem_record`：刷题记录
- `review_record`：复盘记录
- `user_ai_config`：用户个人 AI 配置

数据隔离：

- 业务数据通过 `user_id` 与当前登录用户绑定。
- AI 总结按当前用户查询题目，避免跨用户访问。
- VIP 开通接口从登录上下文获取用户，不接受前端传入 `userId`。

## 前端页面说明

| 页面 | 路径 | 说明 |
| --- | --- | --- |
| 登录 | `/login` | 科幻电影感登录页 |
| 注册 | `/register` | 科幻电影感注册页 |
| 仪表盘 | `/dashboard` | 学习概览与引导 |
| 学习计划 | `/plans` | 计划管理 |
| 每日任务 | `/tasks` | 任务管理 |
| 刷题记录 | `/problems` | 题目记录、复盘入口、AI 总结入口 |
| 错题复盘 | `/reviews` | 复盘管理 |
| 学习报表 | `/weekly` | 周报与统计 |
| AI 设置 | `/ai-settings` | Provider、Base URL、模型与 Key 配置 |
| VIP 支付 | `/vip-payment` | 模拟支付并开通 VIP |

## 开发注意事项

- 不要提交真实 `.env` 或真实 API Key。
- 后端使用 Java 21，JDK 版本过低会编译失败。
- 前端使用 Vite 8，构建时可能出现 Rolldown 对依赖 `/* #__PURE__ */` 注释的 warning；目前不影响构建结果。
- 前端请求基地址为空字符串，开发时依赖 Vite/浏览器同源或代理配置；生产环境可通过 Nginx 转发 `/api` 到后端。
- `docker-compose.yml` 中 MySQL 映射到本机 `3307`，而本地 `application.yaml` 默认连接 `localhost:3306`，本地开发时注意端口差异。
- 当前支付功能为模拟闭环，如需真实支付，需要新增订单表、支付回调、签名校验和支付状态机。

## 常见问题

### 1. 前端登录后接口 401

检查：

- localStorage 中是否有 `token`
- 请求头是否带 `Authorization: Bearer <token>`
- 后端 JWT 过滤器是否正常运行
- Redis 是否启动

### 2. 后端启动失败，提示数据库连接失败

检查：

- MySQL 是否启动
- 数据库名是否为 `learnpilot`
- `application.yaml` 中用户名、密码、端口是否正确
- 如果使用 Docker MySQL，本机端口通常是 `3307`

### 3. AI 总结只返回基础总结

可能原因：

- 当前用户不是 VIP
- 未配置个人 API Key
- 后端没有设置 `AI_API_KEY`
- 平台 AI 调用失败后回退到了基础总结

### 4. VIP 支付成功后按钮没有变成 AI 总结

检查：

- `/api/user/vip/activate` 是否成功返回
- 前端是否执行了 `userStore.getProfile()`
- `/api/user/profile` 返回的 `isVip` 是否为 `true`

### 5. Docker 前端容器启动失败

当前 compose 使用 `image: learnpilot-frontend`，需要先构建：

```bash
docker build -t learnpilot-frontend ./learnpilot-frontend
```

然后再执行：

```bash
docker compose up -d --build
```

## 后续可扩展方向

- 接入真实支付宝 / 微信 / Stripe 支付
- 增加支付订单表和会员订单记录
- 增加 AI 总结历史
- 增加 VIP 用量统计和额度控制
- 增加每日 AI 学习总结
- 增加错因聚类和薄弱标签雷达图
- 增加 AI 自动生成今日任务
- 增加导出周报 / PDF 报告
