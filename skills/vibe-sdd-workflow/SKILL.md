---
name: vibe-sdd-workflow
description: 当用户要通过 vibe coding 开发、修改或扩展产品时使用，尤其涉及 PRD/spec、架构、Figma/前端页面、公共组件、前后端接口、AI agent、项目规范或质量门禁时必须使用。This is a blocking workflow skill: define blueprint, build foundation, establish rules, then code in small verified end-to-end slices.
---

# Vibe SDD Workflow

这是一个强流程管控型 skill。它的目标不是让 agent 更快写代码，而是让 agent 在写代码前先完成产品、视觉、架构、公共层、验证方式和项目状态的闭环。

当门禁不通过时，停止业务实现。先补齐缺失的图纸、地基、规矩或向用户确认。

## 角色定位

本 skill 是本模板中产品开发、规范变更和质量门禁任务的唯一流程主控。

- `AGENTS.md` 只负责入口、铁律和 lane 路由。
- `HANDOFF.md` 只负责上一任务的最新恢复摘要，不负责定义规则或保存历史。
- 本 skill 负责决定是否能进入实现、需要读取哪些门禁、缺什么就停在哪里。
- `spec/` 和当前 `openspec/changes/<change>/` 是事实来源。
- `docs/sdd/` 和 `docs/templates/` 是按需解释资料，不是第一执行入口。
- `scripts/` 是完成前的硬校验，不能被口头自信替代。

不要把所有文档都当成同级强规则。先走本 skill 的路由，再读取相关参考文件。

## 触发场景

用户出现以下意图时，使用本 skill：

- 想做一个产品、MVP、页面、后台、工具或完整功能。
- 想用 vibe coding 推进开发。
- 要从 Figma、截图、草图或口头描述实现前端页面。
- 要开发 API、后端模块、前后端联调或统一 response/request。
- 要开发 AI agent、prompt、context、tool harness、eval。
- 要重构项目规范、组件体系、公共层或工程结构。
- 当前开发出现需求偏移、文档过期、页面风格混乱、公共层重复实现、反复报错。

## 三阶段

所有 standard / strict lane 任务必须先走三阶段。

1. 定图纸：先倒需求，整理 PRD，定义验收标准，前端必须产出或确认 UI 视图。
2. 打地基：明确项目边界、非功能需求、技术栈和轻量架构。
3. 立规矩：建立开发规范、参考资料夹、公共层和质量闸门。

完成三阶段后，才进入小步端到端切片。

## 项目文档映射

本 skill 使用 `PRD.md`、`ARCH.md`、`PROJECT_STATE.md` 作为通用概念。若项目已有等价文档，必须记录映射并使用现有文档。

本模板项目默认映射：

- 跨会话恢复快照：`HANDOFF.md`
- PRD / 产品需求：`spec/requirements.md`
- ARCH / 架构设计：`spec/design.md`
- TASKS / 任务拆分：`spec/tasks.md`
- PROJECT_STATE / 状态、决策、风险、验证：`spec/devlog.md`
- 单次变更：`openspec/changes/<change>/`
- 模块闭环：`openspec/changes/<change>/plan.md`

## 写代码前强制检查

以下任意一项缺失时，禁止进入业务代码实现：

- 需求目标清楚。
- 验收标准存在。
- 相关 `spec/` 文档是最新的，或已说明本次不需要更新。
- 涉及前端时，UI 视图存在。
- 涉及前端时，视觉基准和参考组件存在，或已先规划补齐。
- 涉及后端 API 时，request / response / error 规范存在。
- 涉及前端 API 调用时，API client、response handler、notification 展示规范存在。
- 已识别需要优先抽离的公共层。
- 已检查 Git 状态和用户未提交改动。
- 已确定验证方式。

## HANDOFF 交接协议

HANDOFF 是每次任务的最新跨会话交接快照。它不是 PRD、架构、计划、devlog 或规则源，不能覆盖用户最新指令、`AGENTS.md`、`CLAUDE.md`、本 skill 或当前 `spec/change`。

任务开始时：

1. 读取根目录 `HANDOFF.md`，核对上次任务的状态、风险、待确认问题和下一步。
2. 用当前用户指令、Git 状态、spec 和 active change 验证重要事实。
3. 若不存在 HANDOFF，先建立初始化快照，再决定是否进入实现。

任务进行中：

- 只按当前 change 的 `plan.md` 和模块闭环推进。
- 任务阻塞、范围改变或会话即将结束时，记录可恢复状态；不要把临时猜测写成已确认事实。

任务完成时，严格按以下顺序：

1. 完成 AC、模块闭环和相关验证。
2. 同步受影响的 spec、change、devlog 和计划。
3. 最后覆盖更新根目录 `HANDOFF.md`，记录真实改动、当前状态、关键决策、验证证据、风险、下一步和用户待确认项。
4. 运行 `scripts/validate-framework.sh`；standard / strict 继续运行 change 和 OpenSpec 校验。

HANDOFF 不得包含 `.env` 内容、密钥、隐私数据或未经筛选的大段日志。历史细节继续保留在 OpenSpec、`spec/devlog.md` 和 Git。

## 阻断门禁

本 skill 的细节门禁放在 `references/`：

- `references/spec-sync-gate.md`：spec 同步门禁。
- `references/frontend-standard-gate.md`：前端标准门禁。
- `references/public-layer-first-gate.md`：公共层优先门禁。
- `references/ai-agent-feature-gate.md`：AI agent 功能门禁。

根据任务类型读取对应参考文件。涉及多个类型时，读取多个门禁。

## 任务路由表

| 用户任务 | 必读门禁 | 先确认什么 | 未通过时 |
| --- | --- | --- | --- |
| 新产品、MVP、完整功能 | `spec-sync-gate.md` | PRD、AC、边界、当前 change | 先补需求和验收标准 |
| Figma、截图、页面、组件、样式 | `frontend-standard-gate.md` | UI 视图、token、参考组件、状态矩阵 | 先补视觉/组件标准 |
| 后端 API、前后端联调、公共契约 | `public-layer-first-gate.md` | request/response/error、共享类型、前端 apiClient | 先补公共层契约 |
| AI agent、prompt、context、tool、eval | `ai-agent-feature-gate.md` | prompt/context/harness/eval/trace | 先补 agent harness 包 |
| 框架规则、质量门禁、模板调整 | `spec-sync-gate.md` | 当前规则层级、影响范围、accepted spec | 先同步 change/spec |
| 报错、测试失败、部署失败 | 按相关任务类型选择 | 原始错误、根因假设、只读证据 | 无新证据时停止重复尝试 |

## 小步端到端切片

每个功能按以下顺序推进：

1. 契约切片：request、response、错误码、共享类型、API 约定。
2. UI 地基切片：design tokens、参考组件、页面框架、状态样式。
3. 业务功能切片：只实现一个最小可用端到端流程。
4. 完善切片：loading、empty、error、边界情况、测试、截图或验证记录。

禁止在契约和公共层没有定好的情况下，直接铺完整页面或完整业务模块。

## 状态摘要

开发中必须维护状态摘要：

- 当前目标
- 当前阶段
- 当前模块
- 当前 lane
- 已知约束
- 待确认问题
- 已做决策
- 正在修改的文件
- 验证状态

出现不确定时，先更新状态摘要，再问用户。不要替用户偷偷决定产品范围、业务规则、权限、安全、支付、隐私合规、技术栈重大变化或 UI 风格方向。

## 报错处理

遇到报错时：

1. 记录完整错误。
2. 提出根因假设。
3. 先做只读检查。
4. 一次只改一个变量。
5. 改完重新验证。
6. 没有新证据时，禁止重复同一失败命令。

连续失败且无新证据时，停止乱试，向用户提问或提出破局方案。

## 完成标准

- 验证完成后已更新根目录 `HANDOFF.md`，并通过 HANDOFF 基础格式校验。

最终回复必须包含：

- 改了什么。
- 改了哪些关键文件。
- 哪些 spec 文档被同步更新，或为什么不需要更新。
- 哪些公共层被创建或复用。
- 做了哪些验证。
- 验证证据是什么。
- 风险与遗留。

没有验证证据，不能说完成。
