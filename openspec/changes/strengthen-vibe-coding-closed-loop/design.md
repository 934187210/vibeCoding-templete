# Change Design: strengthen-vibe-coding-closed-loop

## 方案概览

采用方案 B：在现有 SDD 大方向不变的前提下，把“不要跑偏、按模块闭环、前端还原、AI agent 工程化、公共层复用”落进 OpenSpec rules、模板、文档和轻量校验脚本。

核心变化是把 standard / strict lane 的执行单位明确为模块闭环：每个模块必须绑定 AC、文件职责、验证命令、证据指针和完成判定。执行中发现需求偏移或计划失真时，不继续硬做，而是更新 plan 或询问用户。

## 备选方案

### 方案 A：只补文档和模板

- 优点：改动少。
- 缺点：仍主要依赖 agent 自觉阅读，不能解决归档未闭环和执行漂移。

### 方案 B：文档 + 模板 + rules + 校验脚本（已选）

- 优点：保留现有结构，把口头规则变成 artifact 字段和可验证门禁。
- 缺点：新增一个脚本和更多模板字段，需要维护。

### 方案 C：引入完整 OPSX / 自定义 schema / 多命令工作流

- 优点：自动化最强。
- 缺点：改变工具链复杂度，不符合“大方向不要改”约束。

## 推荐理由

方案 B 与用户约束最匹配：不推翻现有框架，但把“AI 需要遵守的规则”从自然语言原则推进到模板、rules 和校验证据。

## AC → 设计映射

| AC | 设计要素 | 风险 |
| --- | --- | --- |
| AC-1 | 更新 AGENTS.md / CLAUDE.md 的 lane、plan、偏离处理规则 | 入口变长 |
| AC-2 | 更新 openspec/config.yaml artifact rules | rules 只能指导，不能完全强制 |
| AC-3 | 更新 change proposal/design/tasks/plan 模板 | 模板字段增多 |
| AC-4 | 更新 frontend-ai-workflow / quality-gates / module-closed-loop | 非前端任务误读 |
| AC-5 | 更新 ai-agent-dev / agent-prompt-library | 不同 agent 框架差异 |
| AC-6 | 新增 scripts/validate-change.sh | shell 校验能力有限 |
| AC-7 | 更新 accepted spec | spec 过细可能频繁变更 |
| AC-8 | 运行验证命令并记录风险 | 文档类验证无法证明真实业务项目百分百遵守 |
| AC-9 | 新增 framework-boundaries 文档，明确框架资产与产品占位目录 | 增加一个说明文档 |
| AC-10 | 新增 validate-framework.sh，检查必需文件、陈旧引用和产品代码越界 | 模板转产品后需要使用 `--allow-product-code` |

## 任务 Lane

- Lane：strict lane
- 判断理由：修改框架级规则、模板、规格和校验工具，会影响后续所有 vibe coding 任务。
- Context budget：
  - 必读：`AGENTS.md`、`CLAUDE.md`、`docs/sdd/`、`docs/templates/`、`openspec/config.yaml`、`openspec/specs/sdd-framework/spec.md`、`spec/`。
  - 不读：`.env`、无关业务代码、历史归档 change 的完整内容。
  - 升级条件：若需要引入外部依赖、改变 OpenSpec schema 或删除历史归档，必须先询问用户。

## 模块闭环设计

每个 standard / strict lane change 至少拆成一个模块。每个模块必须声明：

- 模块目标。
- 覆盖 AC。
- 涉及文件和职责边界。
- 不做事项。
- 验证命令或手工验证步骤。
- 证据指针。
- 完成判定。

## 公共层设计

模板会要求显式声明：

- 后端是否使用 REST envelope。
- 前端是否使用统一 API client / notification / Loading / Empty / Error。
- 设计 token 是否复用现有 token。
- 如偏离，必须写明理由和影响。

## 前端/Figma 设计

前端任务必须新增一张实现矩阵：

| 项 | 要求 |
| --- | --- |
| 视觉来源 | Figma / 截图 / 现有页面 / 口头 brief |
| 组件契约 | props、状态、数据来源、事件 |
| 状态矩阵 | default、hover、focus、disabled、loading、empty、error、mobile |
| token 映射 | 字号、颜色、间距、圆角、阴影、动效 |
| 验证 | 桌面/移动视口、截图或视觉比较、已知偏差 |

## AI Agent 设计

AI agent 任务必须声明最小 harness 包：

- Prompt asset：角色、边界、输入输出 schema、正负例。
- Context contract：system / task / data 三层来源。
- Tool/Harness contract：工具权限、失败策略、loop/stop 条件、trace 字段。
- Eval set：离线 case 或在线指标。
- Trace evidence：至少说明如何记录 prompt version、model、tool calls、latency、cost、result。

## 验证策略

- 运行 OpenSpec spec 校验。
- 运行新增脚本的结构检查和 archive-ready 检查。
- 运行框架体检脚本，检查必需文件、陈旧引用和模板阶段产品代码边界。
- 用 `rg` 检查关键规则是否出现在入口、模板、文档、spec 中。
- 用 `git status --short` 检查改动范围。

## 回滚策略

删除 `openspec/changes/strengthen-vibe-coding-closed-loop/`，还原被修改的文档和模板，删除 `scripts/validate-change.sh`，恢复 `openspec/config.yaml` 与 `openspec/specs/sdd-framework/spec.md` 的旧内容。
