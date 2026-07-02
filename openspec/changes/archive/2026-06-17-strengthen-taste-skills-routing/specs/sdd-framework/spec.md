# SDD Framework Spec Delta

## Modified Requirement: Frontend taste-skill integration

The repository SHALL keep `design-taste-frontend` as the default frontend taste skill.

The repository SHALL document optional routing for upstream taste pack skills when they are installed in the current agent environment.

### Scenario: Optional taste pack skill is installed and relevant

- **GIVEN** the current agent environment includes an optional upstream taste pack skill
- **AND** the frontend task clearly matches that skill's purpose
- **WHEN** Codex plans the frontend work
- **THEN** Codex records the selected taste skill routing
- **AND** records a fallback path if the optional skill cannot be used

### Scenario: Optional taste pack skill is not installed

- **GIVEN** a task would benefit from an optional taste pack skill
- **AND** the skill is not available in the current environment
- **WHEN** Codex proceeds
- **THEN** it uses `design-taste-frontend` and quality gates as the fallback
- **AND** does not invent unavailable skill behavior as a hard dependency
