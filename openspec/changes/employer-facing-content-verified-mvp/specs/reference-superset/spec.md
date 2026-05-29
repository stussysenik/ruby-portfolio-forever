# Spec: Reference Superset

## ADDED Requirements

### Requirement: The design plan explicitly reuses the strongest traits from the three reviewed references
The design plan SHALL explicitly reuse the strongest traits from the three reviewed references. The new portfolio SHALL NOT ignore the existing strongest variants; it SHALL recombine them intentionally.

#### Scenario: Desktop shell is selected
**Given** the three reviewed references have different strengths
**When** the desktop shell is planned
**Then** the plan records which reference is primary for that shell
**And** any borrowed secondary traits are documented

#### Scenario: Homepage and works page are planned
**Given** one reference is cleaner, one is better organized, and one better demonstrates the work itself
**When** the new routes are specified
**Then** the plan composes those strengths into a superset
**And** it avoids shipping a flatter or weaker result than the current best references
