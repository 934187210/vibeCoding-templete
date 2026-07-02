# OpenSpec + Superpowers 协作规范

## 1. 分工

OpenSpec 解决“规格在哪里”和“变更如何归档”的问题。

Superpowers 解决“agent 应该按什么步骤思考、计划、执行和验证”的问题。

Frontend AI Workflow 解决“agent 在前端任务中如何从 brief、视觉来源、设计系统、组件边界走到实现和验证”的问题。

Taste Skills 解决“前端展示页面是否有视觉品味、是否避免模板化 AI 味”的问题。

Quality Gates 解决“前端还原度、工程结构、验证预算和 token 消耗是否匹配任务风险”的问题。

Codex 读取 `AGENTS.md`，把 OpenSpec、Superpowers 和 Taste Skills 组合成可执行工作流。

## 2. OpenSpec 目录

```text
openspec/
├── project.md
├── AGENTS.md
├── config.yaml
├── specs/
└── changes/
    ├── <change-name>/
    │   ├── proposal.md
    │   ├── design.md
    │   ├── tasks.md
    │   ├── plan.md
    │   └── specs/
    └── archive/
```

`openspec/specs/` 是当前系统已经接受的能力规格。

`openspec/changes/<change-name>/` 是尚未完成或尚未归档的变更。

## 3. Superpowers 技能映射

| 阶段 | 推荐技能 | 产物 |
| --- | --- | --- |
| 澄清与设计 | `brainstorming` | `proposal.md`, `design.md`, `specs/**/spec.md` |
| 写计划 | `writing-plans` | `plan.md` |
| 执行计划 | `executing-plans` 或 `subagent-driven-development` | 代码、测试、任务状态 |
| Bug/部署排查 | `systematic-debugging` | 根因分析、修复方案 |
| 测试先行 | `test-driven-development` | 失败测试、实现、通过测试 |
| 完成前验证 | `verification-before-completion` | 验证证据 |

## 4. Taste Skills 映射

| 场景 | 推荐技能 | 产物 |
| --- | --- | --- |
| Landing page / portfolio / redesign | `design-taste-frontend` | Design Read、三枚设计拨盘、视觉系统选择、pre-flight check |
| Figma 粗稿 / 截图 / 高视觉还原 | 可选 `image-to-code`，否则降级到 `design-taste-frontend` | 视觉参考分析、实现约束、浏览器验证 |
| 现有页面升级 | 可选 `redesign-existing-projects`，否则使用 redesign protocol 摘要 | 现状审计、保留项、升级项、风险 |
| 品牌视觉探索 | 可选 `brandkit` | 品牌方向、logo / 视觉资产建议 |
| 明确风格定向 | 可选 minimalist / brutalist / high-end 等风格型 skill | 风格化视觉规则和约束 |
| 后台管理 / dashboard / 数据表 | 不使用 taste skill 作为主规则 | 使用真实产品设计系统和业务组件规范 |

可选技能只有在当前 agent 环境实际安装时才启用。未安装时，不阻塞任务，按 `design-taste-frontend` 和 `docs/sdd/quality-gates.md` 降级执行。详细规则见 `docs/sdd/taste-skills.md`。

## 4.1 Frontend AI Workflow 映射

| 场景 | 推荐规则 | 产物 |
| --- | --- | --- |
| 任意前端任务 | `docs/sdd/frontend-ai-workflow.md` | 任务分类、视觉来源、设计系统选择、组件边界、验证方式 |
| Figma / 截图实现 | frontend workflow + taste routing + quality gates | 视觉来源处理、token 映射、浏览器验证 |
| 产品型 UI | frontend workflow + quality gates | 组件职责、状态覆盖、设计系统复用 |
| 展示型页面 | frontend workflow + taste skill | Design Read、视觉系统选择、pre-flight |

## 4.2 Quality Gates 映射

| 场景 | 推荐规则 | 产物 |
| --- | --- | --- |
| 文案、局部样式、小视觉调整 | fast lane | 最小上下文、局部改动、轻量验证 |
| 普通页面、组件、接口、重构 | standard lane | OpenSpec change、文件职责表、相关验证 |
| 架构、数据、权限、部署、CI、外部系统 | strict lane | 风险分析、人工确认点、扩大验证、回滚策略 |

详细规则见 `docs/sdd/quality-gates.md`。

## 5. 产物归属规则

单次变更的所有产物必须在同一个 change 目录内：

```text
openspec/changes/<change-name>/
```

这条规则用于保证：

- 可审计：知道每个需求为什么做、怎么做、做完了吗。
- 可恢复：上下文丢失时，新 agent 能从磁盘继续。
- 可归档：完成后整个目录移动到 archive。
- 可回滚：需要撤销时能定位影响范围。

## 6. 与 Codex 的衔接

Codex 每次执行前应先读 `AGENTS.md`，再根据任务读取对应 change 目录。

如果用户直接提出一个新需求，而没有指定 change 名称，Codex 应建议一个 change 名称，并在动手前确认或说明采用该名称。

若任务属于 fast lane，Codex 可以不创建 change 目录，但必须说明 lane 判断、读取范围和轻量验证方式。若执行中发现影响范围扩大，应升级到 standard lane 或 strict lane。
