# Change Proposal: <change-name>

## 背景

说明为什么需要这个变更。若来自 bug、用户反馈、Figma、业务目标或技术债，写明来源。

## 目标

- [ ] 目标 1
- [ ] 目标 2

## 非目标

- 不做事项 1
- 不做事项 2

## 当前 Lane

- Lane：fast lane / standard lane / strict lane
- 判断理由：
- 是否需要 OpenSpec change：是 / 否
- 本次硬约束例外：无 / 列表

## 影响范围

- 前端：
- 后端：
- 数据：
- 权限：
- 部署：
- AI agent：
- 文档：

## 验收项（Acceptance Criteria）

AC 必须是用户可见或可验证行为，不写“代码已实现”这类内部状态。

- [ ] AC-1: <用户可见 / 可验证的行为>
- [ ] AC-2: <用户可见 / 可验证的行为>
- [ ] AC-3: <用户可见 / 可验证的行为>

## 候选模块闭环

| 模块 | 覆盖 AC | 目标 | 不做事项 |
| --- | --- | --- | --- |
| A | AC-1 |  |  |
| B | AC-2, AC-3 |  |  |

## 证据收集方式

- 单元测试：<命令或 N/A>
- 集成测试：<命令或 N/A>
- 浏览器验证：<视口 + 步骤或 N/A>
- 视觉验证：<截图 / Playwright / Storybook / Chromatic 或 N/A>
- AI agent eval：<eval 命令 / case 文件 / 在线指标或 N/A>
- 手工验证清单：<步骤列表或 N/A>

## 公共层预判

- 后端 REST envelope：适用 / 不适用 / 待确认
- 前端 API client + notification：适用 / 不适用 / 待确认
- Design token：适用 / 不适用 / 待确认
- AI agent harness：适用 / 不适用 / 待确认

## 成功标准

- [ ] 所有 AC 有 >=1 个证据指针
- [ ] 所有 standard / strict lane 模块均在 plan.md 闭环
- [ ] 未验证项已标注原因和剩余风险

## 风险

| 风险 | 影响 | 缓解 |
| --- | --- | --- |
|  |  |  |
