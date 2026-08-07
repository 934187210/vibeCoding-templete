# Design

> 维护规则：本文件记录项目级长期设计与架构决策。单次变更的设计先写入 `openspec/changes/<change>/design.md`，只有稳定下来后才提升到这里。

## 1. 架构概览

```text
[User Request]
      |
      v
[AGENTS.md / CLAUDE.md: short entry rules]
      |
      v
[skills/vibe-sdd-workflow: blocking workflow controller]
      |
      v
[spec/ + openspec/changes/<change>/: project and change facts]
      |
      v
[docs/sdd/ + docs/templates/: routed references]
      |
      v
[plan -> execute -> scripts/OpenSpec verify -> archive]
```

## 2. 模块划分

- **AGENTS.md**：Codex 和通用 agent 的短入口，包含项目内优先级、铁律、lane 路由和完成标准。
- **HANDOFF.md**：最新一次任务的跨会话恢复快照，不承担规则定义或历史日志。
- **CLAUDE.md**：Claude Code 机制适配层，只映射共享规则，不重复维护通用规则。
- **spec/**：项目级长期需求、设计、任务、日志、目录结构。
- **openspec/**：OpenSpec 规格和单次变更目录。
- **skills/**：可复用 agent skills；当前 `vibe-sdd-workflow` 是产品开发、规范变更和质量门禁任务的唯一强流程主控。
- **docs/sdd/**：SDD 工作流、交互原则、OpenSpec + superpowers 协作方式、frontend-ai-workflow 前端 AI 工作方式、taste-skills 前端视觉规则、harness-engineering 落地说明；默认作为按需解释资料。
- **docs/sdd/framework-boundaries.md**：框架资产与未来产品代码的边界说明，避免模板提前产品化。
- **docs/sdd/frontend-ai-workflow.md**：前端 AI 工作方式，定义前端任务分类、视觉来源处理、设计系统选择、组件边界和验证闭环。
- **docs/sdd/quality-gates.md**：质量门禁，定义 fast/standard/strict lane、context budget、前端还原度、工程结构和验证预算。
- **docs/sdd/module-closed-loop.md**：模块闭环协议，定义 standard/strict lane 的 AC、模块、任务、证据和归档门禁。
- **docs/templates/**：可复制的 proposal、design、tasks、plan、agent prompt 模板。
- **scripts/validate-change.sh**：轻量校验 OpenSpec change 结构和 archive-ready 状态。
- **scripts/validate-framework.sh**：校验模板必需文件、陈旧引用和产品代码边界。
- **backend/frontend/prototype/**：未来产品业务代码或原型的预留目录；模板阶段保持为空或仅有 `.gitkeep`。

## 3. 关键决策

### 决策 1：短入口 + 长上下文落盘

- **选择**：`AGENTS.md` 只放稳定入口规则，详细规则放到 `docs/sdd/`。
- **放弃**：把所有规范塞进一个超长系统提示词。
- **理由**：短入口更容易被 agent 遵守，详细上下文可按需读取。

### 决策 2：两级规格

- **选择**：`spec/` 管项目级，`openspec/changes/` 管单次变更。
- **放弃**：所有需求都写在一个 README 或任务清单里。
- **理由**：长期决策和短期实现细节分离，归档、审计、恢复更清晰。

### 决策 3：OpenSpec 管规格，superpowers 管过程

- **选择**：OpenSpec 提供产物结构，superpowers 提供 agent 行为流程。
- **放弃**：只靠口头提示词管理模型。
- **理由**：规格和过程都需要可检查的物理载体。

### 决策 4：taste-skills 管前端视觉品味

- **选择**：对 landing page、portfolio、redesign 等展示型前端任务，引入 `design-taste-frontend` 的 Design Read、三枚设计拨盘和 pre-flight check。
- **放弃**：让所有前端页面沿用通用 AI 默认审美，或把 dashboard / 数据表误套成营销页视觉规则。
- **理由**：视觉品味需要独立的审查层；同时必须限定适用范围，避免与后台产品设计系统冲突。

### 决策 4.1：taste pack 只做轻量分流，不做硬依赖

- **选择**：本模板默认集成 `design-taste-frontend`，并在 `docs/sdd/taste-skills.md` 中记录上游 taste pack 的可选技能分流，例如 brandkit、image-to-code、redesign 和风格型 skill。
- **放弃**：把上游所有 taste skill 都写成本模板硬依赖，或默认要求所有前端任务都走同一个高视觉营销页规则。
- **理由**：不同 agent 环境安装的 skills 不一致；模板应提供稳定默认路径，并在可选技能存在时增强 Figma 粗稿、品牌探索和现有页面 redesign 的处理能力。

### 决策 5：Quality Gates 管还原度、结构和验证预算

- **选择**：引入 `docs/sdd/quality-gates.md`，让 agent 先判断 fast lane、standard lane、strict lane，再决定读取范围、工程结构要求和验证强度。
- **放弃**：所有任务默认走完整 OpenSpec 和完整测试链路，或低风险任务完全不验证。
- **理由**：真实项目中，小样式修改需要低 token、低成本但可证明的验证；功能、架构、数据和部署变更仍需要完整规格、计划、执行和验证闭环。

### 决策 6：Frontend AI Workflow 管前端执行顺序

- **选择**：新增 `docs/sdd/frontend-ai-workflow.md`，把前端任务从 brief 到视觉来源、设计系统、组件边界、实现和验证串成固定工作方式。
- **放弃**：只靠 taste skill 提醒审美，或只靠 quality gates 在完成前检查结果。
- **理由**：前端偏差往往发生在动手前：未识别任务类型、未确认视觉来源、未复用 token、未规划组件状态。把这些前置为工作方式，能减少 vibe coding 里的字体、边框、间距和整体风格漂移。

### 决策 7：模块闭环管进度和需求漂移

- **选择**：standard lane 和 strict lane 以模块闭环为执行单位，每个模块绑定 AC、文件职责、验证命令、证据指针和完成判定。
- **放弃**：只靠一个泛化任务清单推动实现。
- **理由**：进度混乱和需求偏移通常不是因为缺少原则，而是因为 AC、任务和证据没有形成可审计链路。模块闭环让 agent 在执行中持续对齐“为什么做、做哪一块、怎么证明做对”。

### 决策 8：强管控 skill 管写代码前阻断门禁

- **选择**：新增 `skills/vibe-sdd-workflow/`，把“定图纸、打地基、立规矩”沉淀为可复用 skill，并把 spec 同步、前端标准、公共层优先和 AI agent prompt/context/harness/eval 变成阻断门禁。
- **放弃**：只在文档里建议 agent 更新 spec、抽公共层或统一前端标准。
- **理由**：真实 vibe coding 中，失败往往发生在写代码之前：需求没倒清、spec 不更新、UI 没标准、API 契约没统一、AI agent 没 harness。把这些前置为 skill 门禁，可以在 Claude/Codex 开工时更早拦住跑偏行为。

### 决策 9：框架边界与产品代码分离

- **选择**：新增 `docs/sdd/framework-boundaries.md` 和 `scripts/validate-framework.sh`，明确 `backend/`、`frontend/`、`prototype/` 在模板阶段只是占位，并用脚本检查必需文件、断链和模板阶段的产品代码越界。
- **放弃**：在模板里提前放入具体业务页面、API、数据库 schema 或鉴权实现。
- **理由**：本仓库要作为未来产品开发的约束框架，而不是某个产品项目本身。保持边界清晰，后续真实产品接入时才能把业务 PRD、架构和代码显式落盘，而不是混在框架规则里。

### 决策 10：规则降噪与入口定权

- **选择**：把项目内规则分为控制面、事实面、解释面和校验面。`AGENTS.md` 只做短入口，`skills/vibe-sdd-workflow/SKILL.md` 做唯一强流程主控，`docs/sdd/` 和 `docs/templates/` 降级为按需参考。
- **放弃**：让 README、AGENTS、skill、SDD 文档和模板同时承担同级强规则职责。
- **理由**：Codex / Claude 这类 agent 会受上下文预算、触发路径和规则重复影响。入口越多、规则越平级，越容易出现读了部分文档但漏执行关键门禁。分层定权能减少规则模糊，并让脚本承担最终硬校验。

### 决策 11：单份最新 HANDOFF 快照

- **选择**：在根目录维护一份最新 `HANDOFF.md`；任务开始读取，验证完成或阻塞时更新；历史继续由 OpenSpec、`spec/devlog.md` 和 Git 保存。
- **放弃**：把当前状态全部追加到 devlog，或在每个 change 中复制一份 handoff。
- **理由**：新会话需要一个明确、低噪声的恢复入口，但不能再引入一套平行历史事实系统。根目录单份快照兼顾可恢复性和规则降噪。

## 4. 验证策略

- 文档变更：检查目录、链接、模板字段、术语一致性。
- 代码变更：按 `plan.md` 运行最小相关测试。
- 前端展示页：按 `docs/sdd/taste-skills.md` 做 taste pre-flight check。
- 前端任务：按 `docs/sdd/frontend-ai-workflow.md` 检查任务分类、视觉来源、设计系统、组件边界和验证闭环。
- standard / strict lane：按 `docs/sdd/module-closed-loop.md` 检查模块闭环表和证据指针。
- 强管控 vibe coding：按 `skills/vibe-sdd-workflow/SKILL.md` 检查定图纸、打地基、立规矩和阻断门禁。
- 框架模板体检：运行 `scripts/validate-framework.sh`，检查必需文件、陈旧引用和产品代码边界。
- 规则层级体检：检查 `AGENTS.md`、`CLAUDE.md`、skill、README 和 `docs/sdd/framework-boundaries.md` 是否仍保持入口、主控、事实、解释、校验分层。
- 交接机制体检：运行 `scripts/validate-framework.sh`，检查 `HANDOFF.md` 的必需章节、基础格式和占位符。
- UI 和工程结构变更：按 `docs/sdd/quality-gates.md` 选择验证预算，检查设计 token、文件职责和关键视口。
- 部署变更：先根因排查，再执行可逆验证。

## 5. 待定项

- 是否需要为常见变更生成自动化脚手架命令。
- 是否需要新增项目专属 slash command 或 Codex prompt。
