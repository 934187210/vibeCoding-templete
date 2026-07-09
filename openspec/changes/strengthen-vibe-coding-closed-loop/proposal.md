# Change Proposal: strengthen-vibe-coding-closed-loop

## 背景

当前 SDD 框架已经有 OpenSpec、质量门禁、前端规范、公共层规范和 AI agent 指南，但实际使用中仍会出现进度混乱、需求偏移、Figma 还原不稳定、公共层绕过、AI agent 功能缺少 prompt/context/harness/eval 闭环等问题。

根因不是缺少原则，而是原则没有充分落进可执行的 artifact、模块闭环、归档门禁和验证脚本。

## 目标

- [x] 将 standard / strict lane 的执行单位从泛化任务升级为“模块闭环”。
- [x] 强化 OpenSpec artifact rules，让 proposal、design、tasks、plan 必须包含 AC、模块、证据和归档检查。
- [x] 强化前端/Figma 任务模板，要求组件契约、状态矩阵、token 映射和截图/视觉验证。
- [x] 强化 AI agent 任务模板，要求 prompt、context、tool/harness、eval、trace 五件套。
- [x] 新增轻量校验脚本，把归档前未完成任务、缺失 artifact 和占位符问题变成可检查证据。
- [x] 更新长期 SDD 文档、模板、spec 和 devlog，保持 Claude / Codex 兼容。
- [x] 收敛入口规则和文档职责，明确控制面、事实面、解释面和校验面的优先级。

## 非目标

- 不推翻现有 SDD 七阶段。
- 不引入外部依赖或绑定某个前后端技术栈。
- 不重写历史归档 change。
- 不自动执行 git add、commit、push。
- 不读取或修改 `.env` 文件。

## 影响范围

- 代码：新增 `scripts/validate-change.sh`。
- 数据：无。
- 权限：无。
- 部署：无。
- 文档：`AGENTS.md`、`CLAUDE.md`、`README.md`、`docs/sdd/`、`docs/templates/`、`spec/`、`openspec/config.yaml`、`openspec/specs/sdd-framework/spec.md`。

## 验收项（Acceptance Criteria）

- [x] AC-1: `AGENTS.md` 和 `CLAUDE.md` 明确 standard / strict lane 必须围绕当前 change 的模块闭环 plan 执行，偏离时先更新 plan 或询问用户。
- [x] AC-2: `openspec/config.yaml` 的 proposal/design/tasks/plan rules 包含 AC、模块闭环、公共层、Figma/前端、AI agent harness/eval 和归档门禁要求。
- [x] AC-3: `docs/templates/change-*.md` 能指导 agent 写出模块化闭环任务，而不是泛化 6 步任务。
- [x] AC-4: 前端/Figma 文档要求组件契约、状态矩阵、token 映射、桌面/移动视口和截图/视觉验证证据。
- [x] AC-5: AI agent 文档要求 prompt/context/tool-harness/eval/trace 最小产物包。
- [x] AC-6: 新增 `scripts/validate-change.sh`，支持结构检查和 `--archive-ready` 归档检查。
- [x] AC-7: `openspec/specs/sdd-framework/spec.md` 包含模块闭环、归档门禁、前端/Figma 契约和 AI agent harness 的 accepted requirements。
- [x] AC-8: 文档验证命令通过，并记录未覆盖的风险。
- [x] AC-9: `docs/sdd/framework-boundaries.md` 明确框架资产与未来产品代码边界，避免模板提前产品化。
- [x] AC-10: 新增 `scripts/validate-framework.sh`，检查必需文件、陈旧引用和模板阶段产品代码越界。
- [x] AC-11: 入口规则、主 skill、解释文档和校验脚本的职责分层明确，避免 agent 把所有文档都当成同级强规则。

## 证据收集方式

- 规格验证：`openspec validate --specs --strict --no-interactive`
- Change 结构验证：`scripts/validate-change.sh openspec/changes/strengthen-vibe-coding-closed-loop`
- 归档门禁验证：`scripts/validate-change.sh --archive-ready openspec/changes/strengthen-vibe-coding-closed-loop`
- 框架体检：`scripts/validate-framework.sh`
- 文档一致性：`rg` 检查模块闭环、Figma、AI agent harness、archive-ready 等关键术语。

## 成功标准

- [x] 所有 AC 有至少 1 个证据指针。
- [x] 本 change 的 `tasks.md` 全部勾选。
- [x] 本 change 的 `proposal.md` AC 全部勾选。
- [x] `openspec validate` 和 `scripts/validate-change.sh` 均通过。
- [x] `scripts/validate-framework.sh` 通过。

## 风险

| 风险 | 影响 | 缓解 |
| --- | --- | --- |
| 模板过重 | agent 仍然跳过关键字段 | AGENTS.md 只放硬约束，细节下沉到模板和校验脚本 |
| 校验脚本误伤进行中 change | 阻碍迭代 | 默认只做结构检查，只有 `--archive-ready` 才检查未勾选项 |
| Figma 规则过度绑定技术栈 | 不适配非 React 项目 | 文档写组件契约和证据类型，不绑定具体 UI 框架 |
| AI agent 规范停留在概念 | agent 功能仍做错 | 模板要求最小产物包和 eval/trace 证据 |
