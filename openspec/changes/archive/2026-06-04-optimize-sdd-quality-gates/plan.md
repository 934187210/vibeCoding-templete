# Implementation Plan: optimize-sdd-quality-gates

## 目标

为 SDD 框架加入质量门禁、分级工作流、验证预算和 context budget，解决前端还原度、工程结构和 token 消耗问题。

## 文件清单

- Create: `docs/sdd/quality-gates.md`
- Create: `openspec/changes/optimize-sdd-quality-gates/proposal.md`
- Create: `openspec/changes/optimize-sdd-quality-gates/design.md`
- Create: `openspec/changes/optimize-sdd-quality-gates/tasks.md`
- Create: `openspec/changes/optimize-sdd-quality-gates/plan.md`
- Create: `openspec/changes/optimize-sdd-quality-gates/specs/sdd-framework/spec.md`
- Modify: `AGENTS.md`
- Modify: `docs/sdd/workflow.md`
- Modify: `docs/sdd/interaction-principles.md`
- Modify: `docs/sdd/openspec-superpowers.md`
- Modify: `docs/templates/change-design.md`
- Modify: `docs/templates/change-plan.md`
- Modify: `docs/templates/agent-prompt.md`
- Modify: `spec/design.md`
- Modify: `openspec/specs/sdd-framework/spec.md`

## 执行步骤

### Task 1: 建立质量门禁文档

- [ ] Step 1: 创建 `docs/sdd/quality-gates.md`，写入前端还原度、工程结构、验证预算和 context budget。

### Task 2: 接入主流程

- [ ] Step 1: 更新 `AGENTS.md`，让 agent 每次先判断 lane。
- [ ] Step 2: 更新 `docs/sdd/workflow.md`，加入 fast、standard、strict 三条通道。
- [ ] Step 3: 更新 `docs/sdd/interaction-principles.md`，加入低 token 读取和最小有效验证原则。

### Task 3: 更新模板与长期规格

- [ ] Step 1: 更新 `docs/templates/change-design.md`，加入质量门禁设计字段。
- [ ] Step 2: 更新 `docs/templates/change-plan.md`，加入文件职责表和验证预算。
- [ ] Step 3: 更新 `docs/templates/agent-prompt.md` 和 `docs/sdd/openspec-superpowers.md`，接入质量门禁。
- [ ] Step 4: 更新 `spec/design.md`、`openspec/specs/sdd-framework/spec.md` 和本 change 的 spec delta。

## 验证

```bash
test -f docs/sdd/quality-gates.md
test -f openspec/changes/archive/2026-06-04-optimize-sdd-quality-gates/specs/sdd-framework/spec.md
rg "fast lane|standard lane|strict lane|验证预算|context budget|质量门禁" AGENTS.md docs/sdd docs/templates openspec/specs openspec/changes/archive/2026-06-04-optimize-sdd-quality-gates
rg "quality-gates.md" AGENTS.md spec/design.md docs/sdd docs/templates openspec/changes/archive/2026-06-04-optimize-sdd-quality-gates
```

期望结果：

```text
所有文件存在，关键术语能在入口规则、工作流、质量门禁、模板和规格中检索到。
```

## 失败排查

| 现象 | 可能原因 | 排查命令 | 下一步 |
| --- | --- | --- | --- |
| 文件不存在 | apply_patch 未创建或路径错误 | `find docs openspec/changes/optimize-sdd-quality-gates -maxdepth 4 -type f -print` | 补齐缺失文件 |
| 术语不一致 | 文档使用了不同翻译 | `rg "fast|standard|strict|质量门禁|验证预算|context"` | 统一术语 |
| 模板字段缺失 | 只改了流程未改模板 | `sed -n '1,260p' docs/templates/change-plan.md` | 补充模板字段 |

## 回滚

删除新增的 change 目录和质量门禁文档，回退本计划修改过的入口、流程、交互、模板和规格段落。
