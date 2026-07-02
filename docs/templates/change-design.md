# Change Design: <change-name>

## 方案概览

说明推荐方案。

## 备选方案

### 方案 A

- 优点：
- 缺点：

### 方案 B

- 优点：
- 缺点：

## 推荐理由

说明为什么选择当前方案。

## AC → 设计映射

| AC | 设计要素 | 风险 |
| --- | --- | --- |
| AC-1 | <设计元素> | <风险> |
| AC-2 | <设计元素> | <风险> |

## 任务 Lane

- Lane：fast lane / standard lane / strict lane
- 判断理由：
- Context budget：
  - 必读：
  - 不读：
  - 若发现影响范围扩大，升级条件：

## 质量门禁

### Frontend AI Workflow

- 前端任务类型：
- 视觉来源是否足够：
- 设计系统 / 组件库选择：
- 复用 token / 主题入口：
- 组件状态要求：
- 浏览器验证视口：

### Taste Skill Routing

- 前端任务类型：
- 主 skill：
- 可选 skill：
- 未安装时降级路径：
- 是否不适用：

### 前端还原度

- 视觉来源：
- 现有设计 token / 组件库 / 主题：
- 字号规则：
- 间距规则：
- 响应式要求：
- 视觉验收方式：

### 工程结构

- 前端职责边界：
- 后端职责边界：
- 不允许放入本次改动的逻辑：
- 需要复用的现有模块：

### 验证预算

- 最小验证：
- 扩大验证触发条件：
- 不运行完整测试链路的理由：

### 公共层规范引用

- 后端：是否引用 docs/sdd/conventions/rest-envelope.md
- 前端：是否引用 docs/sdd/conventions/frontend-public-layer.md
- token：是否引用 docs/sdd/conventions/design-tokens.md
- AI agent：是否引用 docs/sdd/conventions/ai-agent-dev.md

## 接口与数据

- 新增接口：
- 修改接口：
- 数据模型：
- 权限规则：

## 错误处理

- 用户可恢复错误：
- 系统错误：
- 外部依赖失败：

## 验证策略

- 单元测试：
- 集成测试：
- 手工验证：
- 回归范围：

## 回滚策略

说明如何撤销本次变更。
