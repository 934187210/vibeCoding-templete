# Vibe Coding 框架 v2 整体重塑 — 设计文档

> 创建日期：2026-07-02
> 状态：设计阶段，待用户复审
> 目标：保留现有 SDD/OpenSpec/superpowers/taste 骨架，把 7 个痛点逐条落到具体规范和模板。

## 1. 背景与目标

### 1.1 当前痛点（来自用户）

1. 开发进度混乱，没有分模块闭环。
2. 需求有时偏移、漏需求。
3. 前端页面无法很好还原 Figma，没有统一规范，没有组件化。
4. 项目级文档不够，业务问题难追踪。
5. 想做 AI agent 功能时，缺 prompt/context/harness 工程化指引。
6. 前后端无统一规范（后端 Restful envelope、前端 notification）。
7. AI 约束偏移（"不要猜"被无视）。

### 1.2 设计目标

- 不破坏现有 SDD 七阶段、OpenSpec 工作区、superpowers 技能映射、taste skill routing、quality gates 职责。
- 在此之上新增 prompt 分层、AC 追溯、公共层规范、AI agent harness 指引。
- 兼容 Claude Code（CLAUDE.md）与 Codex（AGENTS.md），双入口协同。
- 只做文档 + 模板，不引入依赖、不写实际前后端代码。

### 1.3 非目标

- 不重写现有 3 个归档 change。
- 不引入新依赖、不修改 SDD 七阶段流程。
- 不替代 taste-skills、quality gates、frontend-ai-workflow 既有职责。

## 2. 整体方案：扩展派

保留现有骨架，新增 6 个专题文档，改造 2 个入口文件、4 个模板、1 个 OpenSpec spec。

### 2.1 新增文档（6 个）

```text
docs/sdd/
├── prompt-layering.md              # AGENTS.md 改造指南 + prompt/context/harness 三层
└── conventions/
    ├── rest-envelope.md            # 后端统一响应 + 错误码体系
    ├── frontend-public-layer.md    # 前端公共层 + 组件 token
    ├── design-tokens.md            # token / 组件库选择 / shadcn 落地
    ├── ai-agent-dev.md             # AI agent 开发工程化要点
    └── checklist.md                # 交付前自检 + pre-flight 清单
```

### 2.2 修改文件（6 个）

- `AGENTS.md` → 重写为三层结构
- `CLAUDE.md` → 保留 `@AGENTS.md`，补充 Claude Code 专属层
- `docs/templates/change-proposal.md` → 加 AC + 证据收集方式字段
- `docs/templates/change-design.md` → 加 AC→设计映射表
- `docs/templates/change-plan.md` → 每个 Task 加 AC 覆盖 + 证据指针
- `openspec/specs/sdd-framework/spec.md` → 加 3 个新 requirement

注：`docs/templates/change-tasks.md` 不动（tasks 是 plan 的子集，避免重复维护）。

### 2.3 模板改动汇总

- **修改 + 重命名（4 个）**：`change-proposal.md` / `change-design.md` / `change-plan.md` 升级字段；`agent-prompt.md` 升级并重命名为 `agent-prompt-library.md`。
- **新建（2 个）**：`ac-checklist.md`（独立 AC 清单）、`decision-record.md`（ADR 模板）。
- **不变**：`change-tasks.md`。

## 3. 痛点 → 解决落点

| 痛点 | 解决落点 |
| --- | --- |
| ① 开发进度混乱 | OpenSpec change 不变，强化 change 内 AC 闭环 + 证据指针 |
| ② 需求偏移、漏需求 | change-proposal 加 AC；change-plan 加 AC→任务→证据映射 |
| ③ 前端还原差 | conventions/design-tokens.md + conventions/frontend-public-layer.md |
| ④ 文档不够、问题难追踪 | devlog.md 升级 + decision-record.md 模板 |
| ⑤ AI agent 不知怎么写 | conventions/ai-agent-dev.md（PE/CE/HE/Eval 四件套） |
| ⑥ 前后端无统一规范 | conventions/rest-envelope.md + conventions/frontend-public-layer.md |
| ⑦ AI 约束偏移 | AGENTS.md 三层结构 + 首尾重复 + 硬约束例外清单 |

## 4. AGENTS.md 三层结构

### 4.1 Layer 1：硬约束（≤10 条，首尾重复）

```text
1. 不确定要问，不要猜。
2. 部署问题先排查根因。
3. 严禁删改用户未授权文件。
4. 高风险动作前置确认。
5. 完成前必须验证。
6. 不要连续重复同一失败命令。
7. 必须判断 lane：fast / standard / strict。
8. 只做 plan.md 内任务。
9. 关键判断给证据来源（路径 / 命令输出 / 文档链接）。
10. 硬约束有例外场景时，在 Layer 3 显式声明。
```

### 4.2 Layer 2：执行准则（指向 docs/sdd/）

- 项目级 spec → `spec/`
- 单次变更 → `openspec/changes/<change>/`
- 工作流 → `docs/sdd/workflow.md`
- 前端 → `docs/sdd/frontend-ai-workflow.md`
- 视觉品味 → `docs/sdd/taste-skills.md`
- 质量门禁 → `docs/sdd/quality-gates.md`
- 公共层 → `docs/sdd/conventions/`
- AI agent → `docs/sdd/conventions/ai-agent-dev.md`
- Prompt 分层 → `docs/sdd/prompt-layering.md`

### 4.3 Layer 3：状态面板（任务开始时填充）

```markdown
- 当前 change：<name>
- 当前 lane：fast / standard / strict
- context budget：必读 / 不读 / 升级条件
- 本次硬约束例外：<无 / 列表>
- 证据指针格式：<路径或命令>
```

### 4.4 硬约束例外清单

| 硬约束 | 例外场景 |
| --- | --- |
| 不确定要问 | 用户明确说"按你的判断做"且不属于高风险 |
| 高风险动作前置确认 | 紧急 fix / 用户已明确授权 |
| 严禁删改用户未授权文件 | 用户主动要求清理 |
| 完成前必须验证 | 用户明确说"先看看效果"（fast lane） |

例外必须在 Layer 3 **显式声明**，否则视为硬约束继续生效。

### 4.5 首尾重复实现

硬约束 10 条在 AGENTS.md **开头**列一遍、结尾再列一遍（精简版），中间只放 Layer 2 指针。目的：利用 primacy + recency 效应提高遵循率，避免 compliance ceiling 静默丢弃。

### 4.6 目标长度

≤ 120 行。超过则把细则下沉到 `docs/sdd/` 对应文档。

## 5. CLAUDE.md 与 AGENTS.md 协同

### 5.1 关系

- AGENTS.md：所有 agent 共享硬约束。
- CLAUDE.md：Claude Code 专属适配层，通过 `@AGENTS.md` 导入共享层。

### 5.2 CLAUDE.md 结构

```text
# Claude Code 项目指令

@AGENTS.md

## Claude Code 专属补充
| 机制 | 何时启用 | 注意点 |
| --- | --- | --- |
| Skill 工具 | AGENTS.md 或 docs/sdd/ 提到用某 skill 时 | 先 invoke 再回答；超过 1% 适用就要用 |
| MCP 工具 | docs/sdd/ 指定或用户明确要求 | 不可用时降级到 CLI/MCP server，并说明原因 |
| /commands | 用户输入 / 开头 | 不臆造 skill 名，只调系统提示里的 |
| Hooks | settings.json 触发 | agent 不主动调，是 harness 自动行为 |
| Worktree | 用户明确要求或 strict lane 高风险 | 用 EnterWorktree/ExitWorktree 对 |
| Subagent | 跨文件调研、并行独立任务 | 主 agent 上下文保护；不重复 subagent 工作 |
| Plan mode | non-trivial 改动、用户说"先看下计划" | EnterPlanMode → ExitPlanMode |
| auto memory | ~/.claude/projects/.../memory/ | 长期规则不上 auto memory，上 AGENTS.md/docs/sdd/ |
| /clear、/compact | 上下文长、需压缩 | 长会话主动管理 |
| Bash 权限 | 默认按 AGENTS.md 硬约束 | 高风险动作仍要二次确认；禁止读 .env |

## Prompt layering 自检
1. 本次约束来自 AGENTS.md 哪一层？
2. 是否触及 Claude 专属机制？
3. AGENTS.md 与本文件冲突时，按 specificity → AGENTS.md 优先。
4. 关键约束是否同时出现在首尾？

## 与 Codex 的差异
- hooks 在 settings.json，非 agent 主动调用
- MCP 工具以 mcp__*__* 命名
- Plan mode 用 EnterPlanMode/ExitPlanMode
- auto memory 在 ~/.claude/projects/.../memory/
```

### 5.3 冲突优先级

specificity 决定：用户消息 > AGENTS.md > CLAUDE.md 补充 > 默认 system prompt。

### 5.4 同步策略

- AGENTS.md 改了 → CLAUDE.md 的 `@AGENTS.md` 自动同步。
- CLAUDE.md 的"专属补充"只放 AGENTS.md 表达不了的机制。
- 冲突时按 specificity 取舍。

## 6. 需求追溯升级（AC + 证据指针）

### 6.1 验收项（AC）

```markdown
## 验收项（Acceptance Criteria）

- [ ] AC-1：用户未登录访问 /dashboard 时跳转 /login，且 URL 带 redirect 参数
- [ ] AC-2：登录成功后回到原 redirect 页面，参数丢失则回 /home
```

**AC 编号规则**：

- `AC-N` 顺序编号，单个 change 内不重复。
- 不跨 change 复用编号（避免稳定 ID 体系复杂度）。
- 写"用户可见、可验证"的事，不写"内部实现细节"。

### 6.2 证据指针（Proof Pointer）

`change-plan.md` 每条任务完成后必须填证据指针：

```markdown
- [ ] Task 3：实现登录失败限流
  - AC 覆盖：AC-4
  - 证据指针：
    - 代码：src/middleware/login-rate-limit.ts
    - 测试：pnpm test login-rate-limit → 4 passed
    - 截图：N/A
    - 命令：pnpm test 退出码 0
```

**四类证据**：

| 类型 | 适用 | 示例 |
| --- | --- | --- |
| 代码路径 | 实现了功能 | `src/xxx.ts:L42-L80` |
| 测试命令 + 输出 | 验证逻辑 | `pnpm test foo → 6 passed` |
| 浏览器截图 / 录屏 | UI 变更 | `screenshots/dashboard-mobile.png` |
| 手工验证步骤 | 探索性 | `打开 /dashboard，未登录跳转 /login?redirect=/dashboard` |

### 6.3 三个模板字段升级

**change-proposal.md 增字段**：

```markdown
## 验收项（Acceptance Criteria）

- [ ] AC-1: ...
- [ ] AC-2: ...

## 证据收集方式

- 单元测试: pnpm test
- 浏览器验证: ...
- 手工验证清单: ...
```

**change-design.md 增字段**（在"接口与数据"前）：

```markdown
## AC → 设计映射

| AC | 设计要素 | 风险 |
| --- | --- | --- |
| AC-1 | AuthGuard middleware + redirect 参数保留 | redirect 链过长 |
| AC-3 | 错误分类表（PASS_MISMATCH / LOCKED / RATE_LIMIT） | 错误码泄漏 |
```

**change-plan.md 任务表升级**：

```markdown
### Task N: <name>

- AC 覆盖: AC-1, AC-2
- 证据指针类型: 代码 / 测试 / 截图 / 手工
- 验证命令: `pnpm test xxx`
```

### 6.4 完成前自检（硬约束）

```text
- [ ] 每个 AC 都有 ≥1 个证据指针
- [ ] 每个证据指针都能复现
- [ ] 未验证项已显式标注（理由 + 剩余风险）
```

### 6.5 与现有归档兼容

现有 3 个 archive change 不动。新 change 走新模板。

## 7. 公共层规范

### 7.1 后端：rest-envelope.md

**统一响应封装**：

```typescript
// 成功
{
  "data": { "id": "u_1", "name": "Alice" },
  "error": null,
  "meta": { "requestId": "req_abc123", "timestamp": "2026-07-02T..." }
}

// 失败（error 与 data 互斥）
{
  "data": null,
  "error": {
    "type": "https://errors.example.com/not-found",
    "title": "Not Found",
    "status": 404,
    "code": "USER_NOT_FOUND",
    "detail": "用户 u_1 不存在",
    "instance": "/api/users/u_1"
  },
  "meta": { "requestId": "req_abc123", "timestamp": "..." }
}
```

**硬规则**：

- `data` 与 `error` 互斥，**任何响应只出现一个**。
- `meta.requestId` 必填，用于日志关联。
- HTTP status code 必须与 `error.status` 一致。
- 列表接口 `data` 必须包成 `{ items: [...], pageInfo: {...} }`。
- 时间戳统一 ISO 8601 + UTC。

**错误码体系**：

```text
4xxx 客户端错误
  4000 通用参数错误
  4001 鉴权失败
  4003 权限不足
  4004 资源不存在
  4009 限流

5xxx 服务端错误
  5000 通用错误
  5001 上游失败
  5003 数据库错误

6xxx 业务域错误（按项目扩展）
```

**实现模板**（在文档中提供可复制片段）：

- Express middleware：`withEnvelope(handler)`
- 全局错误处理：`errorHandler(err, req, res, next)`
- 业务异常类：`BusinessError extends Error`，带 code / status / userMessage

### 7.2 前端：frontend-public-layer.md

**必选公共层**：

```text
src/lib/
├── api/
│   ├── client.ts          # fetch 封装，自动解 envelope、抛 ApiError
│   ├── types.ts           # ApiResponse<T>、ApiError 类型
│   └── errors.ts          # ApiError 类 + 错误码映射
├── notification/
│   └── toast.ts           # 200/4xx/5xx → 成功/警告/错误 toast
├── state/
│   └── query.ts           # 推荐 react-query / swr 适配
└── ui/
    ├── EmptyState.tsx     # 空态
    ├── ErrorBoundary.tsx  # 错误边界
    └── LoadingState.tsx   # loading 骨架
```

**fetch client 行为**：

```typescript
async function apiCall<T>(input: RequestInfo): Promise<T> {
  const res = await fetch(input);
  const envelope = await res.json() as ApiResponse<T>;
  
  if (envelope.error) {
    toast.error(envelope.error.detail ?? envelope.error.title);
    throw new ApiError(envelope.error);
  }
  
  return envelope.data!;
}
```

**Notification 规范**：

- 2xx：success toast（除非 opt-out）
- 4xx：warning toast，含业务 code
- 5xx：error toast，自动上报 requestId
- 网络失败：offline / timeout → 重试提示
- 表单内联错误：字段下方红字，不用 toast

### 7.3 design-tokens.md

**Token 三大纪律**：

1. **不写死视觉值**：所有颜色、字号、间距、圆角、阴影、动效时长必须来自 token。
2. **一个项目只用一套 token**：要么 Tailwind theme、要么 CSS variables、要么 shadcn 默认。
3. **新增 token 必须有语义名 + 用途说明**。

**推荐栈**：

| 场景 | 推荐 |
| --- | --- |
| 现代 SaaS / 工具 | shadcn/ui + Tailwind v4 + Radix |
| 企业后台 | Fluent UI / Carbon / Material |
| 公共部门 | USWDS / GOV.UK Frontend |
| 营销 / 展示 | taste skill + Tailwind + token 纪律 |

**shadcn 落地清单**：

```text
- [ ] tailwind.config.ts 暴露 semantic tokens
- [ ] components/ui/* 来自 shadcn CLI，不手写
- [ ] 所有色值走 token，不出现 bg-blue-500 / text-[#xxx]
- [ ] 间距走 gap-* + flex/grid，不写死 px
- [ ] 圆角 / 阴影 / 字号 走 token
- [ ] 暗色模式：.dark 覆盖 token 变量
- [ ] 焦点环：focus-visible:ring-ring
- [ ] 图标 size 通过 component CSS
- [ ] 表单：<Field> + <FieldGroup>，不裸 div
- [ ] z-index：不写，全交给 overlay 组件
```

## 8. AI agent 开发工程化（ai-agent-dev.md）

### 8.1 Prompt Engineering（PE）

| 规则 | 说明 |
| --- | --- |
| 单职责 | 一个 prompt 只做一件事 |
| 输入示例 | 给 3-5 个输入/输出对比规则更有效 |
| 失败样例 | 列出常见错误输入和期望反应 |
| 显式约束 | "不要 X" 比"请避免 X" 强 10x |
| 角色与边界 | "你是 X，只能做 Y，不能做 Z" |
| 输出 schema | JSON / 固定字段，强制结构 |
| 温度与 max_tokens | 分类用低温度，生成用中高温度 |

**常用 prompt 模式**：分类器 / 抽取器 / 改写器 / 规划器 / 评审器 / RAG 检索器。

**禁止**：自由发挥散文 / 200 行规则 / 不同 prompt 用同一套指令。

### 8.2 Context Engineering（CE）

**三层结构**：

```text
System 层（持久）：角色 / 边界 / 全局规则，AGENTS.md + skill
任务层（每次会话）：任务描述 / 用户输入 / 工具列表
数据层（动态）：RAG 检索 / 工具返回值 / 历史消息
```

**纪律**：

- 必填：system 层写清角色、边界、禁止事项（首尾重复）
- 选填：任务层放文档链接/ID，不堆全文
- 动态：数据层用 RAG 检索
- 压缩：长会话用 /compact、context summary、滑动窗口
- 隔离：subagent 只传必要上下文

**RAG 设计**：chunk size 200-500 token，overlap 10-20%，top-k ≤ 10，结果再排序，引用必须可追溯。

### 8.3 Harness Engineering（HE）

```text
Prompt  = 任务指令（"做什么"）
Context = 任务信息（"用什么做"）
Harness = 执行环境（"在哪做、做完怎么验"）
```

**Harness 必含组件**：

| 组件 | 作用 | 落点 |
| --- | --- | --- |
| 入口提示词 | 角色与硬约束 | AGENTS.md |
| 工具定义 | agent 能调什么 | MCP / function calling |
| 长期上下文 | 项目规则 / 决策 | spec/ + docs/sdd/ |
| 单次上下文 | 当前任务 | openspec/changes/<c>/ |
| 验证闭环 | 怎么证明做对 | plan.md 验证命令 + AC 证据 |
| 反馈环 | 错误回流 | eval 集 + devlog |

### 8.4 评测（Eval）

**离线**：30-100 个 case，正负样本，LLM-as-judge 或规则匹配，指标 pass rate / 覆盖率 / 误报 / 漏报。

**在线**：A/B 或 canary，关键指标（成功率 / 反馈 / 成本 / 延迟），异常告警。

**何时跑**：prompt 改一行 / 模型升级 / 上线前 / 每两周回归。

### 8.5 工具链选型

| 用途 | 推荐 |
| --- | --- |
| LLM API | Anthropic / OpenAI / 国产 |
| Prompt 调试 | Langfuse / Helicone / Promptlayer |
| 评测 | Braintrust / Promptfoo / 自建 |
| RAG | LlamaIndex / 国产框架 / 向量数据库 |
| Agent 框架 | Claude Agent SDK / LangGraph / Dify / Coze |
| Harness 文件 | 仓库 docs/agent-harness/ |

### 8.6 模板产出

升级 `docs/templates/agent-prompt.md` 为 `agent-prompt-library.md`：

- 系统角色 prompt 模板
- 工具调用 prompt 模板
- 分类 / 抽取 / 改写 prompt 模板
- Agent loop prompt 模板
- Eval prompt 模板
- RAG 检索 prompt 模板

## 9. spec 升级

`openspec/specs/sdd-framework/spec.md` 增 3 个 requirement：

### Requirement: Acceptance criteria and proof pointers

每个 standard lane 与 strict lane 的 change 必须在 proposal 写 AC，在 design 写 AC→设计映射，在 plan 写 AC→任务→证据指针。完成声明前所有 AC 必须有 ≥1 个可复现证据。

### Requirement: Public layer conventions

业务项目必须遵循 `docs/sdd/conventions/rest-envelope.md`（后端）与 `frontend-public-layer.md`（前端）。违反需在 `change-design.md` 显式说明理由。

### Requirement: AI agent harness

涉及 AI agent 功能的 change 必须引用 `docs/sdd/conventions/ai-agent-dev.md`，并在 design 里写明 prompt / context / harness / eval 四件套如何落地。

## 10. 风险与回滚

| 风险 | 影响 | 缓解 | 回滚 |
| --- | --- | --- | --- |
| AGENTS.md 重写后硬约束遵循率仍低 | 行为未改善 | 跑 fast lane 真实验证 | git revert |
| 新增 6 个文档导致入口膨胀 | 用户认知负担 | AGENTS.md 用指针而非摘要 | 删除 conventions/ |
| 现有 3 个归档 change 不符合新模板 | 审计混乱 | 新模板只约束新 change；归档不动 | 不需回滚 |
| CLAUDE.md 与 AGENTS.md 同步漂移 | Claude 与 Codex 行为不一致 | `@AGENTS.md` 自动同步；定期 diff | 重新跑 brainstorm |
| 公共层规范被绕过 | 仍各做各的 | change-design.md 强制声明引用；strict lane 必查 | 弱化为可选 |

## 11. 验证策略

**文档类验证**：

- `openspec validate --specs --strict --no-interactive` 通过
- `rg "硬约束"` 出现在 AGENTS.md 开头 + 结尾各一次
- `rg "@AGENTS.md"` 在 CLAUDE.md 出现
- 新增 6 个文档全部存在且长度合理

**行为类验证**：

- 跑一个 fast lane 真实小任务，观察硬约束遵循率
- 跑一个 standard lane 任务，观察 AC + 证据指针是否被写入
- 用 Claude Code 真实执行，确认 hooks / MCP / slash 不被误调

## 12. 完成标准

```text
- [ ] AGENTS.md 重写完成，硬约束首尾重复，长度 ≤ 120 行
- [ ] CLAUDE.md 重写完成，@AGENTS.md + 专属补充 + 自检
- [ ] 6 个新增文档存在：prompt-layering.md + conventions/ 下 5 个
- [ ] 4 个模板升级或重命名完成（proposal / design / plan / agent-prompt → agent-prompt-library）
- [ ] 2 个新模板创建（ac-checklist / decision-record）
- [ ] spec.md 加 3 个 requirement
- [ ] openspec validate 通过
- [ ] 用新模板演练 1 个示例 change（proposal + design + plan + spec 全部按新格式填写），验证字段闭环
- [ ] 用 Claude Code 真实执行 1 个 fast lane 小任务，确认硬约束遵循
- [ ] spec/devlog.md 追加本次变更记录
- [ ] 归档到 openspec/changes/archive/2026-07-02-vibe-coding-framework-v2/
```

## 13. 附录：参考来源

- Anthropic Context Engineering 文档
- AgentPatterns Prompt Layering
- Martin Fowler Harness Engineering
- kode:harness（Direction Guard / Proof Ledger）
- Lisa（acceptance criteria + spec compliance）
- trail-aiac（stable IDs）
- RFC 9457 Problem Details for HTTP APIs
- Jsonic REST API Response Envelope
- shadcn/ui Best Practices + Styling Conventions
- OpenSpec / superpowers / taste-skill 既有规范