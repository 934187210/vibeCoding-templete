# Design: Add Task Handoff Context

## 推荐方案

采用“根目录单份最新快照 + 现有文档保存历史”的方案。

| 方案 | 做法 | 主要问题 |
| --- | --- | --- |
| A. 只强化 `spec/devlog.md` | 把当前状态全部追加到 devlog | 历史日志会越来越长，下一次 AI 仍需从历史中筛选当前状态 |
| B. 根目录 `HANDOFF.md` 最新快照 | 每次完成任务覆盖更新一份交接文档，历史留在 change/devlog/Git | 需要 agent 严格执行结束更新；可用现有脚本做结构门禁 |
| C. 每个 change 保存 handoff 副本 | 在每个 change 内新增 handoff 文件 | 恢复入口分散，下一次 AI 不知道应该先读哪个 change |

推荐 B，因为它提供唯一明确的跨会话恢复入口，同时不复制已有事实系统。

## 信息优先级

HANDOFF 是恢复上下文的摘要，不是规则源。冲突时按以下顺序处理：

1. 用户最新明确指令。
2. `AGENTS.md` / `CLAUDE.md` 共享与机制规则。
3. `skills/vibe-sdd-workflow/SKILL.md` 的流程门禁。
4. 当前 `spec/` 和 `openspec/changes/<change>/` 的事实与计划。
5. `HANDOFF.md` 的上次状态摘要。
6. `docs/sdd/` 和 `docs/templates/` 的解释资料。

HANDOFF 中的路径、任务状态和验证证据必须回到磁盘、Git diff 或命令输出核对，不能只凭摘要继续做高风险决定。

## 生命周期

### 任务开始

1. 读取 `AGENTS.md`。
2. 读取根目录 `HANDOFF.md`；不存在时先创建最小初始化交接文件，不能假设上次状态。
3. 判断 lane 和是否需要使用 `vibe-sdd-workflow`。
4. 对 standard / strict 任务读取 `spec/` 和当前 OpenSpec change。
5. 检查 HANDOFF 的未完成项、风险和用户待确认项；发现冲突时以用户最新指令和当前磁盘事实为准。

### 任务执行中

- 以当前 change 的 `plan.md` 和模块闭环推进，不把 HANDOFF 当作计划。
- 如果任务被阻塞、会话即将结束或发生重大范围变化，先把临时状态写入当前 change/devlog；必要时更新 HANDOFF。
- 不把密钥、`.env` 内容、隐私数据或大段日志写进 HANDOFF。

### 任务完成

1. 完成模块验收和相关验证。
2. 同步受影响的 `spec/`、OpenSpec、devlog 和计划。
3. 在所有其他文件稳定后，覆盖更新根目录 `HANDOFF.md`。
4. HANDOFF 至少记录真实任务、当前状态、决策/约束、验证证据、风险、下一步和待确认项。
5. 运行 `scripts/validate-framework.sh`，并按 lane 运行 change/OpenSpec 校验。

## HANDOFF 字段契约

根目录 HANDOFF 必须使用以下章节，不要求固定措辞，但必须提供可恢复事实：

- 元信息：任务状态、完成时间、当前 change、当前 lane。
- 本次任务：用户目标、已完成内容、未完成内容。
- 当前项目状态：当前阶段、已完成模块、未完成模块、工作树注意事项。
- 关键决策与约束：影响下一次工作的决定和不可违反的约束。
- 验证证据：实际执行过的命令、截图路径、人工检查或明确未验证原因。
- 未解决问题与风险：阻塞、技术债、外部依赖和剩余风险。
- 下一次 AI 先做：可执行的恢复步骤，必须避免泛化建议。
- 用户待确认：必须确认的产品/架构/权限/安全/范围问题；没有则明确写“无”。

## 方案边界

- `HANDOFF.md` 只保留最新快照，不追加历史。
- `spec/devlog.md` 继续记录重要项目级变更和验证历史。
- `openspec/changes/<change>/` 继续记录单次变更的完整设计、计划、任务和证据。
- 脚本只校验文件结构和基础格式，不能替代人工判断内容真实性。

## 风险、回滚与验证

| 风险 | 控制方式 | 回滚方式 |
| --- | --- | --- |
| agent 把 HANDOFF 当成最高优先级规则 | 在 AGENTS、CLAUDE 和 skill 中明确其为低于规则与当前事实的恢复摘要 | 删除 HANDOFF 路由规则，保留原有 spec/change 流程 |
| HANDOFF 变成第二套日志 | 明确只保留最新快照，历史仍由 devlog/change/Git 保存 | 移除 HANDOFF 的历史性字段，恢复只读状态摘要 |
| agent 忘记更新 HANDOFF | 把更新纳入 skill 完成标准，并由框架校验阻断空模板 | 恢复仅依赖原有 devlog/verify 的流程 |
| 交接内容看似完整但事实错误 | 要求验证后最后更新，并记录可复现证据指针 | 以 Git diff、change、命令输出重新生成快照 |

## AC → 设计 → 模块

| AC | 设计要素 | 模块 |
| --- | --- | --- |
| AC-1 | HANDOFF 字段契约和根目录快照 | A. 快照资产 |
| AC-2 | 入口优先读取与优先级边界 | B. 入口路由 |
| AC-3 | skill 生命周期和完成门禁 | C. 流程接入 |
| AC-4 | framework validator 基础格式校验 | D. 校验 |
| AC-5 | spec、文档和 eval 同步 | E. 文档与评测 |
| AC-6 | 分层验证命令 | F. 验证 |
