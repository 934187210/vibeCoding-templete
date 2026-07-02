# Harness Engineering 在本仓库中的落地

Harness engineering 的核心不是写一个更长的提示词，而是给 agent 搭一个稳定工作台：清晰文件、明确流程、可运行验证、可恢复上下文、可审计产物。

## 1. 本仓库的 harness

| Harness 组件 | 本仓库落点 |
| --- | --- |
| 入口提示词 | `AGENTS.md` |
| 长期项目上下文 | `spec/` |
| 单次变更上下文 | `openspec/changes/<change>/` |
| 当前能力规格 | `openspec/specs/` |
| 行为原则 | `docs/sdd/interaction-principles.md` |
| 执行流程 | `docs/sdd/workflow.md` |
| 模板 | `docs/templates/` |
| 验证闭环 | 每个 `plan.md` 的验证命令与完成前自检 |

## 2. 设计原则

### 短入口，长上下文落盘

`AGENTS.md` 只放稳定、高优先级、必须遵守的规则。细节放到 `docs/sdd/` 和 `openspec/`，避免入口提示词膨胀到不可维护。

### 每次变更都有物理边界

`openspec/changes/<change>/` 是一个“上下文包”。它包含为什么做、做什么、怎么做、如何验证。即使模型会话中断，新会话也能恢复。

### 反馈环比口头承诺重要

完成的证据来自测试、命令输出、文档检查、浏览器验证或人工确认，而不是“我觉得完成了”。

### 高风险动作前置检查

凡是影响数据、部署、远端分支、权限、账单或生产环境的动作，都先排查、确认、再执行。

## 3. 对 agent 的要求

- 先读磁盘上下文，再回答或修改。
- 不确定时问用户。
- 动手前做自评。
- 遇到失败先找根因。
- 只在验证后声明完成。

## 4. 参考资料

- OpenAI: Harness engineering
- Fission-AI/OpenSpec
- obra/superpowers
