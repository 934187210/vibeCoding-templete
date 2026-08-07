# Claude Code 项目指令

@AGENTS.md

本文件只做 Claude Code 机制适配；共享规则以 `AGENTS.md` 为准，不在这里重复维护。

## Claude 适配

| 机制 | 使用方式 |
| --- | --- |
| 共享入口 | 先读 `AGENTS.md`，按 fast / standard / strict 判断上下文和验证范围。 |
| 任务恢复 | 读取根目录 `HANDOFF.md` 获取上次快照；它不覆盖用户最新指令、共享规则或当前 spec/change。 |
| 强流程 skill | 涉及产品开发、Figma/前端、API 公共契约、AI agent、项目规范或质量门禁时，先读 `skills/vibe-sdd-workflow/SKILL.md`。 |
| Plan mode | 多步或 standard / strict 任务先计划，确认后再编辑。计划必须绑定当前 OpenSpec change 的 `plan.md`。 |
| Hooks | 可用 settings.json 做自动检查，但不能替代 `AGENTS.md`、skill、spec 或校验脚本。 |
| Subagent | 只用于只读探索或可隔离子任务；派发前明确范围和工具权限。 |
| Context7 | 用户询问库、框架、SDK、API、CLI 或云服务时，优先查询当前文档。 |
| CodeGraph | 涉及调用链、影响范围、架构定位或 bug 排查时优先使用；不可用时降级为 `rg` 和直接读文件。 |
| Archive gate | 归档前检查 proposal AC、tasks、plan 证据链，并运行 `scripts/validate-change.sh --archive-ready`。 |
| Handoff gate | 验证完成后更新根目录 `HANDOFF.md`，记录真实状态、证据、风险和下一次入口。 |

## Claude 专属注意事项

- `AGENTS.md` 与本文件冲突时，项目共享规则和用户最新指令优先。
- 不在 Claude auto memory 中保存项目长期规则；长期规则应落到 `AGENTS.md`、`spec/`、`docs/sdd/` 或 `openspec/specs/`。
- `/clear`、`/compact` 只用于上下文管理，不改变项目规则。
- 高风险 Bash 权限、沙箱关闭、删除、重置、推送等动作必须前置确认。
