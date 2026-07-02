# Change Design: strengthen-taste-skills-routing

## 方案概览

在不增加复杂新模板的前提下，把 `taste-skills` 从“单一 skill 摘要”调整为“默认主 skill + 上游可选 taste pack 分流”。本模板仍以当前已安装的 `design-taste-frontend` 为稳定默认路径。

## 备选方案

### 方案 A：只继续使用 `design-taste-frontend`

- 优点：简单稳定。
- 缺点：无法表达上游 taste pack 中 brandkit、image-to-code、redesign 等更细场景能力。

### 方案 B：把上游所有 taste skill 都写成强制流程

- 优点：能力覆盖完整。
- 缺点：不同环境未必安装这些 skill，会让模板变重且容易失败。

### 方案 C：轻量分流

- 优点：保持默认路径稳定，同时给可选能力留入口。
- 缺点：仍需要 agent 在执行时确认当前环境是否安装了可选 skill。

## 推荐理由

选择方案 C。它符合模板仓库定位：提供可继承工作方式，但不绑定具体前端栈或本机专属安装状态。

## 任务 Lane

- Lane：standard lane
- 判断理由：变更项目长期工作方式和 OpenSpec 能力规格。
- Context budget：
  - 必读：项目级 spec、taste 文档、quality gates、change 模板、上游 taste pack 查询结果。
  - 不读：无关业务代码和 `.env`。
  - 若发现影响范围扩大，升级条件：需要安装新 skill、改依赖、改真实前端项目代码。

## 质量门禁

### Taste Skill Routing

- 前端任务类型：模板级前端视觉工作流。
- 主 skill：`design-taste-frontend`。
- 可选 skill：brandkit、image-to-code、redesign、style-specific skills、stitch、output。
- 未安装时降级路径：使用 `design-taste-frontend` 摘要规则和 `quality-gates`。
- 是否不适用：复杂产品 UI 不以 taste skill 作为主规则。

### 前端还原度

- 视觉来源：无具体 UI，本次只更新规则。
- 现有设计 token / 组件库 / 主题：不涉及。
- 字号规则：不新增。
- 间距规则：不新增。
- 响应式要求：不涉及。
- 视觉验收方式：文档一致性检查。

### 工程结构

- 前端职责边界：无代码变更。
- 后端职责边界：无代码变更。
- 不允许放入本次改动的逻辑：不安装 skill、不新增依赖、不创建真实前端组件。
- 需要复用的现有模块：`docs/sdd/taste-skills.md`、`docs/sdd/quality-gates.md`。

### 验证预算

- 最小验证：检查相关文档是否包含分流规则、模板字段和 OpenSpec 规格。
- 扩大验证触发条件：如果引入脚本、依赖或代码。
- 不运行完整测试链路的理由：本次为文档与规格变更，仓库无可运行前端代码。

## 接口与数据

- 新增接口：无。
- 修改接口：无。
- 数据模型：无。
- 权限规则：无。

## 错误处理

- 用户可恢复错误：可选 skill 未安装时按默认 skill 降级。
- 系统错误：无。
- 外部依赖失败：GitHub 查询失败不影响已落盘规则。

## 验证策略

- 单元测试：不适用。
- 集成测试：不适用。
- 手工验证：使用 `rg` 检查关键术语和文档路径，使用 `openspec validate --specs --strict --no-interactive` 校验当前规格。
- 回归范围：入口规则、taste 文档、质量门禁、模板字段、OpenSpec 规格。

## 回滚策略

撤销本 change 涉及的文档修改，并删除本归档目录。
