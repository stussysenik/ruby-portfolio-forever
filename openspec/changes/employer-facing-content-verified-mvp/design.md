# Design: Employer-Facing Content-Verified MVP

## Planning Principle
The application should be planned as a **content graph with presentation priorities**, not as a framework-first exercise.

That means:
- normalize what is being said before deciding how it is rendered,
- decide what employers must see first,
- preserve the strongest existing visual behaviors,
- then map those decisions into a clean host architecture.

## Craft References
These references define the quality bar for implementation judgment:

- **animations.dev**
  motion is used sparingly, with intent, and only where it improves clarity, feedback, or delight.
- **devouringdetails**
  the finish comes from the accumulation of small correct decisions, not ornamental complexity.
- **Interface Craft**
  “uncommon care,” reduction, and refinement are part of the product, not post-processing.

These references push the implementation toward something timeless and precise rather than “featureful.”

## Source Audit Summary

### From `~/Desktop/portfolio-forever`
The current source repo already supplies the core public material:
- homepage hero + selected works pattern in `src/pages/index.astro`
- explicit works index + live embeds pattern in `src/pages/works.astro`
- strong CV structure in `src/pages/cv.astro`
- editorial notes/blog structure in `src/pages/blog/index.astro`
- normalized work adapter in `src/lib/server/public-works.ts`
- fallback profile/work content in `src/lib/astro/site-content.ts`

### From the three reference deployments
Reviewed via `vercel curl` on April 20, 2026:

#### Reference A
- top header navigation
- hero + works + identity composition
- sparse, scan-friendly entry list
- clean employer-facing directness

#### Reference B
- best desktop shell via left sidebar
- navigation and social context feel more intentional
- selected works + connect split reads strongly on large screens
- “available for projects” is explicit

#### Reference C
- strongest demonstration behavior
- showcase/live embed section
- talks/interviews hints
- more energetic overall presence

## Canonical Superset Choice

### Desktop shell
Use Reference B as the base:
- left rail improves orientation,
- works well for a portfolio with multiple sections,
- feels more finished and less generic on wide screens.

### Mobile shell
Use a simplified top shell closer to Reference A:
- faster scanning,
- less cramped than a collapsed left-rail metaphor,
- better for employer use on mobile.

### Homepage
Use a hybrid:
- Reference B shell structure
- Reference A clarity and directness
- a restrained version of Reference C showcase energy

The homepage should not try to be the entire portfolio. It should index the strongest evidence and point onward.

### Works page
Use the current Astro `src/pages/works.astro` as the main content model:
- ledger/index first,
- live surfaces second,
- explicit note about route type and preview surface.

This is the strongest current employer-facing proof page in the source repo.

### CV page
Use the current Astro `src/pages/cv.astro` structure almost directly:
- hero summary,
- contact block,
- disciplines,
- timeline.

### Process page
Keep concise. The function is interpretive support, not self-mythologizing.

## Familiar Component Contract
The following elements should be carried forward unless there is a strong reason not to:

### 1. Wordmark hero
- oversized name treatment
- sparse supporting copy
- location/status pair

### 2. ASCII donut
- not decorative filler
- should read as a proof surface and craft signal
- ideally accompanied by a source-view affordance

### 3. Zig source panel
- the `[ view zig source ]` interaction is worth preserving
- it turns the hero from pure branding into demonstrable craft

### 4. Colored works ledger
- one of the strongest recognizable portfolio patterns
- extremely scan-friendly
- should remain central on home and/or works

### 5. Terminal/footer bar
- slim, understated, alive
- status dot and compact controls are part of the site’s identity

### 6. Process loop diagram
- simple box/arrow structure is strong because it is plain and legible

### 7. CV timeline
- chronology should feel structured and easy to skim

### 8. Blog cards
- keep only if sparse and useful
- no “content strategy” filler

## Information Architecture

### Tier 0: Must ship first
- `/`
- `/works`
- `/cv`
- `/process`

### Tier 1: Conditional
- `/blog`
- `/terminal`

### Tier 2: Later expansion
- `/talks`
- `/likes`
- `/gifts`
- `/academia`
- `/media`
- `/labs`
- `/gallery`
- `/admin`

## Content Model
The full application should normalize these core entities first:

### `PersonProfile`
- name
- role
- summary
- location
- contact links
- disciplines

### `Work`
- slug
- title
- year/date
- category/client
- summary
- stack
- outcomes
- preview surface
- internal route
- external/original link

### `ExperienceEntry`
- period
- role
- organization
- summary
- bullets

### `ProcessNote`
- title
- summary
- structured sections or body blocks

### `Post`
- title
- slug
- published date
- excerpt
- body

## Architecture Track

```mermaid
flowchart TD
    SourceRepo["~/Desktop/portfolio-forever"] --> NormalizedContent["Normalized content layer"]
    RefA["Reference A"] --> VisualSystem["Reference trait matrix"]
    RefB["Reference B"] --> VisualSystem
    RefC["Reference C"] --> VisualSystem

    NormalizedContent --> Rails["Rails 8 controllers"]
    VisualSystem --> Solid["Solid presentation components"]
    Rails --> Inertia["Inertia props"]
    Inertia --> Solid

    Solid --> Kobalte["Kobalte primitives"]
    Solid --> MotionAdapter["Motion/GSAP adapter"]
```

## Decision 1: Content-verification outranks CMS correctness
If time is tight, use normalized local content derived from the source repo before wiring live CMS/runtime integrations.

## Decision 2: The works page is the center of gravity
The works surface should receive the most implementation attention because it is the highest-signal employer route.

## Decision 3: WIP and admin language should be removed from the employer sprint
Anything that says “under maintenance,” “rebuild,” or “admin/system” should be excluded from the first public employer-facing build unless intentionally reframed.

## Decision 4: Motion and GSAP are later polishing layers, not gating dependencies
The app should be planned to support them, but the first route implementations should not wait on animation experiments.

## Decision 5: Familiarity beats novelty when the familiar part is already strong
Do not remove recognizable portfolio components just because they look simpler than a new idea. If a familiar element already carries proof, memory, or identity, preserve it and refine it.

## Decision 6: Reference borrowing must be explicit
For each major surface:
- shell/navigation,
- homepage,
- works,
- CV,
- footer,

the plan should record which reference is primary and which traits are borrowed secondarily.

## First Execution Order
1. normalize profile/work/CV/process content from the source repo
2. build the route skeleton for `/`, `/works`, `/cv`, `/process`
3. compose desktop/mobile shells from the reference trait choices
4. verify every public statement against source content
5. only then add optional routes and motion polish

## Non-Goals for the Employer Sprint
- building admin
- shipping realtime features
- full Sanity preview integration
- recreating every legacy route
- preserving every experimental surface
