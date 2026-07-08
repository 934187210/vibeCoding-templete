# Prompt / Context / Harness 分层

本文档定义 vibe coding 时的 prompt 层级纪律。它补充 AGENTS.md 的硬约束，约束 Claude Code 与 Codex 等 agent 在不同 prompt 层上的行为。

## 1. Prompt Layering 模型

```text
┌─────────────────────────────────────────┐
│ Layer 0：系统提示词（platform / tool）  │  ← 不可控，最外层
├─────────────────────────────────────────┤
│ Layer 1：项目入口（AGENTS.md / CLAUDE.md）│  ← 高优先级，必须遵守
├─────────────────────────────────────────┤
│ Layer 2：Skill 内容（按需 invoke）       │  ← 任务特定
├─────────────────────────────────────────┤
│ Layer 3：用户消息 + 工具结果             │  ← specificity 最高
└─────────────────────────────────────────┘
```

## 2. 优先级与 specificity

冲突时按 specificity 取舍，但项目硬约束不是普通建议。`AGENTS.md` Layer 1 的硬约束只能被用户对当前任务的显式例外覆盖，且必须在 Layer 3 状态面板写明。

- 用户消息 > Skill 内容 > AGENTS.md > 系统提示词
- 越具体的指令优先于越通用的规则
- AGENTS.md 与 CLAUDE.md 冲突时按 specificity（CLAUDE.md 是 Claude 专属补充，AGENTS.md 是共享硬约束，AGENTS.md 优先）
- “按你判断做”不等于允许跳过澄清、plan、验证或归档门禁；除非用户明确说明放弃某个硬约束。

> **Why:** 在 vibe coding 场景下，用户消息与 skill 表达的是"当前任务的具体意图"，AGENTS.md 是项目级长期规则，系统提示词是平台默认值。任务特异性 > 项目通用规则 > 平台默认，这与 Claude Code / Codex 实际行为一致。冲突时优先按 specificity，而非按"层高"。

## 3. 关键约束位置

- 硬约束放在 AGENTS.md **开头**和**结尾**各一次（首尾重复），避免埋在中间段。
- AGENTS.md 长度 ≤ 120 行，超出细则下沉到 docs/sdd/ 子文档。
- 同一规则不要在多层重复定义，变更时容易漂移。

## 4. Compliance Ceiling

经验法则：

- AGENTS.md 硬约束 ≤ 10 条。
- 单条规则 1-2 行，不写长段落。
- 超过 compliance ceiling 后低优先级规则会被静默丢弃。

## 5. AGENTS.md 三层结构

```text
Layer 1 硬约束（≤10 条，首尾重复）
Layer 2 执行准则（指向 docs/sdd/）
Layer 3 状态面板（任务开始时填充）
```

详见 AGENTS.md 实际文件与 docs/sdd/conventions/checklist.md。

## 6. 硬约束例外清单

执行前在 Layer 3 显式声明例外，否则硬约束继续生效。

| 硬约束 | 例外场景 |
| --- | --- |
| 不确定要问 | 用户明确说"按你的判断做"且不属于高风险 |
| 高风险动作前置确认 | 紧急 fix / 用户已明确授权 |
| 严禁删改用户未授权文件 | 用户主动要求清理 |
| 完成前必须验证 | 用户明确说"先看看效果"（fast lane） |

## 7. Claude Code 专属补充

CLAUDE.md 在 `@AGENTS.md` 之上叠加 Claude Code 独有的机制：

- Skill 工具 / MCP 工具 / slash commands
- Hooks（settings.json 自动触发）
- Worktree / Subagent / Plan mode
- auto memory（~/.claude/projects/.../memory/）
- /clear、/compact
- Bash 权限模式

详见 CLAUDE.md 与 superpowers 技能说明。

## 8. Codex 适配

Codex 读 AGENTS.md，无需 CLAUDE.md 适配层。Codex 自身提供的机制（plan mode / worktree / MCP 等）在系统提示词中已说明。
