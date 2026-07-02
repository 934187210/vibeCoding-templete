# Change Design: optimize-sdd-quality-gates

## 方案概览

本变更新增一份 `docs/sdd/quality-gates.md`，把前端还原度、工程结构、验证预算和 context budget 收敛为统一质量门禁。`AGENTS.md` 和 `docs/sdd/workflow.md` 只放入口级规则；模板和长期规格引用这些门禁，保证新 agent 能在不读取过多上下文的情况下做出正确选择。

## 备选方案

### 方案 A：只扩展 taste-skills

- 优点：改动少，能直接改善展示型页面视觉质量。
- 缺点：不能覆盖后台产品 UI、前后端工程结构和验证预算，也无法解决 token 消耗过高。

### 方案 B：新增质量门禁并接入 SDD 主流程

- 优点：同时解决视觉一致性、工程边界和验证成本；规则可复用到不同技术栈。
- 缺点：需要更新入口文档、模板和长期规格。

### 方案 C：为每种技术栈创建独立规范

- 优点：React、Next.js、NestJS、Tailwind 等可以写得很具体。
- 缺点：模板会快速膨胀，违背“不绑定具体技术栈”的项目定位。

## 推荐理由

选择方案 B。它把问题抽象成 SDD 框架层面的质量契约，而不是某个框架的最佳实践集合。框架级规则只要求 agent 识别任务等级、设计 token、模块边界和验证预算；具体项目仍可在自身 spec 中细化 React、Vue、Spring Boot、Django 等实现约定。

## 质量门禁设计

### 前端还原度

- UI 改动前必须识别视觉来源：Figma、截图、现有页面、设计系统、口头 brief。
- 若项目已有 token、CSS 变量、Tailwind theme、组件库或 Figma 变量，优先复用。
- 新增字号、间距、圆角、阴影、颜色前必须说明必要性。
- 页面实现后至少检查桌面和移动端关键视口。

### 工程结构

- 前端计划必须说明页面容器、展示组件、交互状态、数据服务、类型定义的职责归属。
- 后端计划必须说明模块、接口层、业务服务、数据访问、DTO/Schema、错误处理的职责归属。
- 禁止把接口调用、状态管理、业务规则和复杂样式全部堆进一个页面文件。
- 禁止为了“省文件”牺牲可读性、可测试性和复用边界。

### 验证预算

- 纯文案/样式：浏览器或截图检查，必要时 lint。
- 单组件 UI：组件渲染和关键交互检查；已有 Storybook 时优先组件级验证。
- 页面布局：关键视口浏览器检查；已有视觉基线时做截图对比。
- 业务逻辑/API/权限/数据：最小相关自动化测试。
- 部署/CI/依赖：根因排查和原失败命令复测。

### Context Budget

- fast lane：只读入口规则、相关文件和必要片段。
- standard lane：读项目级 spec、当前 change 和相关代码。
- strict lane：读完整 SDD、OpenSpec 变更、相关长期规格和验证策略。

## 接口与数据

- 新增接口：无。
- 修改接口：无。
- 数据模型：无。
- 权限规则：无。

## 错误处理

- 用户可恢复错误：如果任务等级不明确，agent 先说明判断并采用较保守 lane。
- 系统错误：如果验证命令不存在，agent 记录未验证原因和替代检查。
- 外部依赖失败：涉及在线文档或外部视觉测试服务时，不把外部失败当成本地完成证据。

## 验证策略

- 文档结构：检查新增文件和 OpenSpec 变更目录存在。
- 链接引用：检查被引用的本地文档路径存在。
- 术语一致：检查 fast/standard/strict、quality gates、context budget 在关键文档中一致。
- 模板完整：检查 plan 模板包含文件职责、质量门禁和验证预算字段。

## 回滚策略

撤销本变更新增的 `docs/sdd/quality-gates.md` 和 `openspec/changes/optimize-sdd-quality-gates/`，并回退 `AGENTS.md`、`docs/sdd/workflow.md`、`docs/sdd/interaction-principles.md`、`docs/templates/change-design.md`、`docs/templates/change-plan.md`、`openspec/specs/sdd-framework/spec.md` 中相关段落。
