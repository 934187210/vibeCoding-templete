# Change Specification: Task Handoff Context

## ADDED Requirements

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
