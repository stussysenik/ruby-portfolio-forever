# Proposal: Employer-Facing Content-Verified MVP

## Why
On April 20, 2026, the user needs a portfolio that can support job applications within hours, not a speculative platform rewrite that hides the work behind architecture. The plan therefore has to solve two problems at once:

1. define the full application cleanly so later implementation is fast and coherent,
2. identify the smallest employer-facing slice that can ship first without feeling reduced or unfinished.

The existing source repo already contains the relevant material, but it is spread across multiple eras:
- current Astro pages,
- legacy Svelte route references,
- three protected Vercel reference deployments with distinct strengths,
- attached screenshots that show the exact familiar components worth preserving,
- Sanity-backed editorial slices and fallback data,
- an unfinished admin/runtime layer that is not required for the immediate employer-facing outcome.

## What This Change Does
This change plans the application as a content system first, with explicit priority tiers.

### 1. Lock content provenance
The new application must only present claims, project descriptions, profile language, and route content that can be traced to:
- `/Users/s3nik/Desktop/portfolio-forever`,
- the three reviewed reference deployments,
- or explicit later user edits.

### 2. Build a finished employer-facing subset first
The first coding pass should target the routes that matter most in applications:
- `/`
- `/works`
- `/cv`
- `/process`

Optional in the first pass only if they help rather than distract:
- `/blog`
- `/terminal`

Deferred from the first pass:
- `/admin`
- runtime control surfaces
- non-essential experiments
- low-signal archive routes

### 3. Preserve the best visual traits from the three references
The new app should be a superset of the strongest traits:
- **Reference A**
  clean top-shell, direct works ledger, strong identity strip
- **Reference B**
  strongest desktop navigation via left rail, stronger orientation, stronger connect panel
- **Reference C**
  strongest “show the thing” behavior via showcase/live embeds and a more animated homepage

### 4. Preserve familiar components on purpose
The new app should visibly retain the portfolio’s recognizable parts where they still help:
- the oversized wordmark hero,
- the ASCII donut,
- the `[ view zig source ]` proof surface,
- the colored works ledger rows,
- the slim terminal/footer status bar,
- the process loop diagram,
- the CV timeline rhythm,
- the sparse blog card grid where it adds signal.

### 5. Separate MVP from platform work
The full application still targets Rails 8 + Inertia + Solid + Kobalte, but the employer sprint should not block on:
- Convex live metrics,
- Sanity editorial preview,
- admin interfaces,
- complex animation experimentation.

Those belong to the platform track after the public content routes are credible.

## Employer-Sprint Route Strategy

### Route 1: `/`
Purpose:
- tell an employer who this is,
- show selected works immediately,
- signal range and competence without scrolling through noise.

Must include:
- name
- concise role/identity statement
- location/status
- selected works ledger
- one small “show, don’t only tell” proof surface
- clear links to `/works` and `/cv`

### Route 2: `/works`
Purpose:
- act as the main portfolio proof page.

Must include:
- scan-friendly work index
- strong project titles/dates/categories
- previews or live surfaces where available
- clear external/internal actions

### Route 3: `/cv`
Purpose:
- provide trust, chronology, and professional clarity.

Must include:
- name, role, summary
- contact anchors
- disciplines
- experience timeline

### Route 4: `/process`
Purpose:
- explain thinking and methodology in a way that helps hiring teams infer working style.

Must include:
- concise explanation of how work is approached
- no inflated manifesto language

### Optional Route 5: `/blog`
Ship only if the posts are strong and clearly relevant to employers.

### Optional Route 6: `/terminal`
Ship only if it feels intentional and does not read as novelty for its own sake.

## Full Application Plan
After the employer-facing MVP ships, continue toward the full system:
- Rails 8 host
- Inertia transport
- Solid interaction surfaces
- Kobalte primitives
- Motion/GSAP comparison boundary
- Sanity editorial source
- Convex only for truly realtime sidecar behavior

## Risks
- Building too much system before the content routes are excellent wastes the application window.
- Carrying forward WIP/admin language from the source repo will weaken employer trust.
- Including weak or placeholder notes/posts dilutes the strongest work.
- Treating all historical routes as equal priority will produce an unfocused first version.
- Replacing familiar portfolio elements with “cleaner” but generic substitutes will make the rebuild feel less like the real portfolio.

## Success Criteria
- [ ] The route set is prioritized around employer decision-making, not internal architecture.
- [ ] The first coding pass can ship `/`, `/works`, `/cv`, and `/process` without waiting on admin/runtime work.
- [ ] Public copy is traceable to source material already present in `~/Desktop/portfolio-forever`.
- [ ] The new design clearly borrows and recomposes the best traits from the three reference deployments.
- [ ] The familiar components visible in the prior versions remain recognizable in the new build where they still add value.
- [ ] The application plan still supports the later full Rails/Inertia/Solid platform without invalidating the MVP.
