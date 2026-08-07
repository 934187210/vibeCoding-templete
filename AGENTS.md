# AGENTS.md — Vibe Coding SDD 入口

> 适用对象：Codex 与共享本文件的 coding agent。Claude Code 额外适配见 `CLAUDE.md`。

## 1. 项目内优先级

1. `AGENTS.md` / `CLAUDE.md`：入口、铁律、lane 路由。
2. `HANDOFF.md`：上一次任务的最新交接快照，只用于恢复上下文，不是规则源。
3. `skills/vibe-sdd-workflow/SKILL.md`：产品开发与规范变更的唯一强流程主控。
4. `spec/` 与当前 `openspec/changes/<change>/`：当前事实、任务和证据。
5. `docs/sdd/` 与 `docs/templates/`：按需参考资料，不是第一执行入口。
6. `scripts/`：完成前的硬校验。

## 2. 铁律

1. 必须用中文回答。
2. 行动前任何有疑问或者需求没覆盖到的地方，都要来问我。
3. 禁止读 `.env` 文件。
4. 禁止自动 `git add`、commit、push。
5. 改文件前先评估影响范围，并说明将修改哪些文件。
6. 严禁删改用户未授权文件；高风险动作必须前置确认。
7. 部署、CI、依赖、权限、网络问题先排查根因，不连续重复同一失败命令。
8. 完成前必须验证；无法验证时说明原因、风险和替代证据。
9. 关键判断必须给证据来源：路径、命令输出或文档链接。
10. 用户询问库、框架、SDK、API、CLI 或云服务时，优先用 Context7 或官方文档获取当前资料。

任务开始后，除本文件外的第一份上下文必须是根目录 `HANDOFF.md`。若文件不存在，先创建初始化交接快照；不得以缺少 HANDOFF 为由猜测上次状态。HANDOFF 不能覆盖用户最新指令、本文件、`CLAUDE.md`、主 skill 或当前 `spec/change` 事实。

## 3. Lane 路由

| Lane | 适用 | 必读 | 计划要求 |
| --- | --- | --- | --- |
| fast | 文案、局部样式、低风险小改 | 本文件 + 目标文件 | 不强制新建 change |
| standard | 普通功能、页面、接口、组件、规范调整 | 本文件 + skill + `spec/` + 当前 change | 必须围绕 `plan.md` 模块闭环 |
| strict | 架构、数据、鉴权、支付、隐私、部署、CI、外部系统 | standard + 相关 SDD/运行文档 | 必须有风险、回滚和扩展验证 |

涉及产品开发、Figma/前端、API 公共契约、AI agent、项目规范、质量门禁或框架结构时，必须先进入 `skills/vibe-sdd-workflow/SKILL.md`。

standard / strict 只做当前 change 的 `plan.md` 模块任务；发现计划偏离时，先更新计划或询问用户。

每次任务完成或阻塞时，都必须在验证后更新根目录 `HANDOFF.md`。它只保留最新快照；历史交接和完整证据继续写入 OpenSpec change、`spec/devlog.md` 和 Git。

## 4. 状态面板

standard / strict 开始时填充：

```markdown
- 当前 change：<name / 无>
- 当前模块：<module-id / 无>
- 当前 lane：fast / standard / strict
- context budget：必读 / 按需读 / 升级条件
- 本次硬约束例外：<无 / 列表>
- 证据指针格式：<路径或命令>
```

## 5. 完成标准

最终回复必须包含：

- 改了什么。
- 关键文件路径。
- 同步了哪些 spec/change 文档，或为什么不需要同步。
- 做了哪些验证和证据。
- 风险与遗留。
- 是否已在验证后更新 `HANDOFF.md`。

归档前建议运行：

```bash
scripts/validate-framework.sh
scripts/validate-change.sh openspec/changes/<change-name>
scripts/validate-change.sh --archive-ready openspec/changes/<change-name>
openspec validate --specs --strict --no-interactive
```
