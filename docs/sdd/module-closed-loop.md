# 模块闭环协议

本文定义 standard lane 和 strict lane 的最小执行单位。目标是让 vibe coding 不再按“想到哪改到哪”推进，而是按 AC → 模块 → 任务 → 证据闭环推进。

## 1. 适用范围

适用：

- standard lane：普通功能、页面、组件、接口、非高风险重构。
- strict lane：架构、数据、鉴权、权限、账单、部署、CI、外部系统、不可逆操作。

fast lane 可不创建模块闭环，但如果影响范围扩大，必须升级到 standard lane。

## 2. 模块定义

一个模块是一个能独立说明、独立实现、独立验证的小闭环。每个模块必须回答：

- 解决哪个 AC。
- 修改哪些文件。
- 每个文件负责什么，不负责什么。
- 复用哪些公共层、组件、token 或 harness。
- 用什么命令、截图或手工步骤证明完成。
- 完成后留下什么证据指针。

## 3. 模块闭环表

standard / strict lane 的 `plan.md` 必须包含模块闭环表：

| 模块 | 覆盖 AC | 文件职责 | 验证方式 | 证据指针 | 完成判定 |
| --- | --- | --- | --- | --- | --- |
| A | AC-1 | `path/file` 负责... | `command` 或手工步骤 | 路径 / 命令 / 截图 | 通过 / 未通过 |

证据指针可以是：

- 代码路径。
- 测试命令和关键输出。
- 浏览器截图或视觉比较结果。
- 手工验证步骤和结论。
- 运行日志或 trace ID。

## 4. 执行规则

- 执行前先声明当前 change、当前模块、lane、context budget。
- 一次只推进一个模块，除非模块彼此完全独立且用户同意并行。
- 发现需求偏移、AC 缺失、文件职责不清或验证方式失效时，停止实现，先更新 plan 或询问用户。
- 不把顺手发现的问题塞进当前模块；记录为后续模块或后续 change。
- 完成模块前必须运行该模块的验证，不用“整体应该没问题”替代证据。

## 5. 前端/Figma 模块补充

涉及前端、Figma 或截图时，模块还必须包含：

- 视觉来源：Figma / 截图 / 已有页面 / 口头 brief。
- 组件契约：props、状态、事件、数据来源。
- 状态矩阵：default、hover、focus、disabled、loading、empty、error、mobile。
- token 映射：颜色、字号、间距、圆角、阴影、动效。
- 视觉证据：桌面和移动关键视口截图，或 Playwright / Storybook / Chromatic 等视觉比较。

## 6. AI Agent 模块补充

涉及 AI agent 时，模块还必须包含：

- Prompt asset：角色、边界、输入输出 schema、正例、反例。
- Context contract：system / task / data 三层来源。
- Tool/Harness contract：工具权限、失败策略、循环/停止条件、人工确认点。
- Eval plan：离线 case、在线指标或 LLM-as-judge 评分标准。
- Trace evidence：prompt version、model、tool calls、latency、cost、result。

## 7. 归档前要求

归档前必须确认：

- proposal AC 全部有完成状态。
- tasks 全部勾选，或未完成项被用户明确批准保留。
- plan 的每个模块都有证据指针。
- `scripts/validate-change.sh --archive-ready <change-dir>` 通过，或说明无法运行的原因与剩余风险。
