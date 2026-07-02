# Implementation Plan: vibe-coding-framework-v2

详细执行计划见：`docs/superpowers/plans/2026-07-02-vibe-coding-framework-v2.md`

## 文件清单

- Create（11）：本 change 工作区 5 个 + docs/sdd/prompt-layering.md 与 docs/sdd/conventions/ 下 5 个
- Modify（6）：AGENTS.md、CLAUDE.md、4 个 templates（见 design.md 任务 Lane）

## 质量门禁

- Lane：standard lane
- Context budget：必读 design spec + 本计划，不读 archive changes
- Frontend：N/A（本次无前端代码）
- 工程结构：保持现有目录结构，新增 docs/sdd/conventions/ 子目录
- 验证预算：openspec validate + rg 检查 + Claude Code fast lane 实测

## 验证

```bash
openspec validate --specs --strict --no-interactive
ls docs/sdd/prompt-layering.md docs/sdd/conventions/*.md
ls docs/templates/ac-checklist.md docs/templates/decision-record.md docs/templates/agent-prompt-library.md
```

## 回滚

删除本 change 目录、还原所有修改文件、删除新建文档与模板、删除示例 change。