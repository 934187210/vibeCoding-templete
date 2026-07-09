# 前端 AI 工作方式

本文定义 agent 在本模板中处理前端任务的默认执行方式。它不替代 `docs/sdd/taste-skills.md` 和 `docs/sdd/quality-gates.md`，而是把它们串成一条可执行路径。

## 1. 职责边界

本文负责：

- 前端任务如何分类。
- 需要读取哪些上下文。
- Figma、截图、已有页面和口头 brief 如何进入实现。
- 动手前必须确认哪些设计系统、token 和组件边界。
- 完成前如何做浏览器和视觉验证。

本文不负责：

- 定义某个业务项目的具体颜色、字体、间距和组件 API。
- 安装前端依赖。
- 替代 Figma、Storybook、Playwright、Chromatic 或真实设计系统。
- 把所有产品 UI 强行套成营销页视觉风格。

## 2. 前端任务分类

前端任务开始时，先把任务归入一个主要类型：

| 类型 | 说明 | 默认工作方式 |
| --- | --- | --- |
| 文案 / 小样式 | 文案、颜色、间距、单个元素状态 | fast lane，读目标文件和相邻样式，轻量验证 |
| 展示型页面 | landing、官网、品牌页、作品集、营销页 | 使用 taste skill routing，做 Design Read 和 pre-flight |
| 产品型 UI | dashboard、后台、表格、复杂表单、设置页 | 优先真实设计系统和组件库，taste 只做通用审美检查 |
| Figma / 截图实现 | 有 Figma 节点、截图或粗糙设计稿 | 先抽取视觉来源，再映射 token、组件和状态 |
| 现有页面 redesign | 已有页面质量不足，需要升级 | 先审计现状，保留信息架构、功能和关键交互 |
| 交互 / 业务前端 | 路由、状态、表单、权限、缓存、数据流 | standard lane，先拆组件边界和数据边界，再写测试或验证路径 |

如果同时命中多个类型，以风险更高的类型为准。Figma 页面若同时涉及业务状态和接口，不按纯视觉任务处理。

## 3. 上下文读取顺序

### fast lane

只读：

- `AGENTS.md`
- 目标文件
- 相邻组件 / 样式 / token
- 必要的 `docs/sdd/frontend-ai-workflow.md` 或 `docs/sdd/quality-gates.md` 片段

不自动读取完整 spec 或创建 OpenSpec change。若发现改动影响共享组件、主题 token、响应式布局或业务行为，升级到 standard lane。

### standard lane

读取：

- 项目级 spec
- 当前 OpenSpec change
- `docs/sdd/frontend-ai-workflow.md`
- `docs/sdd/taste-skills.md`
- `docs/sdd/quality-gates.md`
- 相关页面、组件、样式、测试和设计系统入口

### strict lane

除 standard lane 外，还要读取部署、权限、数据、CI、外部系统或运行手册相关上下文，并写清回滚方案和人工确认点。

## 4. 视觉来源处理

### Figma

有 Figma 链接或节点时：

- 先用 Figma 工具获取设计上下文、截图、变量或组件映射。
- 区分“设计事实”和“粗糙草图”。粗糙 Figma 不直接照抄，应先归一成 token、布局、组件状态和响应式规则。
- 如果 Figma 缺少状态、移动端或边界条件，必须在设计或计划中列出补足策略。
- 在 `plan.md` 的模块闭环表中写组件契约、状态矩阵、token 映射和视觉验证证据。
- Figma 输出的参考代码只能作为参考，必须适配项目组件库、公共层和 token 体系。

### 截图

有截图时：

- 先识别布局、字号层级、颜色、间距、圆角、阴影和组件状态。
- 不能从截图猜业务规则。涉及数据、权限、表单校验或接口时，回到业务上下文。
- 视觉还原完成后要用浏览器截图或人工视觉检查闭环。

### 已有页面

已有实现时：

- 先审计现状，列出保留项、退役项、风险项。
- 不无故改 URL、主导航、表单字段、analytics 事件、品牌 logo 和法律文案。
- 优先局部升级 typography、spacing、color、motion 和关键区块布局。

### 口头 brief

只有口头 brief 时：

- 先输出 Design Read。
- 选择真实设计系统或诚实标注审美方向。
- 明确缺失的品牌资产、图片、logo、图标和数据来源。

## 5. 动手前前端自检

代码或关键文档改动前，必须说明：

- 前端任务类型。
- lane 和 context budget。
- 视觉来源。
- taste skill routing。
- 设计系统或组件库选择。
- 复用哪些 token、CSS 变量、Tailwind theme、Figma variables 或现有组件。
- 需要新建或修改哪些文件，每个文件负责什么。
- 不放入本次改动的内容。
- 验证方式，包括浏览器、截图、组件状态或测试命令。

standard / strict lane 还必须把上述内容落到模块闭环表，不能只在对话里说一遍。

若无法回答其中任一项，且会影响正确性或视觉方向，先问用户。

## 6. 实现规则

### 结构

- Page / Route 只负责页面组合、路由入口和元信息。
- Container / Feature 负责场景编排、数据装配和页面状态。
- Presentational Component 负责展示和局部交互，不直接承载远程数据规则。
- Hook / Composable 负责可复用状态、副作用和订阅。
- Service / Client 负责 API、SDK 和外部调用边界。
- Styles / Tokens 负责主题变量、布局约束和组件样式。

### 设计系统

- 已有设计系统时，先复用组件、token 和主题。
- 没有设计系统时，按任务类型选择真实基础：产品 UI 选 Fluent、Material、Carbon、Polaris、Atlassian、Primer 等；展示型页面可选 Tailwind、Radix、shadcn/ui 或 taste skill 指向的审美系统。
- 不混用多个主设计系统。
- 不为了单个页面随意新增散乱视觉值。

### 交互状态

组件至少考虑：

- 默认状态。
- hover / focus / active。
- disabled。
- loading。
- empty。
- error。
- 移动端布局。

只要组件会被复用，就不能只实现“成功静态态”。

推荐在 plan 中使用状态矩阵：

| 组件 | default | hover/focus | disabled | loading | empty | error | mobile |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ComponentName | 证据 | 证据 | N/A 或证据 | 证据 | 证据 | 证据 | 证据 |

## 7. 验证闭环

按风险选择最小可证明验证：

| 任务 | 必须验证 |
| --- | --- |
| 文案 / 小样式 | 目标页面或截图检查，确认没有溢出和对比度问题 |
| 单组件 | 默认、hover/focus、disabled/loading、error 或 empty 状态 |
| 页面布局 | 至少桌面和移动关键视口，确认无重叠、断层、横向滚动 |
| Figma / 截图实现 | 浏览器截图或视觉检查，对照视觉来源说明偏差 |
| 前端业务逻辑 | 最小相关单测、组件测试或 Playwright 用户路径 |
| 共享组件 / token | 检查主要调用处，必要时扩大回归范围 |

完成前最终回复必须说明：

- 验证命令或检查方式。
- 关键输出或结论。
- 未验证项和原因。
- 剩余风险。

## 8. 禁止事项

- 不读视觉来源就直接调样式。
- 不确认设计系统就新增一套按钮、卡片、颜色和阴影。
- 不把 Figma 粗稿里的随机像素值当成长期 token。
- 不用 div 方块伪造产品截图。
- 不用 placeholder 当 label。
- 不在产品型 UI 中套用营销页 hero、过量装饰和强动效。
- 不为了局部视觉修复顺手重构路由、状态、接口或业务规则。
- 不在没有验证的情况下说“完成”。
