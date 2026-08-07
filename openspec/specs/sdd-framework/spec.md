# SDD Framework Specification

## Purpose

Define the accepted capabilities of this SDD framework template: agent entry rules, project and change specifications, interaction principles, frontend AI workflow, frontend taste-skill routing, quality gates, verification, and lane-based execution.

## Requirements

### Requirement: Codex entrypoint

The repository SHALL provide a root-level `AGENTS.md` file that tells Codex how to locate project context, follow the SDD workflow, handle uncertainty, prepare before edits, debug deployment issues, and verify before completion.

#### Scenario: Agent starts a task

- **GIVEN** Codex starts work in the repository
- **WHEN** it reads root instructions
- **THEN** it can locate `spec/`, `openspec/`, and `docs/sdd/`
- **AND** it can identify the required workflow before modifying files

### Requirement: Rule priority and reference layering

The repository SHALL distinguish control files, fact files, reference files, and validation files so agents do not treat every document as an equal hard rule source.

#### Scenario: Agent chooses what to read

- **GIVEN** Codex or Claude starts a task in the repository
- **WHEN** it determines the required context
- **THEN** it treats `AGENTS.md` / `CLAUDE.md` as entry and routing files
- **AND** it treats `skills/vibe-sdd-workflow/SKILL.md` as the blocking workflow controller for product development, frontend, API, AI agent, project-convention, and quality-gate tasks
- **AND** it treats `spec/` and the current `openspec/changes/<change>/` as current facts
- **AND** it treats `docs/sdd/` and `docs/templates/` as routed references rather than first execution sources
- **AND** it uses scripts and OpenSpec validation as completion gates

### Requirement: Project-level specifications

The repository SHALL maintain project-level context in `spec/`, including requirements, design, tasks, devlog, and structure.

#### Scenario: Long-term project context is needed

- **GIVEN** a task may affect long-term direction
- **WHEN** Codex needs project context
- **THEN** it reads `spec/requirements.md` and `spec/design.md`
- **AND** writes durable decisions there only when the user explicitly asks or confirms promotion

### Requirement: Change-level OpenSpec workspace

The repository SHALL use `openspec/changes/<change-name>/` for single-change artifacts.

#### Scenario: New change begins

- **GIVEN** the user asks for a non-trivial feature, fix, refactor, or deployment change
- **WHEN** a change workspace is created
- **THEN** it contains proposal, design, tasks, plan, and specs artifacts
- **AND** those artifacts do not scatter into unrelated directories

### Requirement: Interaction principles

The repository SHALL define small interaction principles for agent behavior.

#### Scenario: Information is missing or contradictory

- **GIVEN** Codex cannot safely infer the next step
- **WHEN** the missing information affects correctness, safety, or product direction
- **THEN** Codex stops and asks the user
- **AND** does not guess

#### Scenario: Edits are about to begin

- **GIVEN** Codex is about to modify code, configuration, or key documentation
- **WHEN** it has gathered enough context
- **THEN** it states completed preparation, self-assesses risks, and names the next files to modify

#### Scenario: Deployment problem occurs

- **GIVEN** a deployment, CI, environment, dependency, permission, or network issue occurs
- **WHEN** Codex investigates
- **THEN** it starts with root-cause hypotheses and low-risk checks
- **AND** avoids repeated blind trial and error

### Requirement: Frontend taste-skill integration

The repository SHALL document when and how to use the default `design-taste-frontend` skill for landing pages, portfolios, redesigns, brand pages, marketing pages, and visual refreshes.

The repository SHALL also document lightweight routing for optional upstream taste pack skills, without assuming those optional skills are installed in every agent environment.

#### Scenario: Frontend display page is requested

- **GIVEN** the user asks for a landing page, portfolio, redesign, brand page, marketing page, or visual refresh
- **WHEN** Codex enters design or verification
- **THEN** it reads `docs/sdd/taste-skills.md`
- **AND** it applies Design Read, design dials, design-system selection, anti-default checks, and pre-flight review

#### Scenario: Optional taste pack skill may fit

- **GIVEN** the current agent environment includes optional taste pack skills such as brandkit, image-to-code, redesign, or style-specific skills
- **WHEN** a frontend task matches one of those narrower scenarios
- **THEN** Codex records the selected taste skill routing in the design or plan
- **AND** falls back to `design-taste-frontend` plus quality gates when the optional skill is unavailable

#### Scenario: Dense product UI is requested

- **GIVEN** the user asks for an admin panel, dashboard, data table, multi-step form, code editor, or dense product UI
- **WHEN** Codex considers frontend taste rules
- **THEN** it does not use `design-taste-frontend` as the primary design rule
- **AND** it prefers the relevant real product design system or existing component library

### Requirement: Frontend AI workflow

The repository SHALL define a frontend AI workflow that tells agents how to classify frontend tasks, handle visual sources, choose design systems, plan component boundaries, and verify UI work.

#### Scenario: Frontend work begins

- **GIVEN** Codex is asked to modify frontend pages, components, styles, Figma-derived UI, screenshots, or user-facing interactions
- **WHEN** it prepares the design or plan
- **THEN** it identifies the frontend task type, visual source, design system or component library, token source, component boundaries, required states, and verification path
- **AND** it records these decisions in the change design or plan when the task is standard lane or strict lane

#### Scenario: Visual source is incomplete

- **GIVEN** the visual source lacks responsive behavior, component states, token values, or business rules
- **WHEN** Codex plans implementation
- **THEN** it documents the missing information and fallback strategy
- **AND** asks the user when the gap affects product direction, brand direction, or correctness

### Requirement: Verification before completion

The repository SHALL require verification evidence before a task is called complete.

#### Scenario: Task is ready to finish

- **GIVEN** Codex has modified files or made a decision
- **WHEN** it prepares the final response
- **THEN** it reports what changed, which files matter, what verification ran, and any remaining risk

### Requirement: Quality gates

The repository SHALL define quality gates for frontend fidelity, engineering structure, verification budget, and context budget.

#### Scenario: Frontend UI is implemented or adjusted

- **GIVEN** Codex is asked to implement or adjust frontend UI
- **WHEN** it plans or executes the change
- **THEN** it identifies the visual source and existing design tokens
- **AND** it prefers existing typography, spacing, color, radius, shadow, motion, and component tokens
- **AND** it justifies any new visual value that is not already in the project system

#### Scenario: Code structure is planned

- **GIVEN** Codex is asked to implement frontend or backend code
- **WHEN** it writes or follows a plan
- **THEN** it describes file responsibilities and module boundaries
- **AND** it separates page, component, state, service, API, and data-access responsibilities according to the project stack

#### Scenario: Verification is selected

- **GIVEN** Codex has classified the task risk
- **WHEN** it chooses verification commands or manual checks
- **THEN** it runs the smallest verification that can prove the relevant claim
- **AND** it expands verification only when shared behavior, public interfaces, business logic, data, permissions, deployment, or external systems are affected

### Requirement: SDD lanes

The repository SHALL support fast lane, standard lane, and strict lane execution paths.

#### Scenario: Low-risk local change is requested

- **GIVEN** the task only changes copy, local styling, or a narrow visual adjustment
- **WHEN** Codex starts work
- **THEN** it may use fast lane
- **AND** it reads only entry rules, relevant files, nearby implementation, and necessary local context
- **AND** it still performs lightweight verification before completion

#### Scenario: Normal implementation change is requested

- **GIVEN** the task changes behavior, components, pages, APIs, or internal structure
- **WHEN** Codex starts work
- **THEN** it uses standard lane with project-level specs, a change workspace, plan, execution, and verification

#### Scenario: High-risk change is requested

- **GIVEN** the task affects architecture, data, auth, permissions, billing, deployment, CI, external systems, or irreversible operations
- **WHEN** Codex starts work
- **THEN** it uses strict lane
- **AND** it requires full context, explicit risk analysis, rollback planning, and expanded verification

### Requirement: Acceptance criteria and proof pointers

The repository SHALL require every standard lane and strict lane change to write acceptance criteria in `proposal.md`, AC→design mapping in `design.md`, and AC→task→proof-pointer chain in `plan.md`. Before declaring a change complete, every AC SHALL have at least one reproducible proof pointer of one of these types: code path with line range, test command with expected output, browser screenshot or recording, or manual verification steps.

#### Scenario: Standard lane change is proposed

- **GIVEN** a standard lane change is being designed
- **WHEN** the proposal is written
- **THEN** it contains a numbered AC list (AC-1, AC-2, ...) with user-visible or verifiable behavior
- **AND** the design contains an AC→design-element mapping table
- **AND** the plan assigns each AC to one or more tasks with explicit proof-pointer type

#### Scenario: Change is declared complete

- **GIVEN** the agent is about to declare a change complete
- **WHEN** the final response is prepared
- **THEN** every AC has at least one proof pointer
- **AND** each proof pointer is reproducible
- **AND** unverified items are explicitly listed with reason and remaining risk

### Requirement: Public layer conventions

The repository SHALL document backend response envelope conventions in `docs/sdd/conventions/rest-envelope.md` and frontend public layer conventions in `docs/sdd/conventions/frontend-public-layer.md`. Business projects SHALL follow these conventions unless explicitly justified in the change design.

The conventions SHALL cover at minimum: a three-field response envelope (data / error / meta), mandatory `meta.requestId`, mutually exclusive `data` and `error`, ISO 8601 timestamps, an error code system (4xxx/5xxx/6xxx), frontend `apiClient` that unwraps envelopes, automatic toast mapping by HTTP status class, and required UI primitives (EmptyState / ErrorBoundary / LoadingState).

#### Scenario: Backend endpoint is added

- **GIVEN** a new backend endpoint is being designed
- **WHEN** the design documents its response shape
- **THEN** it uses the three-field envelope
- **AND** every failure uses a defined error code

#### Scenario: Frontend calls a new endpoint

- **GIVEN** frontend code calls a new API endpoint
- **WHEN** the call is implemented
- **THEN** it uses the shared `apiClient`
- **AND** errors trigger the appropriate toast
- **AND** loading/empty/error states are present

### Requirement: AI agent harness

The repository SHALL document AI agent development practices in `docs/sdd/conventions/ai-agent-dev.md`. Any change that adds AI agent functionality SHALL reference this document and explain in the design how prompt engineering, context engineering, harness engineering, and evaluation are addressed.

#### Scenario: Change adds AI agent functionality

- **GIVEN** a change introduces an AI agent feature
- **WHEN** the design is written
- **THEN** it identifies prompt engineering approach (PE), context engineering sources (CE), harness files (HE), and evaluation plan (eval)
- **AND** the plan includes offline or online eval steps when applicable

### Requirement: Module closed-loop execution

Standard lane and strict lane changes SHALL be planned and executed as one or more module closed loops. Each module SHALL map to acceptance criteria, file responsibilities, verification commands or manual checks, proof pointers, and a completion decision.

#### Scenario: Standard or strict change is planned

- **GIVEN** a standard lane or strict lane change is being planned
- **WHEN** the implementation plan is written
- **THEN** the plan contains a module closure board
- **AND** every module lists covered AC, involved files, verification, evidence type, and completion criteria

#### Scenario: Plan drift is discovered

- **GIVEN** implementation reveals missing requirements, wrong assumptions, or incorrect module boundaries
- **WHEN** continuing would change behavior outside the current plan
- **THEN** the agent updates the plan or asks the user before editing further
- **AND** it does not silently expand scope

### Requirement: Archive readiness gate

The repository SHALL provide an archive-ready gate for OpenSpec changes. A change SHALL NOT be considered archive-ready while required artifacts are missing, proposal AC remain unchecked, tasks remain unchecked, or proof pointers are absent.

#### Scenario: Change is checked before archive

- **GIVEN** an OpenSpec change is ready for archive
- **WHEN** the archive-ready validator is run
- **THEN** it fails if required artifacts are missing
- **AND** it fails if unchecked proposal AC or unchecked tasks remain
- **AND** it reports the exact file that needs attention

### Requirement: Frontend and Figma implementation contract

Frontend changes SHALL document visual source, component contracts, state coverage, token mapping, and visual verification evidence. Figma-derived work SHALL distinguish design facts from missing states or assumptions.

#### Scenario: Figma-derived UI is planned

- **GIVEN** the user provides Figma, screenshot, or visual source material
- **WHEN** the design or plan is written
- **THEN** it records the visual source, component contract, state matrix, token mapping, responsive expectations, and screenshot or visual-comparison evidence
- **AND** missing states or business rules are listed as gaps or user questions

### Requirement: AI agent harness packet

AI agent functionality SHALL include a minimum harness packet: prompt assets, context contract, tool/harness contract, eval plan, and trace evidence.

#### Scenario: AI agent feature is designed

- **GIVEN** a change adds or modifies AI agent functionality
- **WHEN** the design is written
- **THEN** it identifies prompt assets, context layers, tool permissions, loop/stop policy, offline or online evals, and trace fields
- **AND** the plan includes at least one way to evaluate whether the agent behavior satisfies the target AC

### Requirement: Strong blocking vibe coding skill

The repository SHALL provide a reusable `skills/vibe-sdd-workflow/` skill that turns the vibe coding process into blocking gates before business implementation. The skill SHALL cover blueprint definition, foundation setup, development rules, spec synchronization, frontend standards, public-layer-first implementation, AI agent harness design, small end-to-end slices, and verification evidence.

#### Scenario: Vibe coding product work begins

- **GIVEN** the user asks to build or modify a product, page, API, AI agent feature, project convention, or quality gate
- **WHEN** the agent prepares to work
- **THEN** it can read `skills/vibe-sdd-workflow/SKILL.md`
- **AND** it must stop implementation when required spec sync, UI view, frontend standard, public layer, or AI agent harness gates are missing

#### Scenario: Skill behavior is tested

- **GIVEN** maintainers want to check whether the skill prevents common vibe coding drift
- **WHEN** they inspect `skills/vibe-sdd-workflow/evals/evals.json`
- **THEN** it includes prompts for missing PRD, missing frontend standards, missing API contract, missing AI agent harness, repeated blind debugging, and frontend secret exposure

### Requirement: Framework boundary and integrity validation

The repository SHALL distinguish framework assets from future product assets. Framework rules, specs, templates, skills, and validators SHALL remain separate from concrete product code. The repository SHALL provide `docs/sdd/framework-boundaries.md` and `scripts/validate-framework.sh` to document and check this boundary.

#### Scenario: Template integrity is checked

- **GIVEN** maintainers need to validate the framework template itself
- **WHEN** `scripts/validate-framework.sh` is run
- **THEN** it checks required entry, spec, SDD, template, skill, OpenSpec, and script files
- **AND** it fails on stale active references such as removed template names
- **AND** it fails when placeholder product directories contain product code during template mode

#### Scenario: Template becomes a product repository

- **GIVEN** a real product starts adding code under `backend/`, `frontend/`, or `prototype/`
- **WHEN** maintainers intentionally validate with product code present
- **THEN** `scripts/validate-framework.sh --allow-product-code` can be used
- **AND** project-level specs and structure docs are expected to describe the product boundary

### Requirement: Current task handoff snapshot

The repository SHALL maintain a root-level `HANDOFF.md` as the latest cross-session task handoff snapshot. It SHALL contain task status, completion time, current change/lane, task summary, current project state, decisions and constraints, verification evidence, unresolved risks, next-agent actions, and user questions.

#### Scenario: A new agent resumes work

- **GIVEN** Codex or Claude starts a task in the repository
- **WHEN** it reads the shared entry rules
- **THEN** it reads `HANDOFF.md` before planning or editing when the file exists
- **AND** it treats the file as a recovery summary rather than a higher-priority rule or source of truth
- **AND** it verifies important handoff claims against current user instructions, `spec/`, the active OpenSpec change, Git state, or command output

#### Scenario: A task is completed or blocked

- **GIVEN** an agent reaches a verified completion point or must stop because of a blocker
- **WHEN** it prepares to hand off the task
- **THEN** it updates the root `HANDOFF.md` with the real current state
- **AND** it records reproducible verification evidence, unresolved risks, next steps, and user questions
- **AND** it does not write secrets, `.env` contents, private data, or unbounded logs into the handoff

#### Scenario: Handoff structure is invalid

- **GIVEN** maintainers run `scripts/validate-framework.sh`
- **WHEN** `HANDOFF.md` is missing, empty, missing required sections, contains an invalid status/date, or still contains template placeholders
- **THEN** the validator fails and identifies the handoff structure problem

#### Scenario: Handoff history is needed

- **GIVEN** a maintainer needs historical task details
- **WHEN** they inspect prior work
- **THEN** they use `openspec/changes/`, `spec/devlog.md`, Git history, or other explicit evidence
- **AND** they do not expect root `HANDOFF.md` to be an append-only history
