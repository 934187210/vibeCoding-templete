# Requirements

> 维护规则：本文件是项目级长期需求源。只有用户明确要求 kickoff、追加或修订项目级需求时才修改。单次变更细节写入 `openspec/changes/<change>/`。

## 1. 项目定位

本项目是一个用于规范 Codex vibe coding 的 SDD 项目骨架。它通过 OpenSpec、superpowers 和 Codex `AGENTS.md` 让需求、设计、计划、执行、验证、归档都落盘。

## 2. 目标用户

- 使用 Codex 或其他 agentic coding 工具进行开发的个人或团队。
- 希望减少 AI 跑偏、失忆、反复试错、未验证即完成等问题的开发者。

## 3. 核心需求

- 建立项目级 spec：需求、设计、任务、日志、结构。
- 建立 OpenSpec 变更级工作区：proposal、design、tasks、plan、specs、archive。
- 建立 Codex / Claude Code 入口规则：`AGENTS.md` 和 `CLAUDE.md`。
- 建立强管控 vibe coding skill：定图纸、打地基、立规矩，缺门禁时阻断业务实现。
- 建立模块闭环：standard / strict lane 按 AC → 模块 → 任务 → 证据推进。
- 建立前端/Figma 约束：视觉来源、设计系统、token、组件状态和视觉验证。
- 建立前后端公共层规范：REST envelope、前端 API client、notification、loading / empty / error。
- 建立 AI agent 工程化规范：prompt、context、harness、eval、trace。
- 建立可复用模板：proposal、design、tasks、plan、AC checklist、agent prompt library。
- 建立可执行校验：OpenSpec 校验、change archive-ready 校验和 framework integrity 校验。
- 建立规则分层：入口和 skill 管控制，spec/change 管事实，docs/templates 管解释，scripts 管硬校验。
- 建立跨会话交接快照：根目录 `HANDOFF.md` 记录最新任务状态、证据、风险和下一步，并由 Codex / Claude 共享流程使用。

## 4. 非功能需求

- **可恢复**：会话中断后，新 agent 能通过磁盘文件恢复上下文。
- **低噪声交接**：HANDOFF 只保留最新快照，历史细节继续由 OpenSpec、devlog 和 Git 保存。
- **可审计**：每次变更都能追溯目标、设计、计划、验证和归档。
- **可验证**：每次完成都要有验证证据或明确说明未验证风险。
- **低耦合**：入口规则短，主流程集中在 skill，详细解释按需进入文档和模板。
- **低歧义**：agent 不应把所有文档都当成同级强规则；必须按入口、skill、事实、解释、校验的层级执行。
- **非产品化**：模板阶段不预置业务模型、页面、API、数据库或鉴权实现。

## 5. 非目标

- 不绑定具体前后端技术栈。
- 不提前实现具体产品业务代码。
- 不替代真实测试、CI、代码评审和生产发布流程。
- 不要求所有小问题都走完整大流程；低风险的小改动可按 `AGENTS.md` 的原则执行最小流程。

## 6. 成功标准

- Codex 进入仓库后能通过 `AGENTS.md` 找到完整工作流。
- Claude Code 进入仓库后能通过 `CLAUDE.md` 和 `@AGENTS.md` 找到同一套共享规则。
- Codex / Claude 能识别 `skills/vibe-sdd-workflow/SKILL.md` 是产品开发和规范变更的唯一强流程主控。
- 新需求能被放入 `openspec/changes/<change>/` 并形成闭环。
- 交互原则能直接约束模型在不确定、改动前、部署失败时的行为。
- 框架体检能发现缺失必需文件、陈旧引用和模板阶段的产品代码越界。
- 新会话能从 HANDOFF 恢复上次任务，而不把交接摘要误当成规则或历史事实源。
