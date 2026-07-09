# AI Agent 开发工程化要点

本文档给"用 vibe coding 做 AI agent 功能"提供工程化指引：Prompt / Context / Harness / Eval 四件套。

## 1. Prompt Engineering（PE）

### 1.1 核心规则

| 规则 | 说明 |
| --- | --- |
| 单职责 | 一个 prompt 只做一件事，不堆砌多任务 |
| 输入示例 | 给 3-5 个输入/输出对比规则更有效 |
| 失败样例 | 列出常见错误输入和期望反应 |
| 显式约束 | "不要 X" 比"请避免 X" 强 10x |
| 角色与边界 | "你是 X，只能做 Y，不能做 Z" |
| 输出 schema | JSON / 固定字段，强制结构 |
| 温度与 max_tokens | 分类用低温度，生成用中高温度 |

### 1.2 常用 prompt 模式

- **分类器**：输入 → 类别
- **抽取器**：输入 → 结构化字段
- **改写器**：输入 → 同义改写
- **规划器**：目标 → 步骤
- **评审器**：产物 → 评分 + 改进建议
- **RAG 检索器**：query + 文档 → 答案

### 1.3 禁止

- 把 prompt 写成"自由发挥"散文
- 在 prompt 里塞 200 行规则（超出 compliance ceiling）
- 不同 prompt 用同一套指令（污染）

## 2. Context Engineering（CE）

### 2.1 三层结构

```text
System 层（持久）：角色 / 边界 / 全局规则，AGENTS.md + skill
任务层（每次会话）：任务描述 / 用户输入 / 工具列表
数据层（动态）：RAG 检索 / 工具返回值 / 历史消息
```

### 2.2 纪律

- 必填：system 层写清角色、边界、禁止事项（首尾重复）
- 选填：任务层放文档链接/ID，不堆全文
- 动态：数据层用 RAG 检索
- 压缩：长会话用 /compact、context summary、滑动窗口
- 隔离：subagent 只传必要上下文

### 2.3 RAG 设计

- chunk size 200-500 token，overlap 10-20%
- embedding 模型与 LLM 匹配
- 检索 top-k ≤ 10，结果再排序
- 引用必须可追溯（chunk ID + 来源）

## 3. Harness Engineering（HE）

```text
Prompt  = 任务指令（"做什么"）
Context = 任务信息（"用什么做"）
Harness = 执行环境（"在哪做、做完怎么验"）
```

### 3.1 Harness 必含组件

| 组件 | 作用 | 落点 |
| --- | --- | --- |
| 入口提示词 | 角色与硬约束 | AGENTS.md |
| 工具定义 | agent 能调什么 | MCP / function calling |
| 长期上下文 | 项目规则 / 决策 | spec/ + docs/sdd/ |
| 单次上下文 | 当前任务 | openspec/changes/<c>/ |
| 验证闭环 | 怎么证明做对 | plan.md 验证命令 + AC 证据 |
| 反馈环 | 错误回流 | eval 集 + devlog |
| Trace | 复盘 agent 行为 | prompt version / model / tool calls / latency / cost / result |

## 4. 评测（Eval）

### 4.1 离线评测

- 准备 30-100 个 case（含正负样本）
- 每个 case 有：输入、期望输出、评分标准
- 跑 LLM-as-judge 或规则匹配
- 指标：pass rate、覆盖度、误报率、漏报率

### 4.2 在线评测

- A/B 或 canary
- 关键指标：成功率、用户反馈、token 成本、延迟
- 异常告警：成功率跌过阈值自动回滚

### 4.3 何时跑评测

- prompt 改一行都要跑
- 模型升级必须跑
- 上线前必跑
- 每两周回归一次

### 4.4 最小 AI Agent Harness 包

任何新增或修改 AI agent 功能的 change，都必须在 design 或 plan 中写明：

| 产物 | 必填内容 | 证据 |
| --- | --- | --- |
| Prompt asset | 角色、边界、输入输出 schema、正例、反例、版本号 | prompt 文件路径或模板片段 |
| Context contract | system / task / data 三层来源，哪些可变、哪些持久 | 文档路径或检索策略 |
| Tool/Harness contract | 工具权限、失败策略、循环/停止条件、人工确认点 | 工具清单或 harness 配置 |
| Eval set | 离线 case、在线指标或 judge 标准 | eval 文件、命令或指标说明 |
| Trace evidence | prompt version、model、tool calls、latency、cost、result | trace ID、日志字段或观测方案 |

没有 eval 或 trace 的 agent 功能只能算原型，不能按生产功能宣布完成。

## 5. 工具链选型

| 用途 | 推荐 |
| --- | --- |
| LLM API | Anthropic / OpenAI / 国产按合规 |
| Prompt 调试 | Langfuse / Helicone / Promptlayer |
| 评测 | Braintrust / Promptfoo / 自建 |
| RAG | LlamaIndex / 国产框架 / 向量数据库 |
| Agent 框架 | Claude Agent SDK / LangGraph / Dify / Coze |
| Harness 文件 | 仓库根 docs/agent-harness/（推荐，业务项目可选） |

如不创建该目录，可直接在 proposal.md / design.md 中列出 harness 组件清单。

## 6. 在 SDD 流程中的位置

- 在 proposal 阶段：识别是否是 AI agent 任务，写明 prompt / context / harness / eval 四件套
- 在 design 阶段：写明 prompt 模式、context 来源、harness 文件清单、eval 计划和 trace 字段
- 在 plan 阶段：每个 Task 必须可独立验证（离线 case / 在线指标 / 单元测试），并归入模块闭环

详见 `docs/sdd/conventions/checklist.md` 交付前自检。
