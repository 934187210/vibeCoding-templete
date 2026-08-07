# 框架边界与文件价值图

本文说明本仓库作为 SDD / vibe coding 约束框架时，哪些文件是框架资产，哪些目录只是给未来产品代码预留。目标是避免模板越长越像一个具体产品项目。

## 1. 当前定位

本仓库首先是框架模板，不是具体业务产品。

它应该提供：

- agent 入口规则。
- SDD 工作流。
- OpenSpec 变更结构。
- skills 和门禁。
- 公共层规范。
- 模板和验证脚本。

它不应该提前提供：

- 具体业务模型。
- 具体页面。
- 具体 API 路由。
- 具体数据库 schema。
- 具体登录、支付、账单、用户系统实现。

## 2. 规则分层

本框架必须避免把所有文档都变成同级强规则。agent 读取时按以下层级执行：

| 层级 | 文件 | 职责 | 读取方式 |
| --- | --- | --- | --- |
| 控制面 | `AGENTS.md`、`CLAUDE.md`、`skills/vibe-sdd-workflow/SKILL.md` | 决定能不能开工、读哪些上下文、何时阻断 | 入口必读或按任务触发 |
| 事实面 | `spec/`、当前 `openspec/changes/<change>/` | 记录当前需求、设计、任务、状态、AC 和证据 | standard / strict 必读 |
| 交接面 | `HANDOFF.md` | 提供最近一次任务的状态摘要和下一次入口 | 每次任务开始读取；不得覆盖事实面 |
| 解释面 | `docs/sdd/`、`docs/templates/` | 解释原则、模板和专题规范 | 由 skill 或 plan 按需读取 |
| 校验面 | `scripts/`、OpenSpec validate | 把关键规则变成可执行检查 | 完成前运行 |

如果同一条规则在多个解释文档中出现，以控制面和事实面为准。解释面不应绕过 skill 直接指挥实现。

## 3. 文件价值分层

| 文件或目录 | 价值判断 | 角色 |
| --- | --- | --- |
| `AGENTS.md` | 必须保留 | Codex 和通用 agent 的最短入口 |
| `CLAUDE.md` | 必须保留 | Claude Code 适配层 |
| `AGENT.md` | 可保留 | 单数文件名兼容入口 |
| `HANDOFF.md` | 必须保留 | 最近一次任务的跨会话恢复快照，不保存历史 |
| `README.md` | 必须保留 | 人类快速理解和启动入口 |
| `spec/requirements.md` | 必须保留 | 框架级长期需求，不写业务 PRD |
| `spec/design.md` | 必须保留 | 框架级长期架构决策 |
| `spec/tasks.md` | 必须保留 | 框架级后续任务入口 |
| `spec/devlog.md` | 必须保留 | 框架级变更日志 |
| `spec/structure.md` | 必须保留 | 当前目录结构事实 |
| `skills/vibe-sdd-workflow/` | 必须保留 | 强管控 vibe coding 主流程 skill |
| `docs/sdd/workflow.md` | 必须保留 | SDD 总流程 |
| `docs/sdd/module-closed-loop.md` | 必须保留 | standard / strict 执行最小单位 |
| `docs/sdd/quality-gates.md` | 必须保留 | lane、context、结构和验证预算 |
| `docs/sdd/frontend-ai-workflow.md` | 必须保留 | 前端任务执行路径 |
| `docs/sdd/taste-skills.md` | 可保留 | 展示型页面视觉审查规则 |
| `docs/sdd/harness-engineering.md` | 必须保留 | 为什么要从提示词升级到 harness |
| `docs/sdd/prompt-layering.md` | 必须保留 | 多层提示词优先级和重复控制 |
| `docs/sdd/openspec-superpowers.md` | 可保留 | 工具协作说明 |
| `docs/sdd/interaction-principles.md` | 必须保留 | 小交互行为规则 |
| `docs/sdd/conventions/` | 必须保留 | 公共层和专题规范 |
| `docs/templates/` | 必须保留 | 新 change 的可复制模板 |
| `openspec/specs/` | 必须保留 | 已接受的框架能力规格 |
| `openspec/changes/` | 必须保留 | 当前和历史变更上下文 |
| `openspec/changes/archive/` | 必须保留 | 历史证据，不作为日常入口读取 |
| `docs/superpowers/` | 可保留 | 历史设计/计划记录，不作为日常入口 |
| `scripts/` | 必须保留 | 可执行校验和 harness gate |
| `backend/` | 占位 | 未来产品后端代码目录 |
| `frontend/` | 占位 | 未来产品前端代码目录 |
| `prototype/` | 占位 | 未来原型目录 |
| `config/` | 可保留 | 外部工具配置 |

## 4. 框架资产与产品资产边界

框架资产：

- `AGENTS.md`
- `CLAUDE.md`
- `HANDOFF.md`
- `spec/`
- `docs/sdd/`
- `docs/templates/`
- `skills/`
- `openspec/`
- `scripts/`

产品资产：

- `backend/`
- `frontend/`
- `prototype/`
- 未来业务项目新增的 `app/`、`packages/`、`services/`、`database/` 等目录

在模板阶段，产品资产目录应保持为空或只有 `.gitkeep`。开始具体产品开发后，可以在这些目录中添加代码，但必须同步更新：

- `spec/requirements.md`
- `spec/design.md`
- `spec/structure.md`
- 当前 `openspec/changes/<change>/`

## 5. 日常读取入口

agent 不应默认读取全部文件。

推荐入口顺序：

1. `AGENTS.md`
2. `HANDOFF.md`，用于恢复上一次任务摘要。
3. `skills/vibe-sdd-workflow/SKILL.md`，当任务涉及产品开发、前端、API、AI agent 或项目规范。
4. `spec/` 和当前 `openspec/changes/<change>/`，当任务进入 standard / strict lane。
5. skill 路由到的 `references/` 或 `docs/sdd/` 专题文档。
6. 验证脚本和 OpenSpec 校验命令。

archive 和 `docs/superpowers/` 默认不读，除非用户追溯历史决策。

## 6. 判断是否偏向产品项目

如果出现以下情况，说明模板开始产品化，需要显式确认：

- `backend/` 或 `frontend/` 出现业务代码，但 `spec/requirements.md` 仍写框架模板定位。
- `docs/sdd/` 开始记录具体业务规则。
- `spec/design.md` 同时混合框架架构和业务架构。
- 模板默认引入具体前端框架、数据库或鉴权方案。
- OpenSpec accepted spec 开始描述业务能力，而不是框架能力。

发生上述情况时，应把业务项目上下文独立成新的 change，并更新项目定位。
