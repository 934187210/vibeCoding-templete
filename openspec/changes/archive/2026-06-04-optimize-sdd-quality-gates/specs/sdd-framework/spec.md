# SDD Framework Spec Delta

## ADDED Requirement: Quality gates

The SDD framework SHALL define quality gates for frontend fidelity, engineering structure, verification budget, and context budget.

### Scenario: UI implementation needs visual consistency

- **GIVEN** Codex is asked to implement or adjust frontend UI
- **WHEN** it plans the change
- **THEN** it identifies the visual source and existing design tokens
- **AND** it avoids arbitrary font size, spacing, color, radius, and shadow values unless an exception is justified

### Scenario: Code implementation needs maintainable structure

- **GIVEN** Codex is asked to implement frontend or backend code
- **WHEN** it writes the plan
- **THEN** it describes file responsibilities and module boundaries
- **AND** it keeps page, component, state, service, API, and data-access responsibilities separated according to the project stack

### Scenario: Verification should match risk

- **GIVEN** Codex has classified a task by risk
- **WHEN** it chooses verification
- **THEN** it runs the smallest verification that can prove the relevant claim
- **AND** it expands verification only when public interfaces, business logic, data, permissions, deployment, or shared behavior are affected

## ADDED Requirement: SDD lanes

The SDD framework SHALL support fast lane, standard lane, and strict lane execution paths.

### Scenario: Low-risk style change is requested

- **GIVEN** the task only changes copy, local styling, or a narrow visual adjustment
- **WHEN** Codex starts work
- **THEN** it may use fast lane
- **AND** it reads only the entry rules, relevant files, and necessary local context
- **AND** it still performs lightweight verification before completion

### Scenario: Normal feature or refactor is requested

- **GIVEN** the task changes behavior, components, or internal structure
- **WHEN** Codex starts work
- **THEN** it uses standard lane with project-level specs, a change workspace, plan, execution, and verification

### Scenario: High-risk system change is requested

- **GIVEN** the task affects architecture, data, auth, permissions, billing, deployment, CI, external systems, or irreversible operations
- **WHEN** Codex starts work
- **THEN** it uses strict lane
- **AND** it requires full context, explicit risk analysis, and expanded verification
