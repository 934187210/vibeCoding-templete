# Tasks: Add Task Handoff Context

## A. 快照资产

- [x] A1. 创建根目录 `HANDOFF.md`，写入本次真实框架变更的可恢复状态。
- [x] A2. 固化 HANDOFF 必需章节、状态值和历史职责边界。

## B. 入口路由

- [x] B1. 更新 `AGENTS.md`，要求任务开始读取 HANDOFF，并明确其优先级边界。
- [x] B2. 更新 `CLAUDE.md`，让 Claude Code 使用同一 HANDOFF 机制。

## C. 流程接入

- [x] C1. 更新 `skills/vibe-sdd-workflow/SKILL.md` 的任务开始、执行中和完成更新流程。
- [x] C2. 更新 `docs/sdd/workflow.md`、`docs/sdd/harness-engineering.md` 和检查清单。
- [x] C3. 增加 HANDOFF 场景到 `skills/vibe-sdd-workflow/evals/evals.json`。

## D. 校验

- [x] D1. 扩展 `scripts/validate-framework.sh` 检查 HANDOFF 必需文件和基础格式。
- [x] D2. 验证缺失字段、占位模板会失败，真实 HANDOFF 会通过。

## E. 文档与规格

- [x] E1. 更新 `spec/requirements.md`、`spec/design.md`、`spec/tasks.md`、`spec/structure.md` 和 `spec/devlog.md`。
- [x] E2. 更新 `openspec/specs/sdd-framework/spec.md` 和当前 change spec delta。
- [x] E3. 更新 `README.md`、`docs/sdd/framework-boundaries.md`，保持模板与未来产品边界清晰。

## F. 验证

- [x] F1. 运行 `scripts/validate-framework.sh`。
- [x] F2. 运行当前 change 的结构检查和 `--archive-ready` 检查。
- [x] F3. 运行 `openspec validate --specs --strict --no-interactive`。
- [x] F4. 覆盖更新 HANDOFF，记录最终验证证据和遗留风险。
