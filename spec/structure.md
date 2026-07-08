# Structure

```text
.
├── AGENTS.md                         # Codex 入口规则
├── AGENT.md                          # 单数兼容入口，指向 AGENTS.md
├── README.md                         # 项目说明
├── docs/
│   ├── sdd/
│   │   ├── workflow.md               # SDD 主工作流
│   │   ├── interaction-principles.md # 小交互原则
│   │   ├── module-closed-loop.md     # 模块闭环协议
│   │   ├── openspec-superpowers.md   # 工具协作规范
│   │   ├── frontend-ai-workflow.md   # 前端 AI 工作方式
│   │   ├── taste-skills.md           # 前端视觉品味规则
│   │   └── harness-engineering.md    # harness 落地说明
│   └── templates/
│       ├── agent-prompt.md
│       ├── change-design.md
│       ├── change-plan.md
│       ├── change-proposal.md
│       └── change-tasks.md
├── skills/
│   └── vibe-sdd-workflow/
│       ├── SKILL.md                  # 强管控 vibe coding 流程 skill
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
│   └── validate-change.sh            # OpenSpec change 结构和归档门禁校验
└── prototype/
```
