## ADDED Requirements

### Requirement: Admin route is a finished editorial dashboard
The system SHALL expose `/admin` as a finished operational surface for the file-first Rails build rather than a placeholder explanation page.

#### Scenario: Admin route shows editorial inventory
- **WHEN** a visitor opens `/admin`
- **THEN** the route presents the editable content areas, key file paths, and public route inventory in a structured dashboard format

#### Scenario: Admin route shows works inventory
- **WHEN** a visitor opens `/admin`
- **THEN** the route includes a visible summary of the public works set so editors can quickly inspect the current submission inventory

### Requirement: Admin route states the Sanity decision honestly
The system SHALL explain the current Sanity state without implying that an embedded Studio is already active in the Rails app.

#### Scenario: Sanity is presented as an external lane
- **WHEN** a visitor opens `/admin`
- **THEN** the route makes clear that Sanity remains a documented external workflow and not an unfinished embedded surface inside the current Rails build
