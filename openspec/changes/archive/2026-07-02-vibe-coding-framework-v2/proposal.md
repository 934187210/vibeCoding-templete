# Change Proposal: vibe-coding-framework-v2

## 背景

现有 vibe-coding-templete 在实际使用中暴露 7 类痛点：进度混乱、需求偏移、前端还原差、文档薄弱、AI agent 功能缺指引、前后端无统一规范、AI 约束被偏移。SDD/OpenSpec/superpowers/taste 骨架本身合理，缺的是具体规范、模板与入口规则的升级。

## 目标

- [x] 新增 6 个专题文档（prompt-layering + conventions/ 下 5 个）
- [ ] 重写 AGENTS.md 为三层结构 + 首尾重复硬约束
- [ ] 重写 CLAUDE.md 与 AGENTS.md 协同（@AGENTS.md + Claude 专属补充）
- [ ] 升级 4 个模板（change-proposal / change-design / change-plan / agent-prompt → agent-prompt-library）
- [ ] 新建 2 个模板（ac-checklist / decision-record）
- [ ] 给 openspec/specs/sdd-framework/spec.md 加 3 个新 requirement
- [ ] 用新模板演练 1 个示例 change 验证闭环

## 非目标

- 不重写现有 3 个归档 change。
- 不引入新依赖、不修改 SDD 七阶段流程。
- 不写实际前后端代码（仅文档 + 模板）。
- 不替代 taste-skills / quality gates / frontend-ai-workflow 既有职责。

## 影响范围

- 代码：无。
- 数据：无。
- 权限：无。
- 部署：无。
- 文档：AGENTS.md / CLAUDE.md / docs/sdd/ / docs/templates/ / spec/ / openspec/specs/ / 本 change 归档。

## 验收项（Acceptance Criteria）

- [ ] AC-1：AGENTS.md 长度 ≤ 120 行，硬约束在开头和结尾各出现一次
- [ ] AC-2：CLAUDE.md 包含 `@AGENTS.md` 引用与 Claude 专属补充表
- [x] AC-3：docs/sdd/prompt-layering.md 与 docs/sdd/conventions/ 下 5 个文件全部存在且非空
- [ ] AC-4：4 个模板升级完成；2 个新模板创建完成
- [ ] AC-5：openspec/specs/sdd-framework/spec.md 包含 AC + 公共层 + AI agent 三个新 requirement 章节
- [ ] AC-6：1 个示例 change 用新模板走完 proposal + design + plan + specs 四件套
- [ ] AC-7：openspec validate --strict 通过
- [ ] AC-8：spec/devlog.md 追加本次记录

## 证据收集方式

- 单元测试：N/A（文档类变更）
- 集成验证：`openspec validate --specs --strict --no-interactive`
- 手工验证：`rg` 关键术语、文件长度检查、用 Claude Code 跑 fast lane 小任务

## 风险

| 风险 | 影响 | 缓解 |
| --- | --- | --- |
| AGENTS.md 重写后硬约束遵循率仍低 | 行为未改善 | 跑 fast lane 真实验证；记录失败 case |
| 新增文档导致入口膨胀 | 认知负担 | AGENTS.md 用指针而非摘要 |
| 归档 change 不符合新模板 | 审计混乱 | 新模板只约束新 change |
| CLAUDE.md 与 AGENTS.md 同步漂移 | 双 agent 行为不一致 | `@AGENTS.md` 自动同步；定期 diff |
| 公共层规范被绕过 | 仍各做各的 | change-design.md 强制声明引用 |