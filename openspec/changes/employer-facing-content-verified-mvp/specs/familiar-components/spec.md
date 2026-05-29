# Spec: Familiar Components

## ADDED Requirements

### Requirement: Familiar components remain visible in the employer-facing MVP
The employer-facing MVP SHALL preserve the familiar components that define the portfolio’s recognizable identity where those components still improve clarity, proof, or recall.

#### Scenario: The homepage is rebuilt
**Given** the prior portfolio versions already established recognizable identity components
**When** the new homepage is implemented
**Then** it preserves a recognizable version of the large wordmark hero, the ASCII donut, and the works-ledger language

#### Scenario: The global shell is rebuilt
**Given** the prior portfolio versions already established lightweight shell components
**When** the new shell is implemented
**Then** it preserves a recognizable version of the slim status/footer bar
**And** it does not replace familiar strong components with generic substitutes without justification
