# Tasks

> 维护规则：本文件记录项目级任务入口。每个较大任务应对应一个 `openspec/changes/<change>/`。

## 初始化

- [x] 建立 SDD 框架入口规则。
- [x] 建立项目级 spec 文档。
- [x] 建立 OpenSpec 目录结构。
- [x] 建立 SDD 工作流和交互原则文档。
- [x] 建立变更模板。

## 后续可选任务

- [ ] 为 OpenSpec 变更创建脚手架脚本。
- [x] 为归档流程创建检查清单或自动化命令。
- [ ] 基于真实业务项目补充 `backend/`、`frontend/`、`prototype/` 规范。
- [x] 将 standard / strict lane 升级为模块闭环执行。
- [x] 新增强管控 `vibe-sdd-workflow` skill，约束 spec 同步、前端标准、公共层优先和 AI agent harness。
- [x] 补齐后端 REST envelope 规范，避免公共层文档断链。
- [x] 新增框架边界说明和 `validate-framework.sh`，区分模板资产与未来产品代码。
- [x] 收敛入口规则，明确 AGENTS/CLAUDE、skill、spec/change、docs/templates、scripts 的职责层级。
- [x] 增加根目录 HANDOFF 快照机制，并接入 Codex / Claude 入口、主 skill 和框架校验。
