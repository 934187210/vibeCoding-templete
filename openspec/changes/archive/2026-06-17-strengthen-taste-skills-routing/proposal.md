# Change Proposal: strengthen-taste-skills-routing

## 背景

当前模板已集成 `design-taste-frontend`，但上游 `Leonxlnx/taste-skill` 实际包含多个可选技能。模板文档只描述一个核心技能，容易让 agent 误以为所有前端视觉任务都只能走同一路径。

## 目标

- [x] 保持 `design-taste-frontend` 作为默认、稳定、已安装的 taste skill。
- [x] 在模板中记录上游 taste pack 可选技能的轻量分流方式。
- [x] 避免把可选 skill 写成硬依赖。
- [x] 让 Figma 粗稿、现有 redesign、品牌探索和风格定向页面有更准确的入口判断。

## 非目标

- 不安装新的 skills。
- 不把所有上游 taste skill 全量复制进仓库。
- 不新增复杂前端规范模板。
- 不替代真实产品设计系统、组件库、Storybook 或视觉回归测试。

## 影响范围

- 代码：无。
- 数据：无。
- 权限：无。
- 部署：无。
- 文档：`AGENTS.md`、`docs/sdd/`、`docs/templates/`、`spec/`、`openspec/specs/`、本 change 归档记录。

## 成功标准

- [x] `docs/sdd/taste-skills.md` 说明默认 skill 与上游可选 taste pack 的关系。
- [x] `docs/sdd/quality-gates.md` 在前端还原度门禁前增加 taste skill routing。
- [x] change 模板包含 taste skill routing 字段。
- [x] `openspec/specs/sdd-framework/spec.md` 固化可选 skill 分流要求，并通过 OpenSpec 严格校验。

## 风险

| 风险 | 影响 | 缓解 |
| --- | --- | --- |
| agent 把可选 skill 当成必装能力 | 在未安装环境中执行失败 | 明确写入“使用前必须确认已安装”和降级路径 |
| taste 规则误用于复杂产品 UI | 后台页面被营销化 | 继续保留产品 UI 优先真实设计系统的边界 |
