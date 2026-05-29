## ADDED Requirements

### Requirement: Works inventory matches the restored public set
The system SHALL expose the full submission-ready public works inventory that is traceable to the legacy portfolio source and local proof assets.

#### Scenario: Restored missing works are present
- **WHEN** the works content file is loaded
- **THEN** the public works inventory includes the missing source-backed entries needed for parity with the legacy public works surface

#### Scenario: Every public work has a Rails case route
- **WHEN** a visitor opens `/works/:slug` for any public work in the inventory
- **THEN** the app returns a working case page for that slug

### Requirement: Works route shows the full proof inventory
The system SHALL let visitors see the complete restored works set on the `/works` route through the ledger and proof presentation layers.

#### Scenario: Works ledger count matches restored inventory
- **WHEN** a visitor opens `/works`
- **THEN** the route reports the restored total works count and lists every public work entry

#### Scenario: Proof section includes restored works
- **WHEN** a visitor scrolls to the works proof surface section
- **THEN** the restored works with local preview media are represented there instead of being hidden by a featured-only subset

### Requirement: Works route supports live-embed proof where safe
The system SHALL prefer live embedded proof surfaces for works whose public URLs can be safely framed, while preserving working fallbacks for the rest.

#### Scenario: Framed work renders on the works route
- **WHEN** a work is marked as safe for live embedding
- **THEN** the works route renders that work with an iframe-based proof surface and a direct live link

#### Scenario: Non-embeddable work still has proof
- **WHEN** a work is not safe or appropriate for live embedding
- **THEN** the works route renders a static or video preview instead of leaving the proof card empty
