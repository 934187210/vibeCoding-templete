# HANDOFF

- 任务状态：已完成
- 完成时间：2026-08-02
- 当前 change：openspec/changes/add-task-handoff-context
- 当前 lane：standard

## 1. 本次任务

- 用户目标：为 Vibe Coding SDD 框架增加跨会话任务交接机制。
- 已完成内容：建立根目录 `HANDOFF.md` 作为最新交接快照，并将读取、更新、校验规则接入 Codex / Claude 共享流程。
- 未完成内容：无。

## 2. 当前项目状态

- 当前阶段：框架机制实现与验证完成。
- 已完成模块：HANDOFF 快照格式和生命周期；入口与 skill 接入；框架校验；项目 spec、accepted spec、工作流说明和 skill eval 同步。
- 当前工作树：保留用户已有修改；本次未执行 `git add`、commit 或 push。

## 3. 关键决策与约束

- `HANDOFF.md` 只保存最新交接快照；历史证据继续保留在 `openspec/changes/`、`spec/devlog.md` 和 Git 历史中。
- HANDOFF 是恢复上下文的事实摘要，不得覆盖用户最新指令、`AGENTS.md`、`CLAUDE.md`、skill 或当前 spec/change。
- 每个任务开始先读 HANDOFF；完成验证后最后更新 HANDOFF。
- 不读取 `.env`，不把密钥或敏感业务数据写入 HANDOFF。

## 4. 验证证据

- `scripts/validate-framework.sh`：通过，输出 `framework checks passed`。
- `scripts/validate-change.sh openspec/changes/add-task-handoff-context`：通过，输出 `change structure checks passed`。
- `scripts/validate-change.sh --archive-ready openspec/changes/add-task-handoff-context`：通过，输出 `archive-ready checks passed`。
- `openspec validate --specs --strict --no-interactive`：通过，`spec/sdd-framework` 1 passed、0 failed。
- HANDOFF 负向验证：删除必需章节和注入 `TODO` 占位符均按预期失败。

## 5. 未解决问题与风险

- HANDOFF 的字段完整性可以由脚本校验，但内容是否准确仍需要 agent 根据实际 diff、命令输出和用户确认维护。
- 未配置自动提交、CI 或 Claude hooks；当前机制依赖共享入口、skill 和完成前脚本校验。

## 6. 下一次 AI 先做

1. 先读 `AGENTS.md`、本文件和 `CLAUDE.md`（如使用 Claude Code）。
2. 判断用户新任务的 lane；不要把本 HANDOFF 当成新需求或高于用户最新指令的规则。
3. 若是 standard / strict，读取 `skills/vibe-sdd-workflow/SKILL.md`、相关 `spec/` 和当前 OpenSpec change。
4. 开始修改前检查本 HANDOFF 中的未完成项、风险和用户待确认问题。
5. 完成验证后，覆盖更新本文件，记录本次真实状态和证据。

## 7. 用户待确认

- 无。
