# AGENTS.md — Vibe Coding SDD 入口

> 适用对象：Codex 与所有共享本规则的 coding agent。
> Claude Code 用户：见 CLAUDE.md（已 `@AGENTS.md`）。

## Layer 1 硬约束

1. 不确定要问，不要猜。
2. 部署问题先排查根因。
3. 严禁删改用户未授权文件。
4. 高风险动作前置确认。
5. 完成前必须验证，standard / strict 必须给 AC 证据指针。
6. 不要连续重复同一失败命令。
7. 必须判断 lane：fast / standard / strict。
8. standard / strict 只做当前 change 的 plan.md 模块任务；偏离先更新计划或询问。
9. 关键判断给证据来源（路径 / 命令输出 / 文档链接）。
10. 硬约束有例外场景时，在 Layer 3 显式声明。

## 项目工作台

- 项目级 spec：`spec/requirements.md` `spec/design.md` `spec/tasks.md` `spec/devlog.md`
- 单次变更：`openspec/changes/<change>/`
- 完整 SDD：`docs/sdd/`
- 强管控 skill：`skills/vibe-sdd-workflow/SKILL.md`

## 工作流

clarify → openspec scaffold → brainstorm → plan → execute → verify → archive
详见 `docs/sdd/workflow.md`。

standard / strict lane 的执行单位是“模块闭环”：每个模块必须绑定 AC、文件职责、验证命令、证据指针和完成判定。详见 `docs/sdd/module-closed-loop.md`。

## 工具分工

| 工具 | 职责 |
| --- | --- |
| OpenSpec | 管规格（specs/、changes/、archive/） |
| superpowers | 管过程（brainstorming / writing-plans / executing-plans / debugging / verification） |
| vibe-sdd-workflow | 管强流程门禁（定图纸 / 打地基 / 立规矩 / 公共层优先） |
| taste-skills | 管前端视觉品味（landing / portfolio / redesign） |
| Quality Gates | 管前端还原度、工程结构、验证预算 |
| Module Closed Loop | 管 AC → 模块 → 任务 → 证据闭环 |
| CodeGraph / Context7 | 管代码与库文档查询 |

## 分级工作流

| Lane | 适用 | 必读 |
| --- | --- | --- |
| fast | 文案 / 局部样式 | 入口 + 目标文件 |
| standard | 普通功能 / 页面 / 接口 | spec + 当前 change |
| strict | 架构 / 数据 / 鉴权 / 部署 | 完整 SDD + 运行手册 |

详见 `docs/sdd/quality-gates.md`。

## 质量门禁

前端还原度 / 工程结构 / 验证预算 / context budget 详见 `docs/sdd/quality-gates.md`。

涉及产品开发、Figma/前端页面、API 公共契约、AI agent、项目规范或质量门禁时，优先读取 `skills/vibe-sdd-workflow/SKILL.md`。该 skill 是阻断式流程入口：spec 未同步、前端标准缺失、公共层未识别、AI agent harness 未定义时，不能直接进入业务实现。

## SDD 七阶段

详见 `docs/sdd/workflow.md`：clarify → openspec scaffold → brainstorm → plan → execute → verify → archive。

## 小交互原则

详见 `docs/sdd/interaction-principles.md`：不确定要问、动手前自评、部署先排查、先收敛再扩展、明确证据、失败后换思路、完成前自检、控制 token 消耗。

## 部署与故障

详见 `docs/sdd/interaction-principles.md §3`：记录原始错误 → 列根因假设 → 只读检查 → 一次只改一个变量 → 复测。

## 完成标准

最终回复必须包含：改了什么 / 关键文件路径 / 验证证据 / 风险与遗留。
standard / strict lane 归档前必须确认 proposal AC、tasks、plan 证据链全部闭环。

## Layer 1 硬约束（再列一遍）

1. 不确定要问，不要猜。
2. 部署问题先排查根因。
3. 严禁删改用户未授权文件。
4. 高风险动作前置确认。
5. 完成前必须验证，standard / strict 必须给 AC 证据指针。
6. 不要连续重复同一失败命令。
7. 必须判断 lane：fast / standard / strict。
8. standard / strict 只做当前 change 的 plan.md 模块任务；偏离先更新计划或询问。
9. 关键判断给证据来源（路径 / 命令输出 / 文档链接）。
10. 硬约束有例外场景时，在 Layer 3 显式声明。

## Layer 3 状态面板（任务开始时填充）

```markdown
- 当前 change：<name>
- 当前模块：<module-id / 无>
- 当前 lane：fast / standard / strict
- context budget：必读 / 不读 / 升级条件
- 本次硬约束例外：<无 / 列表>
- 证据指针格式：<路径或命令>
```
