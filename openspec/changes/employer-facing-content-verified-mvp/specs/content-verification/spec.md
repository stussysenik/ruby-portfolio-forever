# Spec: Content Verification

## ADDED Requirements

### Requirement: Public content is traceable to reviewed source material
Public content SHALL be traceable to reviewed source material. The portfolio SHALL NOT publish invented claims, invented projects, or inflated summaries during the employer sprint.

#### Scenario: A public project summary appears on the new site
**Given** the new portfolio displays a project title, summary, or professional claim
**When** that content is reviewed
**Then** it can be traced to the source repo, the reviewed reference deployments, or explicit later user edits

### Requirement: Internal implementation language does not leak into the employer-facing MVP
Internal implementation language SHALL NOT leak into the employer-facing MVP. Employer-facing routes SHALL NOT default to maintenance, admin, or migration framing unless intentionally chosen.

#### Scenario: A public route is prepared for employer review
**Given** the source repo contains WIP and admin-oriented framing
**When** the route is assembled for the employer sprint
**Then** that internal framing is removed or rewritten
**And** the public route reads as intentional rather than transitional
