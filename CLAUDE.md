# Claude Code 项目指令

@AGENTS.md

## Claude Code 适配规则

- `AGENTS.md` 是本仓库所有 coding agent 的共享规范源；本文件只补充 Claude Code 专属规则，不重复维护通用规则。
- 将 `AGENTS.md` 中面向 Codex 的执行要求等价应用于 Claude Code，包括读、改、测、总结以及最终完成标准。
- 开始任务时先按 `docs/sdd/quality-gates.md` 判断 fast lane、standard lane 或 strict lane，再控制上下文读取和验证范围。
- standard lane / strict lane 必须围绕当前 OpenSpec change 的 `plan.md` 模块闭环执行；发现计划偏离时，先更新 plan 或询问用户。
- 使用可用 Skills 管理过程；涉及产品开发、Figma/前端页面、API 公共契约、AI agent、项目规范或质量门禁时，优先使用 `skills/vibe-sdd-workflow/SKILL.md`；涉及设计、计划、调试、测试和完成验证时，优先使用 `AGENTS.md` 中指定的对应技能。
- 涉及代码架构、调用链、影响范围、实现定位或 bug 排查时，优先使用 CodeGraph CLI；仅在 CLI 不可用、索引缺失或结果不足时，才降级到 CodeGraph MCP、`rg` 和直接读取文件，并说明原因。
- 用户询问库、框架、SDK、API 或 CLI 工具时，优先使用 Context7 MCP 获取当前文档；Context7 不可用时，降级到官方文档并说明原因。
- 不在 Claude auto memory 中记录应由项目共享的长期规则；长期规则应更新到 `AGENTS.md`、`spec/`、`docs/sdd/` 或 `openspec/specs/`。

## 用户全局偏好

- 必须用中文回答。
- 禁止自动 git add。
- 回答逻辑问题时，禁止全篇函数、字段，要有自然语言解释。
- 禁止猜测，需求方案不明确就开始行动。
- 禁止读 .env 文件。
- 库 / 框架 / SDK / API / CLI / 云服务文档查询优先用 Context7 MCP。

## Claude Code 专属补充

| 机制 | 用法 |
| --- | --- |
| Skills | `skills/vibe-sdd-workflow/SKILL.md` / brainstorming / writing-plans / executing-plans / subagent-driven-development / systematic-debugging / test-driven-development / verification-before-completion |
| MCP | CodeGraph（代码关系）、Context7（库文档）、Playwright（浏览器验证） |
| /commands | `/init` `/review` `/security-review` `/verify` `/clear` `/compact` |
| Hooks | settings.json 配置自动化行为（每次执行 X / 完成后做 Y），memory 无法替代 |
| Worktree | 仅当用户或 CLAUDE.md 显式要求时用 EnterWorktree |
| Subagent | Task 工具派发只读探索 / 并行实现；明示工具权限范围 |
| Plan mode | 多步任务先用 Plan，确认后再写代码 |
| auto memory | 仅个人偏好；项目长期规则写到 AGENTS.md / spec/ / docs/sdd/ / openspec/specs/ |
| /clear & /compact | 长会话用 /clear 隔离上下文；用 /compact 压缩历史 |
| Bash 权限 | `dangerouslyDisableSandbox` 等高风险操作必须前置确认 |
| Archive gate | 归档前检查 proposal AC、tasks、plan 证据链和 `scripts/validate-change.sh --archive-ready` |

## Prompt layering 自检

1. 本次约束来自 AGENTS.md 哪一层？
2. 是否触及 Claude 专属机制？
3. 是否已绑定当前 change、当前模块、AC 和证据指针？
4. AGENTS.md 与本文件冲突时，项目硬约束和显式例外优先。
5. 关键约束是否同时出现在首尾？

## 与 Codex 的差异

- Hooks：Claude 通过 settings.json 自动触发，Codex 没有等价机制。
- MCP namespace：Claude 走 `mcp__<server>__<tool>`，Codex 通过 CLI 包装。
- Plan mode：Claude 有独立 Plan mode（无写权限），Codex 走 plan.md 文件。
- auto memory：Claude 跨会话记忆，Codex 长期规则全在仓库内。
- /clear & /compact：Claude 专属上下文管理命令。
- Bash 权限模式：Claude 有 allow / deny / sandbox 三层控制。

## 与 superpowers 协作

- `brainstorming`：创意工作前必须调用。
- `writing-plans`：多步任务前必须调用。
- `executing-plans` / `subagent-driven-development`：执行计划时调用。
- `systematic-debugging`：遇到 bug / 测试失败 / 异常行为时调用。
- `verification-before-completion`：声明完成前调用。

## Prompt layering 自检（再列一遍）

1. 本次约束来自 AGENTS.md 哪一层？
2. 是否触及 Claude 专属机制？
3. 是否已绑定当前 change、当前模块、AC 和证据指针？
4. AGENTS.md 与本文件冲突时，项目硬约束和显式例外优先。
5. 关键约束是否同时出现在首尾？
