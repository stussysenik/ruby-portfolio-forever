# Spec: Employer Route Priority

## ADDED Requirements

### Requirement: The first public application slice prioritizes employer-facing decision routes
The first public application slice SHALL prioritize the routes that help an employer quickly understand the person, the work, and the credibility.

#### Scenario: The first coding pass is scoped
**Given** the app has many possible routes and experiments
**When** the first public version is planned
**Then** `/`, `/works`, `/cv`, and `/process` are treated as the required route set
**And** non-essential routes can be deferred without blocking the first useful release

### Requirement: The works page is the primary proof surface
The works route SHALL function as the center of gravity for employer review.

#### Scenario: An employer opens the portfolio and wants evidence quickly
**Given** the employer can only inspect a small number of routes
**When** they open `/works`
**Then** they can scan the work index quickly
**And** they can access proof surfaces or links for the strongest projects
