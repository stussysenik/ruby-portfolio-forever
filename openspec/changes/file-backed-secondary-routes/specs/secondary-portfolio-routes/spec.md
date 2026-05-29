## ADDED Requirements

### Requirement: Secondary editorial routes are file-backed
The system SHALL expose `/academia`, `/likes`, and `/gifts` as server-rendered routes backed by local editorial content files inside the Rails app.

#### Scenario: Secondary route request succeeds
- **WHEN** a visitor requests `/academia`, `/likes`, or `/gifts`
- **THEN** the app returns `200 OK` and renders content loaded from `config/content` rather than an external service

#### Scenario: Secondary route content is editable in-repo
- **WHEN** an editor updates the corresponding YAML file for one of the secondary routes
- **THEN** the next render reflects that content without requiring code changes

### Requirement: Secondary routes preserve the current shell hierarchy
The system SHALL present the new routes as supporting surfaces without promoting them to the same priority as the primary employer-facing navigation.

#### Scenario: Primary rail remains focused
- **WHEN** a visitor views the shared site shell
- **THEN** the main navigation continues to prioritize `/`, `/works`, `/cv`, `/process`, and `/blog`

#### Scenario: Secondary routes remain discoverable
- **WHEN** a visitor explores the site from the home page, footer, admin page, or direct links
- **THEN** the secondary routes are reachable without requiring them to appear in the primary rail navigation
