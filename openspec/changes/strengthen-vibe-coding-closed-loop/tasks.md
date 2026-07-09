# Change Tasks: strengthen-vibe-coding-closed-loop

## Module A：Change 工作区与计划

- [x] A1. 创建 proposal.md、design.md、tasks.md、plan.md。
- [x] A2. 创建 specs/sdd-framework/spec.md delta。

## Module B：入口与 OpenSpec rules

- [x] B1. 更新 AGENTS.md 的 strict/standard plan 闭环约束。
- [x] B2. 更新 CLAUDE.md 的 Claude 适配说明。
- [x] B3. 更新 openspec/config.yaml artifact rules。

## Module C：SDD 文档闭环

- [x] C1. 新增 docs/sdd/module-closed-loop.md。
- [x] C2. 更新 workflow / quality-gates / prompt-layering / harness-engineering。
- [x] C3. 更新 frontend-ai-workflow / checklist / ai-agent-dev。

## Module D：模板升级

- [x] D1. 更新 change-proposal.md。
- [x] D2. 更新 change-design.md。
- [x] D3. 更新 change-plan.md。
- [x] D4. 更新 change-tasks.md。
- [x] D5. 更新 ac-checklist.md 和 agent-prompt-library.md。

## Module E：Harness 校验脚本与长期规格

- [x] E1. 新增 scripts/validate-change.sh。
- [x] E2. 更新 README.md / spec/design.md / spec/structure.md / spec/tasks.md / spec/devlog.md。
- [x] E3. 更新 openspec/specs/sdd-framework/spec.md。

## Module F：验证与收口

- [x] F1. 运行 openspec validate。
- [x] F2. 运行 scripts/validate-change.sh 结构检查。
- [x] F3. 勾选本 change 的 AC 与 tasks，并运行 archive-ready 检查。
- [x] F4. 检查 git status 和最终风险。

## Module G：强管控 Vibe SDD Skill

- [x] G1. 新增 `skills/vibe-sdd-workflow/SKILL.md`。
- [x] G2. 新增 spec 同步、前端标准、公共层优先、AI agent 四个阻断门禁参考文件。
- [x] G3. 新增 skill 行为 eval prompts。
- [x] G4. 在入口文档、项目结构和长期 spec 中登记该 skill。
- [x] G5. 重新运行 OpenSpec 与 change 校验。

## Module H：框架边界审计与体检

- [x] H1. 新增框架与产品代码边界说明，记录核心文件价值。
- [x] H2. 补齐缺失的后端 `rest-envelope` 规范。
- [x] H3. 新增框架体检脚本，检查必需文件、断链和产品代码越界。
- [x] H4. 更新 README、spec、accepted spec 和 devlog。
- [x] H5. 重新运行 OpenSpec、change、framework 和 archive-ready 校验。

## Module I：规则降噪与入口定权

- [x] I1. 压缩 `AGENTS.md`，让它只承担入口、铁律、lane 路由和完成标准。
- [x] I2. 收敛 `CLAUDE.md`，只保留 Claude Code 对共享规则的机制映射。
- [x] I3. 强化 `skills/vibe-sdd-workflow/SKILL.md` 的唯一流程主控地位，并补充任务路由表。
- [x] I4. 将 `README.md` 和 `docs/sdd/framework-boundaries.md` 定位为人类说明和解释资料，而不是 AI 第一执行入口。
- [x] I5. 同步 `spec/`、accepted spec、当前 delta、devlog，并重新运行 framework/change/OpenSpec 校验。
