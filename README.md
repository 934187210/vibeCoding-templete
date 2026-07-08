# Vibe Coding SDD Template

这是一个面向 Codex 的 SDD（Spec-Driven Development，规范驱动开发）项目骨架。它把 OpenSpec 的规格管理、superpowers 的流程技能、taste-skills 的前端视觉品味审查，以及 harness-engineering 的“给 agent 搭工作台”思想组合起来，用来约束大模型在 vibe coding 里的目标、过程、验证和交付。

## 核心目标

- 用 `spec/` 管项目级长期需求、设计、任务和日志。
- 用 `openspec/changes/<change>/` 管单次变更的 proposal、design、spec、plan、tasks。
- 用 `AGENTS.md` 给 Codex 提供短入口和强约束。
- 用 `skills/vibe-sdd-workflow/` 提供强管控 vibe coding skill，把“定图纸、打地基、立规矩”变成写代码前的阻断门禁。
- 用 `docs/sdd/` 保存完整工作流、小交互原则和前端 taste-skills 规则，避免把所有内容塞进一个巨型提示词。

## 快速开始

1. 阅读 `AGENTS.md`。
2. 涉及产品开发、Figma/前端页面、API 公共契约、AI agent 或项目规范时，先读取 `skills/vibe-sdd-workflow/SKILL.md`。
3. 在 `spec/requirements.md` 写清项目目标。
4. 在 `spec/design.md` 记录长期架构。
5. 每个需求新建一个 OpenSpec 变更目录：

```bash
mkdir -p openspec/changes/<change-name>/specs/<capability>
cp docs/templates/change-proposal.md openspec/changes/<change-name>/proposal.md
cp docs/templates/change-design.md openspec/changes/<change-name>/design.md
cp docs/templates/change-tasks.md openspec/changes/<change-name>/tasks.md
cp docs/templates/change-plan.md openspec/changes/<change-name>/plan.md
```

6. 按 `docs/sdd/workflow.md` 执行：澄清、脚手架、设计、计划、执行、验证、归档。

standard lane 和 strict lane 需要在 `plan.md` 中按模块闭环推进：每个模块绑定 AC、文件职责、验证命令、证据指针和完成判定。详见 `docs/sdd/module-closed-loop.md`。

归档前建议运行：

```bash
scripts/validate-change.sh --archive-ready openspec/changes/<change-name>
```

## 目录结构

```text
.
├── AGENTS.md
├── AGENT.md
├── README.md
├── docs/
│   ├── sdd/
│   └── templates/
├── skills/
│   └── vibe-sdd-workflow/
├── spec/
├── openspec/
│   ├── config.yaml
│   ├── project.md
│   ├── AGENTS.md
│   ├── specs/
│   └── changes/
├── backend/
├── frontend/
└── prototype/
```

## 推荐工具

- OpenSpec：管理规格、变更、归档。
- vibe-sdd-workflow：把定图纸、打地基、立规矩、spec 同步、前端标准、公共层优先和 AI agent harness 变成阻断式工作流。
- superpowers：驱动 brainstorming、writing-plans、executing-plans、debugging、verification。
- taste-skills：在 landing page、portfolio、redesign 等前端展示页面中做 Design Read、视觉拨盘和交付前 pre-flight 审查。
- Context7：查询库、框架、SDK、CLI、云服务的当前文档。
- validate-change：检查 OpenSpec change 结构与 archive-ready 状态。

## 参考思想

- OpenSpec：把“要做什么”落到可审计的规格目录。
- superpowers：把 agent 的行为拆成可复用、可检查的技能流程。
- taste-skills：把“是否有品味、是否像模板、是否有 AI 味”落到可检查的前端审查规则。
- harness-engineering：用仓库文件、反馈环、验证命令和短入口提示词给 agent 搭建可靠工作台。
