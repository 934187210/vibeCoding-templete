# Implementation Plan: strengthen-frontend-ai-workflow

## 目标

新增并接入前端 AI 工作方式，让 agent 在前端任务中先做分类、视觉来源判断、设计系统选择、组件边界规划和验证路径选择。

## 文件清单

- Create:
  - `docs/sdd/frontend-ai-workflow.md`
  - `openspec/changes/archive/2026-06-17-strengthen-frontend-ai-workflow/proposal.md`
  - `openspec/changes/archive/2026-06-17-strengthen-frontend-ai-workflow/design.md`
  - `openspec/changes/archive/2026-06-17-strengthen-frontend-ai-workflow/tasks.md`
  - `openspec/changes/archive/2026-06-17-strengthen-frontend-ai-workflow/plan.md`
  - `openspec/changes/archive/2026-06-17-strengthen-frontend-ai-workflow/specs/sdd-framework/spec.md`
- Modify:
  - `AGENTS.md`
  - `docs/sdd/quality-gates.md`
  - `docs/sdd/openspec-superpowers.md`
  - `docs/templates/change-design.md`
  - `docs/templates/change-plan.md`
  - `spec/structure.md`
  - `spec/design.md`
  - `spec/devlog.md`
  - `openspec/specs/sdd-framework/spec.md`
- Test:
  - 文档一致性检查。
  - OpenSpec strict validate。

## 文件职责表

| 文件 | 职责 | 不负责 | 依赖 |
| --- | --- | --- | --- |
| `docs/sdd/frontend-ai-workflow.md` | 定义前端 AI 工作方式 | 具体业务 UI token | `taste-skills`、`quality-gates` |
| `AGENTS.md` | 入口规则引用新工作流 | 细节规则 | `docs/sdd/frontend-ai-workflow.md` |
| `docs/sdd/quality-gates.md` | 把工作流接到前端还原度门禁 | 完整流程细节 | `docs/sdd/frontend-ai-workflow.md` |
| `docs/templates/change-design.md` | 设计阶段记录前端 AI 工作流判断 | 实现步骤 | OpenSpec change |
| `docs/templates/change-plan.md` | 计划阶段记录执行和验证字段 | 具体代码 | OpenSpec change |
| `openspec/specs/sdd-framework/spec.md` | 固化模板能力 | 任务记录 | SDD framework spec |

## 质量门禁

- Lane：standard lane。
- Context budget：
  - 必读：AGENTS、项目级 spec、taste-skills、quality-gates、OpenSpec spec、change 模板。
  - 不读：无关业务代码、`.env`。
  - 升级条件：需要安装依赖或修改真实前端代码。
- Frontend AI workflow：
  - 前端任务类型：模板级工作方式。
  - 视觉来源：无具体 UI。
  - 设计系统 / 组件库：不绑定具体系统。
  - token / theme 来源：要求业务项目优先复用。
  - 组件状态：写入默认要求。
  - 浏览器验证视口：按实际任务风险选择。
- 验证预算：
  - 最小验证：`rg` 和 `openspec validate`。
  - 扩大验证触发条件：引入代码或工具。
  - 不运行无关测试的理由：文档和规格变更。

## 执行步骤

- [x] 新增 `docs/sdd/frontend-ai-workflow.md`。
- [x] 更新 `AGENTS.md` 入口规则。
- [x] 更新 `docs/sdd/quality-gates.md`。
- [x] 更新 `docs/sdd/openspec-superpowers.md`。
- [x] 更新 change 设计和计划模板。
- [x] 更新项目结构、长期设计和 devlog。
- [x] 更新 OpenSpec 能力规格。
- [x] 写入归档 change 记录。

## 验证

```bash
rg -n "frontend-ai-workflow|Frontend AI Workflow|前端 AI 工作方式" AGENTS.md docs spec openspec
openspec validate --specs --strict --no-interactive
```

期望结果：

```text
相关术语出现在入口规则、SDD 文档、模板、长期 spec 和 OpenSpec 规格中。
OpenSpec specs 严格校验通过。
```

## 失败排查

| 现象 | 可能原因 | 排查命令 | 下一步 |
| --- | --- | --- | --- |
| 引用缺失 | 文档未同步 | `rg -n "frontend-ai-workflow" AGENTS.md docs spec openspec` | 补齐引用 |
| OpenSpec 失败 | spec 格式或层级错误 | `openspec validate --specs --strict --json --no-interactive` | 根据错误修正 |

## 回滚

撤销本次修改的文档和规格文件，并删除 `openspec/changes/archive/2026-06-17-strengthen-frontend-ai-workflow/`。
