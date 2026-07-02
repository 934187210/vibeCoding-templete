# Change Design: strengthen-frontend-ai-workflow

## 方案概览

新增 `docs/sdd/frontend-ai-workflow.md`，作为前端任务的 AI 执行协议。它位于 taste-skills 和 quality-gates 之间：先规定 agent 如何工作，再调用 taste 判断视觉方向，最后用 quality gates 验证质量。

## 备选方案

### 方案 A：只扩展 taste-skills

- 优点：改动少。
- 缺点：taste-skills 主要管审美，不适合承载完整前端执行顺序。

### 方案 B：只扩展 quality-gates

- 优点：所有质量要求集中。
- 缺点：quality-gates 更偏门禁，不适合写成从 brief 到实现的流程。

### 方案 C：新增独立 frontend-ai-workflow

- 优点：职责清晰，避免把 taste 或 quality 文档继续膨胀。
- 缺点：多一个文档入口，需要在 AGENTS 和模板里接入。

## 推荐理由

选择方案 C。当前模板已经有清晰的 SDD 分层，新增独立工作流能把“前端 AI 怎么动手”说清楚，又不污染 taste 和 quality 的职责。

## 任务 Lane

- Lane：standard lane
- 判断理由：更新模板长期工作方式和 OpenSpec 能力规格。
- Context budget：
  - 必读：项目级 spec、AGENTS、taste-skills、quality-gates、OpenSpec spec、change 模板。
  - 不读：无关业务代码、`.env`。
  - 若发现影响范围扩大，升级条件：需要安装依赖、修改真实前端代码或引入工具脚本。

## 质量门禁

### Frontend AI Workflow

- 前端任务类型：模板级前端工作方式。
- 视觉来源是否足够：无具体 UI，本次只定义处理方式。
- 设计系统 / 组件库选择：不绑定具体系统。
- 复用 token / 主题入口：要求业务项目优先复用现有 token。
- 组件状态要求：默认、hover/focus/active、disabled、loading、empty、error、移动端。
- 浏览器验证视口：由实际前端任务按风险选择。

### Taste Skill Routing

- 前端任务类型：适用于所有前端任务的上游分类。
- 主 skill：不变，仍默认 `design-taste-frontend`。
- 可选 skill：沿用 taste pack 分流。
- 未安装时降级路径：沿用 `quality-gates`。
- 是否不适用：复杂产品 UI 不以 taste skill 作为主规则。

### 验证预算

- 最小验证：文档一致性检查和 OpenSpec strict validate。
- 扩大验证触发条件：引入脚本、代码或依赖。
- 不运行完整测试链路的理由：本次为文档和规格变更，仓库无前端项目测试命令。

## 验证策略

- 单元测试：不适用。
- 集成测试：不适用。
- 手工验证：`rg` 检查关键术语和路径。
- OpenSpec：`openspec validate --specs --strict --no-interactive`。
- 回归范围：入口规则、SDD 文档、模板、长期 spec、OpenSpec spec。

## 回滚策略

删除 `docs/sdd/frontend-ai-workflow.md`，撤销入口、模板、spec 和 OpenSpec 规格中的引用，并删除本归档目录。
