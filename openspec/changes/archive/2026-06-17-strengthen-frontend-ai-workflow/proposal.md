# Change Proposal: strengthen-frontend-ai-workflow

## 背景

模板已经有 taste-skills 和 quality gates，但前端任务仍缺少一条清晰的 AI 执行顺序。实际偏差通常发生在动手前：没有识别任务类型、没有确认视觉来源、没有复用设计系统、没有规划组件状态和浏览器验证。

## 目标

- [x] 新增前端 AI 工作方式文档。
- [x] 把前端任务分类、视觉来源处理、设计系统选择、组件边界和验证闭环纳入默认流程。
- [x] 将该流程接入入口规则、质量门禁、OpenSpec 协作文档和 change 模板。
- [x] 固化到 `openspec/specs/sdd-framework/spec.md`。

## 非目标

- 不定义具体业务项目的颜色、字体、间距或组件 API。
- 不安装前端依赖。
- 不创建真实前端组件。
- 不替代 taste-skills、quality gates、Figma、Storybook 或 Playwright。

## 影响范围

- 代码：无。
- 数据：无。
- 权限：无。
- 部署：无。
- 文档：`AGENTS.md`、`docs/sdd/`、`docs/templates/`、`spec/`、`openspec/specs/`、本 change 归档记录。

## 成功标准

- [x] `docs/sdd/frontend-ai-workflow.md` 存在并定义前端 AI 工作方式。
- [x] `AGENTS.md` 将该文档列入前端任务入口。
- [x] change 设计和计划模板包含 Frontend AI Workflow 字段。
- [x] `openspec/specs/sdd-framework/spec.md` 增加 Frontend AI workflow requirement。
- [x] OpenSpec specs 严格校验通过。

## 风险

| 风险 | 影响 | 缓解 |
| --- | --- | --- |
| 流程过重 | 小样式任务成本变高 | 文档中保留 fast lane 和 context budget |
| 与 taste-skills 职责重叠 | agent 不知道读哪个 | 明确 frontend workflow 管执行顺序，taste-skills 管视觉品味 |
| 被误认为具体 UI 规范 | 业务项目 token 被模板固化 | 明确本文不定义具体颜色、字体、间距和组件 API |
