## ADDED Requirements

### Requirement: Terminal route provides local command navigation
The system SHALL expose a `/terminal` route that renders an interactive command surface without requiring external services.

#### Scenario: Terminal route loads
- **WHEN** a visitor requests `/terminal`
- **THEN** the app returns `200 OK` with a terminal-style interface, an input prompt, and initial guidance for available commands

#### Scenario: Terminal route works without runtime backends
- **WHEN** the page is rendered in the current Rails build
- **THEN** command execution uses locally available route and content data rather than Convex or Sanity requests

### Requirement: Terminal commands expose portfolio context
The terminal command registry SHALL let visitors discover and navigate the portfolio through safe, portfolio-specific commands.

#### Scenario: Visitor asks for help
- **WHEN** the visitor enters `help`
- **THEN** the interface lists supported commands and brief descriptions

#### Scenario: Visitor navigates to another route
- **WHEN** the visitor enters a supported navigation command such as `open works` or `open /cv`
- **THEN** the interface navigates the browser to the matching Rails route

#### Scenario: Visitor asks for site context
- **WHEN** the visitor enters a supported informational command such as `whoami`, `ls`, or `pwd`
- **THEN** the interface returns content derived from the current profile, route set, or working-surface context
