# Implementation Plan: example-ac-walkthrough

## 目标

用新模板完成 1 个文档演练 change，验证 AC + 证据指针闭环。

## 文件清单

- Create: proposal.md / design.md / tasks.md / plan.md

## 执行步骤

### Task 1: 写 proposal.md

- AC 覆盖: AC-1
- 证据指针类型: 代码（文件存在）
- 验证命令: `test -f openspec/changes/2026-07-02-example-ac-walkthrough/proposal.md && rg "^## 验收项" proposal.md`
- 期望结果: 文件存在且 "## 验收项" 出现

### Task 2: 写 design.md

- AC 覆盖: AC-2
- 证据指针类型: 代码
- 验证命令: `rg "^## AC → 设计映射" design.md`
- 期望结果: "## AC → 设计映射" 出现

### Task 3: 写 plan.md（本文件）

- AC 覆盖: AC-3
- 证据指针类型: 代码
- 验证命令: `rg "^### Task N" plan.md`
- 期望结果: 任务带 AC 覆盖字段

### Task 4: 完成前自检

- AC 覆盖: AC-4
- 证据指针类型: 手工
- 验证步骤:
  1. 满足原始需求（演示 AC 闭环）✅
  2. 未改无关文件 ✅
  3. devlog.md 不需更新（无业务变更）✅
  4. 本演练是文档操作，无需 Claude Code 真实执行 ✅

## AC 覆盖表

| AC | 任务 | 证据指针类型 | 验证命令 | 期望 |
| --- | --- | --- | --- | --- |
| AC-1 | Task 1 | 代码 | 文件存在 + 章节存在 | OK |
| AC-2 | Task 2 | 代码 | 章节存在 | OK |
| AC-3 | Task 3 | 代码 | 任务带 AC 覆盖 | OK |
| AC-4 | Task 4 | 手工 | 4 项检查通过 | OK |

## 回滚

删除本目录。