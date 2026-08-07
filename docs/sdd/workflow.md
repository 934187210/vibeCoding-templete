# SDD 工作流

本文定义本仓库的主工作流。所有较大的功能、修复、重构、部署变更，都应进入此流程。

## 0. 工作流总览

```text
clarify -> openspec scaffold -> brainstorm -> plan -> execute -> verify -> archive
```

核心原则：规格先于实现，计划先于代码，验证先于完成声明。standard lane 和 strict lane 必须按模块闭环推进，详见 `docs/sdd/module-closed-loop.md`。

在进入完整流程前，先判断任务 lane：

| Lane | 适用任务 | 流程 |
| --- | --- | --- |
| fast lane | 文案、局部样式、单个静态组件微调、无业务逻辑变化 | clarify -> edit -> lightweight verify |
| standard lane | 普通功能、页面、组件、接口、非高风险重构 | clarify -> openspec scaffold -> brainstorm -> plan -> execute -> verify -> archive |
| strict lane | 架构、数据、鉴权、权限、账单、部署、CI、外部系统、不可逆操作 | standard lane + 风险分析 + 人工确认点 + 扩大验证 |

fast lane 不是跳过 SDD，而是低风险任务的最小 SDD：目标明确、上下文受控、改动局部、验证可证明。

## 1. clarify：澄清输入

目标是判断“是否能安全开始”。

进入 clarify 后，先读取根目录 `HANDOFF.md`，把它当作上一次任务的恢复摘要。若 HANDOFF 与用户最新指令、当前 Git 状态或 spec/change 冲突，以后者为准。

必须确认：

- 要解决的问题是什么。
- 成功标准是什么。
- 是否有非目标。
- 是否影响架构、数据、权限、账单、部署或外部系统。
- 是否存在不可逆操作或高风险操作。
- 本次任务属于 fast lane、standard lane 还是 strict lane。

停下来询问用户的场景：

- 需求本身冲突。
- 目标对象不明确。
- 缺少关键凭据、环境、版本、业务规则。
- 执行会删除数据、改变生产配置或影响他人分支。
- 需要在人类偏好之间取舍。

## 2. openspec scaffold：建立变更空间

standard lane 和 strict lane 必须建立变更空间。fast lane 可不创建 OpenSpec change，但若执行中发现影响范围扩大，必须升级到 standard lane。

每个需求创建一个独立目录：

```text
openspec/changes/<change-name>/
├── proposal.md
├── design.md
├── tasks.md
├── plan.md
└── specs/
    └── <capability>/
        └── spec.md
```

命名建议：

- 用动词开头：`add-user-auth`、`fix-payment-timeout`、`refactor-report-export`。
- 全小写，单词用 `-` 分隔。
- 一个 change 只解决一个主要目标。

## 3. brainstorm：设计阶段

设计阶段可以讨论、推演、画边界，但不能直接进入实现。

输出到 `design.md`：

- 背景与目标。
- 非目标。
- 方案 A/B/C 与 tradeoff。
- 推荐方案。
- 数据、接口、权限、部署影响。
- 风险与回滚。
- 验证策略。

推荐配合 superpowers 的 `brainstorming` 技能使用。

## 4. plan：计划阶段

计划阶段把设计变成可执行清单，输出到 `plan.md`。

`plan.md` 必须包括：

- 文件清单：创建、修改、测试文件。
- 文件职责：每个新增或重点修改文件负责什么，不负责什么。
- 模块闭环表：模块、覆盖 AC、文件职责、验证方式、证据指针、完成判定。
- 质量门禁：前端还原度、工程结构、验证预算和 context budget。
- 任务拆分：每个任务 2-5 分钟级别或一个明确小闭环。
- 验证命令：命令、期望结果、失败时下一步。
- 人工确认点：只有必要时设置。
- 回滚方式：至少说明怎么撤销本次改动。

推荐配合 superpowers 的 `writing-plans` 技能使用。

## 5. execute：执行阶段

执行阶段只按照 `plan.md` 工作。

standard lane 和 strict lane 一次只推进一个模块闭环。若执行中发现 AC 缺失、计划失真、模块边界错误或验证方式不可用，必须停止实现，先更新 `plan.md` 或询问用户。

执行前必须做一次动手前准备：

```text
已完成：
- 已读哪些 spec / plan / 代码。
- 已确认哪些约束。

自评：
- 是否还有缺失信息。
- 是否有冲突。
- 是否有高风险操作。

下一步：
- 将修改哪些文件。
- 如何验证。
```

若发现计划与现实冲突，停止执行并更新计划或询问用户。

## 6. verify：验证阶段

验证要和改动风险匹配。原则是“最小可证明验证”，不是“测试越多越好”。

文档类变更：

- 检查目录存在。
- 检查模板字段完整。
- 检查术语一致。
- 检查链接可读或说明不可读原因。

代码类变更：

- 优先运行最小相关测试。
- 触及公共接口、核心业务、鉴权、数据迁移时扩大测试范围。
- 如果没有测试，说明手工验证步骤或补测试计划。

UI 类变更：

- 文案或局部样式：浏览器检查目标页面或截图检查，必要时运行 lint。
- 单组件：检查默认、hover/focus、disabled/loading、错误状态；已有 Storybook 时优先组件级验证。
- 页面布局：检查移动端和桌面端关键视口，确认无重叠、溢出和断层。
- 有视觉基线：使用 Storybook/Chromatic/Playwright 等截图对比。
- 无视觉基线：提供浏览器截图或明确人工视觉检查结论。

standard / strict lane 的验证结果必须能回填到模块闭环表的证据指针。

所有任务在验证完成后都必须覆盖更新根目录 `HANDOFF.md`；如果任务被阻塞或会话提前结束，也要记录当前真实状态、证据、风险和下一步。HANDOFF 只保留最新快照，历史细节写入当前 change 或 `spec/devlog.md`。

部署类变更：

- 先复述错误现象。
- 先做只读排查。
- 一次只改变一个变量。
- 复跑失败命令或健康检查。

推荐配合 superpowers 的 `verification-before-completion` 和 `systematic-debugging` 技能使用。

## 6.1 context budget：上下文预算

按 lane 控制读取范围：

- fast lane：只读 `AGENTS.md`、目标文件、相邻实现和必要局部规范。
- standard lane：读项目级 spec、当前 change、相关代码和相关模板。
- strict lane：读完整 SDD、OpenSpec 变更、长期规格、运行手册和验证策略。

禁止为了低风险局部改动默认读取全部仓库文档、全部测试和无关模块。

## 7. archive：归档阶段

完成后将变更归档到：

```text
openspec/changes/archive/YYYY-MM-DD-<change-name>/
```

归档前检查：

- `tasks.md` 是否全部完成。
- `plan.md` 是否与实际执行一致。
- 每个模块是否有证据指针，proposal AC 是否全部有证据。
- `specs/**/spec.md` 是否需要合并到 `openspec/specs/`。
- `design.md` 是否包含长期架构决策，是否需要提升到 `spec/design.md`。
- `spec/devlog.md` 是否需要追加记录。

## 8. 禁止事项

- 禁止未读 spec 就改代码。
- 禁止把 plan 写到仓库根目录。
- 禁止把多个无关需求塞进一个 change。
- 禁止为了通过测试而删除测试。
- 禁止未验证就宣布完成。
- 禁止对部署问题反复试错而不做根因分析。
- 禁止 standard / strict lane 绕过模块闭环直接散改文件。
