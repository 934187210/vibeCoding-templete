# Requirements

> 维护规则：本文件是项目级长期需求源。只有用户明确要求 kickoff、追加或修订项目级需求时才修改。单次变更细节写入 `openspec/changes/<change>/`。

## 1. 项目定位

本项目是一个用于规范 Codex vibe coding 的 SDD 项目骨架。它通过 OpenSpec、superpowers 和 Codex `AGENTS.md` 让需求、设计、计划、执行、验证、归档都落盘。

## 2. 目标用户

- 使用 Codex 或其他 agentic coding 工具进行开发的个人或团队。
- 希望减少 AI 跑偏、失忆、反复试错、未验证即完成等问题的开发者。

## 3. 核心需求

- [ ] 建立项目级 spec：需求、设计、任务、日志、结构。
- [ ] 建立 OpenSpec 变更级工作区：proposal、design、tasks、plan、specs、archive。
- [ ] 建立 Codex 入口规则：根目录 `AGENTS.md`。
- [ ] 建立小交互原则：不确定要问、动手前自评、部署先排查。
- [ ] 建立可复用模板：proposal、design、tasks、plan、agent prompt。

## 4. 非功能需求

- **可恢复**：会话中断后，新 agent 能通过磁盘文件恢复上下文。
- **可审计**：每次变更都能追溯目标、设计、计划、验证和归档。
- **可验证**：每次完成都要有验证证据或明确说明未验证风险。
- **低耦合**：入口规则短，详细规范分散到文档和模板。

## 5. 非目标

- 不绑定具体前后端技术栈。
- 不替代真实测试、CI、代码评审和生产发布流程。
- 不要求所有小问题都走完整大流程；低风险的小改动可按 `AGENTS.md` 的原则执行最小流程。

## 6. 成功标准

- Codex 进入仓库后能通过 `AGENTS.md` 找到完整工作流。
- 新需求能被放入 `openspec/changes/<change>/` 并形成闭环。
- 交互原则能直接约束模型在不确定、改动前、部署失败时的行为。
