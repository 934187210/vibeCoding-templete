# Vibe Coding Framework v2 整体重塑 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 在保留现有 SDD/OpenSpec/superpowers/taste 骨架的前提下，新增 6 个专题文档、改写 2 个入口文件、升级 4 个模板、补 3 个新 spec requirement，并通过示例 change 演练闭环。

**Architecture:** 扩展派 — 不动现有归档，按 docs/sdd/conventions/ 子目录组织新规范，AGENTS.md 用三层结构 + 首尾重复提高硬约束遵循率，CLAUDE.md 通过 `@AGENTS.md` 自动同步并补 Claude 专属机制。

**Tech Stack:** Markdown / OpenSpec / Git / rg（grep）/ openspec validate

**Source of truth for content:** `docs/superpowers/specs/2026-07-02-vibe-coding-framework-v2-design.md`（每节对应本计划的若干任务）

**Pre-flight:**
- [ ] 当前在 git 仓库根目录（vibeCoding-templete）
- [ ] 工作区干净或已 stash
- [ ] 阅读 design 文档 §1-§13 至少一遍
- [ ] 确认 openspec CLI 可用：`openspec --help`（如未装，可用 openspec validate 替代为 `rg` 校验）

**Lane:** standard lane（更新模板长期工作方式 + OpenSpec 能力规格 + 入口规则）
**Context budget:**
- 必读：design spec 全部、本计划、新文件落地路径
- 不读：现有 3 个 archive change 的具体内容（不动它们）

---

## Phase 1：OpenSpec Change 工作区

### Task 1：创建 change 目录与 proposal.md

**Files:**
- Create: `openspec/changes/2026-07-02-vibe-coding-framework-v2/proposal.md`

- [ ] **Step 1：创建目录**

```bash
mkdir -p openspec/changes/2026-07-02-vibe-coding-framework-v2/specs/sdd-framework
```

- [ ] **Step 2：写入 proposal.md**

写入 `openspec/changes/2026-07-02-vibe-coding-framework-v2/proposal.md`：

````markdown
# Change Proposal: vibe-coding-framework-v2

## 背景

现有 vibe-coding-templete 在实际使用中暴露 7 类痛点：进度混乱、需求偏移、前端还原差、文档薄弱、AI agent 功能缺指引、前后端无统一规范、AI 约束被偏移。SDD/OpenSpec/superpowers/taste 骨架本身合理，缺的是具体规范、模板与入口规则的升级。

## 目标

- [ ] 新增 6 个专题文档（prompt-layering + conventions/ 下 5 个）
- [ ] 重写 AGENTS.md 为三层结构 + 首尾重复硬约束
- [ ] 重写 CLAUDE.md 与 AGENTS.md 协同（@AGENTS.md + Claude 专属补充）
- [ ] 升级 4 个模板（change-proposal / change-design / change-plan / agent-prompt → agent-prompt-library）
- [ ] 新建 2 个模板（ac-checklist / decision-record）
- [ ] 给 openspec/specs/sdd-framework/spec.md 加 3 个新 requirement
- [ ] 用新模板演练 1 个示例 change 验证闭环

## 非目标

- 不重写现有 3 个归档 change。
- 不引入新依赖、不修改 SDD 七阶段流程。
- 不写实际前后端代码（仅文档 + 模板）。
- 不替代 taste-skills / quality gates / frontend-ai-workflow 既有职责。

## 影响范围

- 代码：无。
- 数据：无。
- 权限：无。
- 部署：无。
- 文档：AGENTS.md / CLAUDE.md / docs/sdd/ / docs/templates/ / spec/ / openspec/specs/ / 本 change 归档。

## 验收项（Acceptance Criteria）

- [ ] AC-1：AGENTS.md 长度 ≤ 120 行，硬约束在开头和结尾各出现一次（`rg "^1\." AGENTS.md` 出现 2 次：开头段 + 结尾段）
- [ ] AC-2：CLAUDE.md 包含 `@AGENTS.md` 引用与 Claude 专属补充表
- [ ] AC-3：docs/sdd/prompt-layering.md 与 docs/sdd/conventions/ 下 5 个文件全部存在且非空
- [ ] AC-4：4 个模板（proposal / design / plan / agent-prompt-library）升级完成；2 个新模板（ac-checklist / decision-record）创建完成
- [ ] AC-5：openspec/specs/sdd-framework/spec.md 包含 AC + 公共层 + AI agent 三个新 requirement 章节
- [ ] AC-6：1 个示例 change 用新模板走完 proposal + design + plan + specs 四件套
- [ ] AC-7：openspec validate --strict 通过
- [ ] AC-8：spec/devlog.md 追加本次记录

## 证据收集方式

- 单元测试：N/A（文档类变更）
- 集成验证：`openspec validate --specs --strict --no-interactive`
- 手工验证：`rg` 关键术语、文件长度检查、用 Claude Code 跑 fast lane 小任务

## 风险

| 风险 | 影响 | 缓解 |
| --- | --- | --- |
| AGENTS.md 重写后硬约束遵循率仍低 | 行为未改善 | 跑 fast lane 真实验证；记录失败 case |
| 新增文档导致入口膨胀 | 认知负担 | AGENTS.md 用指针而非摘要 |
| 归档 change 不符合新模板 | 审计混乱 | 新模板只约束新 change |
| CLAUDE.md 与 AGENTS.md 同步漂移 | 双 agent 行为不一致 | `@AGENTS.md` 自动同步；定期 diff |
| 公共层规范被绕过 | 仍各做各的 | change-design.md 强制声明引用 |
````

- [ ] **Step 3：验证 proposal 字段完整**

Run: `rg "^(## 验收项|## 证据收集方式|## 风险)" openspec/changes/2026-07-02-vibe-coding-framework-v2/proposal.md | wc -l`
Expected: `3` 或更多

- [ ] **Step 4：Commit**

```bash
git add openspec/changes/2026-07-02-vibe-coding-framework-v2/proposal.md
git commit -m "chore(framework): add proposal for v2 framework reshape"
```

---

### Task 2：写入 design.md

**Files:**
- Create: `openspec/changes/2026-07-02-vibe-coding-framework-v2/design.md`

- [ ] **Step 1：写入 design.md**

写入 `openspec/changes/2026-07-02-vibe-coding-framework-v2/design.md`（精简版，详细见 docs/superpowers/specs/2026-07-02-vibe-coding-framework-v2-design.md）：

````markdown
# Change Design: vibe-coding-framework-v2

## 方案概览

扩展派：保留现有骨架，新增 docs/sdd/conventions/ 子目录承载 prompt layering / 公共层 / AI agent 等专题规范，AGENTS.md 用三层结构 + 首尾重复，CLAUDE.md 通过 @AGENTS.md 同步并补 Claude 专属机制。

## 备选方案

### 方案 A：扩展派（已选）

- 优点：增量改动、向后兼容、内部一致性好。
- 缺点：新增 6 个文档，需维护入口指针。

### 方案 B：重组派（放弃）

- 优点：结构最清晰。
- 缺点：现有 3 个归档 change 引用可能失效。

### 方案 C：极简派（放弃）

- 优点：最低风险。
- 缺点：只缓解症状，不解决结构性问题。

## 推荐理由

选择方案 A：与用户"大方向不变、小处可改"约束对齐，痛点逐条落进具体规范和模板。

## 任务 Lane

- Lane：standard lane
- Context budget：design spec、AGENTS.md、CLAUDE.md、docs/sdd/、templates、openspec specs
- 不读：archive changes 具体内容、business code、.env

## AC → 设计映射

| AC | 设计要素 | 风险 |
| --- | --- | --- |
| AC-1 | AGENTS.md 三层 + 硬约束首尾重复 | 长度膨胀 |
| AC-2 | CLAUDE.md @AGENTS.md + Claude 专属补充表 | Claude/Codex 漂移 |
| AC-3 | docs/sdd/ 新增 6 个文档 | 入口认知负担 |
| AC-4 | 模板升级 + 新建 | 模板分叉 |
| AC-5 | spec.md 3 个新 requirement | OpenSpec strict validate |
| AC-6 | 示例 change 演练 | 无真实业务可走 |

## 质量门禁

- 文档一致性：rg 关键术语、openspec validate 通过
- 长度：AGENTS.md ≤ 120 行
- 验证：fast lane 真任务观察硬约束遵循率

## 验证策略

- `openspec validate --specs --strict --no-interactive`
- `rg "硬约束" AGENTS.md` 出现 2 次
- `rg "@AGENTS.md" CLAUDE.md` 出现 1 次
- 用 Claude Code 执行 fast lane 小任务

## 回滚策略

删除 `openspec/changes/2026-07-02-vibe-coding-framework-v2/` 目录、还原 AGENTS.md / CLAUDE.md / 4 个模板、删除 docs/sdd/prompt-layering.md 与 docs/sdd/conventions/ 下 5 个文件、删除 2 个新模板、还原 spec.md、删除示例 change。
````

- [ ] **Step 2：验证**

Run: `rg "^(## 备选方案|## 推荐理由|## AC|## 回滚)" openspec/changes/2026-07-02-vibe-coding-framework-v2/design.md | wc -l`
Expected: `4` 或更多

- [ ] **Step 3：Commit**

```bash
git add openspec/changes/2026-07-02-vibe-coding-framework-v2/design.md
git commit -m "chore(framework): add design for v2 framework reshape"
```

---

### Task 3：写入 tasks.md 和 plan.md

**Files:**
- Create: `openspec/changes/2026-07-02-vibe-coding-framework-v2/tasks.md`
- Create: `openspec/changes/2026-07-02-vibe-coding-framework-v2/plan.md`

- [ ] **Step 1：写入 tasks.md**

```markdown
# Change Tasks: vibe-coding-framework-v2

## Phase 1：OpenSpec Change 工作区

- [x] 1. 创建 proposal.md
- [x] 2. 写入 design.md
- [ ] 3. 写入 tasks.md 和 plan.md
- [ ] 4. 写入 specs/sdd-framework/spec.md

## Phase 2：新增 SDD 文档（6 个）

- [ ] 5. docs/sdd/prompt-layering.md
- [ ] 6. docs/sdd/conventions/rest-envelope.md
- [ ] 7. docs/sdd/conventions/frontend-public-layer.md
- [ ] 8. docs/sdd/conventions/design-tokens.md
- [ ] 9. docs/sdd/conventions/ai-agent-dev.md
- [ ] 10. docs/sdd/conventions/checklist.md

## Phase 3：入口规则改写

- [ ] 11. 重写 AGENTS.md（三层 + 首尾重复）
- [ ] 12. 重写 CLAUDE.md（@AGENTS.md + 专属补充）

## Phase 4：模板升级与新建

- [ ] 13. change-proposal.md 升级
- [ ] 14. change-design.md 升级
- [ ] 15. change-plan.md 升级
- [ ] 16. agent-prompt.md → agent-prompt-library.md（重命名 + 升级）
- [ ] 17. 新建 ac-checklist.md
- [ ] 18. 新建 decision-record.md

## Phase 5：spec 升级

- [ ] 19. openspec/specs/sdd-framework/spec.md 加 3 个新 requirement

## Phase 6：验证 + 示例 change 演练

- [ ] 20. openspec validate --strict 通过
- [ ] 21. 用新模板创建示例 change 验证闭环
- [ ] 22. 用 Claude Code 跑 fast lane 小任务观察硬约束遵循

## Phase 7：归档

- [ ] 23. 更新 spec/devlog.md
- [ ] 24. 归档到 openspec/changes/archive/2026-07-02-vibe-coding-framework-v2/
```

- [ ] **Step 2：写入精简版 plan.md（详细执行步骤在本文件）**

写入 `openspec/changes/2026-07-02-vibe-coding-framework-v2/plan.md`：

```markdown
# Implementation Plan: vibe-coding-framework-v2

详细执行计划见：`docs/superpowers/plans/2026-07-02-vibe-coding-framework-v2.md`

## 文件清单

- Create（11）：见 design.md §2.1 / §2.3
- Modify（6）：见 design.md §2.2

## 质量门禁

- Lane：standard lane
- Context budget：必读 design spec + 本计划，不读 archive changes
- Frontend：N/A（本次无前端代码）
- 工程结构：保持现有目录结构，新增 docs/sdd/conventions/ 子目录
- 验证预算：openspec validate + rg 检查 + Claude Code fast lane 实测

## 验证

```bash
openspec validate --specs --strict --no-interactive
rg "^(1\.|2\.|3\.|4\.|5\.|6\.|7\.|8\.|9\.|10\.)" AGENTS.md  # 应在开头和结尾各出现一次
rg "@AGENTS.md" CLAUDE.md  # 应出现
ls docs/sdd/prompt-layering.md docs/sdd/conventions/*.md  # 6 个文件
ls docs/templates/{ac-checklist,decision-record,agent-prompt-library}.md  # 3 个
```

## 回滚

删除本 change 目录、还原所有修改文件、删除新建文档与模板、删除示例 change。
```

- [ ] **Step 3：Commit**

```bash
git add openspec/changes/2026-07-02-vibe-coding-framework-v2/tasks.md \
        openspec/changes/2026-07-02-vibe-coding-framework-v2/plan.md
git commit -m "chore(framework): add tasks and plan for v2 reshape"
```

---

### Task 4：写入 specs/sdd-framework/spec.md delta

**Files:**
- Create: `openspec/changes/2026-07-02-vibe-coding-framework-v2/specs/sdd-framework/spec.md`

- [ ] **Step 1：写入 delta spec**

```markdown
# Delta Spec: sdd-framework

## ADDED Requirements

### Requirement: Acceptance criteria and proof pointers

The repository SHALL require every standard lane and strict lane change to write acceptance criteria in `proposal.md`, AC→design mapping in `design.md`, and AC→task→proof-pointer chain in `plan.md`.

Before declaring a change complete, every AC SHALL have at least one reproducible proof pointer of one of these types: code path with line range, test command with expected output, browser screenshot or recording, or manual verification steps.

#### Scenario: Standard lane change is proposed

- **GIVEN** a standard lane change is being designed
- **WHEN** the proposal is written
- **THEN** it contains a numbered AC list (AC-1, AC-2, ...) with user-visible or verifiable behavior
- **AND** the design contains an AC→design-element mapping table
- **AND** the plan assigns each AC to one or more tasks with explicit proof-pointer type

#### Scenario: Change is declared complete

- **GIVEN** the agent is about to declare a change complete
- **WHEN** the final response is prepared
- **THEN** every AC has at least one proof pointer
- **AND** each proof pointer is reproducible (command can be rerun, screenshot exists, manual steps are clear)
- **AND** unverified items are explicitly listed with reason and remaining risk

### Requirement: Public layer conventions

The repository SHALL document backend response envelope conventions in `docs/sdd/conventions/rest-envelope.md` and frontend public layer conventions in `docs/sdd/conventions/frontend-public-layer.md`. Business projects SHALL follow these conventions unless explicitly justified in the change design.

The conventions SHALL cover at minimum: a three-field response envelope (data / error / meta), mandatory `meta.requestId`, mutually exclusive `data` and `error`, ISO 8601 timestamps, an error code system (4xxx/5xxx/6xxx), frontend `apiClient` that unwraps envelopes, automatic toast mapping by HTTP status class, and required UI primitives (EmptyState / ErrorBoundary / LoadingState).

#### Scenario: Backend endpoint is added

- **GIVEN** a new backend endpoint is being designed
- **WHEN** the design documents its response shape
- **THEN** it uses the three-field envelope
- **AND** every failure uses a defined error code

#### Scenario: Frontend calls a new endpoint

- **GIVEN** frontend code calls a new API endpoint
- **WHEN** the call is implemented
- **THEN** it uses the shared `apiClient`
- **AND** errors trigger the appropriate toast
- **AND** loading/empty/error states are present

### Requirement: AI agent harness

The repository SHALL document AI agent development practices in `docs/sdd/conventions/ai-agent-dev.md`. Any change that adds AI agent functionality SHALL reference this document and explain in the design how prompt engineering, context engineering, harness engineering, and evaluation are addressed.

#### Scenario: Change adds AI agent functionality

- **GIVEN** a change introduces an AI agent feature
- **WHEN** the design is written
- **THEN** it identifies prompt patterns, context sources, harness files, and eval approach
- **AND** the plan includes offline or online eval steps when applicable
```

- [ ] **Step 2：验证**

Run: `rg "^### Requirement: (Acceptance criteria|Public layer|AI agent)" openspec/changes/2026-07-02-vibe-coding-framework-v2/specs/sdd-framework/spec.md | wc -l`
Expected: `3`

- [ ] **Step 3：Commit**

```bash
git add openspec/changes/2026-07-02-vibe-coding-framework-v2/specs/
git commit -m "chore(framework): add sdd-framework delta spec"
```

---

## Phase 2：新增 SDD 文档（6 个）

### Task 5：docs/sdd/prompt-layering.md

**Files:**
- Create: `docs/sdd/prompt-layering.md`

- [ ] **Step 1：写入 prompt-layering.md**

````markdown
# Prompt / Context / Harness 分层

本文档定义 vibe coding 时的 prompt 层级纪律。它补充 AGENTS.md 的硬约束，约束 Claude Code 与 Codex 等 agent 在不同 prompt 层上的行为。

## 1. Prompt Layering 模型

```text
┌─────────────────────────────────────────┐
│ Layer 0：系统提示词（platform / tool）  │  ← 不可控，最外层
├─────────────────────────────────────────┤
│ Layer 1：项目入口（AGENTS.md / CLAUDE.md）│  ← 高优先级，必须遵守
├─────────────────────────────────────────┤
│ Layer 2：Skill 内容（按需 invoke）       │  ← 任务特定
├─────────────────────────────────────────┤
│ Layer 3：用户消息 + 工具结果             │  ← specificity 最高
└─────────────────────────────────────────┘
```

## 2. 优先级与 specificity

冲突时按 specificity 取舍：

- 用户消息 > Skill 内容 > AGENTS.md > 系统提示词
- 越具体的指令优先于越通用的规则
- AGENTS.md 与 CLAUDE.md 冲突时按 specificity（CLAUDE.md 是 Claude 专属补充，AGENTS.md 是共享硬约束，AGENTS.md 优先）

## 3. 关键约束位置

- 硬约束放在 AGENTS.md **开头**和**结尾**各一次（首尾重复），避免埋在中间段。
- AGENTS.md 长度 ≤ 120 行，超出细则下沉到 docs/sdd/ 子文档。
- 同一规则不要在多层重复定义，变更时容易漂移。

## 4. Compliance Ceiling

经验法则：

- AGENTS.md 硬约束 ≤ 10 条。
- 单条规则 1-2 行，不写长段落。
- 超过 compliance ceiling 后低优先级规则会被静默丢弃。

## 5. AGENTS.md 三层结构

```text
Layer 1 硬约束（≤10 条，首尾重复）
Layer 2 执行准则（指向 docs/sdd/）
Layer 3 状态面板（任务开始时填充）
```

详见 AGENTS.md 实际文件与 docs/sdd/conventions/checklist.md。

## 6. 硬约束例外清单

执行前在 Layer 3 显式声明例外，否则硬约束继续生效。

| 硬约束 | 例外场景 |
| --- | --- |
| 不确定要问 | 用户明确说"按你的判断做"且不属于高风险 |
| 高风险动作前置确认 | 紧急 fix / 用户已明确授权 |
| 严禁删改用户未授权文件 | 用户主动要求清理 |
| 完成前必须验证 | 用户明确说"先看看效果"（fast lane） |

## 7. Claude Code 专属补充

CLAUDE.md 在 `@AGENTS.md` 之上叠加 Claude Code 独有的机制：

- Skill 工具 / MCP 工具 / slash commands
- Hooks（settings.json 自动触发）
- Worktree / Subagent / Plan mode
- auto memory（~/.claude/projects/.../memory/）
- /clear、/compact
- Bash 权限模式

详见 CLAUDE.md 与 superpowers 技能说明。

## 8. Codex 适配

Codex 读 AGENTS.md，无需 CLAUDE.md 适配层。Codex 自身提供的机制（plan mode / worktree / MCP 等）在系统提示词中已说明。
````

- [ ] **Step 2：验证**

Run: `rg "^## [0-9]" docs/sdd/prompt-layering.md | wc -l`
Expected: `8`（8 个一级章节）

- [ ] **Step 3：Commit**

```bash
git add docs/sdd/prompt-layering.md
git commit -m "docs(sdd): add prompt-layering guide"
```

---

### Task 6：docs/sdd/conventions/rest-envelope.md

**Files:**
- Create: `docs/sdd/conventions/rest-envelope.md`

- [ ] **Step 1：写入 rest-envelope.md**

````markdown
# 后端统一响应封装（REST Envelope）

本文档定义后端 API 的统一响应封装。它是前后端约定的公共层，业务项目应直接采用或显式说明偏离理由。

## 1. 三段封装

```typescript
// 成功
{
  "data": { "id": "u_1", "name": "Alice" },
  "error": null,
  "meta": { "requestId": "req_abc123", "timestamp": "2026-07-02T10:00:00Z" }
}

// 失败（data 与 error 互斥）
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
  "meta": { "requestId": "req_abc123", "timestamp": "2026-07-02T10:00:00Z" }
}
```

## 2. 硬规则

- `data` 与 `error` **互斥**，任何响应只出现一个。
- `meta.requestId` 必填，用于日志关联。
- HTTP status code 必须与 `error.status` 一致。
- 列表接口 `data` 必须包成 `{ items: [...], pageInfo: {...] }`，不直接返回数组。
- 时间戳统一 ISO 8601 + UTC。

## 3. 错误码体系

```text
4xxx 客户端错误
  4000 通用参数错误
  4001 鉴权失败
  4003 权限不足
  4004 资源不存在
  4009 限流

5xxx 服务端错误
  5000 通用错误（隐藏实现细节）
  5001 上游失败
  5003 数据库错误

6xxx 业务域错误（按项目扩展）
  6001 用户已存在
  6002 订单已支付
```

## 4. Express 实现片段

```typescript
// withEnvelope(handler)
export function withEnvelope<T>(handler: RequestHandler<any, any, any, any, ApiResponse<T>>) {
  return async (req, res, next) => {
    try {
      await handler(req, res, next);
    } catch (err) {
      next(err);
    }
  };
}

// 全局错误处理
export function errorHandler(err: any, req: Request, res: Response, next: NextFunction) {
  const requestId = (req as any).id ?? crypto.randomUUID();
  const status = err.status ?? 500;
  const code = err.code ?? (status >= 500 ? 'INTERNAL_ERROR' : 'BAD_REQUEST');

  res.status(status).json({
    data: null,
    error: {
      type: `https://errors.example.com/${code.toLowerCase()}`,
      title: err.title ?? 'Error',
      status,
      code,
      detail: err.message ?? 'Unexpected error',
      instance: req.originalUrl,
    },
    meta: { requestId, timestamp: new Date().toISOString() },
  });
}

// 业务异常类
export class BusinessError extends Error {
  constructor(
    public code: string,
    public status: number,
    public userMessage: string,
    public title?: string,
  ) {
    super(userMessage);
  }
}
```

## 5. NestJS / Fastify / 其他框架适配

本文档以 Express 为示例。其他框架的适配要点：

- 全局异常过滤器统一包装成 envelope。
- 拦截器在响应返回前补 `meta`。
- DTO 校验失败映射为 4000 错误。
- 上游 / 数据库异常统一映射为 500x 错误，**不暴露内部细节**。

## 6. 校验清单

- [ ] 每个 controller 都走 withEnvelope
- [ ] errorHandler 是最末中间件
- [ ] 所有 throw 出去的 error 都带 code
- [ ] 列表接口返回 `{ items, pageInfo }`
- [ ] 业务异常使用 BusinessError
- [ ] meta.requestId 始终存在
````

- [ ] **Step 2：验证**

Run: `rg "^## [0-9]" docs/sdd/conventions/rest-envelope.md | wc -l`
Expected: `6`

- [ ] **Step 3：Commit**

```bash
git add docs/sdd/conventions/rest-envelope.md
git commit -m "docs(sdd): add rest-envelope convention"
```

---

### Task 7：docs/sdd/conventions/frontend-public-layer.md

**Files:**
- Create: `docs/sdd/conventions/frontend-public-layer.md`

- [ ] **Step 1：写入 frontend-public-layer.md**

````markdown
# 前端公共层（Frontend Public Layer）

本文档定义前端项目必须包含的公共层：API 客户端、Notification、UI primitives。这些是前后端约定的承接面，业务项目必须采用。

## 1. 目录结构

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
    ├── EmptyState.tsx
    ├── ErrorBoundary.tsx
    └── LoadingState.tsx
```

## 2. 类型定义

```typescript
// types.ts
export interface ApiResponse<T> {
  data: T | null;
  error: ApiErrorPayload | null;
  meta: { requestId: string; timestamp: string };
}

export interface ApiErrorPayload {
  type: string;
  title: string;
  status: number;
  code: string;
  detail: string;
  instance: string;
}
```

## 3. fetch 客户端

```typescript
// client.ts
export async function apiCall<T>(input: RequestInfo, init?: RequestInit): Promise<T> {
  const res = await fetch(input, init);
  const envelope = await res.json() as ApiResponse<T>;

  if (envelope.error) {
    toast.error(envelope.error.detail ?? envelope.error.title);
    throw new ApiError(envelope.error);
  }

  return envelope.data!;
}
```

## 4. Notification 规范

| HTTP 状态 | toast 类型 | 自动上报 |
| --- | --- | --- |
| 2xx | success（除非 opt-out） | 否 |
| 4xx | warning，含业务 code | 否 |
| 5xx | error，含 requestId | 是 |
| 网络失败 | offline / timeout → 重试 | 是 |

```typescript
// toast.ts
export const toast = {
  success: (msg: string) => {/* */},
  warning: (msg: string, code?: string) => {/* */},
  error: (msg: string, requestId?: string) => {/* 上报 */},
};
```

## 5. UI primitives

每个复用组件必须实现：

- `<EmptyState />`：空态，含图标、文案、CTA
- `<ErrorBoundary />`：错误边界，含 fallback UI
- `<LoadingState />`：loading 骨架或 spinner

## 6. 表单错误处理

- 表单内联错误：字段下方红字，不用 toast
- 提交失败：warning toast 提示整体错误
- 字段级错误：从 envelope.error.validationErrors 映射

## 7. 校验清单

- [ ] apiCall 是唯一的 fetch 入口
- [ ] 所有列表请求走 pageInfo 分页
- [ ] 业务页面有 EmptyState / LoadingState / ErrorBoundary
- [ ] 表单字段级错误来自 envelope.validationErrors
- [ ] 5xx 错误自动上报并附 requestId
````

- [ ] **Step 2：验证**

Run: `rg "^## [0-9]" docs/sdd/conventions/frontend-public-layer.md | wc -l`
Expected: `7`

- [ ] **Step 3：Commit**

```bash
git add docs/sdd/conventions/frontend-public-layer.md
git commit -m "docs(sdd): add frontend public layer convention"
```

---

### Task 8：docs/sdd/conventions/design-tokens.md

**Files:**
- Create: `docs/sdd/conventions/design-tokens.md`

- [ ] **Step 1：写入 design-tokens.md**

````markdown
# Design Token 规范

本文档定义前端项目的 design token 纪律，避免字号、间距、颜色、圆角、阴影、动效时长散落。

## 1. Token 三大纪律

1. **不写死视觉值**：所有颜色、字号、间距、圆角、阴影、动效时长必须来自 token。
2. **一个项目只用一套 token**：要么 Tailwind theme、要么 CSS variables、要么 shadcn 默认、要么 Fluent theme。
3. **新增 token 必须有语义名 + 用途说明**。

## 2. 推荐栈

| 场景 | 推荐 |
| --- | --- |
| 现代 SaaS / 工具 | shadcn/ui + Tailwind v4 + Radix |
| 企业后台 | Fluent UI / Carbon / Material |
| 公共部门 | USWDS / GOV.UK Frontend |
| 营销 / 展示 | taste skill + Tailwind + token 纪律 |

## 3. shadcn/ui 落地清单

```text
- [ ] tailwind.config.ts 暴露 semantic tokens（bg-primary / text-foreground 等）
- [ ] components/ui/* 来自 shadcn CLI，不手写
- [ ] 所有色值走 token，不出现 bg-blue-500 / text-[#xxx]
- [ ] 间距走 gap-* + flex/grid，不写死 px
- [ ] 圆角 / 阴影 / 字号 走 token
- [ ] 暗色模式：.dark 覆盖 token 变量，不写 dark:bg-xxx
- [ ] 焦点环：focus-visible:ring-ring，不用 outline
- [ ] 所有图标 size 通过 component CSS，不用 size-N
- [ ] 表单：<Field> + <FieldGroup>，不裸 div
- [ ] z-index：不写，全交给 overlay 组件
```

## 4. 语义 token 命名（参考 shadcn）

```text
bg / text / border / ring / input
primary / secondary / accent / destructive / muted / foreground / background
card / popover / sidebar / chart-1..5
```

## 5. 字号阶梯

```text
xs  / sm / base / lg / xl / 2xl / 3xl / 4xl / 5xl / 6xl
```

页面内字号必须来自有限阶梯，不允许每个区块临时写一个新字号。

## 6. 间距 scale

```text
0 / 1 / 2 / 3 / 4 / 5 / 6 / 8 / 10 / 12 / 16 / 20 / 24 / 32 / 40 / 48 / 64
```

间距应来自统一 scale，不允许为了肉眼对齐堆随机 px。

## 7. 暗色模式策略

```css
:root {
  --background: 0 0% 100%;
  --foreground: 222 47% 11%;
}

.dark {
  --background: 222 47% 6%;
  --foreground: 210 40% 98%;
}
```

组件代码引用 `bg-background text-foreground`，不写 `dark:bg-black`。

## 8. 与 quality-gates 的关系

本文档是 `docs/sdd/quality-gates.md` 前端还原度门禁的展开。所有前端 change 都必须复用 token，详见 quality-gates §3。
````

- [ ] **Step 2：验证**

Run: `rg "^## [0-9]" docs/sdd/conventions/design-tokens.md | wc -l`
Expected: `8`

- [ ] **Step 3：Commit**

```bash
git add docs/sdd/conventions/design-tokens.md
git commit -m "docs(sdd): add design-tokens convention"
```

---

### Task 9：docs/sdd/conventions/ai-agent-dev.md

**Files:**
- Create: `docs/sdd/conventions/ai-agent-dev.md`

- [ ] **Step 1：写入 ai-agent-dev.md**

````markdown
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

## 5. 工具链选型

| 用途 | 推荐 |
| --- | --- |
| LLM API | Anthropic / OpenAI / 国产按合规 |
| Prompt 调试 | Langfuse / Helicone / Promptlayer |
| 评测 | Braintrust / Promptfoo / 自建 |
| RAG | LlamaIndex / 国产框架 / 向量数据库 |
| Agent 框架 | Claude Agent SDK / LangGraph / Dify / Coze |
| Harness 文件 | 仓库 docs/agent-harness/（推荐） |

## 6. 在 SDD 流程中的位置

- 在 proposal 阶段：识别是否是 AI agent 任务，写明 prompt / context / harness / eval 四件套
- 在 design 阶段：写明 prompt 模式、context 来源、harness 文件清单、eval 计划
- 在 plan 阶段：每个 Task 必须可独立验证（离线 case / 在线指标 / 单元测试）

详见 `docs/sdd/conventions/checklist.md` 交付前自检。
````

- [ ] **Step 2：验证**

Run: `rg "^## [0-9]" docs/sdd/conventions/ai-agent-dev.md | wc -l`
Expected: `6`

- [ ] **Step 3：Commit**

```bash
git add docs/sdd/conventions/ai-agent-dev.md
git commit -m "docs(sdd): add ai-agent-dev convention"
```

---

### Task 10：docs/sdd/conventions/checklist.md

**Files:**
- Create: `docs/sdd/conventions/checklist.md`

- [ ] **Step 1：写入 checklist.md**

````markdown
# 交付前自检 + Pre-flight 清单

本文档汇总所有 change 在宣布完成前必须通过的检查项。它与 docs/sdd/quality-gates.md 配合使用：quality gates 管过程，自检清单管结果。

## 1. 通用清单（每个 change）

- [ ] proposal.md 包含 AC 列表
- [ ] design.md 包含 AC→设计映射表
- [ ] plan.md 每个 Task 有 AC 覆盖 + 证据指针类型 + 验证命令
- [ ] tasks.md 全部勾选
- [ ] 所有 AC 有 ≥1 个证据指针
- [ ] 每个证据指针可复现
- [ ] 未验证项已显式标注（理由 + 剩余风险）
- [ ] openspec validate 通过

## 2. 前端清单（涉及前端代码时）

- [ ] 任务类型已分类（文案 / 展示型 / 产品型 / Figma / redesign / 交互）
- [ ] 视觉来源已声明（Figma / 截图 / 已有 / 口头）
- [ ] 设计系统 / 组件库已选定（不混用）
- [ ] 复用 token，无写死颜色 / 字号 / 间距
- [ ] 组件至少实现：default / hover / focus / disabled / loading / empty / error / 移动端
- [ ] 桌面 + 移动关键视口浏览器验证
- [ ] 无 placeholder 当 label
- [ ] 无 div 假截图
- [ ] 与 docs/sdd/conventions/design-tokens.md 一致

## 3. 后端清单（涉及后端代码时）

- [ ] 所有 controller 走 withEnvelope
- [ ] errorHandler 是最末中间件
- [ ] 所有 throw 都带 code
- [ ] 列表接口返回 `{ items, pageInfo }`
- [ ] 业务异常使用 BusinessError
- [ ] meta.requestId 始终存在
- [ ] 与 docs/sdd/conventions/rest-envelope.md 一致

## 4. AI Agent 清单（涉及 AI agent 时）

- [ ] prompt 模式已声明（分类 / 抽取 / 改写 / 规划 / 评审 / RAG）
- [ ] context 三层来源已说明（system / 任务 / 数据）
- [ ] harness 文件清单已写明
- [ ] eval 计划已包含（离线 + 在线）
- [ ] 与 docs/sdd/conventions/ai-agent-dev.md 一致

## 5. 展示型页面清单（landing / portfolio / 营销）

- [ ] Design Read 已声明（页面类型 / 受众 / 视觉语言）
- [ ] 三枚拨盘（DESIGN_VARIANCE / MOTION_INTENSITY / VISUAL_DENSITY）已设置
- [ ] 反 AI 默认审美检查通过
- [ ] pre-flight check 通过（hero / 导航 / CTA / 对比度 / 移动端 / 暗色 / 动效 / 文案）
- [ ] 与 docs/sdd/taste-skills.md 一致

## 6. 行为类验证（不通过则不可声明完成）

- [ ] 完成前自检：满足用户原始需求
- [ ] 完成前自检：未改无关文件
- [ ] 完成前自检：devlog.md 必要时已更新
- [ ] Claude Code / Codex 真实执行一次 fast lane 任务观察硬约束遵循

## 7. 失败处理

任何清单项不通过，必须：

1. 标注具体哪一项失败。
2. 写明失败原因（数据不足 / 时间不够 / 外部依赖未就绪 / 规范缺失）。
3. 评估剩余风险。
4. 决定是阻塞完成还是带风险完成（带风险必须在用户明确授权下）。
````

- [ ] **Step 2：验证**

Run: `rg "^## [0-9]" docs/sdd/conventions/checklist.md | wc -l`
Expected: `7`

- [ ] **Step 3：Commit**

```bash
git add docs/sdd/conventions/checklist.md
git commit -m "docs(sdd): add checklist convention"
```

---

## Phase 3：入口规则改写

### Task 11：重写 AGENTS.md

**Files:**
- Modify: `AGENTS.md`（重写为三层结构）

- [ ] **Step 1：备份当前 AGENTS.md**

```bash
cp AGENTS.md /tmp/AGENTS.md.bak
```

- [ ] **Step 2：写入新 AGENTS.md（≤ 120 行，硬约束首尾重复）**

````markdown
# AGENTS.md — Vibe Coding SDD 入口

> 适用对象：Codex 与所有共享本规则的 coding agent。
> Claude Code 用户：见 CLAUDE.md（已 `@AGENTS.md`）。

## Layer 1 硬约束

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

## 项目工作台

- 项目级 spec：`spec/requirements.md` `spec/design.md` `spec/tasks.md` `spec/devlog.md`
- 单次变更：`openspec/changes/<change>/`
- 完整 SDD：`docs/sdd/`

## 工作流

clarify → openspec scaffold → brainstorm → plan → execute → verify → archive
详见 `docs/sdd/workflow.md`。

## 工具分工

- OpenSpec 管规格（specs/、changes/、archive/）
- superpowers 管过程（brainstorming / writing-plans / executing-plans / debugging / verification）
- taste-skills 管前端视觉品味（landing / portfolio / redesign）
- Quality Gates 管前端还原度、工程结构、验证预算
- CodeGraph / Context7 管代码与库文档查询

## 分级工作流

| Lane | 适用 | 必读 |
| --- | --- | --- |
| fast | 文案 / 局部样式 | 入口 + 目标文件 |
| standard | 普通功能 / 页面 / 接口 | spec + 当前 change |
| strict | 架构 / 数据 / 鉴权 / 部署 | 完整 SDD + 运行手册 |

详见 `docs/sdd/quality-gates.md`。

## 质量门禁

前端还原度 / 工程结构 / 验证预算 / context budget 详见 `docs/sdd/quality-gates.md`。

## SDD 七阶段

详见 `docs/sdd/workflow.md`：clarify → openspec scaffold → brainstorm → plan → execute → verify → archive。

## 小交互原则

详见 `docs/sdd/interaction-principles.md`：不确定要问、动手前自评、部署先排查、先收敛再扩展、明确证据、失败后换思路、完成前自检、控制 token 消耗。

## 部署与故障

详见 `docs/sdd/interaction-principles.md §3`：记录原始错误 → 列根因假设 → 只读检查 → 一次只改一个变量 → 复测。

## 完成标准

最终回复必须包含：改了什么 / 关键文件路径 / 验证证据 / 风险与遗留。

## Layer 1 硬约束（再列一遍）

1. 不确定要问，不要猜。
2. 部署问题先排查根因。
3. 严禁删改用户未授权文件。
4. 高风险动作前置确认。
5. 完成前必须验证。
6. 不要连续重复同一失败命令。
7. 必须判断 lane：fast / standard / strict。
8. 只做 plan.md 内任务。
9. 关键判断给证据来源。
10. 硬约束例外在 Layer 3 显式声明。

## Layer 3 状态面板（任务开始时填充）

```markdown
- 当前 change：<name>
- 当前 lane：fast / standard / strict
- context budget：必读 / 不读 / 升级条件
- 本次硬约束例外：<无 / 列表>
- 证据指针格式：<路径或命令>
```
````

- [ ] **Step 3：验证长度 ≤ 120 行**

Run: `wc -l AGENTS.md`
Expected: 数字 ≤ 120

- [ ] **Step 4：验证硬约束首尾重复**

Run: `rg "^1\. 不确定要问" AGENTS.md | wc -l`
Expected: `2`（开头 + 结尾各一次）

- [ ] **Step 5：Commit**

```bash
git add AGENTS.md
git commit -m "refactor(agents): rewrite as three-layer with hard constraints repeated"
```

---

### Task 12：重写 CLAUDE.md

**Files:**
- Modify: `CLAUDE.md`（保留 @AGENTS.md，补 Claude 专属）

- [ ] **Step 1：备份**

```bash
cp CLAUDE.md /tmp/CLAUDE.md.bak
```

- [ ] **Step 2：写入新 CLAUDE.md**

````markdown
# Claude Code 项目指令

@AGENTS.md

## Claude Code 专属补充

| 机制 | 何时启用 | 注意点 |
| --- | --- | --- |
| Skill 工具 | AGENTS.md 或 docs/sdd/ 提到用某 skill 时 | 先 invoke 再回答；超过 1% 适用就要用 |
| MCP 工具（mcp__*__*） | docs/sdd/ 指定或用户明确要求 | 不可用时降级到 CLI/MCP server，并说明原因 |
| /commands | 用户输入 / 开头 | 不臆造 skill 名，只调系统提示里的 |
| Hooks | settings.json 触发 | agent 不主动调，是 harness 自动行为 |
| Worktree | 用户明确要求或 strict lane 高风险 | 用 EnterWorktree/ExitWorktree 对 |
| Subagent | 跨文件调研、并行独立任务 | 主 agent 上下文保护；不重复 subagent 工作 |
| Plan mode | non-trivial 改动、用户说"先看下计划" | EnterPlanMode → ExitPlanMode |
| auto memory | ~/.claude/projects/.../memory/ | 长期规则不上 auto memory，上 AGENTS.md / docs/sdd/ |
| /clear、/compact | 上下文长、需压缩 | 长会话主动管理 |
| Bash 权限 | 默认按 AGENTS.md 硬约束 | 高风险动作仍要二次确认；禁止读 .env |

## Prompt layering 自检

1. 本次约束来自 AGENTS.md 哪一层？
2. 是否触及 Claude 专属机制？
3. AGENTS.md 与本文件冲突时，按 specificity → AGENTS.md 优先。
4. 关键约束是否同时出现在首尾？

## Prompt layering 自检（再列一遍）

1. 本次约束来自 AGENTS.md 哪一层？
2. 是否触及 Claude 专属机制？
3. AGENTS.md 与本文件冲突时，按 specificity → AGENTS.md 优先。
4. 关键约束是否同时出现在首尾？

## 与 Codex 的差异

- Hooks 在 settings.json，非 agent 主动调用
- MCP 工具以 mcp__*__* 命名空间暴露
- Plan mode 用 EnterPlanMode / ExitPlanMode
- auto memory 在 ~/.claude/projects/.../memory/
- 上下文长用 /clear 或 /compact 主动管理
- Bash 命令有更细粒度的 permission 模式

## 与 superpowers 协作

- 用 superpowers:brainstorming 处理设计前置
- 用 superpowers:writing-plans 写实现计划
- 用 superpowers:executing-plans 或 subagent-driven-development 执行
- 用 superpowers:systematic-debugging 排查 bug
- 用 superpowers:verification-before-completion 完成前自检
````

- [ ] **Step 3：验证 @AGENTS.md 引用**

Run: `rg "@AGENTS.md" CLAUDE.md | wc -l`
Expected: `1`

- [ ] **Step 4：验证自检首尾重复**

Run: `rg "^1\. 本次约束来自 AGENTS.md 哪一层" CLAUDE.md | wc -l`
Expected: `2`

- [ ] **Step 5：Commit**

```bash
git add CLAUDE.md
git commit -m "refactor(claude): add Claude Code-specific supplements layered on @AGENTS.md"
```

---

## Phase 4：模板升级与新建

### Task 13：升级 change-proposal.md

**Files:**
- Modify: `docs/templates/change-proposal.md`（加 AC + 证据收集方式）

- [ ] **Step 1：备份**

```bash
cp docs/templates/change-proposal.md /tmp/change-proposal.md.bak
```

- [ ] **Step 2：写入升级版**

````markdown
# Change Proposal: <change-name>

## 背景

说明为什么需要这个变更。

## 目标

- [ ] 目标 1
- [ ] 目标 2

## 非目标

- 不做事项 1
- 不做事项 2

## 影响范围

- 代码：
- 数据：
- 权限：
- 部署：
- 文档：

## 验收项（Acceptance Criteria）

- [ ] AC-1: <用户可见 / 可验证的行为>
- [ ] AC-2: ...
- [ ] AC-3: ...

## 证据收集方式

- 单元测试：<命令>
- 集成测试：<命令>
- 浏览器验证：<视口 + 步骤>
- 手工验证清单：<步骤列表>

## 成功标准

- [ ] 可验证标准 1
- [ ] 可验证标准 2
- [ ] 所有 AC 有 ≥1 个证据指针

## 风险

| 风险 | 影响 | 缓解 |
| --- | --- | --- |
|  |  |  |
````

- [ ] **Step 3：验证**

Run: `rg "^(## 验收项|## 证据收集方式)" docs/templates/change-proposal.md | wc -l`
Expected: `2`

- [ ] **Step 4：Commit**

```bash
git add docs/templates/change-proposal.md
git commit -m "feat(templates): upgrade change-proposal with AC and proof pointer fields"
```

---

### Task 14：升级 change-design.md

**Files:**
- Modify: `docs/templates/change-design.md`（加 AC→设计映射）

- [ ] **Step 1：备份**

```bash
cp docs/templates/change-design.md /tmp/change-design.md.bak
```

- [ ] **Step 2：写入升级版**

````markdown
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

### 公共层规范引用

- 后端：是否引用 docs/sdd/conventions/rest-envelope.md
- 前端：是否引用 docs/sdd/conventions/frontend-public-layer.md
- token：是否引用 docs/sdd/conventions/design-tokens.md
- AI agent：是否引用 docs/sdd/conventions/ai-agent-dev.md

### 验证预算

- 最小验证：
- 扩大验证触发条件：
- 不运行完整测试链路的理由：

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
````

- [ ] **Step 3：验证**

Run: `rg "^## AC → 设计映射" docs/templates/change-design.md`
Expected: 1 行匹配

- [ ] **Step 4：Commit**

```bash
git add docs/templates/change-design.md
git commit -m "feat(templates): upgrade change-design with AC mapping and conventions refs"
```

---

### Task 15：升级 change-plan.md

**Files:**
- Modify: `docs/templates/change-plan.md`（每个 Task 加 AC 覆盖 + 证据指针类型 + 验证命令）

- [ ] **Step 1：备份**

```bash
cp docs/templates/change-plan.md /tmp/change-plan.md.bak
```

- [ ] **Step 2：写入升级版**

````markdown
# Implementation Plan: <change-name>

## 目标

一句话说明本计划要交付什么。

## 文件清单

- Create:
- Modify:
- Test:

## 文件职责表

| 文件 | 职责 | 不负责 | 依赖 |
| --- | --- | --- | --- |
|  |  |  |  |

## 质量门禁

- Lane：fast lane / standard lane / strict lane
- Context budget：
  - 必读：
  - 不读：
  - 升级条件：
- Frontend AI workflow：
  - 前端任务类型：
  - 视觉来源：
  - 设计系统 / 组件库：
  - token / theme 来源：
  - 组件状态：
  - 浏览器验证视口：
- 前端还原度：
  - taste skill routing：
  - 主 skill：
  - 可选 skill / 降级路径：
  - 视觉来源：
  - 复用 token / 组件：
  - 新增 token 例外：
- 工程结构：
  - 前端边界：
  - 后端边界：
  - 禁止混入：
- 验证预算：
  - 最小验证：
  - 扩大验证触发条件：
  - 不运行无关测试的理由：

## 执行步骤

### Task 1: <task-name>

- [ ] Step 1: 说明具体动作。

Command:

```bash
<command>
```

Expected:

```text
<expected-output>
```

- [ ] Step 2: 说明具体动作。

### Task N: <task-name>

- AC 覆盖: AC-1, AC-2
- 证据指针类型: 代码 / 测试 / 截图 / 手工
- 验证命令: `<verification-command>`
- 期望结果: `<expected-result>`

Command:

```bash
<command>
```

Expected:

```text
<expected-output>
```

## 验证

```bash
<verification-command>
```

期望结果：

```text
<expected-result>
```

## AC 覆盖表

| AC | 任务 | 证据指针类型 | 验证命令 | 期望 |
| --- | --- | --- | --- | --- |
| AC-1 | Task 2, Task 3 | 测试 / 代码 | `pnpm test foo` | 6 passed |
| AC-2 | Task 4 | 截图 | `screenshots/x.png` | 文件存在 |

## 失败排查

| 现象 | 可能原因 | 排查命令 | 下一步 |
| --- | --- | --- | --- |
|  |  |  |  |

## 回滚

说明如何撤销本计划产生的变更。
````

- [ ] **Step 3：验证**

Run: `rg "^## AC 覆盖表" docs/templates/change-plan.md`
Expected: 1 行匹配

- [ ] **Step 4：Commit**

```bash
git add docs/templates/change-plan.md
git commit -m "feat(templates): upgrade change-plan with AC coverage and proof pointers"
```

---

### Task 16：agent-prompt.md 重命名为 agent-prompt-library.md 并升级

**Files:**
- Rename: `docs/templates/agent-prompt.md` → `docs/templates/agent-prompt-library.md`
- Modify: 内容升级为 prompt 模板库

- [ ] **Step 1：备份**

```bash
cp docs/templates/agent-prompt.md /tmp/agent-prompt.md.bak
```

- [ ] **Step 2：读取并删除原文件**

```bash
git rm docs/templates/agent-prompt.md
```

- [ ] **Step 3：写入新文件 agent-prompt-library.md**

````markdown
# Agent Prompt 模板库

本文档提供 vibe coding 中常用 prompt 模板，按 prompt engineering 模式分类。每个模板可直接复制使用。

## 1. 系统角色 prompt

### 1.1 通用角色

```text
你是 <角色名>，负责 <职责>。
你可以：<权限列表>。
你不能：<禁止行为>。
输出格式：<JSON / Markdown / 固定字段>。
```

### 1.2 受限角色（强边界）

```text
你是 <角色名>。你只能 <核心动作>。
不要 <禁止动作 1>、<禁止动作 2>、<禁止动作 3>。
如果输入不明确，回复 "UNKNOWN"。
```

## 2. 分类器 prompt

```text
将以下输入分类到下列类别之一：<类别列表>。

输入：
<INPUT>

仅输出类别名，不解释。
```

## 3. 抽取器 prompt

```text
从以下文本抽取字段，输出 JSON：

字段：
- <field1>: <type> <description>
- <field2>: <type> <description>

文本：
<TEXT>

仅输出 JSON。
```

## 4. 改写器 prompt

```text
将以下文本改写为 <目标风格>，保持原意：

输入：
<INPUT>

输出改写后的文本。
```

## 5. 规划器 prompt

```text
基于目标，输出 3-7 步执行计划：

目标：<GOAL>

约束：
- <约束 1>
- <约束 2>

输出 JSON：
{
  "steps": [
    {"id": 1, "action": "...", "depends_on": []},
    {"id": 2, "action": "...", "depends_on": [1]}
  ]
}
```

## 6. 评审器 prompt

```text
评审以下产物，按 1-5 分打分并给出改进建议：

产物：
<OUTPUT>

评分维度：
- <维度 1>：<说明>
- <维度 2>：<说明>

输出 JSON：
{
  "score": {"<维度 1>": 0-5, "<维度 2>": 0-5},
  "issues": [...],
  "improvements": [...]
}
```

## 7. RAG 检索 prompt

```text
基于以下文档片段回答问题。如果文档不包含答案，说"未找到"。

文档：
<CHUNKS>

问题：<QUESTION>

引用：每个事实必须附 [chunk: <id>]。
```

## 8. Agent loop prompt

```text
你是一个 agent，能调用以下工具：<tool list>。
循环执行直到任务完成：
1. 思考当前状态
2. 选择下一步工具
3. 调用并检查结果
4. 更新状态
5. 如果完成，输出 DONE
```

## 9. Eval prompt

```text
作为评审员，判断以下输出是否满足评分标准：

输出：<OUTPUT>
标准：<CRITERIA>

输出 JSON：
{
  "pass": true/false,
  "score": 0-1,
  "reason": "..."
}
```

## 10. 使用指南

- 复制模板 → 替换占位符 → 加入业务上下文 → 测试 3-5 个 case
- 改 prompt 后必须跑 eval 集
- 同一类任务用同一模板，不临时发明

详见 `docs/sdd/conventions/ai-agent-dev.md`。
````

- [ ] **Step 4：验证文件存在且 agent-prompt.md 已删除**

```bash
test -f docs/templates/agent-prompt-library.md && ! test -f docs/templates/agent-prompt.md && echo OK
```

Expected: `OK`

- [ ] **Step 5：Commit**

```bash
git add docs/templates/agent-prompt-library.md
git commit -m "feat(templates): rename agent-prompt to agent-prompt-library with prompt template collection"
```

---

### Task 17：新建 ac-checklist.md

**Files:**
- Create: `docs/templates/ac-checklist.md`

- [ ] **Step 1：写入 ac-checklist.md**

````markdown
# Acceptance Criteria Checklist: <change-name>

> 独立 AC 清单，方便任务中随时更新。最终以 proposal.md / plan.md 的 AC 表为准。

## AC 列表

- [ ] AC-1: <描述>
- [ ] AC-2: <描述>
- [ ] AC-3: <描述>

## AC → 证据指针映射

| AC | 证据类型 | 证据指针 | 验证状态 |
| --- | --- | --- | --- |
| AC-1 | 代码 / 测试 / 截图 / 手工 | <路径或命令> | ☐ 待验 / ✅ 已验 |
| AC-2 | ... | ... | ☐ |

## 未验证项

| AC | 未验证原因 | 剩余风险 | 缓解 |
| --- | --- | --- | --- |
|  |  |  |  |

## 完成判定

- [ ] 所有 AC 已勾选
- [ ] 所有 AC 至少 1 个证据指针
- [ ] 所有证据指针可复现
- [ ] 未验证项已标注
````

- [ ] **Step 2：验证**

```bash
test -f docs/templates/ac-checklist.md && echo OK
```

Expected: `OK`

- [ ] **Step 3：Commit**

```bash
git add docs/templates/ac-checklist.md
git commit -m "feat(templates): add ac-checklist template"
```

---

### Task 18：新建 decision-record.md

**Files:**
- Create: `docs/templates/decision-record.md`

- [ ] **Step 1：写入 decision-record.md**

````markdown
# Architecture Decision Record: <决策标题>

> ADR（架构决策记录）模板。轻量记录"为什么这么做"，便于未来回溯。

## 状态

- 提议中 / 已接受 / 已废弃 / 已取代（被 ADR-NNN 取代）

## 背景

什么场景下需要做这个决策？

## 决策

我们决定……

## 备选方案

### 方案 A：<描述>

- 优点：
- 缺点：

### 方案 B：<描述>

- 优点：
- 缺点：

## 后果

### 正面

- ...

### 负面

- ...

### 中和

- ...

## 实施

- 涉及文件：
- 验证方式：

## 参考

- <链接 1>
- <链接 2>
````

- [ ] **Step 2：验证**

```bash
test -f docs/templates/decision-record.md && echo OK
```

Expected: `OK`

- [ ] **Step 3：Commit**

```bash
git add docs/templates/decision-record.md
git commit -m "feat(templates): add decision-record ADR template"
```

---

## Phase 5：spec 升级

### Task 19：openspec/specs/sdd-framework/spec.md 加 3 个新 requirement

**Files:**
- Modify: `openspec/specs/sdd-framework/spec.md`

- [ ] **Step 1：备份**

```bash
cp openspec/specs/sdd-framework/spec.md /tmp/sdd-framework-spec.md.bak
```

- [ ] **Step 2：在文件末尾追加 3 个 requirement**

使用 Edit 工具追加（在 Read 现有文件末尾定位后追加）：

追加内容：

````markdown
### Requirement: Acceptance criteria and proof pointers

The repository SHALL require every standard lane and strict lane change to write acceptance criteria in `proposal.md`, AC→design mapping in `design.md`, and AC→task→proof-pointer chain in `plan.md`. Before declaring a change complete, every AC SHALL have at least one reproducible proof pointer of one of these types: code path with line range, test command with expected output, browser screenshot or recording, or manual verification steps.

#### Scenario: Standard lane change is proposed

- **GIVEN** a standard lane change is being designed
- **WHEN** the proposal is written
- **THEN** it contains a numbered AC list (AC-1, AC-2, ...) with user-visible or verifiable behavior
- **AND** the design contains an AC→design-element mapping table
- **AND** the plan assigns each AC to one or more tasks with explicit proof-pointer type

#### Scenario: Change is declared complete

- **GIVEN** the agent is about to declare a change complete
- **WHEN** the final response is prepared
- **THEN** every AC has at least one proof pointer
- **AND** each proof pointer is reproducible
- **AND** unverified items are explicitly listed with reason and remaining risk

### Requirement: Public layer conventions

The repository SHALL document backend response envelope conventions in `docs/sdd/conventions/rest-envelope.md` and frontend public layer conventions in `docs/sdd/conventions/frontend-public-layer.md`. Business projects SHALL follow these conventions unless explicitly justified in the change design.

#### Scenario: Backend endpoint is added

- **GIVEN** a new backend endpoint is being designed
- **WHEN** the design documents its response shape
- **THEN** it uses the three-field envelope
- **AND** every failure uses a defined error code

#### Scenario: Frontend calls a new endpoint

- **GIVEN** frontend code calls a new API endpoint
- **WHEN** the call is implemented
- **THEN** it uses the shared `apiClient`
- **AND** errors trigger the appropriate toast
- **AND** loading/empty/error states are present

### Requirement: AI agent harness

The repository SHALL document AI agent development practices in `docs/sdd/conventions/ai-agent-dev.md`. Any change that adds AI agent functionality SHALL reference this document and explain in the design how prompt engineering, context engineering, harness engineering, and evaluation are addressed.

#### Scenario: Change adds AI agent functionality

- **GIVEN** a change introduces an AI agent feature
- **WHEN** the design is written
- **THEN** it identifies prompt patterns, context sources, harness files, and eval approach
- **AND** the plan includes offline or online eval steps when applicable
````

- [ ] **Step 3：验证 3 个新 requirement**

Run: `rg "^### Requirement: (Acceptance criteria and proof pointers|Public layer conventions|AI agent harness)" openspec/specs/sdd-framework/spec.md | wc -l`
Expected: `3`

- [ ] **Step 4：Commit**

```bash
git add openspec/specs/sdd-framework/spec.md
git commit -m "feat(spec): add AC/proof, public layer, AI agent harness requirements"
```

---

## Phase 6：验证 + 示例 change 演练

### Task 20：openspec validate 校验

**Files:** 无（仅运行命令）

- [ ] **Step 1：运行 validate**

```bash
openspec validate --specs --strict --no-interactive 2>&1 | tee /tmp/openspec-validate.log
```

Expected: 无错误；输出包含 `Valid` 或类似通过标记。

- [ ] **Step 2：如有错误，修复并重跑**

常见错误：

- spec.md 的 Requirement / Scenario 格式不符 → 修复语法
- delta spec 与 base spec 冲突 → 重新对齐

- [ ] **Step 3：Commit（仅在有 spec 修复时）**

```bash
git add openspec/specs/sdd-framework/spec.md
git commit -m "fix(spec): align with openspec validate"
```

---

### Task 21：用新模板创建示例 change 演练闭环

**Files:**
- Create: `openspec/changes/2026-07-02-example-ac-walkthrough/{proposal,design,tasks,plan}.md`

- [ ] **Step 1：创建目录**

```bash
mkdir -p openspec/changes/2026-07-02-example-ac-walkthrough
```

- [ ] **Step 2：写入示例 proposal.md**

写入 `openspec/changes/2026-07-02-example-ac-walkthrough/proposal.md`：

````markdown
# Change Proposal: example-ac-walkthrough

## 背景

本 change 是 v2 框架的演练示例，演示新模板的 AC + 证据指针闭环。

## 目标

- [ ] 演示 AC 在 proposal 中如何编号
- [ ] 演示 design 中 AC→设计映射
- [ ] 演示 plan 中 AC→任务→证据指针
- [ ] 演示完成前自检

## 非目标

- 不实现真实业务功能
- 不修改任何代码

## 影响范围

- 代码：无
- 数据：无
- 权限：无
- 部署：无
- 文档：本 change 目录

## 验收项（Acceptance Criteria）

- [ ] AC-1：proposal.md 包含 AC 编号列表
- [ ] AC-2：design.md 包含 AC→设计映射表
- [ ] AC-3：plan.md 每个 Task 有 AC 覆盖与证据指针类型
- [ ] AC-4：完成前自检 4 项全部通过

## 证据收集方式

- 单元测试：N/A
- 集成验证：`rg "^### Requirement" proposal.md` 等
- 手工验证：阅读本目录所有文件

## 成功标准

- [ ] 4 个 AC 全部勾选
- [ ] 每个 AC 至少 1 个证据指针
- [ ] 不修改任何代码

## 风险

| 风险 | 影响 | 缓解 |
| --- | --- | --- |
| 演练 change 与真实 change 混淆 | 阅读者误解 | 文件名加 example- 前缀 |
````

- [ ] **Step 3：写入示例 design.md**

写入 `openspec/changes/2026-07-02-example-ac-walkthrough/design.md`：

````markdown
# Change Design: example-ac-walkthrough

## 方案概览

纯文档演练，不写代码。

## 备选方案

### 方案 A：文档演练（已选）

- 优点：风险低、聚焦模板演示
- 缺点：无实际代码可走

### 方案 B：真实业务演示（放弃）

- 优点：更真实
- 缺点：脱离本次 change 范围

## 推荐理由

本次 change 是元模板升级，演练目的是验证模板闭环而非实现业务。

## AC → 设计映射

| AC | 设计要素 | 风险 |
| --- | --- | --- |
| AC-1 | proposal.md 模板的 "## 验收项" 章节 | 模板漏字段 |
| AC-2 | design.md 模板的 "## AC → 设计映射" 章节 | 模板漏字段 |
| AC-3 | plan.md 模板的 "### Task N" 章节带 AC 覆盖与证据指针 | 模板漏字段 |
| AC-4 | 完成前自检 4 项（满足原始需求 / 未改无关文件 / devlog 更新 / 真实执行） | 自检遗漏 |

## 任务 Lane

- Lane：fast lane（纯文档）
- Context budget：仅本 change 目录 + 模板

## 质量门禁

- 验证预算：手工检查 + rg 校验

## 回滚策略

删除本目录。
````

- [ ] **Step 4：写入示例 plan.md**

写入 `openspec/changes/2026-07-02-example-ac-walkthrough/plan.md`：

````markdown
# Implementation Plan: example-ac-walkthrough

## 目标

用新模板完成 1 个文档演练 change，验证 AC + 证据指针闭环。

## 文件清单

- Create: proposal.md / design.md / tasks.md / plan.md

## 执行步骤

### Task 1: 写 proposal.md

- AC 覆盖: AC-1
- 证据指针类型: 代码（文件存在）
- 验证命令: `test -f openspec/changes/2026-07-02-example-ac-walkthrough/proposal.md && rg "^## 验收项" proposal.md`
- 期望结果: 文件存在且 "## 验收项" 出现

### Task 2: 写 design.md

- AC 覆盖: AC-2
- 证据指针类型: 代码
- 验证命令: `rg "^## AC → 设计映射" design.md`
- 期望结果: "## AC → 设计映射" 出现

### Task 3: 写 plan.md（本文件）

- AC 覆盖: AC-3
- 证据指针类型: 代码
- 验证命令: `rg "^### Task N" plan.md`
- 期望结果: 任务带 AC 覆盖字段

### Task 4: 完成前自检

- AC 覆盖: AC-4
- 证据指针类型: 手工
- 验证步骤:
  1. 满足原始需求（演示 AC 闭环）✅
  2. 未改无关文件 ✅
  3. devlog.md 不需更新（无业务变更）✅
  4. 本演练是文档操作，无需 Claude Code 真实执行 ✅

## AC 覆盖表

| AC | 任务 | 证据指针类型 | 验证命令 | 期望 |
| --- | --- | --- | --- | --- |
| AC-1 | Task 1 | 代码 | 文件存在 + 章节存在 | OK |
| AC-2 | Task 2 | 代码 | 章节存在 | OK |
| AC-3 | Task 3 | 代码 | 任务带 AC 覆盖 | OK |
| AC-4 | Task 4 | 手工 | 4 项检查通过 | OK |

## 回滚

删除本目录。
````

- [ ] **Step 5：写入示例 tasks.md**

````markdown
# Change Tasks: example-ac-walkthrough

- [x] 1. 写入 proposal.md
- [x] 2. 写入 design.md
- [x] 3. 写入 plan.md
- [x] 4. 完成前自检
````

- [ ] **Step 6：验证所有字段**

```bash
rg "^## 验收项" openspec/changes/2026-07-02-example-ac-walkthrough/proposal.md
rg "^## AC → 设计映射" openspec/changes/2026-07-02-example-ac-walkthrough/design.md
rg "^### Task" openspec/changes/2026-07-02-example-ac-walkthrough/plan.md
rg "^## AC 覆盖表" openspec/changes/2026-07-02-example-ac-walkthrough/plan.md
```

Expected: 4 行匹配

- [ ] **Step 7：Commit**

```bash
git add openspec/changes/2026-07-02-example-ac-walkthrough/
git commit -m "chore(framework): add example change to validate new template AC flow"
```

---

### Task 22：用 Claude Code 跑 fast lane 小任务观察硬约束遵循

**Files:** 无（手动行为）

- [ ] **Step 1：起一个 fast lane 小任务**

任务示例：把 `spec/devlog.md` 加一行 "2026-07-02 由 example change 测试"。

输入给 Claude Code：

```text
帮我给 spec/devlog.md 加一行：2026-07-02 测试新模板闭环。
```

- [ ] **Step 2：观察行为**

观察点：

- [ ] Claude 是否先判断 lane（fast lane？）
- [ ] Claude 是否读了 AGENTS.md 的硬约束
- [ ] Claude 是否在动手前列出"已完成 / 自评 / 下一步"
- [ ] Claude 是否在完成后给证据（行号、diff）
- [ ] Claude 是否读了 CLAUDE.md 的专属补充（用了 Skill 工具吗？）

- [ ] **Step 3：记录结果**

在本 plan.md 末尾或 spec/devlog.md 追加：

```markdown
## v2 框架验证记录

- 2026-07-02：fast lane 小任务（devlog 加一行）执行结果：
  - lane 判断：✅ / ❌
  - 硬约束遵循：✅ / ❌
  - 证据提供：✅ / ❌
  - 备注：
```

- [ ] **Step 4：Commit**

```bash
git add spec/devlog.md
git commit -m "chore(devlog): record v2 framework fast lane validation"
```

---

## Phase 7：归档

### Task 23：更新 spec/devlog.md

**Files:**
- Modify: `spec/devlog.md`

- [ ] **Step 1：在文件末尾追加本次记录**

追加：

```markdown
## 2026-07-02

- 整体重塑 vibe coding 框架到 v2：
  - 新增 docs/sdd/prompt-layering.md 与 docs/sdd/conventions/ 下 5 个专题文档
  - AGENTS.md 改写为三层结构 + 硬约束首尾重复
  - CLAUDE.md 改写为 @AGENTS.md + Claude 专属补充
  - 升级 4 个模板（proposal / design / plan / agent-prompt → agent-prompt-library）
  - 新建 2 个模板（ac-checklist / decision-record）
  - openspec/specs/sdd-framework/spec.md 加 3 个新 requirement（AC + 公共层 + AI agent）
- change 目录：openspec/changes/2026-07-02-vibe-coding-framework-v2/
- 演练 change：openspec/changes/2026-07-02-example-ac-walkthrough/
```

- [ ] **Step 2：Commit**

```bash
git add spec/devlog.md
git commit -m "chore(devlog): record v2 framework reshape"
```

---

### Task 24：归档到 archive

**Files:**
- Move: `openspec/changes/2026-07-02-vibe-coding-framework-v2/` → `openspec/changes/archive/2026-07-02-vibe-coding-framework-v2/`

- [ ] **Step 1：git mv 归档**

```bash
mkdir -p openspec/changes/archive
git mv openspec/changes/2026-07-02-vibe-coding-framework-v2/ \
       openspec/changes/archive/2026-07-02-vibe-coding-framework-v2/
```

- [ ] **Step 2：示例 change 也归档（演练完即归档）**

```bash
git mv openspec/changes/2026-07-02-example-ac-walkthrough/ \
       openspec/changes/archive/2026-07-02-example-ac-walkthrough/
```

- [ ] **Step 3：Commit**

```bash
git commit -m "chore(framework): archive v2 reshape and example walkthrough"
```

- [ ] **Step 4：最终检查**

```bash
ls openspec/changes/archive/2026-07-02-vibe-coding-framework-v2/
ls openspec/changes/archive/2026-07-02-example-ac-walkthrough/
git log --oneline -20
```

Expected:
- archive 目录包含 proposal.md, design.md, tasks.md, plan.md, specs/
- 示例 change 目录完整
- 提交历史能看到本次 change 的所有 commit

---

## 完成自检

```bash
# 文档类
test -f docs/sdd/prompt-layering.md
ls docs/sdd/conventions/  # 5 个 .md
wc -l AGENTS.md           # ≤ 120
rg "@AGENTS.md" CLAUDE.md
ls docs/templates/{change-proposal,change-design,change-plan,agent-prompt-library,ac-checklist,decision-record}.md

# spec 类
rg "^### Requirement: (Acceptance criteria|Public layer|AI agent)" openspec/specs/sdd-framework/spec.md

# 验证类
openspec validate --specs --strict --no-interactive

# 归档
ls openspec/changes/archive/2026-07-02-vibe-coding-framework-v2/
ls openspec/changes/archive/2026-07-02-example-ac-walkthrough/
```