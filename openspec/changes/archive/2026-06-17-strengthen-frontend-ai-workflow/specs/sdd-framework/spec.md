# SDD Framework Spec Delta

## Modified Requirement: Frontend AI workflow

The repository SHALL define a frontend AI workflow for task classification, visual-source handling, design-system selection, component-boundary planning, and UI verification.

### Scenario: Frontend task is planned

- **GIVEN** a frontend task affects pages, components, styles, Figma-derived UI, screenshots, or user-facing interaction
- **WHEN** Codex creates or follows a design or implementation plan
- **THEN** it records the frontend task type, visual source, design system, token source, component states, file boundaries, and verification path
