# Plan: Add Task Handoff Context

## 变更范围

| 文件 | 动作 | 职责 | 不负责 |
| --- | --- | --- | --- |
| `HANDOFF.md` | Create | 当前最新任务交接快照 | 历史日志、规则源 |
| `AGENTS.md` | Modify | Codex/通用 agent 入口路由 | 保存任务历史 |
| `CLAUDE.md` | Modify | Claude Code 机制映射 | 重复共享规则 |
| `skills/vibe-sdd-workflow/SKILL.md` | Modify | 任务开始/完成 HANDOFF 门禁 | 自动判断内容正确性 |
| `skills/vibe-sdd-workflow/evals/evals.json` | Modify | 交接行为压力场景 | 运行时强制执行 |
| `scripts/validate-framework.sh` | Modify | 检查 HANDOFF 基础结构 | 语义审查 |
| `spec/*` | Modify | 框架长期事实同步 | 单次任务细节全集 |
| `openspec/specs/sdd-framework/spec.md` | Modify | 接受 HANDOFF 能力规格 | 当前实现日志 |
| `README.md` / `docs/sdd/*` | Modify | 人类和按需参考说明 | 控制面规则复制 |

## 模块闭环表

| 模块 | 覆盖 AC | 文件职责 | 验证命令 | 证据指针 | 完成判定 |
| --- | --- | --- | --- | --- | --- |
| A. 快照资产 | AC-1 | `HANDOFF.md` 提供真实可恢复快照和字段 | `test -s HANDOFF.md`; `rg` 章节 | 文件路径与字段匹配 | 必需章节齐全且无占位符 |
| B. 入口路由 | AC-2 | `AGENTS.md` / `CLAUDE.md` 规定开始读取与优先级 | `rg -n "HANDOFF" AGENTS.md CLAUDE.md` | 入口行号 | Codex/Claude 共享路径一致 |
| C. 流程接入 | AC-3 | skill/workflow/checklist/eval 规定生命周期 | `rg -n "完成.*HANDOFF|HANDOFF" skills docs` | 路由文件路径 | 开始、阻断、完成均有规则 |
| D. 校验 | AC-4 | framework validator 检查存在、章节、状态、日期、占位符 | `scripts/validate-framework.sh` | 命令输出 | 真实文件通过 |
| E. 文档与规格 | AC-5 | spec、accepted spec、结构和边界文档同步 | `rg -n "HANDOFF|交接" spec openspec README.md docs` | 文档路径 | 职责分层无冲突 |
| F. 验证 | AC-6 | change 与 OpenSpec 门禁 | 三条验证命令 | 命令输出 | 全部通过 |

## 执行步骤

1. 创建新 change 和 HANDOFF 初始快照。
2. 先修改入口和主 skill，再修改解释文档与规格，保持规则定权一致。
3. 扩展已有 framework validator，不新增平行的硬规则脚本。
4. 更新 eval 场景，检查跨会话恢复行为。
5. 运行结构、archive-ready、OpenSpec 校验。
6. 在全部其他文件稳定后，最后覆盖 HANDOFF，写入最终证据。

## 停止条件

- 发现 HANDOFF 需要承担历史日志或业务规则：停止，回到职责边界设计。
- 发现需要引入产品代码、外部存储、Git 自动提交或新依赖：停止并询问用户。
- 发现入口、skill、spec 对 HANDOFF 的优先级定义冲突：停止并先修正文档。
- 同一验证无新证据连续失败：停止重复执行，记录错误并提出破局方案。

## 验证与回滚

```bash
scripts/validate-framework.sh
scripts/validate-change.sh openspec/changes/add-task-handoff-context
scripts/validate-change.sh --archive-ready openspec/changes/add-task-handoff-context
openspec validate --specs --strict --no-interactive
```

回滚时仅移除本 change 新增的 HANDOFF 机制相关内容，并恢复旧入口/校验规则；不得回滚用户在其他文件中的既有修改。
