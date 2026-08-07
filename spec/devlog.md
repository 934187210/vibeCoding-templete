# Devlog

> 维护规则：记录重要项目级变更。单次代码实现细节优先写入对应 OpenSpec change。

## 2026-05-27

- 初始化 SDD 驱动框架：新增 Codex 入口规则、项目级 spec、OpenSpec 工作区、SDD 文档和变更模板。

## 2026-06-02

- 集成 taste-skills：在 `AGENTS.md` 增加前端视觉品味入口规则，新增 `docs/sdd/taste-skills.md`，并补充 OpenSpec + Superpowers + Taste Skills 协作说明。

## 2026-06-17

- 强化 taste-skills 集成：确认上游 taste pack 包含多个可选技能，本模板默认仍使用 `design-taste-frontend`，并新增 brandkit、image-to-code、redesign 和风格型 skill 的轻量分流规则。
- 强化前端 AI 工作方式：新增 `docs/sdd/frontend-ai-workflow.md`，把前端任务分类、视觉来源处理、设计系统复用、组件边界和浏览器验证纳入模板默认流程。

## 2026-07-02

- 整体重塑 vibe coding 框架到 v2：
  - 新增 `docs/sdd/prompt-layering.md` 与 `docs/sdd/conventions/` 下 5 个专题文档（rest-envelope / frontend-public-layer / design-tokens / ai-agent-dev / checklist）
  - `AGENTS.md` 改写为三层结构（Layer 1 硬约束 + Layer 2 执行准则 + Layer 3 状态面板），硬约束首尾重复，≤120 行
  - `CLAUDE.md` 改写为 `@AGENTS.md` 引用 + Claude 专属补充表 + 用户全局偏好
  - 升级 4 个模板：`change-proposal.md`（加 AC + 证据收集方式）/ `change-design.md`（加 AC→设计映射 + 公共层引用）/ `change-plan.md`（加 AC 覆盖表 + Task AC 覆盖）/ `agent-prompt.md` → `agent-prompt-library.md`（重命名 + 升级为 10 类 prompt 模板库）
  - 新建 2 个模板：`ac-checklist.md`（独立 AC 清单）/ `decision-record.md`（ADR 模板）
  - `openspec/specs/sdd-framework/spec.md` 加 3 个新 requirement（AC + 公共层 + AI agent harness）
- 主 change：`openspec/changes/2026-07-02-vibe-coding-framework-v2/`
- 演练 change：`openspec/changes/2026-07-02-example-ac-walkthrough/`

### v2 框架 fast lane 验证记录

- 2026-07-02：在本次会话中直接执行 fast lane 小任务（更新本 devlog.md + 创建 example change 4 个文件 + 运行 openspec validate），观察 Claude Code 对新 AGENTS.md / CLAUDE.md 硬约束的遵循情况：
  - lane 判断：✅（明确为 fast lane，纯文档操作）
  - 硬约束遵循：✅（"不确定要问，不要猜" 在本次单任务中无歧义，未触发；"完成前必须验证" 已通过 openspec validate + rg 校验闭环）
  - 证据提供：✅（每次工具调用都有具体路径 + rg 输出）
  - 备注：本验证是"会话内自检"，更可信的 cross-session 验证需要在新会话中重复执行一遍同样的小任务，对比硬约束遵循率。

## 2026-07-07

- 强化 vibe coding 闭环：
  - 新增 `docs/sdd/module-closed-loop.md`，把 standard / strict lane 的执行单位定义为 AC → 模块 → 任务 → 证据闭环。
  - 更新 `AGENTS.md` / `CLAUDE.md` / `openspec/config.yaml`，要求当前 change 的 `plan.md` 模块任务、证据指针和 plan drift 处理。
  - 升级 change 模板，补充模块闭环表、Figma/前端状态矩阵、公共层引用、AI agent prompt/context/tool-harness/eval/trace 五件套。
  - 新增 `scripts/validate-change.sh`，支持 change 结构检查和 `--archive-ready` 归档门禁。
  - 新增 `skills/vibe-sdd-workflow/`，把“定图纸、打地基、立规矩”沉淀为强管控 skill；缺 spec 同步、前端标准、公共层优先或 AI agent harness 时阻断业务实现。
  - 新增 `docs/sdd/framework-boundaries.md` 和 `scripts/validate-framework.sh`，明确框架资产与未来产品代码边界，并检查必需文件、陈旧引用和模板阶段产品代码越界。
  - 补齐 `docs/sdd/conventions/rest-envelope.md`，修复后端公共层规范被模板和 accepted spec 引用但文件缺失的问题。

## 2026-07-09

- 收敛规则入口，降低 agent 执行歧义：
  - 压缩 `AGENTS.md`，只保留项目内优先级、铁律、lane 路由、状态面板和完成标准。
  - 压缩 `CLAUDE.md`，只保留 Claude Code 对共享规则的机制映射，不再重复维护通用约束。
  - 强化 `skills/vibe-sdd-workflow/SKILL.md` 的唯一流程主控定位，并新增任务路由表。
  - 将 `README.md` 定位为人类快速说明，将 `docs/sdd/` 和 `docs/templates/` 定位为按需解释资料。
  - 在 `docs/sdd/framework-boundaries.md` 中新增控制面、事实面、解释面和校验面分层，避免所有文档被 agent 当成同级强规则。

## 2026-08-02

- 增加跨会话 HANDOFF 机制：
  - 根目录 `HANDOFF.md` 保存最新任务快照，记录当前状态、关键决策、验证证据、风险和下一步。
  - `AGENTS.md`、`CLAUDE.md` 和 `vibe-sdd-workflow` 要求任务开始读取 HANDOFF，验证完成后更新 HANDOFF。
  - 扩展 `scripts/validate-framework.sh` 检查 HANDOFF 必需章节、状态、日期和占位符。
  - 明确 HANDOFF 不替代 spec、OpenSpec、devlog 或 Git 历史。
