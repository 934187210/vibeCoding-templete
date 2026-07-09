# SDD 质量门禁

本文定义 SDD 框架的质量门禁，用于解决三类真实项目问题：

- 前端还原度不稳定：字号、间距、颜色、圆角和响应式随意漂移。
- 工程结构不足：页面、组件、服务、状态、数据访问边界不清。
- 验证过重：小样式修改也消耗大量上下文和测试成本。

质量门禁不是额外大流程，而是在任务开始时帮助 agent 选择正确工作量。standard lane 和 strict lane 的质量门禁必须落进模块闭环，而不是停留在口头说明。模块闭环规则见 `docs/sdd/module-closed-loop.md`。

## 1. 分级工作流

每次任务开始先判断 lane。

| Lane | 适用任务 | 必读上下文 | 验证强度 |
| --- | --- | --- | --- |
| fast lane | 文案、局部样式、单个静态组件微调、无业务逻辑变化 | `AGENTS.md`、相关文件、必要局部规范 | 最小可证明验证 |
| standard lane | 普通功能、页面、组件、接口、非高风险重构 | 项目级 spec、当前 OpenSpec change、相关代码 | 相关自动化或浏览器验证 |
| strict lane | 架构、数据、鉴权、权限、账单、部署、CI、外部系统、不可逆操作 | 完整 SDD、OpenSpec、长期规格、相关运行手册 | 扩大验证和人工确认点 |

若无法判断 lane，采用更保守的 lane，并说明原因。

## 2. Context Budget

目标是减少无效 token，而不是跳过关键上下文。

### fast lane

- 只读入口规则、目标文件、相邻实现、必要样式或组件定义。
- 不自动创建完整 OpenSpec 变更，除非用户要求或发现影响范围扩大。
- 不读取所有 spec、所有模板、所有历史文档。
- 最终说明采用 fast lane 的理由和验证结果。

### standard lane

- 读取 `spec/requirements.md`、`spec/design.md`、`spec/tasks.md`、`openspec/project.md`。
- 创建或读取当前 OpenSpec change。
- 只读取和任务直接相关的代码、模板、测试和设计规范。
- 在 `plan.md` 中写模块闭环表，明确每个模块的 AC、文件职责、验证和证据。

### strict lane

- 读取完整项目工作台、当前 change、相关长期规格、部署或运行文档。
- 必须写清风险、回滚点、人工确认点和扩大验证范围。
- 必须给每个模块写 stop condition；触发计划偏移、需求冲突或高风险动作时先确认。

## 3. 前端还原度门禁

前端任务先按 `docs/sdd/frontend-ai-workflow.md` 判断任务类型，再识别 taste skill 路由和视觉来源。

### Frontend AI Workflow

所有前端任务都先回答：

- 本次属于文案 / 小样式、展示型页面、产品型 UI、Figma / 截图实现、现有 redesign，还是交互 / 业务前端。
- 当前 lane 和 context budget 是什么。
- 视觉来源是什么，是否足以直接实现。
- 复用哪个设计系统、组件库、token 或主题。
- 需要修改哪些文件，每个文件的职责和边界是什么。
- 用什么方式证明完成。

无法回答且会影响正确性时，先澄清，不进入实现。

### Taste Skill Routing

先判断本次前端任务属于哪类：

| 任务类型 | 默认处理 |
| --- | --- |
| Landing page、品牌页、作品集、营销页、视觉 redesign | 使用 `design-taste-frontend` 作为主视觉门禁 |
| Figma 粗稿、截图、视觉源不稳定 | 若已安装 `image-to-code`，先生成或分析视觉参考；否则使用 `design-taste-frontend` + 浏览器验证 |
| 已有页面升级 | 若已安装 `redesign-existing-projects`，先审计再升级；否则按 redesign protocol 摘要执行 |
| 品牌视觉探索 | 若已安装 `brandkit`，先产出品牌方向；否则要求用户提供品牌资产或明确占位 |
| 明确风格定向 | 已安装对应风格 skill 时使用；否则只将风格作为 Design Read 输入 |
| 后台管理、dashboard、数据表、复杂表单、代码编辑器 | 不把 taste skill 作为主规则，优先使用真实产品设计系统和项目组件库 |

没有安装可选 skill 时，不阻塞任务，但必须说明降级路径。

### 视觉来源

前端任务再识别视觉来源：

- Figma 或设计稿。
- 截图或现有页面。
- 已有设计系统或组件库。
- 用户口头 brief。
- 无明确视觉来源。

### Design Token 规则

若项目已有 token、CSS 变量、Tailwind theme、Figma variables、组件库主题或设计系统，必须优先复用。

不得随意新增以下值：

- 字号和行高。
- 间距和容器宽度。
- 颜色和透明度。
- 圆角和阴影。
- 动效时长和 easing。
- z-index 层级。

确实需要新增时，必须说明：

- 旧 token 为什么不适用。
- 新 token 的语义名称。
- 新 token 被哪些组件或页面使用。

### 字号与间距规则

- 页面内字号应来自有限阶梯，不允许每个区块临时写一个新字号。
- 间距应来自统一 scale，不允许为了肉眼对齐堆随机 `px`。
- 文本层级必须稳定：页面标题、区块标题、卡片标题、正文、辅助文本各自有清晰等级。
- 移动端不通过任意缩放字体解决拥挤，而是调整布局、换行、间距和内容密度。

### 视觉验收

按任务风险选择：

- 局部样式：检查目标元素在目标视口内是否正确。
- 组件：检查默认、hover/focus、disabled/loading、错误状态。
- 页面：检查移动端、桌面端和关键交互。
- 有视觉基线：使用截图对比或 Storybook/Chromatic/Playwright 视觉比较。
- 无视觉基线：提供浏览器截图或明确的人工视觉检查结论。

Figma 或截图实现还必须记录组件契约、状态矩阵和 token 映射。缺少 hover、empty、error、mobile 等状态时，必须在设计或计划中写明补足策略，不能把静态图当完整业务规则。

## 4. 工程结构门禁

代码实现前必须先说明文件职责和边界。规则不绑定具体技术栈，但必须能回答：

- 这个文件负责什么。
- 它依赖什么。
- 谁调用它。
- 哪些逻辑不应该放在这里。

这些职责必须进入当前模块闭环表。若一个模块同时跨越页面、接口、状态、数据访问和验证，优先拆成多个模块，除非拆分会破坏一个完整 AC。

### 前端结构

前端计划优先拆清这些职责：

| 职责 | 说明 |
| --- | --- |
| Page / Route | 路由入口、页面级组合、元信息 |
| Container / Feature | 业务场景编排、数据装配、页面状态归属 |
| Presentational Component | 只负责展示和局部交互，不直接承载远程数据规则 |
| Hook / Composable | 可复用状态、订阅、副作用和交互逻辑 |
| Service / Client | API 调用、请求封装、外部 SDK 边界 |
| Type / Schema | 类型、DTO、表单 schema、运行时校验 |
| Styles / Tokens | 主题变量、组件样式、布局约束 |

禁止：

- 页面文件同时承担接口调用、状态机、复杂表单校验、数据转换和大段 JSX。
- 业务规则散落在多个组件里。
- 组件通过硬编码颜色、字号、间距绕过设计系统。
- 为了少建文件而牺牲可读性和复用边界。

### 后端结构

后端计划优先拆清这些职责：

| 职责 | 说明 |
| --- | --- |
| Module / Feature Boundary | 聚合某个业务能力及其依赖 |
| Controller / Route Handler | HTTP/RPC 输入输出、参数解析、鉴权入口 |
| Service / Use Case | 业务规则、事务边界、领域流程 |
| Repository / Data Access | 数据库查询、持久化、外部数据源 |
| DTO / Schema | 输入输出结构、校验和转换 |
| Adapter / Client | 第三方服务、SDK、消息队列、缓存 |
| Error Policy | 业务错误、系统错误、外部依赖失败的表达方式 |

禁止：

- Controller 直接写复杂业务规则或数据库查询。
- Service 混入 HTTP 请求对象、响应对象或 UI 概念。
- Repository 处理业务决策。
- 错误处理只靠散落的 `try/catch`。

## 5. 验证预算矩阵

验证必须能证明当前声明，但不默认越多越好。

| 任务类型 | 最小验证 | 何时扩大 |
| --- | --- | --- |
| 文案、小样式 | 浏览器检查目标页面或截图检查；必要时 lint | 影响多个页面、主题 token、响应式布局 |
| 单个 UI 组件 | 组件渲染和关键状态检查；已有 Storybook 时检查 story | 组件被多个页面复用或涉及交互 |
| 页面布局 | 关键视口浏览器检查，确认无重叠、溢出、断层 | 有视觉基线或设计稿时做截图对比 |
| 前端业务逻辑 | 最小相关单测、组件测试或 Playwright 用户路径 | 触及共享状态、权限、缓存、路由 |
| API / 后端业务 | 单元或集成测试覆盖核心分支 | 触及公共接口、数据模型、事务、权限 |
| 数据迁移 | 本地或测试库迁移验证，回滚路径 | 生产数据、不可逆变更 |
| 部署 / CI | 根因排查后复跑原失败命令或健康检查 | 平台配置、环境变量、证书、网络、权限 |

不能运行验证时，必须说明：

- 缺少什么条件。
- 已做了什么替代检查。
- 剩余风险是什么。

## 6. 与 Taste Skills 的关系

`docs/sdd/taste-skills.md` 负责前端视觉品味、taste skill routing 和展示型页面的 pre-flight。本文负责更通用的质量门禁。

- Landing page、品牌页、作品集、视觉 redesign：同时使用 taste skill 和本文前端还原度门禁。
- Figma 粗稿或截图实现：先按 taste routing 判断是否需要 `image-to-code` 或 redesign 流程，再回到本文的 token、结构和验证规则。
- 后台管理、dashboard、数据表、复杂业务 UI：优先使用本文工程结构和 token 规则，不把 taste skill 作为主规则。
- 如果项目已有真实设计系统，以真实设计系统为准，本文只负责约束 agent 不要绕过它。

## 7. 参考来源

这些来源用于校准规则，不要求每个项目安装对应工具：

- USWDS Design Tokens：用有限 token 管理颜色、字体、间距等视觉值。
- React Thinking in React：通过组件层级、props/state 和状态归属建立清晰前端边界。
- Next.js Project Structure：支持路由共置、private folders 和 route groups，不强制单一目录结构。
- NestJS Documentation：后端架构强调可测试、可扩展、低耦合、易维护。
- Playwright Best Practices：测试用户可见行为，避免依赖实现细节。
- Storybook Visual Tests / Playwright Visual Comparisons：在有视觉基线时用于捕获 UI 外观变化。
