# Change Design: vibe-coding-framework-v2

## 方案概览

扩展派：保留现有骨架，新增 docs/sdd/conventions/ 子目录承载 prompt layering / 公共层 / AI agent 等专题规范，AGENTS.md 用三层结构 + 首尾重复，CLAUDE.md 通过 @AGENTS.md 同步并补 Claude 专属机制。

## 备选方案

### 方案 A：扩展派（已选）

- 优点：增量改动、向后兼容、内部一致性好。
- 缺点：新增 6 个文档，需维护入口指针。

### 方案 B：重组派（放弃）

- 优点：结构最清晰。
- 缺点：现有 3 个归档 change 引用可能失效。

### 方案 C：极简派（放弃）

- 优点：最低风险。
- 缺点：只缓解症状，不解决结构性问题。

## 推荐理由

选择方案 A：与用户"大方向不变、小处可改"约束对齐，痛点逐条落进具体规范和模板。

## 任务 Lane

- Lane：standard lane
- Context budget：design spec、AGENTS.md、CLAUDE.md、docs/sdd/、templates、openspec specs
- 不读：archive changes 具体内容、business code、.env

## AC → 设计映射

| AC | 设计要素 | 风险 |
| --- | --- | --- |
| AC-1 | AGENTS.md 三层 + 硬约束首尾重复 | 长度膨胀 |
| AC-2 | CLAUDE.md @AGENTS.md + Claude 专属补充表 | Claude/Codex 漂移 |
| AC-3 | docs/sdd/ 新增 6 个文档 | 入口认知负担 |
| AC-4 | 模板升级 + 新建 | 模板分叉 |
| AC-5 | spec.md 3 个新 requirement | OpenSpec strict validate |
| AC-6 | 示例 change 演练 | 无真实业务可走 |
| AC-7 | openspec validate --strict 通过 | spec.md delta 校验可过 |
| AC-8 | devlog.md 追加 | phase 7 完成 |

## 质量门禁

- 文档一致性：rg 关键术语、openspec validate 通过
- 长度：AGENTS.md ≤ 120 行
- 验证：fast lane 真任务观察硬约束遵循率

## 验证策略

- `openspec validate --specs --strict --no-interactive`
- `rg "硬约束" AGENTS.md` 出现 2 次
- `rg "@AGENTS.md" CLAUDE.md` 出现 1 次
- 用 Claude Code 执行 fast lane 小任务

## 回滚策略

删除 `openspec/changes/2026-07-02-vibe-coding-framework-v2/` 目录、还原 AGENTS.md / CLAUDE.md / 4 个模板、删除 docs/sdd/prompt-layering.md 与 docs/sdd/conventions/ 下 5 个文件、删除 2 个新模板、还原 spec.md、删除示例 change。