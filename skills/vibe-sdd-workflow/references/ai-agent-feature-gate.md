# AI Agent 功能门禁

目标：防止把 AI agent 功能做成硬编码分支，忽略 prompt、context、harness、eval 和 trace。

## 写代码前必须定义

涉及 AI agent、LLM、自动分析、工具调用、规划执行、聊天助手或智能工作流时，先定义：

- Prompt 角色。
- Prompt 边界。
- 输入 schema。
- 输出 schema。
- 正例和反例。
- context 来源。
- system / task / data 三层上下文。
- 工具权限。
- harness 循环。
- 失败策略。
- 停止条件。
- 人工确认点。
- eval case。
- trace 证据。

## Prompt Engineer 要求

Prompt 不是散落在代码里的字符串。它必须被当成可版本化资产。

至少记录：

- prompt 名称。
- prompt 版本。
- 适用场景。
- 输入。
- 输出。
- 约束。
- 成功案例。
- 失败案例。

## Context Engineer 要求

必须说明模型看到的上下文从哪里来：

- system：长期规则和硬约束。
- task：当前用户目标、AC、plan、状态摘要。
- data：业务数据、检索结果、文件内容、工具输出。

禁止把无关上下文全部塞给模型。

## Harness Engineer 要求

必须说明 agent 如何被约束：

- 可以调用哪些工具。
- 什么时候停止。
- 失败后如何重试。
- 什么动作需要用户确认。
- 如何记录 trace。
- 如何评估输出。

## 阻断规则

- 没有 prompt 资产：禁止实现 agent 主逻辑。
- 没有输入/输出 schema：禁止接入业务流程。
- 没有停止条件：禁止实现循环式 agent。
- 没有 eval case：禁止宣称 agent 行为完成。
- 能用 prompt/context/harness 解决的问题，不优先写硬编码分支。
