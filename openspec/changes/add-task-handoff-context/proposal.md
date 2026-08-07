# Proposal: Add Task Handoff Context

## 背景

当前框架已有 `spec/`、OpenSpec change 和 `spec/devlog.md`，但这些文件分别承担长期事实、单次变更和历史日志职责。会话结束后，下一次 Codex 或 Claude 仍需要重新拼接“上次做到哪里、验证了什么、还剩什么、先看哪些文件”，容易丢失上下文或重复工作。

## 目标

增加一个轻量、跨 Codex / Claude Code 兼容的 `HANDOFF.md` 机制：

- 根目录固定保存最新一次任务的交接快照。
- 下一次任务开始时优先读取快照，再进入正常 lane 和 spec/change 路由。
- 每次任务完成或阻塞时更新快照，记录真实状态、证据、风险和下一步。
- 用现有框架校验脚本检查交接文件是否存在、结构完整且不是空模板。
- 保持 HANDOFF 与 `spec/`、OpenSpec、devlog 的职责分离，避免增加第二套项目日志。

## 非目标

- 不为每次任务创建永久的 HANDOFF 历史副本。
- 不用 HANDOFF 取代 PRD、架构、tasks、devlog 或 OpenSpec change。
- 不自动执行 `git add`、commit、push，也不引入外部存储。
- 不尝试通过脚本判断交接内容的业务正确性或视觉质量。
- 不把 HANDOFF 变成具体产品业务文档。

## 影响范围

- Codex / Claude 共享入口和 Claude 机制适配。
- `skills/vibe-sdd-workflow` 的任务开始、任务结束和阻断流程。
- 框架完整性校验。
- 项目级 spec、accepted spec、结构和 SDD 解释文档。
- 新增根目录 `HANDOFF.md` 作为当前模板的真实交接快照。

## 验收标准

- [x] AC-1：仓库根目录存在一份结构完整的 `HANDOFF.md`，包含任务状态、完成时间、当前 change/lane、本次任务、当前状态、关键决策、验证证据、风险、下一步和用户待确认项。
- [x] AC-2：Codex / Claude 开始任务时都被明确要求先读取 `HANDOFF.md`；同时明确 HANDOFF 不能覆盖更高优先级规则和用户最新指令。
- [x] AC-3：任务完成或阻塞时，主 skill 明确要求在验证后更新 HANDOFF，并记录真实改动、验证、未完成项和下一次入口。
- [x] AC-4：`scripts/validate-framework.sh` 检查 HANDOFF 的存在、必需字段、日期/状态格式和占位内容；缺失或空模板时失败。
- [x] AC-5：项目 spec、accepted spec、结构说明、工作流、harness 说明、检查清单和 skill eval 都说明 HANDOFF 的角色，且没有把它提升为第二套历史事实源。
- [x] AC-6：以下验证通过：框架校验、change 结构与 archive-ready 校验、OpenSpec strict 校验。

## 证据收集方式

- shell 校验：`scripts/validate-framework.sh`。
- change 校验：`scripts/validate-change.sh openspec/changes/add-task-handoff-context`。
- 归档门禁：`scripts/validate-change.sh --archive-ready openspec/changes/add-task-handoff-context`。
- OpenSpec：`openspec validate --specs --strict --no-interactive`。
- 文档一致性：`rg` 检查 HANDOFF 路由、字段和职责分层。
