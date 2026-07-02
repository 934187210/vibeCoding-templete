# Change Proposal: example-ac-walkthrough

## 背景

本 change 是 v2 框架的演练示例，演示新模板的 AC + 证据指针闭环。

## 目标

- [x] 演示 AC 在 proposal 中如何编号
- [x] 演示 design 中 AC→设计映射
- [x] 演示 plan 中 AC→任务→证据指针
- [x] 演示完成前自检

## 非目标

- 不实现真实业务功能
- 不修改任何代码

## 影响范围

- 代码：无
- 数据：无
- 权限：无
- 部署：无
- 文档：本 change 目录

## 验收项（Acceptance Criteria）

- [x] AC-1：proposal.md 包含 AC 编号列表
- [x] AC-2：design.md 包含 AC→设计映射表
- [x] AC-3：plan.md 每个 Task 有 AC 覆盖与证据指针类型
- [x] AC-4：完成前自检 4 项全部通过

## 证据收集方式

- 单元测试：N/A
- 集成验证：`rg "^### Requirement" proposal.md` 等
- 手工验证：阅读本目录所有文件

## 成功标准

- [x] 4 个 AC 全部勾选
- [x] 每个 AC 至少 1 个证据指针
- [x] 不修改任何代码

## 风险

| 风险 | 影响 | 缓解 |
| --- | --- | --- |
| 演练 change 与真实 change 混淆 | 阅读者误解 | 文件名加 example- 前缀 |