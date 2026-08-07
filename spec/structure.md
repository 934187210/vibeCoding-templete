# Structure

```text
.
├── AGENTS.md                         # Codex/通用 agent 短入口、铁律和 lane 路由
├── AGENT.md                          # 单数兼容入口，指向 AGENTS.md
├── HANDOFF.md                         # 最新任务跨会话交接快照，不保存历史
├── README.md                         # 人类快速说明，不作为 AI 第一执行入口
├── docs/
│   ├── sdd/                          # 按需解释资料和专题规范
│   │   ├── workflow.md               # SDD 主工作流说明
│   │   ├── framework-boundaries.md    # 框架资产、产品代码边界和规则分层
│   │   ├── interaction-principles.md # 小交互原则
│   │   ├── module-closed-loop.md     # 模块闭环协议
│   │   ├── quality-gates.md          # lane、结构和验证预算
│   │   ├── openspec-superpowers.md   # 工具协作规范
│   │   ├── prompt-layering.md        # prompt / context / harness 分层
│   │   ├── frontend-ai-workflow.md   # 前端 AI 工作方式
│   │   ├── taste-skills.md           # 前端视觉品味规则
│   │   ├── harness-engineering.md    # harness 落地说明
│   │   └── conventions/
│   │       ├── rest-envelope.md
│   │       ├── frontend-public-layer.md
│   │       ├── design-tokens.md
│   │       ├── ai-agent-dev.md
│   │       └── checklist.md
│   └── templates/
│       ├── ac-checklist.md
│       ├── agent-prompt-library.md
│       ├── change-design.md
│       ├── change-plan.md
│       ├── change-proposal.md
│       ├── change-tasks.md
│       └── decision-record.md
├── skills/
│   └── vibe-sdd-workflow/
│       ├── SKILL.md                  # 强管控 vibe coding 唯一流程主控
│       ├── references/               # spec、前端、公共层、AI agent 阻断门禁
│       └── evals/                    # skill 行为测试用例
├── spec/
│   ├── requirements.md
│   ├── design.md
│   ├── tasks.md
│   ├── devlog.md
│   └── structure.md
├── openspec/
│   ├── AGENTS.md
│   ├── config.yaml
│   ├── project.md
│   ├── specs/
│   │   └── sdd-framework/spec.md
│   └── changes/
│       └── archive/
├── backend/
├── frontend/
├── scripts/
│   ├── validate-change.sh            # OpenSpec change 结构和归档门禁校验
│   └── validate-framework.sh         # 框架完整性和产品边界校验
└── prototype/
```

`HANDOFF.md` 是唯一的当前交接入口。它只保存最近一次任务的可恢复摘要；完整历史、设计、任务和验证证据分别保留在 `openspec/changes/`、`spec/devlog.md` 和 Git 中。
