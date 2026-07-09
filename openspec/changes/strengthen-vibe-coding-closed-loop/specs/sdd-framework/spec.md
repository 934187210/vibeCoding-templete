# SDD Framework Spec Delta

## ADDED Requirements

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
