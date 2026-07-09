# Change Tasks: <change-name>

> 任务必须按模块闭环组织。每个任务都要能回到 proposal AC 和 plan.md 的模块闭环表。

## Module A：<module-name>

- [ ] A1. 完成模块 A 的设计/实现前准备。
- [ ] A2. 完成模块 A 的最小实现或文档变更。
- [ ] A3. 运行模块 A 的验证并记录证据指针。

## Module B：<module-name>

- [ ] B1. 完成模块 B 的设计/实现前准备。
- [ ] B2. 完成模块 B 的最小实现或文档变更。
- [ ] B3. 运行模块 B 的验证并记录证据指针。

## Archive-ready

- [ ] Z1. proposal.md 所有 AC 已勾选或未完成风险已获用户批准。
- [ ] Z2. plan.md 模块闭环表每个模块都有证据指针。
- [ ] Z3. `scripts/validate-change.sh --archive-ready openspec/changes/<change-name>` 通过，或已记录无法运行的原因。
