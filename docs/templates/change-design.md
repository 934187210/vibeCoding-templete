# Change Design: <change-name>

## 方案概览

说明推荐方案。必须说明如何在现有框架、代码结构或设计系统上增量实现。

## 备选方案

### 方案 A

- 优点：
- 缺点：

### 方案 B

- 优点：
- 缺点：

## 推荐理由

说明为什么选择当前方案，以及为什么不选其他方案。

## AC → 设计 → 模块映射

| AC | 设计要素 | 模块 | 风险 |
| --- | --- | --- | --- |
| AC-1 |  | A |  |
| AC-2 |  | B |  |

## 任务 Lane

- Lane：fast lane / standard lane / strict lane
- 判断理由：
- Context budget：
  - 必读：
  - 不读：
  - 若发现影响范围扩大，升级条件：

## 模块设计

| 模块 | 职责 | 不负责 | 输入 | 输出 | 验证方式 |
| --- | --- | --- | --- | --- | --- |
| A |  |  |  |  |  |
| B |  |  |  |  |  |

## 公共层规范引用

- 后端：是否引用 `docs/sdd/conventions/rest-envelope.md`
- 前端：是否引用 `docs/sdd/conventions/frontend-public-layer.md`
- token：是否引用 `docs/sdd/conventions/design-tokens.md`
- AI agent：是否引用 `docs/sdd/conventions/ai-agent-dev.md`
- 偏离说明：

## Frontend / Figma 设计（不适用则写 N/A）

| 项 | 内容 |
| --- | --- |
| 前端任务类型 | 文案 / 展示型 / 产品型 / Figma / redesign / 交互 / N/A |
| 视觉来源 | Figma / 截图 / 已有页面 / 口头 / N/A |
| 设计系统 / 组件库 |  |
| token / theme 来源 |  |
| 组件契约 | props / 状态 / 事件 / 数据来源 |
| 状态矩阵 | default / hover / focus / disabled / loading / empty / error / mobile |
| 桌面视口 |  |
| 移动视口 |  |
| 视觉验证证据 | 截图 / Playwright / Storybook / Chromatic / 手工 |
| 已知偏差 |  |

## AI Agent Harness 设计（不适用则写 N/A）

| 产物 | 内容 | 证据 |
| --- | --- | --- |
| Prompt asset | 角色 / 边界 / schema / 正例 / 反例 / 版本 |  |
| Context contract | system / task / data 来源 |  |
| Tool/Harness contract | 工具权限 / 失败策略 / 循环与停止条件 / 人工确认点 |  |
| Eval set | 离线 case / 在线指标 / judge 标准 |  |
| Trace evidence | prompt version / model / tool calls / latency / cost / result |  |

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
- 浏览器 / 视觉验证：
- AI agent eval：
- 手工验证：
- 回归范围：

## 回滚策略

说明如何撤销本次变更。
