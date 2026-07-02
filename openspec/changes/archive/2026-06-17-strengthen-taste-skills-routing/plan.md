# Implementation Plan: strengthen-taste-skills-routing

## 目标

把模板仓库的 taste-skills 集成从单一技能说明升级为默认主 skill 加可选 taste pack 分流。

## 文件清单

- Create:
  - `openspec/changes/archive/2026-06-17-strengthen-taste-skills-routing/proposal.md`
  - `openspec/changes/archive/2026-06-17-strengthen-taste-skills-routing/design.md`
  - `openspec/changes/archive/2026-06-17-strengthen-taste-skills-routing/tasks.md`
  - `openspec/changes/archive/2026-06-17-strengthen-taste-skills-routing/plan.md`
  - `openspec/changes/archive/2026-06-17-strengthen-taste-skills-routing/specs/sdd-framework/spec.md`
- Modify:
  - `AGENTS.md`
  - `docs/sdd/taste-skills.md`
  - `docs/sdd/quality-gates.md`
  - `docs/sdd/openspec-superpowers.md`
  - `docs/templates/change-design.md`
  - `docs/templates/change-plan.md`
  - `openspec/specs/sdd-framework/spec.md`
  - `spec/design.md`
  - `spec/devlog.md`
- Test:
  - 文档一致性检查。

## 文件职责表

| 文件 | 职责 | 不负责 | 依赖 |
| --- | --- | --- | --- |
| `AGENTS.md` | 入口规则提示 taste routing | 详细 skill 清单 | `docs/sdd/taste-skills.md` |
| `docs/sdd/taste-skills.md` | 详细分流规则 | 安装新 skill | 上游 taste pack 查询结果 |
| `docs/sdd/quality-gates.md` | 把 routing 接到前端还原度门禁 | 具体审美规则 | `docs/sdd/taste-skills.md` |
| `docs/sdd/openspec-superpowers.md` | 记录 OpenSpec、Superpowers 与 taste routing 的协作关系 | 详细审美规则 | `docs/sdd/taste-skills.md` |
| `docs/templates/change-design.md` | 变更设计阶段记录 routing | 真实 UI 设计 | OpenSpec change |
| `docs/templates/change-plan.md` | 计划阶段记录 routing 和降级路径 | 执行安装 | OpenSpec change |
| `openspec/specs/sdd-framework/spec.md` | 固化模板能力要求 | 具体实现代码 | SDD framework spec |

## 质量门禁

- Lane：standard lane
- Context budget：
  - 必读：项目级 spec、taste 文档、quality gates、模板、上游 skill 列表。
  - 不读：无关业务代码、`.env`。
  - 升级条件：需要安装新 skill 或改前端代码。
- 前端还原度：
  - taste skill routing：新增。
  - 主 skill：`design-taste-frontend`。
  - 可选 skill / 降级路径：明确写入。
  - 视觉来源：无具体 UI。
  - 复用 token / 组件：不涉及。
  - 新增 token 例外：无。
- 工程结构：
  - 前端边界：无代码变更。
  - 后端边界：无代码变更。
  - 禁止混入：依赖安装、真实 UI 实现。
- 验证预算：
  - 最小验证：`rg` 检查关键术语和文档引用。
  - 扩大验证触发条件：引入代码或脚本。
  - 不运行无关测试的理由：仓库无前端项目和测试命令。

## 执行步骤

- [x] 更新入口规则。
- [x] 更新 taste-skills 集成规范。
- [x] 更新质量门禁。
- [x] 更新 OpenSpec + Superpowers 协作文档。
- [x] 更新 change 模板。
- [x] 更新 OpenSpec 能力规格。
- [x] 将 `openspec/specs/sdd-framework/spec.md` 调整为 OpenSpec 严格校验要求的 `Purpose` + `Requirements` 结构。
- [x] 更新长期设计和 devlog。
- [x] 写入归档 change 记录。

## 验证

```bash
rg -n "Taste Skill Routing|taste pack|image-to-code|brandkit|redesign-existing-projects|design-taste-frontend" AGENTS.md docs spec openspec
```

期望结果：

```text
相关术语出现在入口规则、taste 文档、quality gates、模板、OpenSpec 规格和归档 change 中。
```

## 失败排查

| 现象 | 可能原因 | 排查命令 | 下一步 |
| --- | --- | --- | --- |
| 关键术语缺失 | 文档未同步更新 | `rg -n "Taste Skill Routing" docs openspec spec AGENTS.md` | 补齐缺失文件 |
| 可选 skill 被写成强制依赖 | 表述不准确 | `rg -n "必须.*brandkit|必须.*image-to-code" docs AGENTS.md` | 改成可选和降级 |

## 回滚

撤销本次修改的文档和规格文件，并删除 `openspec/changes/archive/2026-06-17-strengthen-taste-skills-routing/`。
