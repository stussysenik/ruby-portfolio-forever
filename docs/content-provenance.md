# Content Provenance

This Rails portfolio only publishes content traced to the existing source repo, the reviewed reference deployments summarized in OpenSpec, or explicit edits made in this repo after the rebuild.

## Allowed upstream sources

- `~/Desktop/portfolio-forever/src/pages/index.astro`
- `~/Desktop/portfolio-forever/src/pages/works.astro`
- `~/Desktop/portfolio-forever/src/pages/cv.astro`
- `~/Desktop/portfolio-forever/src/pages/process.astro`
- `~/Desktop/portfolio-forever/src/lib/astro/site-content.ts`
- `~/Desktop/portfolio-forever/src/lib/server/public-works.ts`
- `openspec/changes/employer-facing-content-verified-mvp/proposal.md`
- `openspec/changes/employer-facing-content-verified-mvp/design.md`
- `openspec/changes/employer-facing-content-verified-mvp/decision-log.md`

## Rule

No invented project claims, role claims, or client claims.

If a line of public copy cannot be justified by an allowed source, delete it, rewrite it conservatively, or move it into a future content draft instead of publishing it.

## Route freeze

Tier 0:

- `/`
- `/works`
- `/cv`
- `/process`

Tier 1:

- `/blog`

Deferred:

- `/terminal`
- embedded Sanity Studio
- runtime control surfaces
- archive and experimental routes
