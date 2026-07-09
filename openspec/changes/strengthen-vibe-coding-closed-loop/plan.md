# Strengthen Vibe Coding Closed Loop Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Do not run `git add`, commit, push, or read `.env`.

**Goal:** Upgrade the SDD template so Claude/Codex work through module-level closed loops with AC proof, frontend/Figma fidelity evidence, AI agent harness evidence, and archive gates.

**Architecture:** Keep the existing SDD/OpenSpec structure. Add one focused SDD document for module closed loops, strengthen existing documents/templates/rules, and add a small shell validator that checks change structure and archive readiness.

**Tech Stack:** Markdown, OpenSpec, POSIX shell, `rg`, existing repository docs.

---

## File Map

| File | Action | Responsibility | Not Responsible |
| --- | --- | --- | --- |
| `AGENTS.md` | Modify | Root hard constraints and Layer 3 state panel | Long detailed guidance |
| `CLAUDE.md` | Modify | Claude-specific adaptation of shared rules | Duplicating all shared rules |
| `openspec/config.yaml` | Modify | Artifact-level rules | Full schema replacement |
| `docs/sdd/module-closed-loop.md` | Create | Module closed-loop protocol | Frontend taste details |
| `docs/sdd/workflow.md` | Modify | Place module loop into SDD phases | Tool-specific commands |
| `docs/sdd/quality-gates.md` | Modify | Add closed-loop and frontend/Figma gates | Concrete business tokens |
| `docs/sdd/prompt-layering.md` | Modify | Clarify hard constraint priority and explicit exceptions | Platform internals |
| `docs/sdd/harness-engineering.md` | Modify | Explain rules-to-gates harness model | Production observability stack |
| `docs/sdd/frontend-ai-workflow.md` | Modify | Add Figma/component contract and evidence | Figma MCP tutorial |
| `docs/sdd/conventions/checklist.md` | Modify | Add archive-ready gate | Implementation details |
| `docs/sdd/conventions/ai-agent-dev.md` | Modify | Add minimum AI agent harness packet | Vendor-specific SDK code |
| `docs/templates/change-proposal.md` | Modify | Capture AC, module candidates, proof plan | Implementation steps |
| `docs/templates/change-design.md` | Modify | Map AC to modules and public layers | Code snippets |
| `docs/templates/change-plan.md` | Modify | Executable module closure board | Generic prose-only tasks |
| `docs/templates/change-tasks.md` | Modify | Module task checklist | Long implementation plan |
| `docs/templates/ac-checklist.md` | Modify | AC proof status | Replacing proposal/plan |
| `docs/templates/agent-prompt-library.md` | Modify | Prompt asset discipline | Prompt hosting platform |
| `scripts/validate-change.sh` | Create | Structure and archive-ready validation | Deep semantic validation |
| `README.md` | Modify | Quick-start mention of validator and module loops | Full SDD docs |
| `skills/vibe-sdd-workflow/SKILL.md` | Create | Strong blocking vibe coding workflow skill | Replacing project SDD docs |
| `skills/vibe-sdd-workflow/references/spec-sync-gate.md` | Create | Spec synchronization blocking gate | Full requirements template |
| `skills/vibe-sdd-workflow/references/frontend-standard-gate.md` | Create | Frontend standards blocking gate | Design system implementation |
| `skills/vibe-sdd-workflow/references/public-layer-first-gate.md` | Create | Public layer first blocking gate | Business feature implementation |
| `skills/vibe-sdd-workflow/references/ai-agent-feature-gate.md` | Create | AI agent prompt/context/harness/eval gate | Vendor-specific agent SDK code |
| `skills/vibe-sdd-workflow/evals/evals.json` | Create | Trigger and behavior eval prompts for the skill | Automated benchmark runner |
| `docs/sdd/conventions/rest-envelope.md` | Create | Backend request/response/error envelope convention | Business endpoint implementation |
| `docs/sdd/framework-boundaries.md` | Create | Framework-vs-product boundary and file value map | Per-product architecture decisions |
| `scripts/validate-framework.sh` | Create | Framework integrity and product-boundary validation | Deep semantic content validation |
| `AGENTS.md` | Modify | Short AI entrypoint and routing layer | Long explanatory guidance |
| `CLAUDE.md` | Modify | Claude mechanism adapter | Repeating shared rules |
| `README.md` | Modify | Human quick-start and framework overview | First AI execution path |
| `skills/vibe-sdd-workflow/SKILL.md` | Modify | Single blocking workflow controller | General SDD explanation |
| `docs/sdd/framework-boundaries.md` | Modify | Framework/product and control/reference boundary | Per-task execution plan |
| `spec/design.md` | Modify | Durable architecture decision | Per-change details |
| `spec/structure.md` | Modify | Directory map | Usage guide |
| `spec/requirements.md` | Modify | Current framework requirements and non-goals | Per-product PRD |
| `spec/tasks.md` | Modify | Future work list | Current change checklist |
| `spec/devlog.md` | Modify | Project-level change log | Detailed implementation log |
| `openspec/specs/sdd-framework/spec.md` | Modify | Accepted SDD capabilities | Current change task list |

## Quality Gates

- Lane: strict lane.
- Context budget:
  - Read: root instructions, SDD docs, templates, OpenSpec config/spec, project spec.
  - Do not read: `.env`, unrelated business code, full archived changes.
  - Upgrade condition: external dependency, schema replacement, deleting history.
- Verification:
  - `openspec validate --specs --strict --no-interactive`
  - `scripts/validate-change.sh openspec/changes/strengthen-vibe-coding-closed-loop`
  - `scripts/validate-change.sh --archive-ready openspec/changes/strengthen-vibe-coding-closed-loop`
  - `rg` checks for key terms.

## Module Closure Board

| Module | AC Coverage | Proof Pointer |
| --- | --- | --- |
| B | AC-1, AC-2 | `AGENTS.md`, `CLAUDE.md`, `openspec/config.yaml` |
| C | AC-4, AC-5 | `docs/sdd/module-closed-loop.md`, `docs/sdd/frontend-ai-workflow.md`, `docs/sdd/conventions/ai-agent-dev.md` |
| D | AC-3, AC-4, AC-5 | `docs/templates/change-plan.md`, `docs/templates/change-tasks.md`, `docs/templates/agent-prompt-library.md` |
| E | AC-6, AC-7 | `scripts/validate-change.sh`, `openspec/specs/sdd-framework/spec.md` |
| F | AC-8 | `openspec validate --specs --strict --no-interactive`, `scripts/validate-change.sh openspec/changes/strengthen-vibe-coding-closed-loop`, `rg ...` |
| G | AC-1, AC-2, AC-3, AC-4, AC-5 | `skills/vibe-sdd-workflow/SKILL.md`, `skills/vibe-sdd-workflow/references/`, `skills/vibe-sdd-workflow/evals/evals.json`, `AGENTS.md`, `README.md` |
| H | AC-2, AC-3, AC-6, AC-7, AC-8 | `docs/sdd/framework-boundaries.md`, `docs/sdd/conventions/rest-envelope.md`, `scripts/validate-framework.sh`, `spec/requirements.md`, `spec/structure.md` |
| I | AC-1, AC-7, AC-11 | `AGENTS.md`, `CLAUDE.md`, `README.md`, `skills/vibe-sdd-workflow/SKILL.md`, `docs/sdd/framework-boundaries.md`, `spec/design.md` |

## Tasks

### Task 1: Entry Rules And OpenSpec Rules

**Files:**
- Modify: `AGENTS.md`
- Modify: `CLAUDE.md`
- Modify: `openspec/config.yaml`

- [x] Step 1: Update root hard constraints so standard/strict execution uses the current change `plan.md`, requires proof pointers, and stops on plan drift.
- [x] Step 2: Update Claude adaptation so Claude-specific mechanisms respect the shared module closure and archive-ready gates.
- [x] Step 3: Update OpenSpec artifact rules for proposal/design/tasks/plan.
- [x] Step 4: Mark tasks B1-B3 complete in `tasks.md`.

### Task 2: SDD Closed-Loop Documents

**Files:**
- Create: `docs/sdd/module-closed-loop.md`
- Modify: `docs/sdd/workflow.md`
- Modify: `docs/sdd/quality-gates.md`
- Modify: `docs/sdd/prompt-layering.md`
- Modify: `docs/sdd/harness-engineering.md`
- Modify: `docs/sdd/frontend-ai-workflow.md`
- Modify: `docs/sdd/conventions/checklist.md`
- Modify: `docs/sdd/conventions/ai-agent-dev.md`

- [x] Step 1: Add module closed-loop protocol document.
- [x] Step 2: Update workflow/quality gates to require module loops for standard/strict lanes.
- [x] Step 3: Clarify prompt priority and harness gates.
- [x] Step 4: Add Figma/component evidence and AI agent harness packet requirements.
- [x] Step 5: Mark tasks C1-C3 complete in `tasks.md`.

### Task 3: Template Upgrade

**Files:**
- Modify: `docs/templates/change-proposal.md`
- Modify: `docs/templates/change-design.md`
- Modify: `docs/templates/change-plan.md`
- Modify: `docs/templates/change-tasks.md`
- Modify: `docs/templates/ac-checklist.md`
- Modify: `docs/templates/agent-prompt-library.md`

- [x] Step 1: Add module candidates, proof planning, and drift controls to proposal template.
- [x] Step 2: Add module design, public layer, frontend/Figma, and AI agent harness matrices to design template.
- [x] Step 3: Add module closure board and archive-ready checks to plan/tasks/AC templates.
- [x] Step 4: Add prompt asset versioning and eval notes to prompt library.
- [x] Step 5: Mark tasks D1-D5 complete in `tasks.md`.

### Task 4: Validator And Long-Term Specs

**Files:**
- Create: `scripts/validate-change.sh`
- Modify: `README.md`
- Modify: `spec/design.md`
- Modify: `spec/structure.md`
- Modify: `spec/tasks.md`
- Modify: `spec/devlog.md`
- Modify: `openspec/specs/sdd-framework/spec.md`

- [x] Step 1: Add validator with normal and `--archive-ready` modes.
- [x] Step 2: Make validator executable.
- [x] Step 3: Update README and project spec docs.
- [x] Step 4: Update accepted SDD framework spec requirements.
- [x] Step 5: Mark tasks E1-E3 complete in `tasks.md`.

### Task 5: Verification And Closure

**Files:**
- Modify: `openspec/changes/strengthen-vibe-coding-closed-loop/proposal.md`
- Modify: `openspec/changes/strengthen-vibe-coding-closed-loop/tasks.md`

- [x] Step 1: Run `openspec validate --specs --strict --no-interactive`.
- [x] Step 2: Run `scripts/validate-change.sh openspec/changes/strengthen-vibe-coding-closed-loop`.
- [x] Step 3: Run `rg` checks for `module closed-loop`, `archive-ready`, `Figma`, and `AI agent harness`.
- [x] Step 4: Check AC coverage, mark proposal AC and tasks complete only after evidence exists.
- [x] Step 5: Run `scripts/validate-change.sh --archive-ready openspec/changes/strengthen-vibe-coding-closed-loop`.
- [x] Step 6: Run `git status --short`.

### Task 6: Strong Blocking Vibe SDD Skill

**Files:**
- Create: `skills/vibe-sdd-workflow/SKILL.md`
- Create: `skills/vibe-sdd-workflow/references/spec-sync-gate.md`
- Create: `skills/vibe-sdd-workflow/references/frontend-standard-gate.md`
- Create: `skills/vibe-sdd-workflow/references/public-layer-first-gate.md`
- Create: `skills/vibe-sdd-workflow/references/ai-agent-feature-gate.md`
- Create: `skills/vibe-sdd-workflow/evals/evals.json`
- Modify: `AGENTS.md`
- Modify: `CLAUDE.md`
- Modify: `README.md`
- Modify: `spec/design.md`
- Modify: `spec/structure.md`
- Modify: `spec/tasks.md`
- Modify: `spec/devlog.md`
- Modify: `openspec/specs/sdd-framework/spec.md`

- [x] Step 1: Create the strong blocking `vibe-sdd-workflow` skill and reference gates.
- [x] Step 2: Add behavior eval prompts for requirement, frontend, API contract, AI agent, debugging, and secret-risk cases.
- [x] Step 3: Register the skill in project entry docs and long-term specs.
- [x] Step 4: Run OpenSpec and change validators again after registration.

### Task 7: Framework Boundary Audit And Integrity Check

**Files:**
- Create: `docs/sdd/framework-boundaries.md`
- Create: `docs/sdd/conventions/rest-envelope.md`
- Create: `scripts/validate-framework.sh`
- Modify: `README.md`
- Modify: `docs/sdd/harness-engineering.md`
- Modify: `spec/requirements.md`
- Modify: `spec/design.md`
- Modify: `spec/structure.md`
- Modify: `spec/tasks.md`
- Modify: `spec/devlog.md`
- Modify: `openspec/specs/sdd-framework/spec.md`
- Modify: `openspec/changes/strengthen-vibe-coding-closed-loop/specs/sdd-framework/spec.md`

- [x] Step 1: Document framework-vs-product boundaries and file value map.
- [x] Step 2: Add the missing backend REST envelope convention referenced by templates/specs.
- [x] Step 3: Add a framework validation script for required files, stale references, and product-code boundary checks.
- [x] Step 4: Update README, project specs, accepted specs, and devlog.
- [x] Step 5: Run OpenSpec, change, framework, and archive-ready validations.

### Task 8: Rule Noise Reduction And Entry Priority

**Files:**
- Modify: `AGENTS.md`
- Modify: `CLAUDE.md`
- Modify: `README.md`
- Modify: `skills/vibe-sdd-workflow/SKILL.md`
- Modify: `docs/sdd/framework-boundaries.md`
- Modify: `spec/requirements.md`
- Modify: `spec/design.md`
- Modify: `spec/tasks.md`
- Modify: `spec/devlog.md`
- Modify: `openspec/specs/sdd-framework/spec.md`
- Modify: `openspec/changes/strengthen-vibe-coding-closed-loop/specs/sdd-framework/spec.md`
- Modify: `openspec/changes/strengthen-vibe-coding-closed-loop/proposal.md`
- Modify: `openspec/changes/strengthen-vibe-coding-closed-loop/tasks.md`

- [x] Step 1: Compress `AGENTS.md` so it states only hard constraints, lane routing, the single workflow skill handoff, and completion evidence.
- [x] Step 2: Compress `CLAUDE.md` so it adapts shared rules to Claude Code mechanisms without repeating common constraints.
- [x] Step 3: Update `skills/vibe-sdd-workflow/SKILL.md` with an explicit task routing table and single-controller statement.
- [x] Step 4: Reposition `README.md` and `docs/sdd/framework-boundaries.md` as human/reference material, not first AI execution sources.
- [x] Step 5: Sync durable spec, current delta, proposal/tasks status, then run framework/change/OpenSpec validations.

## Stop Conditions

- If a change requires deleting or rewriting historical archive files, stop and ask.
- If `openspec validate` fails twice for the same reason, stop and inspect spec syntax before retrying.
- If validator design conflicts with existing OpenSpec behavior, keep it optional and document the risk.

## Rollback

Revert modified files, delete `docs/sdd/module-closed-loop.md`, delete `scripts/validate-change.sh`, and delete `openspec/changes/strengthen-vibe-coding-closed-loop/`.
