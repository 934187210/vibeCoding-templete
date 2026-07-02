# Taste Skills 集成规范

本文把本机默认安装的 `design-taste-frontend` skill 集成到本 SDD 模板中，并定义如何在安装上游 taste pack 其他技能时做轻量分流。它的职责是提升前端视觉判断，避免 AI 生成“模板感、廉价感、默认审美”的页面。

## 1. Skill 身份

| 项目 | 内容 |
| --- | --- |
| 默认技能 | `design-taste-frontend` |
| 核心作用 | Anti-slop frontend skill，用于 landing pages、portfolios、redesigns |
| 上游来源 | `Leonxlnx/taste-skill` 的 `skills/taste-skill` |

它不是通用 UI 技能，也不是后台产品界面技能。它主要服务于对外展示页面和视觉表达强的页面。

加载时，优先从当前 agent 环境的可用 skills 列表中定位 `design-taste-frontend`。如果当前环境没有安装该 skill，仍然遵守本文的摘要规则，并明确说明无法加载完整 skill。

上游 taste pack 可能还包含 `brandkit`、`image-to-code`、`redesign-existing-projects`、`minimalist-ui`、`industrial-brutalist-ui`、`high-end-visual-design`、`imagegen-frontend-web`、`imagegen-frontend-mobile`、`stitch-design-taste`、`full-output-enforcement` 等技能。本模板不假设这些技能一定存在；只有当前环境实际安装，并且任务匹配时才启用。

## 2. 适用范围

适用：

- 官网 landing page。
- 品牌页、营销页、活动页。
- 个人作品集、设计工作室作品集、创意展示页。
- 视觉 redesign，尤其是“保留品牌但提升质感”或“重新建立视觉语言”。
- 用户明确要求高级感、品牌感、设计感、反模板化。

不适用：

- 后台管理平台。
- 数据表、报表、密集 dashboard。
- 多步骤业务表单和 wizard。
- 代码编辑器、复杂生产力工具。
- 原生移动端界面。

这些不适用场景应优先选择真实产品设计系统，例如 Fluent、Carbon、Material、Polaris、Atlassian、Primer，或业务系统已有组件库。

## 3. 在 SDD 中的位置

Taste Skills 不替代 OpenSpec 和 superpowers，而是插入到前端视觉相关节点。前端任务先做 taste skill routing，再进入设计和验证。

```text
clarify -> taste skill routing -> brainstorm -> taste design read -> plan -> execute -> taste pre-flight -> verify
```

在 `brainstorm` 阶段，它帮助判断视觉方向。

在 `plan` 阶段，它帮助把设计约束写进 `plan.md`。

在 `verify` 阶段，它帮助做视觉质量审查。

## 4. 每个 skill 作用说明

### 本机默认已安装技能

### `design-taste-frontend`

作用：

- 根据 brief 推断页面类型、受众、视觉语言和设计系统倾向。
- 设置三枚设计拨盘：`DESIGN_VARIANCE`、`MOTION_INTENSITY`、`VISUAL_DENSITY`。
- 根据 brief 选择真实设计系统或诚实标注审美方向。
- 避免 LLM 常见视觉套路。
- 约束字体、颜色、布局、动效、图片、logo、CTA、表单、暗色模式和响应式。
- 在交付前执行严格 pre-flight check。

触发时必须先输出一句 Design Read：

```text
Reading this as: <page kind> for <audience>, with a <vibe> language, leaning toward <design system or aesthetic family>.
```

如果 brief 不明确，只问一个关键问题，不要一次抛出多问。

### 上游 taste pack 可选技能

这些技能不是本模板的硬依赖，只作为可选路由目标。使用前必须确认当前环境真的安装了对应 skill。

| 场景 | 优先技能 | 使用边界 |
| --- | --- | --- |
| 缺少品牌视觉系统，需要先定 logo、品牌板、视觉世界 | `brandkit` | 用于品牌探索和视觉资产方向，不直接替代前端实现规范 |
| Figma 粗糙、只有截图或用户要求高视觉还原 | `image-to-code` | 先生成或分析视觉参考，再实现；适合视觉质量优先的展示页 |
| 已有页面质量差，需要升级但保留功能 | `redesign-existing-projects` | 先审计现状，再做定向升级；不得无故重写功能和信息架构 |
| 用户明确要求极简、干净、编辑感 | `minimalist-ui` | 风格定向使用；不作为所有产品 UI 默认审美 |
| 用户明确要求工业、brutalist、战术终端或高密度机械感 | `industrial-brutalist-ui` | 适合强风格页面或特定 dashboard，不默认套用 |
| 用户明确要求高端 agency、Awwwards、强动效 | `high-end-visual-design` 或 `gpt-taste` | 只用于明确需要强视觉表达的页面；必须控制可访问性和性能 |
| 需要为 Google Stitch 生成设计规则 | `stitch-design-taste` | 仅限 Stitch 工作流 |
| 用户要求完整长输出，且存在被省略风险 | `full-output-enforcement` | 约束输出完整性，不是视觉规范 |

### Skill Routing 规则

1. 先判断任务表面类型：展示型页面、产品型 UI、Figma/截图实现、现有 redesign、品牌探索、风格定向、Stitch。
2. 默认使用 `design-taste-frontend`；只有任务明确命中可选技能，且该技能已安装，才切换或叠加。
3. 产品型 UI 不直接套用营销页审美。后台、数据表、复杂表单、代码编辑器应优先选择真实产品设计系统或项目组件库。
4. 如果任务来自 Figma 粗稿，先把 Figma 当作视觉输入，再用 taste routing 判断是否需要 `image-to-code`、`redesign-existing-projects` 或真实设计系统。
5. 若可选 skill 未安装，不临时编造其完整规则；按本文摘要规则和 `docs/sdd/quality-gates.md` 执行，并在结果中说明降级。

## 5. Design Read 规则

做前端视觉任务时，先读这些信号：

- 页面类型：SaaS landing、消费品牌、agency、event、portfolio、redesign、editorial。
- 用户用词：minimalist、calm、Linear-style、Awwwards、brutalist、premium consumer、Apple-y、playful、serious B2B、editorial、dark tech。
- 参考信号：URL、截图、产品名、竞品、品牌资产。
- 受众：B2B 采购者、设计消费者、招聘者、公共服务用户。
- 隐性约束：可访问性、监管行业、公共部门、儿童产品、信任优先。

示例：

```text
Reading this as: B2B SaaS landing for technical buyers, with a restrained product-led language, leaning toward Tailwind + Radix primitives + minimal motion.
```

## 6. 三枚设计拨盘

每次使用 taste skill，声明：

- `DESIGN_VARIANCE`：1-10，越高越不对称、越实验。
- `MOTION_INTENSITY`：1-10，越高越强调动效和滚动叙事。
- `VISUAL_DENSITY`：1-10，越高越接近信息密集产品界面。

默认不要机械套 baseline，要从 brief 推断：

| 场景 | DESIGN_VARIANCE | MOTION_INTENSITY | VISUAL_DENSITY |
| --- | --- | --- | --- |
| Linear-style / clean / calm | 5-6 | 3-4 | 2-3 |
| Premium consumer / Apple-y | 7-8 | 5-7 | 3-4 |
| Agency / Awwwards / experimental | 9-10 | 8-10 | 3-4 |
| Developer portfolio | 6 | 5 | 4 |
| Public-sector / regulated | 3-4 | 2-3 | 4-5 |

## 7. 真实设计系统优先

如果 brief 明确指向某类产品或生态，优先使用对应真实设计系统：

| 场景 | 优先选择 |
| --- | --- |
| Microsoft / enterprise SaaS | Fluent UI |
| Google / Material 风格 | Material 3 / Material Web |
| IBM / 企业分析 | Carbon |
| Shopify app | Polaris |
| Atlassian / Jira 风格 | Atlassian Design System |
| GitHub / devtool | Primer |
| UK public service | GOV.UK Frontend |
| US public service | USWDS |
| 现代 accessible React | Radix Themes |
| 自有 SaaS 组件 | shadcn/ui，且必须深度定制 |
| Tailwind 现代营销页 | Tailwind utilities + token discipline |

规则：

- 一个项目只用一个主设计系统。
- 不要混用 Material + shadcn 或 Fluent + Carbon。
- 引入第三方库前先检查 `package.json`。
- 缺依赖时先给安装命令或请求确认。

## 8. 反 AI 默认审美

以下模式默认避免：

- AI 紫蓝渐变、霓虹外发光、深色 mesh 背景。
- 三个完全相同的功能卡片。
- 居中 hero + 模糊渐变球 + 泛泛文案。
- div 方块拼出来的假截图、假 dashboard、假终端。
- 过多 eyebrow、小标签、版本号、section 编号。
- 虚构精确数字，如没有来源的 `92%`、`4.1x`、`48k`。
- “Acme”“Nexus”“SmartFlow”等泛化品牌名。
- “Elevate”“Seamless”“Unleash”“Next-gen”等空泛动词。
- 重复 CTA 意图，例如同页同时出现 “Get in touch”“Contact us”“Let's talk”。

## 9. 前端交付前 Pre-flight Check

视觉页面完成前至少检查：

- Brief inference 是否声明。
- 三枚拨盘是否声明且有理由。
- 是否选择了正确设计系统或诚实标注审美方向。
- Hero 是否首屏可用：标题不超过 2 行，副文案不超过 20 词，CTA 不需要滚动才能看到。
- 导航桌面端是否单行，桌面高度不超过 80px。
- CTA 文案是否桌面端单行且对比度达标。
- 表单 label 是否在输入框上方，placeholder 没有充当 label。
- 移动端折叠是否逐区块明确处理。
- 是否使用 `min-h-[100dvh]`，避免移动端 `h-screen` 跳动。
- 是否有真实图片、生成图片、真实 logo 或清晰占位需求。
- 是否避免 div-based fake screenshots。
- 动效是否有明确目的，且尊重 reduced motion。
- 暗色模式或主题策略是否一致。
- 文案是否自然、具体、无 AI 腔。
- 是否没有无意义装饰点、scroll cue、版本标签、section 编号。

## 10. 与 OpenSpec 产物的衔接

当一个 OpenSpec change 涉及前端视觉页面时：

- `proposal.md` 写清页面目标、受众、品牌约束和非目标。
- `design.md` 增加 Taste Skill Routing、Design Read、三枚拨盘、设计系统选择和视觉风险。
- `plan.md` 增加 taste pre-flight 步骤和可选 skill 降级说明。
- `tasks.md` 增加“完成视觉审查”任务。

推荐在 `design.md` 加入：

```markdown
## Taste Skill Routing

- Task type:
- Primary skill:
- Optional skill:
- Fallback if unavailable:

## Taste Design Read

Reading this as: ...

- DESIGN_VARIANCE:
- MOTION_INTENSITY:
- VISUAL_DENSITY:
- Design system:
- Anti-default checks:
```

## 11. 结束语

Taste Skills 的目标不是让所有页面都“炫”，而是让每个页面的视觉语言匹配 brief、受众、品牌和约束。该安静时安静，该实验时实验，该使用真实设计系统时不要手写伪系统。
